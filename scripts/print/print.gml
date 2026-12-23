#macro CONSOLE_LOG_CAPACITY 40

function print() {
	static _buffer = buffer_create(1024, buffer_grow, 1)
	
	buffer_seek(_buffer, buffer_seek_start, 0)
	
	//
	var _index = 1
	buffer_write(_buffer, buffer_text, string(argument[0]))
	repeat (argument_count - 1) {
		buffer_write(_buffer, buffer_text, " ")
		buffer_write(_buffer, buffer_text, string(argument[_index ++]))
	}
	
    buffer_write(_buffer, buffer_u8, 0)
	
	var _str = buffer_peek(_buffer, 0, buffer_text)
	scr_log_push(_str, c_white, false)
	show_debug_message(_str)
}

function scr_log_push(_message, _color = c_white, _output_echo = true) {
	var _lo = global.log_output,
		_lc = global.log_color
	
	//
	if (string_pos("\n", _message) != 0) {
		var _lines = string_split(_message, "\n", true),
			_line_count = array_length(_lines)
		
		repeat (_line_count) {
			array_insert(_lo, 0, _lines[-- _line_count])
			array_insert(_lc, 0, _color)
		}
	}
	else {
		array_insert(_lo, 0, _message)
		array_insert(_lc, 0, _color)
	}
	
	//
	var _sz = array_length(_lo)
	if (_sz > CONSOLE_LOG_CAPACITY) {
		var _delete_count = _sz - CONSOLE_LOG_CAPACITY + 1
		array_delete(_lo, CONSOLE_LOG_CAPACITY - 1, _delete_count)
		array_delete(_lc, CONSOLE_LOG_CAPACITY - 1, _delete_count)
	}
	
	//
	if (_output_echo) show_debug_message(_message)
}

function scr_debug_print_stacktrace(_message = undefined, _start = 0) {
	var _trace = debug_get_callstack(99)
	array_pop(_trace)
	array_reverse_ext(_trace)
	
	var _string = string_join_ext("\n|- ", _trace, _start)
	if is_string(_message) {
		show_debug_message("|---" + string(_message) + "\n|- " + _string)
	}
	else {
		show_debug_message("\n|- " + string(_string))
	}
}