local dap = require("dap")

local state = require("dap-view.state")
local traversal = require("dap-view.tree.traversal")
local adapter = require("dap-view.util.adapter")

local M = {}

---@param configuring? dap.Session Only send to this session, which is still being configured
M.update_exception_breakpoints_filters = function(configuring)
    local adapter_name = configuring and configuring.config.type or state.current_adapter

    ---@type dapview.ExceptionsOption[]
    local adapter_exception_options = state.exceptions_options[adapter_name] or {}
    if vim.tbl_isempty(adapter_exception_options) then
        return
    end

    ---@type string[]
    local filters = vim.iter(adapter_exception_options):fold(
        {},
        ---@param acc string[]
        ---@param x dapview.ExceptionsOption
        function(acc, x)
            if x.enabled then
                acc[#acc + 1] = x.exception_filter.filter
            end
            return acc
        end
    )

    ---@type table<string,dap.ExceptionFilterOptions>
    local exception_filter_options = state.exception_filter_options_by_adapter[adapter_name] or {}

    ---@type dap.ExceptionFilterOptions[]
    local filter_options = vim.iter(exception_filter_options):fold(
        {},
        ---@param exception_filter_option dap.ExceptionFilterOptions
        function(acc, _, exception_filter_option)
            if vim.tbl_contains(filters, exception_filter_option.filterId) then
                acc[#acc + 1] = exception_filter_option
            end
            return acc
        end
    )

    coroutine.wrap(function()
        -- Apply exception breakpoints to all sessions, including children
        local sessions = configuring and { configuring } or traversal.flatten_sessions(dap.sessions(), true)

        for _, session in pairs(sessions) do
            -- When switching to a new session, its initialization may not have finished yet
            -- Which makes the request to `setExceptionBreakpoints` fail
            -- (since `capabilities` will not be populated yet)
            -- To prevent that, only set the exception breakpoints for fully initialized sessions
            if configuring or (session.config.type == adapter_name and session.initialized) then
                -- Dirty workaround for #148. A session being configured hasn't started the
                -- debuggee yet, so delve accepts the request
                local dlv_would_reject = not configuring
                    and adapter.is_go_adapter(adapter_name)
                    and not session.stopped_thread_id

                if not dlv_would_reject then
                    local err, _ = session:request(
                        "setExceptionBreakpoints",
                        { filters = filters, filterOptions = filter_options }
                    )

                    if err then
                        vim.notify(string.format("Error setting exception breakpoints: %s", tostring(err)))
                    end
                end
            end
        end
    end)()
end

return M
