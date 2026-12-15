if (!variable_global_exists("game_settings")) {
    global.game_settings = { brightness: 1.0, mouse_sensitivity: 1.0 };
}
else if (!struct_exists(global.game_settings, "mouse_sensitivity")) {
    global.game_settings.mouse_sensitivity = 1.0;
}

mask_index = spr_slider_bar;
var_slider_bar_posx = x;
var_spr_00 = spr_slider_bar;
var_spr_01 = spr_bar;
var_slider_clicked = false;
var_slider_bar_box_width = sprite_get_width(var_spr_01);
var_slider_percentage = clamp((global.game_settings.mouse_sensitivity - 0.1) / 1.9, 0, 1);
var_slider_bar_x = var_slider_bar_posx + var_slider_percentage * var_slider_bar_box_width;
x = var_slider_bar_x;