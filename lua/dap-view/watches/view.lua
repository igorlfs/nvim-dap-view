local state = require("dap-view.state")
local views = require("dap-view.views")
local setup = require("dap-view.setup")
local util = require("dap-view.util")
local hl = require("dap-view.util.hl")
local fmt = require("dap-view.util.fmt")

local M = {}

---@param children dapview.VariableView[]
---@param reference number
---@param line integer
---@param depth integer
---@return integer
local function show_variables(children, reference, line, depth)
    local parent_line = line

    for _, child in ipairs(children) do
        local variable = child.variable

        local prefix = ""

        local icons = setup.config.icons
        if variable.variablesReference > 0 then
            prefix = child.expanded and icons.expanded or icons.collapsed
        end

        local value = variable.value
        local content = prefix .. variable.name .. (#value > 0 and " = " or "") .. value

        -- Can't have linebreaks with nvim_buf_set_lines
        local trimmed_content = content:gsub("\n+", " ")

        local indented_content = string.rep("\t", depth) .. trimmed_content

        util.set_lines(state.bufnr, line, line, true, { indented_content })

        local hl_start = depth + #prefix
        hl.hl_range("WatchExpr", { line, hl_start }, { line, hl_start + #variable.name })

        local hl_group = (child.updated and "WatchUpdated") or hl.hl_from_variable(variable)

        if hl_group then
            hl.hl_range(hl_group, { line, hl_start + #variable.name + 3 }, { line, -1 })
        end

        line = line + 1

        state.variable_views_by_line[line] =
            { parent_reference = reference, parent_line = parent_line, variable = variable, view = child }

        if child.err then
            local err_content = string.rep("\t", depth + 1) .. fmt.dap_error(child.err)

            util.set_lines(state.bufnr, line, line, true, { err_content })

            hl.hl_range("WatchError", { line, 0 }, { line, #err_content })

            line = line + 1
        end

        if child.expanded and child.children ~= nil then
            line = show_variables(child.children, child.reference, line, depth + 1)
        end
    end
    return line
end

M.show = function()
    -- New expressions may prepended
    -- And lines may be no longer valid if a variable changes (e.g., array's size changes)
    -- Hence, lines may change unexpectedly
    -- To handle that, always clear the storage table
    for k, _ in pairs(state.expression_views_by_line) do
        state.expression_views_by_line[k] = nil
    end
    -- Also clear variables for the same reason
    for k, _ in pairs(state.variable_views_by_line) do
        state.variable_views_by_line[k] = nil
    end

    -- We have to check if the win is valid, since this function may be triggered by an event when the window is closed
    if util.is_buf_valid(state.bufnr) and util.is_win_valid(state.winnr) then
        -- Ensure buf is valid before calling `cleanup_view`
        if views.cleanup_view(vim.tbl_isempty(state.watched_expressions), "No expressions") then
            return
        end

        local line = 0

        -- Sort expressions to keep a "stable" experience
        ---@type [string, dapview.ExpressionView][]
        local expressions = vim.iter(state.watched_expressions):fold({}, function(acc, k, v)
            acc[#acc + 1] = { k, v }
            return acc
        end)

        table.sort(
            expressions,
            ---@param lhs [string, dapview.ExpressionView]
            ---@param rhs [string, dapview.ExpressionView]
            function(lhs, rhs)
                return lhs[2].id < rhs[2].id
            end
        )

        local icons = setup.config.icons

        for _, expression_view in ipairs(expressions) do
            local expression, view = unpack(expression_view)
            local response = view.response
            local err = view.err

            local result = response and response.result or err and fmt.dap_error(err)

            local prefix = ""

            if view.children ~= nil then
                prefix = view.expanded and icons.expanded or icons.collapsed
            end

            local content = prefix .. expression .. (view.pending and " " .. icons.pending or " = " .. result)

            -- Can't have linebreaks with nvim_buf_set_lines
            local trimmed_content = content:gsub("\n+", " ")

            util.set_lines(state.bufnr, line, line, true, { trimmed_content })

            hl.hl_range("WatchExpr", { line, #prefix }, { line, #prefix + #expression })

            local hl_group = err and "WatchError"
                or view.updated and "WatchUpdated"
                or view.pending and "WatchPending"
                or response and hl.hl_from_variable(response)

            if hl_group then
                local hl_start = #prefix + #expression + (view.pending and 1 or 3)
                hl.hl_range(hl_group, { line, hl_start }, { line, -1 })
            end

            line = line + 1

            state.expression_views_by_line[line] = { expression = expression, view = view }

            if
                err == nil
                and view.children ~= nil
                and view.expanded
                and response ~= nil
                and not view.pending
            then
                line = show_variables(view.children, response.variablesReference, line, 1)
            end
        end

        util.set_lines(state.bufnr, line, -1, true, {})
    end
end

return M
