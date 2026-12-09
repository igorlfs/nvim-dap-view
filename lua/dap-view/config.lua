local M = {}

---@alias dapview.CustomSection string
---@alias dapview.DefaultSection "breakpoints" | "exceptions" | "watches" | "repl" | "threads" | "console" | "scopes" | "sessions"
---@alias dapview.Section dapview.DefaultSection | dapview.CustomSection

---@alias dapview.CustomButton string
---@alias dapview.DefaultButton "play" | "step_into" | "step_over" | "step_out" | "step_back" | "run_last" | "terminate" | "disconnect"
---@alias dapview.Button dapview.CustomButton | dapview.DefaultButton

---@alias dapview.Position "right" | "left" | "above" | "below"

---@alias dapview.VirtualTextPosition "eol" | "eol_right_align" | "inline"

---@alias dapview.VirtualTextFormatter fun(position: dapview.VirtualTextPosition, node: TSNode, bufnr: integer, var_index: integer, num_var_line: integer): string?

---@class dapview.Content
---@field text string
---@field hl? string|boolean
---@field separator? string

---@class dapview.TerminalConfig
---@field hide string[]|true List of adapters for which the terminal should be hidden. If true, terminal is never shown.
---@field position dapview.Position|fun(position: dapview.Position): dapview.Position Can be a function, receiving the main window's position as its argument
---@field size number|fun(position: dapview.Position): number Size of the terminal window's split. Either a number, where if > 1 it's the absolute size, or else the percentage. Can also be a function, receiving the position and returning a number, that then follows the same logic.

---@class dapview.WindowsConfig
---@field size number|fun(position: dapview.Position): number Size of the main window's split. Either a number, where if > 1 it's the absolute size, or else the percentage. Can also be a function, receiving the position and returning a number, that then follows the same logic.
---@field position dapview.Position|fun(prev_position?: dapview.Position): dapview.Position Position of the top level split. Can also be a function, receiving its previous position (if any) as its argument.
---@field anchor? fun(): integer? Function that returns a window number for the main nvim-dap-view window to treat as the terminal window
---@field terminal dapview.TerminalConfig

---@alias dapview.DefaultIcons dapview.DefaultButton | "pause"

---@class dapview.IconsConfig
---@field breakpoint string
---@field pending string
---@field collapsed string
---@field disabled string
---@field disconnect string
---@field enabled string
---@field expanded string
---@field filter string
---@field negate string
---@field pause string
---@field play string
---@field run_last string
---@field step_back string
---@field step_into string
---@field step_out string
---@field step_over string
---@field terminate string

---@class dapview.ButtonConfig
---@field render fun(session?: dap.Session): string Render the button (highlight and icon). Receives the current session as a param.
---@field action fun(clicks: integer, button: string, modifiers: string): nil Click handler. See `:help statusline`

---@class dapview.ControlsConfig
---@field enabled boolean
---@field position "left" | "right"
---@field buttons dapview.Button[] Buttons to show in the controls section
---@field custom_buttons table<dapview.CustomButton, dapview.ButtonConfig> Custom buttons to show in the controls section

---@class dapview.SectionConfig
---@field label string|fun(width: integer, current: string): string
---@field keymap string

---@class dapview.CustomSectionConfig : dapview.SectionConfig
---@field action fun(): nil
---@field cond fun(session?: dap.Session): boolean
---@field buffer fun(): integer Creates a new buffer for the section

---@class dapview.WinbarConfig
---@field sections dapview.Section[]
---@field separators? string[]
---@field default_section dapview.Section
---@field show boolean
---@field show_keymap_hints boolean
---@field base_sections table<dapview.Section,dapview.SectionConfig>
---@field custom_sections table<dapview.CustomSection, dapview.CustomSectionConfig>
---@field controls dapview.ControlsConfig

---@class dapview.HelpConfig
---@field border? string|string[] Override `winborder` in the help window

---@class dapview.HoverConfig
---@field border? string|string[] Override `winborder` in the hover window

---@class dapview.ExtraBreakpointEntry
---@field parts dapview.Content[] Pre-rendered content parts
---@field path? string Path used for jumping
---@field lnum? integer Line number used for jumping
---@field bufnr? integer Buffer used to copy highlights from, when `path`/`lnum` are set
---@field remove? fun() Delete callback, called when deleting the breakpoint

