// Переход к следующему окну: пробел, Enter или клик
if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter) || mouse_check_button_pressed(mb_left)) {
    page++;
    if (page >= array_length(lines)) { instance_destroy(); exit; }
}

var gw = display_get_gui_width();
var gh = display_get_gui_height();

// Общий масштаб окна со всем содержимым (1 = оригинальный размер)
var s = 1.3;

// Окно по центру снизу, с отступом от края
var margin = 32;
var bw = sprite_get_width(spr_db) * s;
var bh = sprite_get_height(spr_db) * s;
var bx = (gw - bw) div 2;
var by = gh - bh - margin;
draw_sprite_ext(spr_db, 0, bx + sprite_get_xoffset(spr_db) * s, by + sprite_get_yoffset(spr_db) * s, s, s, 0, c_white, 1);

// Квадрат для портрета внутри spr_db (координаты в пикселях спрайта)
var slot_x = 538, slot_y = 13, slot_w = 232, slot_h = 234;
var emotion = 7; // номер кадра портрета (считается с 0)
draw_sprite_stretched(spr_exp_girl_prts, emotion, bx + slot_x * s, by + slot_y * s, slot_w * s, slot_h * s);

// Имя: светло-голубое и крупнее основного текста
draw_set_font(Font1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
var tx = bx + 28 * s;
var ty = by + 24 * s;
var text_scale = s;
var name_scale = s * 4 / 3;
draw_set_colour(make_colour_rgb(150, 210, 255));
draw_text_transformed(tx, ty, lines[page][0], name_scale, name_scale, 0);

// Основной текст ниже имени
draw_set_colour(c_white);
var text_y = ty + string_height(lines[page][0]) * name_scale + 32 * s;
var wrap_w = (532 - 20 - 28) * s;
draw_text_ext_transformed(tx, text_y, lines[page][1], -1, wrap_w / text_scale, text_scale, text_scale, 0);
