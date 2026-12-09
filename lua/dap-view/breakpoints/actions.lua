local state = require("dap-view.state")
local setup = require("dap-view.setup")
local util = require("dap-view.views.util")

local api = vim.api

local ns = require("dap-view.globals").NAMESPACE_BP

local M = {}

---@param lsessions table<integer, dap.Session>
---@param fn fun(lsession: dap.Session)
local function broadcast(lsessions, fn)
    for _, lsession in pairs(lsessions) do
        fn(lsession)
        broadcast(lsession.children, fn)
    end
end

---@param entry dap.bp|dapview.Breakpoint|dapview.ExtraBreakpointEntry
---@return boolean
local function is_extra(entry)
    return entry.parts ~= nil
end

---@param buf integer
local actually_set_breakpoints = function(buf)
    local breakpoints = require("dap.breakpoints").get(buf)

    local sessions = require("dap").sessions()

    broadcast(sessions, function(s)
        s:set_breakpoints(breakpoints)
    end)

    return sessions
end

---@param entry dap.bp|dapview.Breakpoint|dapview.ExtraBreakpointEntry
---@param log boolean
local set = function(entry, log)
    -- Extra breakpoints don't map back to `nvim-dap` breakpoints, so there is
    -- nothing to update in the session.
    if is_extra(entry) then
        return
    end

    local default = entry.condition
    if log then
        default = entry.logMessage
    end

    vim.ui.input({
        prompt = log and "Log Message: " or "Condition: ",
        default = default,
        completion = "customlist,v:lua.require'dap-view'.complete",
    }, function(input)
        if input == nil then
            return
        end

        if input == "" then
            input = nil
        end

        local condition = input
        if log then
            condition = entry.condition
        end

        local log_message = entry.logMessage
        if log then
            log_message = input
        end

        if entry.disabled_extmark_id then
            if log then
                entry.logMessage = input
            else
                entry.condition = input
            end

            require("dap-view.views").switch_to_view("breakpoints")
        else
            -- UI only, doesn't affect ongoing session
            require("dap.breakpoints").set({
                condition = condition,
                log_message = log_message,
                hit_condition = entry.hitCondition,
            }, entry.buf, entry.line)

            local sessions = actually_set_breakpoints(entry.buf)

            if vim.tbl_isempty(sessions) then
                require("dap-view.views").switch_to_view("breakpoints")
            end
        end
    end)
end

---@param line integer
---@param switchbuffun? dapview.SwitchBufFun
M.jump = function(line, switchbuffun)
    local entry = state.breakpoint_entries_by_line[line]
    if not entry then
        return
    end

    -- Extra breakpoints with a location are jumped to like regular ones
    if is_extra(entry) then
        if not (entry.path and entry.lnum) then
            return
        end

        util.jump_to_location(entry.path, entry.lnum, nil, switchbuffun)
        return
    end

    local lnum = entry.line
    local path = state.breakpoint_paths_by_line[line]

    util.jump_to_location(path, lnum, nil, switchbuffun)
end

---@param line integer
M.toggle = function(line)
    local entry = state.breakpoint_entries_by_line[line]
    if not entry then
        return
    end

    -- Extra breakpoints are managed by whoever provided them
    if is_extra(entry) then
        return
    end

    local buf = entry.buf
    local lnum = entry.line

    for i, bp in ipairs(state.disabled_breakpoint_entries[buf] or {}) do
        if bp.line == lnum then
            -- UI only, doesn't affect ongoing session
            require("dap.breakpoints").set({
                condition = bp.condition,
                log_message = bp.logMessage,
                hit_condition = bp.hitCondition,
            }, buf, lnum)

            local sessions = actually_set_breakpoints(buf)

            api.nvim_buf_del_extmark(buf, ns, bp.disabled_extmark_id)

            table.remove(state.disabled_breakpoint_entries[buf], i)

            if vim.tbl_isempty(sessions) then
                require("dap-view.views").switch_to_view("breakpoints")
            end

            return
        end
    end

    if state.disabled_breakpoint_entries[buf] == nil then
        state.disabled_breakpoint_entries[buf] = {}
    end

    -- UI only, doesn't affect ongoing session
    require("dap.breakpoints").remove(buf, lnum)

    local sessions = actually_set_breakpoints(buf)

    local disabled_bp = vim.deepcopy(entry, true)

    local id = api.nvim_buf_set_extmark(buf, ns, lnum - 1, 0, {
        sign_text = setup.config.icons.breakpoint,
        sign_hl_group = "NvimDapViewVirtualText",
    })

    ---@cast disabled_bp dapview.Breakpoint
    disabled_bp.disabled_extmark_id = id

    table.insert(state.disabled_breakpoint_entries[buf], disabled_bp)

    if vim.tbl_isempty(sessions) then
        require("dap-view.views").switch_to_view("breakpoints")
    end
end

-- From https://github.com/ibhagwan/fzf-lua/blob/9a1f4b6f9e37d6fad6730301af58c29b00d363f8/lua/fzf-lua/actions.lua#L1079-L1101
---@param line integer
M.remove = function(line)
    local entry = state.breakpoint_entries_by_line[line]
    if not entry then
        return
    end

    -- Extra breakpoints are deleted by their own callback, if any
    if is_extra(entry) then
        if entry.remove then
            entry.remove()
        end
        return
    end

    local buf = entry.buf

    local inactive = state.disabled_breakpoint_entries[buf]

    ---@type integer?
    local entry_inactive_idx = nil

    for idx, v in ipairs(inactive or {}) do
        if v.line == entry.line then
            entry_inactive_idx = idx
            break
        end
    end

    if entry_inactive_idx then
        api.nvim_buf_del_extmark(buf, ns, inactive[entry_inactive_idx].disabled_extmark_id)

        table.remove(inactive, entry_inactive_idx)

        if vim.tbl_isempty(inactive) then
            -- The table must be cleaned to avoid rendering bugs
            state.disabled_breakpoint_entries[buf] = nil
        end

        -- This will never fire `setBreakpoints`, so it's never redundant to call
        require("dap-view.views").switch_to_view("breakpoints")
    else
        -- UI only, doesn't affect ongoing session
        require("dap.breakpoints").remove(buf, entry.line)

        local sessions = actually_set_breakpoints(buf)

        if vim.tbl_isempty(sessions) then
            require("dap-view.views").switch_to_view("breakpoints")
        end
    end
end

---@param line integer
M.set_condition = function(line)
    set(state.breakpoint_entries_by_line[line], false)
end

---@param line integer
M.set_log_message = function(line)
    set(state.breakpoint_entries_by_line[line], true)
end

return M
