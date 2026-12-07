local globals = require("dap-view.globals")
local setup = require("dap-view.setup")
local state = require("dap-view.state")

local M = {}

local api = vim.api

-- From :h 'sessionoptions', only globals starting with an uppercase letter
-- (and containing at least a single lowercase letter) are restored
-- By using 'Dapview' (instead of 'DapView') we avoid potential conflicts with DAP
local SESSION_VARIABLES = {
    section = "DapviewSection",
    expr_count = "DapviewExprCount",
    watches = "DapviewWatches",
    disabled_breakpoints = "DapviewDisabledBreakpoints",
}

M.save_state = function()
    vim.g[SESSION_VARIABLES["section"]] = state.current_section

    -- We have to restore the `expr_count` so we can properly append new expressions
    -- (since the expression count is always incremented)
    vim.g[SESSION_VARIABLES["expr_count"]] = state.expr_count

    -- From :h 'sessionoptions', only string and number variables are stored
    -- No bother, converting to a string and back seems fine
    vim.g[SESSION_VARIABLES["watches"]] = vim.json.encode(state.watched_expressions)

    local breakpoints = {}

    for buf, buf_breakpoints in pairs(state.disabled_breakpoint_entries) do
        local fname = api.nvim_buf_get_name(buf)

        for _, breakpoint in ipairs(buf_breakpoints) do
            breakpoints[#breakpoints + 1] = {
                filename = fname,
                line = breakpoint.line,
                condition = breakpoint.condition,
                logMessage = breakpoint.logMessage,
                hitCondition = breakpoint.hitCondition,
            }
        end
    end

    vim.g[SESSION_VARIABLES["disabled_breakpoints"]] = vim.json.encode(breakpoints)
end

-- This could be exposed, so people could force restoring the state
M.restore_state = function()
    local winbar = require("dap-view.options.winbar")

    state.current_section = vim.g[SESSION_VARIABLES["section"]]

    -- If config changes, the old session may no longer be enabled
    local enabled_sections = vim.tbl_filter(winbar.is_view_enabled, setup.config.winbar.sections)
    if not vim.tbl_contains(enabled_sections, state.current_section) then
        state.current_section = setup.config.winbar.default_section
    end

    state.expr_count = vim.g[SESSION_VARIABLES["expr_count"]] or 0

    state.watched_expressions = vim.json.decode(vim.g[SESSION_VARIABLES["watches"]] or "{}") or {}

    if vim.g[SESSION_VARIABLES["disabled_breakpoints"]] == nil then
        return
    end

    local breakpoints = vim.json.decode(vim.g[SESSION_VARIABLES["disabled_breakpoints"]] or "{}")

    ---@type table<string,integer>
    local bufs_by_name = {}

    for _, buf in ipairs(api.nvim_list_bufs()) do
        local buf_name = api.nvim_buf_get_name(buf)
        bufs_by_name[buf_name] = buf
    end

    ---@cast breakpoints dapview.BreakpointStore[]

    for _, breakpoint in ipairs(breakpoints) do
        local buf = bufs_by_name[breakpoint.filename]

        if buf == nil then
            buf = vim.fn.bufadd(breakpoint.filename)
            bufs_by_name[breakpoint.filename] = buf
        end

        if buf and api.nvim_buf_is_valid(buf) then
            if state.disabled_breakpoint_entries[buf] == nil then
                state.disabled_breakpoint_entries[buf] = {}
            end

            local disabled_bp = vim.deepcopy(breakpoint, true)

            local id = api.nvim_buf_set_extmark(buf, globals.NAMESPACE_BP, breakpoint.line - 1, 0, {
                sign_text = setup.config.icons.breakpoint,
                sign_hl_group = "NvimDapViewVirtualText",
            })

            disabled_bp.buf = buf
            disabled_bp.filename = nil
            ---@cast disabled_bp dapview.Breakpoint
            disabled_bp.disabled_extmark_id = id

            table.insert(state.disabled_breakpoint_entries[buf], disabled_bp)
        end
    end
end

M.load_session_hook = function()
    local restored = false

    for _, buf in ipairs(api.nvim_list_bufs()) do
        local name = api.nvim_buf_get_name(buf)

        -- The filetype information for the REPL may have been lost
        -- Likewise, a similar situation happens with the terminal
        if
            name == globals.MAIN_BUF_NAME
            or name:match("%[dap%-repl%-%d+%]$")
            or name:match("%[dap%-terminal%] ")
        then
            api.nvim_buf_delete(buf, { force = true })

            -- We may need to delete multiple buffers, but we only have to restore once
            if not restored then
                M.restore_state()

                -- Must schedule to properly restore breakpoints
                -- Otherwise might restore before the signs load
                -- NOTE: restoring the actual breakpoints is done by another plugin
                vim.schedule(function() require("dap-view.actions").open() end)

                restored = true
            end
        end
    end
end

return M
