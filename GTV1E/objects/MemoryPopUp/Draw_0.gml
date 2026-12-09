draw_self();

draw_set_color(c_black);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x, y, popupText);

show_debug_message("Value of ball: " + popupText);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
depth = owner.depth - 1;