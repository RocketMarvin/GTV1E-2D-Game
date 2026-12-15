if (!variable_global_exists("cursor_x") || !variable_global_exists("cursor_y")) {
    var _start_x = device_mouse_x(0);
    var _start_y = device_mouse_y(0);
    if (_start_x < 0) _start_x = room_width * 0.5;
    if (_start_y < 0) _start_y = room_height * 0.5;
    global.cursor_x = clamp(_start_x, 0, room_width);
    global.cursor_y = clamp(_start_y, 0, room_height);
    last_mouse_x = _start_x;
    last_mouse_y = _start_y;
}
window_set_cursor(cr_none);

var _mouse_x = device_mouse_x(0);
var _mouse_y = device_mouse_y(0);
if (_mouse_x < 0) _mouse_x = last_mouse_x;
if (_mouse_y < 0) _mouse_y = last_mouse_y;

var _sensitivity = clamp(global.game_settings.mouse_sensitivity, 0.1, 2.0);
global.cursor_x = clamp(global.cursor_x + (_mouse_x - last_mouse_x) * _sensitivity, 0, room_width);
global.cursor_y = clamp(global.cursor_y + (_mouse_y - last_mouse_y) * _sensitivity, 0, room_height);

last_mouse_x = _mouse_x;
last_mouse_y = _mouse_y;

global.cursor_pressed = mouse_check_button_pressed(mb_left);
global.cursor_down = mouse_check_button(mb_left);
global.cursor_released = mouse_check_button_released(mb_left);