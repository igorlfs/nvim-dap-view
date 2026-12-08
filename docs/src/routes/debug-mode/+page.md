---
title: '"Debug Mode"'
---

`nvim-dap-view` does not offer a "debug mode".

The idea behind a "debug mode" is to map some easily reachable keys to debugging-related actions, while there's an ongoing session. This is much more ergonomic than, say, using a 3 key combo just to set a breakpoint. Usually, these "easily reachable" keys are editing-related normal mode keys.

To achieve a similar effect without using any additional plugins, you can use something like:

```lua
local dap = require("dap")

dap.listeners.before.initialize["debug-mode-config"] = function()
    local sessions = dap.sessions()

    ---@param lhs string|string[]
    ---@param rhs string|function
    ---@param opts? vim.keymap.set.Opts
    local keymap = function(lhs, rhs, opts)
        vim.keymap.set("n", lhs, rhs, opts)
    end

    -- This creates the keymaps automatically, when starting the first session
    -- You may prefer creating the keymaps on demand by using a command / mapping, see below
    if vim.tbl_count(sessions) == 1 then
        -- These are just examples, assign your own mappings
        keymap("o", dap.step_over)
        keymap("i", dap.step_into)
        keymap("q", dap.step_out)
        keymap("c", dap.continue, { nowait = true })
        keymap("C", dap.run_to_cursor)
        -- toggle_breakpoint, etc
    end
end

local auto_close = { "event_terminated", "disconnect" }

for _, listener in ipairs(auto_close) do
    dap.listeners.before[listener]["debug-mode-config"] = function()
        local sessions = dap.sessions()

        -- This wipes the mappings automatically, when the last session ends
        -- Likewise, you might prefer doing this on demand with a command or mapping, see below
        if vim.tbl_count(sessions) == 1 then
            -- Using a list requires +0.13, on older versions you need to use a loop
            vim.keymap.del("n", { "o", "i", "q", "c", "C" })
        end
    end
end
```

With this "automatic" setup, if you need an "affordance" indicator (e.g., for usage with your favorite statusline), use `vim.tbl_isempty()` with `require"dap".sessions()`. If you prefer a more "manual" setup, go with:

```lua
vim.keymap.set("n", "<leader>x", function()
    if vim.g.debug_mode then
        return
    end

    vim.g.debug_mode = true

    -- Set mappings...
end, { desc = "Enable debug mode" })


vim.keymap.set("n", "<leader>X", function()
    if vim.g.debug_mode == nil then
        return
    end

    vim.g.debug_mode = nil

    -- Delete mappings...
end, { desc = "Disable debug mode" })
```

Here, the affordance indicator would be the `vim.g.debug_mode` itself.
