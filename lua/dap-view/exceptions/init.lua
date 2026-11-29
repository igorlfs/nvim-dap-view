local dap = require("dap")

local state = require("dap-view.state")
local traversal = require("dap-view.tree.traversal")
local adapter = require("dap-view.util.adapter")

local M = {}

M.update_exception_breakpoints_filters = function()
    ---@type dapview.ExceptionsOption[]
    local adapter_exception_options = state.exceptions_options[state.current_adapter] or {}
    if vim.tbl_isempty(adapter_exception_options) then
        return
    end

    local filters = vim.iter(adapter_exception_options)
        :filter(
            ---@param x dapview.ExceptionsOption
            function(x)
                return x.enabled
            end
        )
        :map(
            ---@param x dapview.ExceptionsOption
            function(x)
                return x.exception_filter.filter
            end
        )
        :totable()

    ---@type table<string,dap.ExceptionFilterOptions>
    local exception_filter_options = state.exception_filter_options_by_adapter[state.current_adapter] or {}

    ---@type dap.ExceptionFilterOptions[]
    local filter_options = vim.iter(exception_filter_options)
        :filter(
            ---@param exception_filter_option dap.ExceptionFilterOptions
            function(_, exception_filter_option)
                return vim.tbl_contains(filters, exception_filter_option.filterId)
            end
        )
        :map(
            ---@param v dap.ExceptionFilterOptions
            ---@return dap.ExceptionFilterOptions
            function(_, v)
                return v
            end
        )
        :totable()

    coroutine.wrap(function()
        -- Apply exception breakpoints to all sessions, including children
        for _, session in pairs(traversal.flatten_sessions(dap.sessions(), true)) do
            -- When switching to a new session, its initialization may not have finished yet
            -- Which makes the request to `setExceptionBreakpoints` fail
            -- (since `capabilities` will not be populated yet)
            -- To prevent that, only set the exception breakpoints for fully initialized sessions
            if session.config.type == state.current_adapter and session.initialized then
                -- Dirty workaround for #148
                if not (adapter.is_go_adapter(state.current_adapter) and not session.stopped_thread_id) then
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
