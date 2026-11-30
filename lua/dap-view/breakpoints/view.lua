local state = require("dap-view.state")
local globals = require("dap-view.globals")
local extmarks = require("dap-view.breakpoints.util.extmarks")
local treesitter = require("dap-view.breakpoints.util.treesitter")
local setup = require("dap-view.setup")
local views = require("dap-view.views")
local util = require("dap-view.util")
local hl = require("dap-view.util.hl")

local M = {}

local api = vim.api

M.show = function()
    -- We have to check if the win is valid, since this function may be triggered by an event when the window is closed
    if util.is_buf_valid(state.bufnr) and util.is_win_valid(state.winnr) then
        local breakpoints = require("dap.breakpoints").get()

        local line = 0

        if views.cleanup_view(vim.tbl_isempty(breakpoints), "No breakpoints") then
            return
        end

        for i, _ in ipairs(state.breakpoint_paths_by_line) do
            state.breakpoint_paths_by_line[i] = nil
        end

        for i, _ in ipairs(state.breakpoint_entries_by_line) do
            state.breakpoint_entries_by_line[i] = nil
        end

        ---@type integer[][]
        local lengths = {}

        local num_parts = 0

        ---@type table<integer, {condition: string?, log_message: string?}>
        local metadata = {}

        for buf, buf_entries in pairs(breakpoints) do
            local filename = api.nvim_buf_get_name(buf)
            local relative_path = vim.fn.fnamemodify(filename, ":.")

            for _, entry in pairs(buf_entries) do
                metadata[line] = { condition = entry.condition, log_message = entry.logMessage }

                local buf_lines = api.nvim_buf_get_lines(buf, entry.line - 1, entry.line, true)
                local text = table.concat(buf_lines, "\n")

                local parts = setup.config.render.breakpoints.format(text, tostring(entry.line), relative_path)

                for _, p in ipairs(parts) do
                    assert(not p.separator or #p.separator == 1, "Separator length must not exceeed 1 character")
                end

                num_parts = #parts - 1

                lengths[#lengths + 1] = vim.iter(parts)
                    :map(
                        ---@param part dapview.Content
                        function(part)
                            return #part.text
                        end
                    )
                    :totable()

                table.insert(state.breakpoint_paths_by_line, relative_path)
                table.insert(state.breakpoint_entries_by_line, entry)

                local content = ""
                for k, p in ipairs(parts) do
                    content = content .. p.text
                    if k ~= #parts then
                        content = content .. (p.separator or "|")
                    end
                end

                util.set_lines(state.bufnr, line, line, false, { content })

                local hl_init = 0
                for _, p in ipairs(parts) do
                    if p.hl then
                        local hl_end = hl_init + #p.text

                        if type(p.hl) == "string" then
                            ---@cast p {hl: string}
                            hl.hl_range(p.hl, { line, hl_init }, { line, hl_end })
                        else
                            treesitter.copy_highlights(buf, entry.line - 1, line, hl_init)
                            extmarks.copy_extmarks(buf, entry.line - 1, line, hl_init)
                        end

                        hl.hl_range("Separator", { line, hl_end }, { line, hl_end + 1 })

                        hl_init = hl_init + #p.text + 1
                    end
                end

                line = line + 1
            end
        end

        for i, v in pairs(metadata) do
            ---@type [string,string][][]
            local virtual_lines = {}

            if v.condition then
                virtual_lines[1] = { { string.format("Condition: %s", v.condition), "NvimDapViewWatchUpdated" } }
            end

            if v.log_message then
                table.insert(
                    virtual_lines,
                    { { string.format("Log Message: %s", v.log_message), "NvimDapViewWatchPending" } }
                )
            end

            if #virtual_lines > 0 then
                api.nvim_buf_set_extmark(state.bufnr, globals.NAMESPACE, i, 0, {
                    virt_lines = virtual_lines,
                    virt_lines_overflow = "wrap",
                })
            end
        end

        if setup.config.render.breakpoints.align then
            require("dap-view.util.align").align(num_parts, lengths)
        end

        -- Clear previous content
        util.set_lines(state.bufnr, line, -1, true, {})
    end
end

return M
