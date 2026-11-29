local M = {}

---@param adapter string
M.is_js_adapter = function(adapter)
    return vim.tbl_contains({
        "pwa-node",
        "pwa-chrome",
    }, adapter)
end

---@param adapter string
M.is_go_adapter = function(adapter)
    return vim.tbl_contains({ "go", "delve" }, adapter)
end

return M
