local dap = require("dap")

local state = require("dap-view.state")
local util = require("dap-view.views.util")

local M = {}

local fn = vim.fn

local log = vim.log.levels

---@param line integer
---@param switchbuffun? dapview.SwitchBufFun
M.jump_and_set_frame = function(line, switchbuffun)
    local line_content = fn.getline(".")

    if not require("dap-view.guard").expect_stopped() then
        return
    end

    if string.find(line_content, "\t") then
        local frame = state.frames_by_line[line]
        if frame then
            local path = state.frame_paths_by_frame_id[frame.id]
            local lnum = state.frame_line_by_frame_id[frame.id]

            util.jump_to_location(path, lnum, nil, switchbuffun)

            local session = assert(dap.session(), "has active session")
            session:_frame_set(frame)
        end
    else
        vim.notify("Can only jump to a frame", log.INFO)
    end
end

---@param line integer
M.exclude_caller = function(line)
    if not require("dap-view.guard").expect_stopped() then
        return
    end

    local current_session = assert(require("dap").session(), "has session")

    local is_js_adapter = require("dap-view.util.adapter").is_js_adapter

    if not is_js_adapter(current_session.config.type) then
        vim.notify("Feature only available for the JS Debug Adapater")
        return
    end

    if string.find(fn.getline("."), "\t") then
        local caller_frame = state.frames_by_line[line]

        local thread_id = caller_frame.thread_id

        local thread_frames = current_session.threads[thread_id].frames

        if thread_frames == nil then
            vim.notify("Thread has no frames")
            return
        end

        local target_frame = thread_frames[1]

        local util_ = require("dap-view.threads.util")

        if util_.equal_frame(caller_frame, target_frame) then
            vim.notify("Can't exclude top caller")
            return
        end

        local filtered_excluded_frames = vim.tbl_filter(
            ---@param c dapview.ExcludedCaller
            function(c)
                return not (
                    util_.equal_frame(c.caller, caller_frame)
                    and util_.equal_frame(c.target, target_frame)
                )
            end,
            state.excluded_callers
        )

        local duplicate = #filtered_excluded_frames ~= #state.excluded_callers

        if duplicate then
            state.excluded_callers = filtered_excluded_frames
        else
            state.excluded_callers[#state.excluded_callers + 1] = {
                caller = {
                    source = caller_frame.source,
                    line = caller_frame.line,
                    column = caller_frame.column,
                    name = caller_frame.name,
                },
                target = {
                    source = target_frame.source,
                    line = target_frame.line,
                    column = target_frame.column,
                    name = target_frame.name,
                },
            }

            coroutine.wrap(function()
                for _, session in
                    pairs(require("dap-view.tree.traversal").flatten_sessions(dap.sessions(), true))
                do
                    if is_js_adapter(session.config.type) and session.initialized then
                        local err, _ =
                            session:request("setExcludedCallers", { callers = state.excluded_callers })

                        if err then
                            vim.notify(string.format("Error setting excluded callers: %s", tostring(err)))
                        end
                    end
                end
            end)()
        end

        require("dap-view.views").switch_to_view("threads")
    else
        vim.notify("Can only exclude a frame", log.INFO)
    end
end

return M
