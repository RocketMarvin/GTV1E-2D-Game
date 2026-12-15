draw_text(var_slider_bar_posx, y - 24, "Cursor sensitivity");
draw_sprite(var_spr_00, 0, x, y);
draw_sprite(var_spr_01, 0, var_slider_bar_posx, y);
draw_text(var_slider_bar_posx + var_slider_bar_box_width + 12, y + 6, string(round(global.game_settings.mouse_sensitivity * 100)) + "%");