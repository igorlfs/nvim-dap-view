---
title: FAQ
---

## Why is `nvim-dap-view` GONE when switching tabs?

`nvim-dap-view`'s defaults aim to be unintrusive: it won't be invoked if not called explicitly. Which means that, by default, it won't _reopen_ when switching tabs. If you would rather have `nvim-dap-view`'s windows "follow" the current tab, you can toggle the option `follow_tab`:

```lua
-- Your nvim-dap-view config
return {
    -- Can also be a function to dynamically choose when to follow, by returning a boolean
    follow_tab = true,
}
```

## Why is `DapViewWatch` not adding the whole variable?

In normal mode, `:DapViewWatch` expands the `<cexpr>` under the cursor (see `:help <cexpr>`). By default, this setting works really well for C-like languages, but it can be cumbersome for others. To handle that, you can tweak the value for the `'iskeyword'` option (see `:h 'iskeyword'`). For instance, with PHP, you can use `set iskeyword+=$`.

## How to control which window will be used when jumping to a breakpoint or a call in the stack?

`nvim-dap-view` ships its own `switchbuf` (see `:help 'switchbuf'`), which supports a subset of Neovim's built-in options: `newtab`, `useopen`, `usetab` and `uselast`. You can customize it with:

```lua
-- Your nvim-dap-view config
return {
    switchbuf = "useopen",
}
```

You can use commas to define fallback behavior (e.g., `"useopen,newtab"` creates a new tab if the buffer is not found). If there's no match even for the fallback behavior, `nvim-dap-view` just opens a top-level split. See [advanced 'switchbuf'](advanced-switchbuf) if the default options do not fulfill your needs.

## Why is the "breakpoints view" not updated when there's no active session?

`nvim-dap` does not offer a mechanism to detect when breakpoints are set when there's no ongoing session. This may also cause duplicate breakpoints to be shwown when there's no session. In particular, this happens when activating an inactive breakpoint, where both states will be shown (when the session starts, the breakpoint is enabled and the inactive copy is wiped).
