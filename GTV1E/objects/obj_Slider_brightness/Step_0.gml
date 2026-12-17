if (global.cursor_pressed && point_in_rectangle(global.cursor_x, global.cursor_y, var_slider_bar_posx, y - 16, var_slider_bar_posx + var_slider_bar_box_width, y + 16)) {
    var_slider_clicked = true;
}

if (var_slider_clicked && global.cursor_down) {
    var_slider_bar_x = clamp(global.cursor_x, var_slider_bar_posx + 9, var_slider_bar_posx + (var_slider_bar_box_width -9));
    x = var_slider_bar_x;
}

if (global.cursor_released) var_slider_clicked = false;

var_slider_percentage = clamp((var_slider_bar_x - var_slider_bar_posx) / var_slider_bar_box_width, 0, 1);
global.game_settings.brightness = var_slider_percentage;