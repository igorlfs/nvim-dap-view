---@class dapview.ExceptionsOption
---@field exception_filter dap.ExceptionBreakpointsFilter
---@field enabled boolean

---@class dapview.Caller
---@field source dap.Source
---@field line integer
---@field column integer
---@field name string

---@class dapview.Breakpoint : dap.bp
---@field disabled_extmark_id integer

---@class dapview.BreakpointStore : dap.bp
---@field filename string

---@class dapview.ExcludedCaller
---@field target dapview.Caller
---@field caller dapview.Caller

---@class dapview.StackFrame : dap.StackFrame
---@field thread_id integer

---@class dapview.VariableView
---@field variable dap.Variable
---@field err? dap.ErrorResponse
---@field updated boolean
---@field reference number
---@field expanded boolean
---@field children? dapview.VariableView[]

---@class dapview.ExpressionView
---@field id integer
---@field response? dap.EvaluateResponse
---@field err? dap.ErrorResponse
---@field children? dapview.VariableView[]
---@field expanded boolean
---@field updated boolean
---@field pending? boolean

---@class dapview.HoverView
---@field response? dap.EvaluateResponse
---@field err? dap.ErrorResponse
---@field expanded boolean

---@class dapview.State
---@field bufnr? integer
---@field hover_bufnr? integer
---@field winnr? integer
---@field hover_winnr? integer
---@field term_winnr? integer
---@field last_term_winnr? integer
---@field anchor_winnr? integer
---@field threads_filter string
---@field threads_filter_invert boolean
---@field current_adapter? string
---@field subtle_frames boolean
---@field current_section? dapview.Section
---@field og_height? integer
---@field og_width? integer
---@field last_section? dapview.Section
---@field last_session_buf? integer
---@field exceptions_options table<string,dapview.ExceptionsOption[]>
---@field exception_filter_options_by_adapter table<string,table<string,dap.ExceptionFilterOptions>>
---@field stack_trace_errors string[]
---@field threads_error? string
---@field last_frames table<integer,dap.StackFrame>
---@field excluded_callers dapview.ExcludedCaller[]
---@field frames_by_line table<integer, dapview.StackFrame>
---@field frame_paths_by_frame_id table<integer, string>
---@field frame_line_by_frame_id table<integer, integer>
---@field disabled_breakpoint_entries table<integer,dapview.Breakpoint[]>
---@field breakpoint_paths_by_line string[]
---@field breakpoint_entries_by_line (dap.bp|dapview.Breakpoint|dapview.ExtraBreakpointEntry)[]
---@field expression_views_by_line table<integer, {expression: string, view: dapview.ExpressionView}>
---@field variable_views_by_line table<integer, {parent_reference: number, parent_line: integer, view: dapview.VariableView}>
---@field sessions_by_line table<integer, dap.Session>
---@field collapsed_scopes string[]
---@field line_to_scope_name table<integer,string>
---@field hover_path_is_expanded table<string,boolean>
---@field hover_path_to_parent_line table<string,integer>
---@field hover_path_to_value table<string,string>
---@field hover_path_to_parent_reference table<string,integer>
---@field hover_path_to_name table<string,string>
---@field hover_path_to_evaluate_name table<string,string>
---@field line_to_hover_path table<integer,string>
---@field variable_path_to_name table<string,string>
---@field variable_path_to_evaluate_name table<string,string>
---@field variable_path_to_value table<string,string>
---@field variable_path_is_expanded table<string,boolean>
---@field variable_path_to_parent_reference table<string,integer>
---@field variable_path_to_parent_line table<string,integer>
---@field variable_path_to_set_variables table<string, boolean>
---@field line_to_variable_path table<integer,string>
---@field watched_expressions table<string, dapview.ExpressionView>
---@field hovered_expression dapview.HoverView?
---@field hover string?
---@field expr_count integer
---@field cur_pos table<dapview.DefaultSection,[integer, integer]?>
---@field win_pos? dapview.Position
local M = {
    expr_count = 0,
    threads_filter = "",
    threads_filter_invert = false,
    exceptions_options = {},
    exception_filter_options_by_adapter = {},
    stack_trace_errors = {},
    last_frames = {},
    excluded_callers = {},
    frames_by_line = {},
    frame_paths_by_frame_id = {},
    frame_line_by_frame_id = {},
    disabled_breakpoint_entries = {},
    breakpoint_paths_by_line = {},
    breakpoint_entries_by_line = {},
    expression_views_by_line = {},
    variable_views_by_line = {},
    sessions_by_line = {},
    collapsed_scopes = {},
    line_to_scope_name = {},
    subtle_frames = false,
    watched_expressions = {},
    hover_path_is_expanded = {},
    hover_path_to_value = {},
    hover_path_to_parent_reference = {},
    hover_path_to_name = {},
    hover_path_to_evaluate_name = {},
    hover_path_to_parent_line = {},
    line_to_hover_path = {},
    variable_path_is_expanded = {},
    variable_path_to_evaluate_name = {},
    variable_path_to_value = {},
    variable_path_to_parent_reference = {},
    variable_path_to_parent_line = {},
    variable_path_to_name = {},
    variable_path_to_set_variables = {},
    line_to_variable_path = {},
    cur_pos = {},
}

return M
