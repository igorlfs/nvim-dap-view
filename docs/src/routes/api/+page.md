---
title: API
---

The API offers the same functionality as the [commands](commands).

### Open

```lua
---@param just_views? boolean
require("dap-view").open(just_views)
```

Opens both `nvim-dap-view` windows[^1]: views + console.

As the name implies, `just_views` is used to skip opening the console.

### Close

```lua
---@param hide_terminal? boolean
require("dap-view").close(hide_terminal)
```

Closes the views window. Can also hide the terminal window if specified.

### Toggle

```lua
---@param hide_terminal? boolean
require("dap-view").toggle(hide_terminal)
```

Calls `require("dap-view").open()` if there's no views window. Else, behaves like `require("dap-view").close()`

### Add Expression

```lua
---@param expr? string
---@param default_expanded? boolean
require("dap-view").add_expr(expr, default_expanded)
```

In normal mode, adds the expression under the cursor to the watch list (see [caveats](faq#Why-is-DapViewWatch-not-adding-the-whole-variable-)). In visual mode, adds the selection to the watch list. If `expr` is specified, adds the expression directly, overriding previous conditions. Expressions are expanded (non recursively). This behavior can be overridden by setting `default_expanded` to false.

### Jump To View

```lua
---@param view "breakpoints" | "exceptions" | "watches" | "repl" | "threads" | "console" | "scopes" | "sessions" | string
require("dap-view").jump_to_view(view)
```

Shows a given view and jumps to its window.

### Show View

```lua
---@param view "breakpoints" | "exceptions" | "watches" | "repl" | "threads" | "console" | "scopes" | "sessions" | string
require("dap-view").show_view(view)
```

Shows a given view. If the specified view is already the current one, jumps to its window.

### Navigate

```lua
---@param opts {count: number, wrap: boolean, type?: 'views' | 'sessions'}
require("dap-view").navigate(opts)
```

Switches from the current view to another one by taking the current view's index (in the winbar) and adding a count (default behavior). Can also be used to navigate within sessions, if specified. Has some default [keymaps](keymaps).

### Hover

```lua
---@param expr? string
---@param enter? boolean
---@param opts? {context: "watch" | "repl" | "hover" | "clipboard" | "variables" | string}
require("dap-view").hover(expr, enter, opts)
```

In normal mode, opens the hover window with the variable under the cursor. In visual mode, opens the hover window with the selection. If `expr` is not `nil`, it is evaluated directly, skipping previous conditions. `enter` focuses the window, but if the window exists and it's not focused, the window will be focused regardless of this parameter.

Use `opts` to further customize the hover. Particularly, using `opts.context` as "repl" might be useful for some adapters. See [#181](https://github.com/igorlfs/nvim-dap-view/issues/181).

### Complete

```lua
---@param arg_lead string
---@param cmdline string
---@param cursor_pos number
require("dap-view").complete(arg_lead, cmdline, cursor_pos)
```

Emits completion candidates for the given input (see `:help vim.ui.input`, `:help :command-completion`). Used internally by `nvim-dap-view`, but you can use it to hook up your own completions (e.g., for conditional breakpoints). See [completion](completion).

## Virtual Text

Fine grained control over displaying [virtual text](home#Virtual-text).

### Enable

```lua
require("dap-view").virtual_text_enable()
```

### Disable

```lua
require("dap-view").virtual_text_disable()
```

### Toggle

```lua
require("dap-view").virtual_text_toggle()
```

[^1]: In the current tab. May close the views window in another tab.