---@class dapview.RenderBreakpointsConfig
---@field format fun(line: string, lnum: string, path: string): dapview.Content[]
---@field align boolean
---@field get_extra? fun(): dapview.ExtraBreakpointEntry[] Optional hook to list breakpoints
-- not tracked by `nvim-dap` (e.g. function/data breakpoints)

---@class dapview.RenderThreadsConfig
---@field format fun(name: string, lnum: string, path: string): dapview.Content[]
---@field align boolean

---@class dapview.RenderConfig
---@field sort_variables? fun(lhs: dap.Variable, rhs: dap.Variable): boolean Override order of variables
---@field threads dapview.RenderThreadsConfig
---@field breakpoints dapview.RenderBreakpointsConfig

---@alias dapview.Keymap string|string[]

---@class dapview.HelpKeymapsConfig
---@field quit dapview.Keymap

---@class dapview.ConsoleKeymapsConfig
---@field next_session dapview.Keymap
---@field prev_session dapview.Keymap

---@class dapview.BaseKeymapsConfig
---@field next_view dapview.Keymap
---@field prev_view dapview.Keymap
---@field jump_to_first dapview.Keymap
---@field jump_to_last dapview.Keymap
---@field help dapview.Keymap

---@class dapview.ThreadsKeymapsConfig
---@field toggle_subtle_frames dapview.Keymap
---@field exclude_caller dapview.Keymap
---@field filter dapview.Keymap
---@field invert_filter dapview.Keymap
---@field jump_to_frame dapview.Keymap
---@field force_jump dapview.Keymap

---@class dapview.ExceptionsKeymapsConfig
---@field toggle_filter dapview.Keymap
---@field set_condition dapview.Keymap
---@field clear_condition dapview.Keymap

---@class dapview.SessionsKeymapsConfig
---@field switch_session dapview.Keymap

---@class dapview.BreakpointsKeymapsConfig
---@field jump_to_breakpoint dapview.Keymap
---@field delete_breakpoint dapview.Keymap
---@field toggle_breakpoint dapview.Keymap
---@field set_condition dapview.Keymap
---@field set_log_message dapview.Keymap
---@field force_jump dapview.Keymap

---@class dapview.ScopesKeymapsConfig
---@field toggle dapview.Keymap
---@field jump_to_parent dapview.Keymap
---@field set_value dapview.Keymap

---@class dapview.HoverKeymapsConfig : dapview.ScopesKeymapsConfig
---@field quit dapview.Keymap

---@class dapview.WatchesKeymapsConfig : dapview.ScopesKeymapsConfig
---@field copy_value dapview.Keymap
---@field delete_expression dapview.Keymap
---@field append_expression dapview.Keymap
---@field insert_expression dapview.Keymap
---@field edit_expression dapview.Keymap

---@class dapview.KeymapsConfig
---@field scopes dapview.ScopesKeymapsConfig
---@field watches dapview.WatchesKeymapsConfig
---@field hover dapview.HoverKeymapsConfig
---@field help dapview.HelpKeymapsConfig
---@field console dapview.ConsoleKeymapsConfig
---@field threads dapview.ThreadsKeymapsConfig
---@field exceptions dapview.ExceptionsKeymapsConfig
---@field sessions dapview.SessionsKeymapsConfig
---@field breakpoints dapview.BreakpointsKeymapsConfig
---@field base dapview.BaseKeymapsConfig

---@class dapview.VirtualTextConfig
---@field enabled boolean
---@field format fun(variable: dap.Variable, frame: dap.StackFrame, node: TSNode): string?
---@field prefix dapview.VirtualTextFormatter
---@field suffix dapview.VirtualTextFormatter
---@field position dapview.VirtualTextPosition

---@class (exact) dapview.ConfigStrict
---@field winbar dapview.WinbarConfig
---@field windows dapview.WindowsConfig
---@field help dapview.HelpConfig
---@field hover dapview.HoverConfig
---@field render dapview.RenderConfig
---@field keymaps dapview.KeymapsConfig
---@field icons dapview.IconsConfig
---@field virtual_text dapview.VirtualTextConfig
---@field switchbuf string|dapview.SwitchBufFun Control how to jump when selecting a breakpoint or a call in the stack
---@field auto_toggle boolean|"keep_terminal"|"open_term"|"open"
---@field follow_tab boolean|fun(adapter?: string): boolean Reopen dapview when switching tabs

