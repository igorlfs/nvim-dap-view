local state = require("dap-view.state")
local setup = require("dap-view.setup")
local controls = require("dap-view.options.controls")
local statusline = require("dap-view.util.statusline")
local util = require("dap-view.util")
local module = ...

local M = {}

local api = vim.api
local log = vim.log.levels

---@type table<string,integer>
local custom_bufnrs = {}

---Creates a buffer for a custom action, assigns keymaps, set it as the selected view and refresh the winbar
---@param view dapview.CustomSection
local custom_action_wrapper = function(view)
    local section = setup.config.winbar.custom_sections[view]

    local bufnr = nil
    if custom_bufnrs[view] == nil or not util.is_buf_valid(custom_bufnrs[view]) then
        bufnr = section.buffer()
        if util.is_buf_valid(bufnr) then
            custom_bufnrs[view] = bufnr
        else
            vim.notify("Couldn't set the buffer for " .. view .. " view", log.ERROR)
        end
    end

    if custom_bufnrs[view] then
        M.set_action_keymaps(custom_bufnrs[view])

        api.nvim_win_call(state.winnr, function()
            vim.wo[state.winnr][0].winfixbuf = false
            api.nvim_set_current_buf(custom_bufnrs[view])
            vim.wo[state.winnr][0].winfixbuf = true
        end)
    end

    M.refresh_winbar()
end

---@param view? dapview.Section
---@param force_keymap? boolean
M.wrapped_action = function(view, force_keymap)
    if not util.is_win_valid(state.winnr) then
        return
    end

    local winbar = setup.config.winbar
    view = view or winbar.default_section

    local section = winbar.custom_sections[view] or winbar.base_sections[view]
    if not section then
        vim.notify_once("View '" .. view .. "' not found", log.WARN)
        return
    end
    local action = section.action

    state.last_section = state.current_section
    state.current_section = view

    local new_view = state.last_section ~= state.current_section

    if new_view and state.last_section and state.last_section ~= "console" then
        require("dap-view.views.util").delete_keymaps(state.last_section)
    end

    -- Assigning the keymaps when a new view is selected is not enough.
    -- When "follow_tab" is enabled, the "TabEnter" callback may trigger `open`
    -- If it does, it deletes and recreates the buffer. Therefore, the keymaps are gone,
    -- without having changed the view.
    --
    -- As a safeguard, always reassign keymaps on open.
    --
    -- This also handles reassigning when restoring a vim session.
    if (new_view or force_keymap) and state.current_section ~= "console" then
        require("dap-view.views.util").set_keymaps(state.current_section)
    end

    if winbar.custom_sections[view] ~= nil then
        ---@cast view dapview.CustomSection
        custom_action_wrapper(view)
        action()
    else
        if view == "repl" then
            require("dap-view.repl").show()
        else
            coroutine.wrap(function() require("dap-view.views").switch_to_view(view) end)()
        end
    end
end

---@param bufnr? integer
M.set_action_keymaps = function(bufnr)
    if bufnr or state.bufnr then
        local winbar = setup.config.winbar

        local win_width = state.winnr and api.nvim_win_get_width(state.winnr) or 0

        for _, view in pairs(winbar.sections) do
            local section = winbar.custom_sections[view] or winbar.base_sections[view]

            if M.is_view_enabled(view) then
                local desc = type(section.label) == "function"
                        and section.label(win_width, state.current_section)
                    or section.label

                ---@cast desc string

                vim.keymap.set(
                    "n",
                    section.keymap,
                    function() M.wrapped_action(view) end,
                    { buffer = bufnr or state.bufnr, desc = desc }
                )
            end
        end
    end
end

---@param idx integer
M.on_click = function(idx)
    local winbar = setup.config.winbar
    -- Let's assume the winbar is always drawn correctly, so we don't need to worry about disabled views
    local view = winbar.sections[idx]
    M.wrapped_action(view)
end

---@param view dapview.Section
M.is_view_enabled = function(view)
    local winbar_ = setup.config.winbar
    local s = winbar_.custom_sections[view] or winbar_.base_sections[view]
    return s and (s.cond == nil or s.cond(require("dap").session()))
end

M.set_winbar_opt = function()
    if util.is_win_valid(state.winnr) then
        local winbar_title = {}

        local winbar = setup.config.winbar
        local controls_ = winbar.controls

        table.insert(winbar_title, statusline.hl("", "TabFill", nil, false))

        if controls_.enabled and controls_.position == "left" then
            table.insert(winbar_title, controls.render() .. "%=")
        end

        local win_width = api.nvim_win_get_width(state.winnr)

        local enabled_sections = vim.tbl_filter(M.is_view_enabled, winbar.sections)

        for k, v in ipairs(enabled_sections) do
            local section = winbar.custom_sections[v] or winbar.base_sections[v]

            local is_current = state.current_section == v

            local sep = winbar.separators

            local hl_sep = is_current and "TabSelectedSeparator" or "TabSeparator"

            local prefix = ""

            if sep and sep[1] then
                prefix = statusline.hl(sep[1], hl_sep)
            end

            local label = type(section.label) == "function"
                    and section.label(win_width, state.current_section)
                or section.label

            ---@cast label string

            local desc = " " .. label .. " "
            if winbar.show_keymap_hints then
                desc = desc .. "[" .. section.keymap .. "]" .. " "
            end
            desc = statusline.clickable(desc, module, "on_click", k)

            if is_current then
                desc = statusline.hl(desc, "TabSelected")
            else
                desc = statusline.hl(desc, "Tab")
            end

            local suffix = ""

            if sep and sep[2] then
                suffix = statusline.hl(sep[2], hl_sep)
            end

            table.insert(winbar_title, prefix .. desc .. suffix)
        end

        table.insert(winbar_title, statusline.hl("", "TabFill", nil, false))

        if controls_.enabled and controls_.position == "right" then
            table.insert(winbar_title, "%=" .. controls.render())
        end

        local value = table.concat(winbar_title, "")

        vim.wo[state.winnr][0].winbar = value
    end
end

---@param new_view? dapview.Section
M.refresh_winbar = function(new_view)
    if new_view then
        state.last_section = state.current_section
        state.current_section = new_view
    end
    if setup.config.winbar.show then
        M.set_winbar_opt()
    end
end

M.redraw_controls = function()
    local enabled_sections = vim.tbl_filter(M.is_view_enabled, setup.config.winbar.sections)
    -- This is awkward. There could be scenarios where only disabled views are defined.
    -- What should be shown, then?
    --
    -- An idea is using a global fallback buffer, but that will probably have to wait until v2
    if not vim.tbl_contains(enabled_sections, state.current_section) then
        require("dap-view").close()
        -- We could, idk, forbid the default section from being conditional?
        state.current_section = setup.config.winbar.default_section
    elseif setup.config.winbar.show and setup.config.winbar.controls.enabled then
        M.set_winbar_opt()
    end
end

return M
