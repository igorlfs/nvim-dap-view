local M = {}

---@param lhs dapview.Caller|dap.StackFrame
---@param rhs dapview.Caller|dap.StackFrame
M.equal_frame = function(lhs, rhs)
    return lhs.line == rhs.line
        and lhs.column == rhs.column
        and (lhs.source.sourceReference or 0) == (rhs.source.sourceReference or 0)
        and (lhs.source.path or "") == (rhs.source.path or "")
end

return M
