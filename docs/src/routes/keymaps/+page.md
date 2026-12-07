---
title: Keymaps
---

Besides the keymaps to change the views, each view has its own keymaps, listed below. At any time (from within `nvim-dap-view`'s main window) you can use `g?` to show a "help" window that lists all of them.

There are also some default keybindings for navigating to other views.

The help window itself has only 1 mapping: it can be closed with `q`.

Keymaps are configurable. Check the [config](configuration) page for details.

| Key    | Action                                       |
| ------ | -------------------------------------------- |
| **Threads**                                           |
| `<CR>` | Jump to a frame                              |
|    `t` | Toggle subtle frames                         |
|    `f` | Filter frames (via Lua patterns[^1])         |
|    `o` | Omit results matching filter (invert filter) |
|    `x` | Exclude caller                               |
| **Scopes**                                            |
| `<CR>` | Expand or collapse a variable                |
|    `s` | Set the value of a variable                  |
|   `[[` | Jump to parent                               |
| **Breakpoints**                                       |
| `<CR>` | Jump to a breakpoint                         |
|    `d` | Delete a breakpoint                          |
|    `s` | Set breakpoint condition                     |
|    `m` | Set breakpoint log message                   |
|    `i` | Toggle (deactivate) a breakpoint             |
| **Watches**                                           |
| `<CR>` | Expand or collapse a variable or expression  |
|    `a` | Append an expression                         |
|    `i` | Insert an expression                         |
|    `d` | Delete an expression                         |
|    `e` | Edit an expression                           |
|    `c` | Copy the value of an expression or variable  |
|    `s` | Set the value of an expression or variable   |
|   `[[` | Jump to parent                               |
| **Exceptions**                                        |
| `<CR>` | Toggle filter                                |
|    `s` | Set filter conditon                          |
|    `x` | Clear filter conditon                        |
| **Sessions**                                          |
| `<CR>` | Switch to a session                          |
| **Console**                                           |
|   `]s` | Go to next session                           |
|   `[s` | Go to previous session                       |
| **Navigation**                                        |
|   `]v` | Go to next view                              |
|   `[v` | Go to previous view                          |
|   `[V` | Go to first view                             |
|   `]V` | Go to last view                              |
| **Help**                                              |
|    `q` | Close                                        |

Additionally, when jumping to a frame or breakpoint you can use `<C-w><CR>` to pick a specific [jump behavior](advanced-switchbuf#). Similarly, `<2-LeftMouse>` (double click) can be used instead of `<CR>`, for every `<CR>` mapping.

The hover window has the same keymaps as the scopes view, with the addition of `q`, which quits the window.

`nvim-dap-view` doesn't define any keybindings outside its own buffers: you have to create your own bindings to call `open`, `close` or `toggle` and other API [functions](api) (or [commands](commands)).

[^1]: Read `:help lua-pattern` to learn more. You can also read the full documentation [here](https://www.lua.org/pil/20.2.html).
