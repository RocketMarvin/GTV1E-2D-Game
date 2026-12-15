var _brightness = clamp(global.game_settings.brightness, 0.1, 1);
var _darkness = 1 - _brightness;

draw_set_color(c_black);
draw_set_alpha(_darkness);

draw_rectangle(
    0,
    0,
    display_get_gui_width(),
    display_get_gui_height(),
    false
);

draw_set_alpha(1);
draw_set_color(c_white);