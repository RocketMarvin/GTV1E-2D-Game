persistent = true;
window_set_cursor(cr_none);

if (!variable_global_exists("game_settings")) {
    global.game_settings = { brightness: 1.0, mouse_sensitivity: 1.0 };
}
else if (!struct_exists(global.game_settings, "mouse_sensitivity")) {
    global.game_settings.mouse_sensitivity = 1.0;
}

var _start_x = device_mouse_x(0);
var _start_y = device_mouse_y(0);
if (_start_x < 0) _start_x = room_width * 0.5;
if (_start_y < 0) _start_y = room_height * 0.5;

global.cursor_x = clamp(_start_x, 0, room_width);
global.cursor_y = clamp(_start_y, 0, room_height);
last_mouse_x = _start_x;
last_mouse_y = _start_y;

global.cursor_pressed = false;
global.cursor_down = false;
global.cursor_released = false;