---
title: NVIM DAP View
---

> Modern debugging UI for neovim

<video controls width="100%">
    <source src="videos/dap-view-demo.mp4" type="video/mp4" />
    <track kind="captions">
</video>

## Installation

:::info
**Requires neovim 0.11+[^1]**
:::

A nerd font is a "soft requirement"[^2]. Treesitter queries (aka [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)) are required for the virtual text functionality[^3].

```lua
vim.pack.add({
 { src = "https://github.com/igorlfs/nvim-dap-view", version = vim.version.range("1.*")  },
})
```

:::caution
If using a plugin that overrides the `'winbar'` option, make sure to disable it for `nvim-dap-view` [buffers](filetypes-autocmds).
:::

## Features

The plugin provides 8 "views" (aka "sections") that (mostly) share the same window (so there's clutter).

It also previews variables with inline virtual text and via hover.

### Watches view

<img src="https://i.ibb.co/h1XpdNrm/image.png" alt="watches view" />

Shows a list of user defined expressions, that are evaluated by the debug adapter

- Basic CRUD operations for expressions
- Expand, collapse, copy or set the value of expressions and variables

### Threads view

<img src="https://i.ibb.co/MDGZZ4hn/image.png" alt="threads view">

List all threads and their stack traces

- Jump to a function in the call stack, switching the context to that call
- Filter frames using Lua patterns
- Toggle `subtle` (hidden) frames
- [Exclude callers](https://github.com/microsoft/vscode-js-debug#excluded-callers) (for the JS debug adapter only)

### Breakpoints view

<img src="https://i.ibb.co/5hgCTCc1/image.png" alt="breakpoints view" />

List all breakpoints with full syntax highlighting, including treesitter and semantic tokens (from LSP)

- Jump to the location of a breakpoint
- Show breakpoint condition and log message, if they exist
- Set condition and log message for a breakpoint
- Delete a breakpoint
- "Deactivate" a breakpoint (keep it in the list but don't trigger a stop)

### Exceptions view

<img src="https://i.ibb.co/nqVV5zKS/image.png" alt="exceptions view" />

Control when the debugger should stop, outside of regular breakpoints (e.g., whenever an exception is thrown)

- Set conditions for exception breakpoints

### Scopes view

<img src="https://i.ibb.co/3yvcM6tw/image.png" alt="scopes view" />

Inspect all variables in scope

- Expand, collapse and set the values of variables

### Sessions view

List all debugging sessions (**disabled by default**)

- Switch to a session

### REPL view

<img src="https://i.ibb.co/XfcD5wtT/image.png" alt="repl view" />

Use REPL provided by nvim-dap

### Console view

You can also interact with the console (terminal), which is also provided by `nvim-dap`. By default, the console has its own window, but it can be configured to be shown with the other views. See details on the [config](configuration) page. It's also possible to completely [hide](hide-terminal) the terminal (if it's not being used at all, which is the case for some debug adapters).

### Custom views

You can also write [your own](custom-views) views.

#### Disassembly view

A custom view is used to power the [disassembly view](disassembly), an integration with [nvim-dap-disasm](https://codeberg.org/Jorenar/nvim-dap-disasm).

<img src="https://i.ibb.co/0HXpxqD/image.png" alt="disassembly view" />

### Control bar

`nvim-dap-view` also provides a "non view" component: the control bar, which exposes some clickable buttons to control your session. It's disabled by default. See details on how to enable and configure it [here](control-bar).

<img src="https://i.ibb.co/Fkm7HwYj/image.png" alt="control bar" />

### Virtual text

`nvim-dap-view` ships a minimal reimplementation of [nvim-dap-virtual-text](https://github.com/thehamsta/nvim-dap-virtual-text): it displays the values of variables using "inline" virtual text. It has some advantages over the original implementation: it leverages asynchronous treesitter parsing and highlights variables based on their type (instead of using a single group for everything). Being a "minimal" reimplementation, it lacks some features. If you miss anything, open a [feature request](https://github.com/igorlfs/nvim-dap-view/issues/new?template=feature_request.yml). **Disabled by default**.

<img src="https://i.ibb.co/gb2sD9c0/image.png" alt="virtual text" />

### Hover

`nvim-dap-view` ships its own hover: it allows you to use a keymap to inspect the state of a given variable. Within the hover window, you have the same actions as the "scopes" view: expanding and collapsing variables and setting values.

<img src="https://i.ibb.co/XhJB9jx/image.png" alt="image" />

## Usage

Learn about `nvim-dap-view`'s [commands](commands) and [keymaps](keymaps) to get started. If it's your first time setting up `nvim-dap`, start [here](basics). By default, `nvim-dap-view` **is not launched automatically** (i.e., when initializing a new session), you have to use the commands or the API. To change this behavior, enable the `auto_toggle` option.

## Customization

`nvim-dap-view` is fully customizable! Visit the [config](configuration) page to learn what you can do.

## Alternatives

Versus specific alternatives, `nvim-dap-view` offers:

- [nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui): a keyboard driven workflow, focusing on a **single** window.

[^1]: Inline virtual text requires 0.12+
[^2]: Nerd font icons can be disabled in the [configuration](configuration)
[^3]: You can write `locals` queries yourself, or pull them from another source, if you don't want to use nvim-treesitter
