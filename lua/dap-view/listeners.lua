local dap = require("dap")

local state = require("dap-view.state")
local util = require("dap-view.util")
local term = require("dap-view.console.view")
local setup = require("dap-view.setup")
local refresher = require("dap-view.refresher")
local winbar = require("dap-view.options.winbar")
local scroll = require("dap-view.console.scroll")
local fmt = require("dap-view.util.fmt")
local vt = require("dap-view.virtual-text")

local SUBSCRIPTION_ID = "dap-view"

dap.listeners.on_session[SUBSCRIPTION_ID] = function(_, new)
    if new then
        local config = setup.config
        local term_config = config.windows.terminal

        state.current_adapter = new.config.type

        -- Handle switching the buf if session is already initialized
        local hide = term_config.hide
        local hidden = (type(hide) == "table" and vim.tbl_contains(hide, state.current_adapter))
            or hide == true
        if term.fetch_term_buf(new) and not hidden then
            term.switch_term_buf()
        end

        refresher.refresh_session_based_views()

        -- Sync exception breakpoints
        -- Does not cover session initialization
        -- At this stage, the session is not fully initialized yet
        require("dap-view.exceptions").update_exception_breakpoints_filters()

        if new.initialized then
            if require("dap-view.util.adapter").is_js_adapter(new.config.type) then
                coroutine.wrap(function()
                    local err, _ = new:request("setExcludedCallers", { callers = state.excluded_callers })

                    if err then
                        vim.notify(string.format("Error setting excluded callers: %s", tostring(err)))
                    end
                end)()
            end
            -- Handle autoscrolling when switching sessions
            -- Straightforward way of taking into account "console" not being set
            if util.is_buf_valid(new.term_buf) and scroll.is_autoscrolling(new.term_buf) then
                local winnr = vim.tbl_contains(config.winbar.sections, "console") and state.winnr
                    or state.term_winnr
                if util.is_win_valid(winnr) and state.current_section == "console" then
                    ---@cast winnr integer
                    scroll.scroll_to_bottom(winnr, new.term_buf)
                end
            end
            if new.stopped_thread_id then
                refresher.refresh_all_expressions()
            end
        end
    else
        state.current_adapter = nil

        -- Forces a refresh when terminating the last session
        -- Schedule so the session can properly finish (workaroundy)
        --
        -- This is useful when terminating sessions from the js-debug-adapter
        -- Setup: any attach configuration, when terminating either the root or any child
        -- (more consistent when terminating a child)
        -- View: sessions
        vim.schedule(refresher.refresh_session_based_views)
    end
    -- Custom, conditional views may have gone stale after the session switch
    vim.schedule(winbar.redraw_controls)
end

---Sessions whose exception filters were sent during configuration
---@type table<dap.Session,true>
local configured_sessions = setmetatable({}, { __mode = "k" })

