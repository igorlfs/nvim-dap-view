local state = require("dap-view.state")

local M = {}

local ns = require("dap-view.globals").NAMESPACE_BP

---@param payload dap.SetBreakpointsResponse
M.clear_stale_disabled_bps = function(payload)
    for buf, entries in pairs(state.disabled_breakpoint_entries) do
        for i, bp in ipairs(entries) do
            for _, bp_ in ipairs(payload.breakpoints) do
                local path = vim.tbl_get(bp_, "source", "path")

                if path then
                    local buf_ = vim.uri_to_bufnr(vim.uri_from_fname(path))

                    if bp.line == bp_.line and bp.buf == buf_ then
                        vim.api.nvim_buf_del_extmark(buf, ns, bp.disabled_extmark_id)

                        table.remove(entries, i)
                    end
                end
            end
        end
    end
end

return M