---@type dapview.ConfigStrict
M.config = {
    winbar = {
        show = true,
        sections = { "watches", "scopes", "exceptions", "breakpoints", "threads", "repl" },
        default_section = "watches",
        show_keymap_hints = true,
        separators = nil,
        base_sections = {
            breakpoints = { label = "Breakpoints", keymap = "B" },
            scopes = { label = "Scopes", keymap = "S" },
            exceptions = { label = "Exceptions", keymap = "E" },
            watches = { label = "Watches", keymap = "W" },
            threads = { label = "Threads", keymap = "T" },
            repl = { label = "REPL", keymap = "R" },
            sessions = { label = "Sessions", keymap = "K" },
            console = { label = "Console", keymap = "C" },
        },
        custom_sections = {},
        controls = {
            enabled = false,
            position = "right",
            buttons = {
                "play",
                "step_into",
                "step_over",
                "step_out",
                "step_back",
                "run_last",
                "terminate",
                "disconnect",
            },
            custom_buttons = {},
        },
    },
    windows = {
        size = 0.25,
        position = "below",
        terminal = {
            size = 0.5,
            position = "left",
            hide = {},
        },
    },
    keymaps = {
        scopes = {
            toggle = { "<CR>", "<2-LeftMouse>" },
            jump_to_parent = "[[",
            set_value = "s",
        },
        watches = {
            toggle = { "<CR>", "<2-LeftMouse>" },
            jump_to_parent = "[[",
            set_value = "s",
            copy_value = "c",
            delete_expression = "d",
            append_expression = "a",
            insert_expression = "i",
            edit_expression = "e",
        },
        hover = {
            quit = "q",
            toggle = { "<CR>", "<2-LeftMouse>" },
            jump_to_parent = "[[",
            set_value = "s",
        },
        help = {
            quit = "q",
        },
        console = {
            next_session = "]s",
            prev_session = "[s",
        },
        threads = {
            toggle_subtle_frames = "t",
            exclude_caller = "x",
            filter = "f",
            invert_filter = "o",
            jump_to_frame = { "<CR>", "<2-LeftMouse>" },
            force_jump = "<C-w><CR>",
        },
        exceptions = {
            toggle_filter = { "<CR>", "<2-LeftMouse>" },
            set_condition = { "s" },
            clear_condition = { "x" },
        },
        sessions = {
            switch_session = { "<CR>", "<2-LeftMouse>" },
        },
        breakpoints = {
            delete_breakpoint = "d",
            toggle_breakpoint = "i",
            set_condition = "s",
            set_log_message = "m",
            jump_to_breakpoint = { "<CR>", "<2-LeftMouse>" },
            force_jump = "<C-w><CR>",
        },
        base = {
            next_view = "]v",
            prev_view = "[v",
            jump_to_first = "[V",
            jump_to_last = "]V",
            help = "g?",
        },
    },
    icons = {
        breakpoint = "●",
        pending = "",
        collapsed = "󰅂 ",
        disabled = "",
        disconnect = "",
        enabled = "",
        expanded = "󰅀 ",
        filter = "󰈲",
        negate = " ",
        pause = "",
        play = "",
        run_last = "",
        step_back = "",
        step_into = "",
        step_out = "",
        step_over = "",
        terminate = "",
    },
    help = {
        border = nil,
    },
    hover = {
        border = nil,
    },
    render = {
        sort_variables = nil,
        threads = {
            format = function(name, lnum, path)
                return {
                    { text = name, separator = " " },
                    { text = path, hl = "FileName", separator = ":" },
                    { text = lnum, hl = "LineNumber" },
                }
            end,
            align = false,
        },
        breakpoints = {
            format = function(line, lnum, path)
                return {
                    { text = path, hl = "FileName" },
                    { text = lnum, hl = "LineNumber" },
                    { text = line, hl = true },
                }
            end,
            align = false,
            get_extra = nil,
        },
    },
    virtual_text = {
        enabled = false,
        position = "inline",
        format = function(variable)
            return " " .. variable.value
        end,
        prefix = function(position, node, bufnr)
            if position == "eol" or position == "eol_right_align" then
                local name = vim.treesitter.get_node_text(node, bufnr)

                return name .. " ="
            end
        end,
        suffix = function(position, _, _, var_index, num_var_line)
            if position == "eol" or position == "eol_right_align" then
                return var_index == num_var_line and "" or ","
            end
        end,
    },
    switchbuf = "usetab,uselast",
    auto_toggle = false,
    follow_tab = false,
}

return M