dap.listeners.after.configurationDone[SUBSCRIPTION_ID] = function(session)
    local config = setup.config
    local term_config = config.windows.terminal

    local has_console = vim.tbl_contains(config.winbar.sections, "console")

    local hide = term_config.hide
    local hidden_adapter = (type(hide) == "table" and vim.tbl_contains(hide, state.current_adapter))
        or hide == true
    local open_term = config.auto_toggle == "open_term" and not has_console and not hidden_adapter

    -- Setting up the terminal must happen after `configurationDone`
    -- Otherwise (earlier, on `event_initialized`) the term_buf might be nil (see #125)

    -- We can't setup inside `on_session` hook because at that stage the session does not have a `term_buf`
    term.setup_term_buf()

    -- `term_buf` must be setup before calling open
    if open_term then
        term.open_term_buf_win()
    end

    -- Enabling "console" has priority over hiding an adapter
    if has_console or not hidden_adapter then
        term.switch_term_buf()
    end

    -- In some scenarios we have to force a refresh after initializing a session
    -- For instance, for the sessions view, a child session might not be shown otherwise
    -- Steps: js-debug-adapter (chrome) + attach
    refresher.refresh_session_based_views()

    -- Fallback for adapters that declare no filters on `initialize`, so there was no
    -- `setExceptionBreakpoints` response to sync on
    -- Relies on `configurationDone` support, which is old enough to be widely available
    if not configured_sessions[session] then
        require("dap-view.exceptions").update_exception_breakpoints_filters()
    end
end

-- Sync exception breakpoints for a new session, before the debuggee runs
-- This runs after nvim-dap's own `setExceptionBreakpoints`, but before its `configurationDone`
-- `event_initialized` is too early, since nvim-dap would then override our filters with its own
dap.listeners.before.setExceptionBreakpoints[SUBSCRIPTION_ID] = function(session)
    -- Only once, since our own request also gets a response
    if not session.initialized and not configured_sessions[session] then
        configured_sessions[session] = true
        require("dap-view.exceptions").update_exception_breakpoints_filters(session)
    end
end

dap.listeners.after.event_capabilities[SUBSCRIPTION_ID] = function(session, payload)
    local adapter = session.config.type

    local filters = payload.capabilities.exceptionBreakpointFilters

    if filters then
        ---@type table<string,boolean>
        local is_filter_enabled = {}
        for _, option in ipairs(state.exceptions_options[adapter] or {}) do
            is_filter_enabled[option.exception_filter.filter] = option.enabled
        end

        state.exceptions_options[adapter] = vim.tbl_map(
            ---@param filter dap.ExceptionBreakpointsFilter
            function(filter)
                local enabled = is_filter_enabled[filter.filter]
                if enabled == nil then
                    enabled = filter.default
                end

                return {
                    enabled = enabled,
                    exception_filter = filter,
                }
            end,
            filters
        )
    end
end

dap.listeners.after.setBreakpoints[SUBSCRIPTION_ID] = function(_, _, payload)
    -- when (manually) enabling a breakpoint, we must delete the stale disabled entries
    if payload then
        require("dap-view.breakpoints").clear_stale_disabled_bps(payload)
    end

    if state.current_section == "breakpoints" then
        require("dap-view.views").switch_to_view("breakpoints")
    end
end

dap.listeners.after.scopes[SUBSCRIPTION_ID] = function(session)
    if state.current_section == "sessions" then
        require("dap-view.views").switch_to_view("sessions")
    elseif state.current_section == "threads" then
        require("dap-view.views").switch_to_view("threads")

        if session.current_frame ~= nil and util.is_win_valid(state.winnr) then
            require("dap-view.threads").track_cursor_position(session.current_frame.id)
        end
    end

    -- Do not use `event_stopped`
    -- It may cause race conditions
    refresher.refresh_all_expressions()

    if state.current_section == "scopes" then
        -- We must wrap in a coroutine because we fetch variables on the fly
        coroutine.wrap(function()
            require("dap-view.views").switch_to_view("scopes")
        end)()
    end
end

local continue = { "event_continued", "continue" }

for _, listener in ipairs(continue) do
    dap.listeners.after[listener][SUBSCRIPTION_ID] = function()
        -- Program is no longer stopped, refresh threads to prevent user from jumping to a no longer accurate location
        if state.current_section == "threads" then
            require("dap-view.views").switch_to_view("threads")
        end

        -- Workaround for https://github.com/microsoft/vscode-js-debug/issues/2320
        for k, _ in pairs(state.variable_path_to_set_variables) do
            state.variable_path_to_set_variables[k] = nil
        end

        winbar.redraw_controls()
    end
end

dap.listeners.after.variables[SUBSCRIPTION_ID] = function()
    vt.virtual_text()
end

dap.listeners.before.event_stopped[SUBSCRIPTION_ID] = function(session)
    vt.set_last_frames(session.threads)
end

dap.listeners.after.threads[SUBSCRIPTION_ID] = function(_, err)
    state.threads_error = nil

    if err then
        state.threads_error = fmt.dap_error(err)
    end

    winbar.redraw_controls()
end

dap.listeners.after.stackTrace[SUBSCRIPTION_ID] = function(_, err, _, args)
    local thread_id = args.threadId

    state.stack_trace_errors[thread_id] = nil

    if err then
        state.stack_trace_errors[thread_id] = fmt.dap_error(err)
    end
end

local reeval = { "setExpression", "setVariable" }

for _, listener in ipairs(reeval) do
    dap.listeners.after[listener][SUBSCRIPTION_ID] = refresher.refresh_all_expressions
end

dap.listeners.after.initialize[SUBSCRIPTION_ID] = function(session)
    local adapter = session.config.type
    if state.exception_filter_options_by_adapter[state.current_adapter] == nil then
        state.exception_filter_options_by_adapter[state.current_adapter] = {}
    end
    if state.exceptions_options[adapter] == nil then
        state.exceptions_options[adapter] = vim.tbl_map(
            ---@param filter dap.ExceptionBreakpointsFilter
            function(filter)
                return { enabled = filter.default, exception_filter = filter }
            end,
            session.capabilities.exceptionBreakpointFilters or {}
        )
    end
end

-- The debuggee has terminated
dap.listeners.after.event_terminated[SUBSCRIPTION_ID] = function(session)
    refresher.refresh_session_based_views()

    winbar.redraw_controls()

    scroll.cleanup_autoscroll(session.term_buf)

    vt.clear_virtual_text()

    state.last_frames = {}
end

-- The debuggee was disconnected, which may happen outside of a "regular termination"
dap.listeners.after.disconnect[SUBSCRIPTION_ID] = function(session)
    refresher.refresh_session_based_views()

    winbar.redraw_controls()

    scroll.cleanup_autoscroll(session.term_buf)

    vt.clear_virtual_text()

    state.last_frames = {}
end

local winbar_redraw = { "event_exited", "event_stopped", "restart" }

for _, listener in ipairs(winbar_redraw) do
    dap.listeners.after[listener][SUBSCRIPTION_ID] = winbar.redraw_controls
end

local auto_open = { "attach", "launch" }

for _, listener in ipairs(auto_open) do
    dap.listeners.before[listener][SUBSCRIPTION_ID] = function()
        local auto_toggle = setup.config.auto_toggle

        if auto_toggle and auto_toggle ~= "open_term" then
            require("dap-view.actions").open()
        end
    end
end

local auto_close = { "event_terminated", "disconnect" }

for _, listener in ipairs(auto_close) do
    dap.listeners.before[listener][SUBSCRIPTION_ID] = function()
        local auto_toggle = setup.config.auto_toggle

        if auto_toggle and auto_toggle ~= "open_term" and auto_toggle ~= "open" then
            -- Auto toggle is a bit ambiguous if there are multiple sessions running
            -- Should we call close if a single session is finished, even if others are running?
            if vim.tbl_count(dap.sessions()) <= 1 then
                require("dap-view.actions").close(not (auto_toggle == "keep_terminal"))
            end
        end
    end
end
