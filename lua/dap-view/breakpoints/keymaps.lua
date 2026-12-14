local trigger = require("dap-view.util.trigger")

---@type {[string]: {action: fun():(nil), desc: string}}
return {
    delete_breakpoint = {
        action = function()
            trigger.at_cursor(require("dap-view.breakpoints.actions").remove)
        end,
        desc = "delete breakpoint",
    },
    toggle_breakpoint = {
        action = function()
            trigger.at_cursor(require("dap-view.breakpoints.actions").toggle)
        end,
        desc = "disable breakpoint",
    },
    set_condition = {
        action = function()
            trigger.at_cursor(require("dap-view.breakpoints.actions").set_condition)
        end,
        desc = "set condition",
    },
    set_log_message = {
        action = function()
            trigger.at_cursor(require("dap-view.breakpoints.actions").set_log_message)
        end,
        desc = "set log message",
    },
    set_hit_condition = {
        action = function()
            trigger.at_cursor(require("dap-view.breakpoints.actions").set_hit_condition)
        end,
        desc = "set hit condition",
    },
    jump_to_breakpoint = {
        action = function()
            trigger.at_cursor(require("dap-view.breakpoints.actions").jump)
        end,
        desc = "jump to breakpoint",
    },
    force_jump = {
        action = function()
            trigger.at_cursor(
                function(line)
                    require("dap-view.views.windows").force_jump(
                        line,
                        require("dap-view.breakpoints.actions").jump
                    )
                end
            )
        end,
        desc = "force jump",
    },
}
