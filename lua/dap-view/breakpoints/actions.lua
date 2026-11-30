local state = require("dap-view.state")
local util = require("dap-view.views.util")

local M = {}

---@param lsessions table<integer, dap.Session>
---@param fn fun(lsession: dap.Session)
local function broadcast(lsessions, fn)
    for _, lsession in pairs(lsessions) do
        fn(lsession)
        broadcast(lsession.children, fn)
    end
end

---@param entry dap.bp
---@param log boolean
local set = function(entry, log)
    local default = entry.condition
    if log then
        default = entry.logMessage
    end

    vim.ui.input(
        {
            prompt = log and "Log Message: " or "Condition: ",
            default = default,
            completion = "customlist,v:lua.require'dap-view'.complete",
        },
        function(input)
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

            require("dap.breakpoints").set({
                condition = condition,
                log_message = log_message,
                hitCondition = entry.hitCondition,
            }, entry.buf, entry.line)

            local breakpoints = require("dap.breakpoints").get(entry.buf)

            local sessions = require("dap").sessions()

            broadcast(sessions, function(s)
                s:set_breakpoints(breakpoints)
            end)

            if vim.tbl_isempty(sessions) then
                require("dap-view.views").switch_to_view("breakpoints")
            end
        end
    )
end

---@param line integer
---@param switchbuffun? dapview.SwitchBufFun
M.jump = function(line, switchbuffun)
    local lnum = state.breakpoint_entries_by_line[line].line
    local path = state.breakpoint_paths_by_line[line]

    util.jump_to_location(path, lnum, nil, switchbuffun)
end

-- From https://github.com/ibhagwan/fzf-lua/blob/9a1f4b6f9e37d6fad6730301af58c29b00d363f8/lua/fzf-lua/actions.lua#L1079-L1101
---@param line integer
M.remove = function(line)
    local dap_breakpoints = require("dap.breakpoints")

    local entry = state.breakpoint_entries_by_line[line]
    local buf = entry.buf

    require("dap.breakpoints").remove(buf, entry.line)

    local breakpoints = dap_breakpoints.get()

    -- If all BPs were removed from a buffer we must clear the buffer by sending an empty table in the bufnr index
    breakpoints[buf] = breakpoints[buf] or {}

    local sessions = require("dap").sessions()

    broadcast(sessions, function(s)
        s:set_breakpoints(breakpoints)
    end)

    if vim.tbl_isempty(sessions) then
        require("dap-view.views").switch_to_view("breakpoints")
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
