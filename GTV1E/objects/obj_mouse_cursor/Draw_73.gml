draw_set_alpha(1);
draw_set_color(c_black);
draw_circle(global.cursor_x, global.cursor_y, 11, true);
draw_set_color(c_white);
draw_circle(global.cursor_x, global.cursor_y, 8, true);
draw_line(global.cursor_x - 13, global.cursor_y, global.cursor_x - 5, global.cursor_y);
draw_line(global.cursor_x + 5, global.cursor_y, global.cursor_x + 13, global.cursor_y);
draw_line(global.cursor_x, global.cursor_y - 13, global.cursor_x, global.cursor_y - 5);
draw_line(global.cursor_x, global.cursor_y + 5, global.cursor_x, global.cursor_y + 13);