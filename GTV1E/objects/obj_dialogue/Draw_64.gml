// Если диалог скрыт — ничего не рисуем
if (!active) exit;

// Переход к следующему окну: пробел, Enter или клик
if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter) || mouse_check_button_pressed(mb_left)) {
    page++;
    if (page >= array_length(lines)) { active = false; exit; }
}

var gw = display_get_gui_width();
var gh = display_get_gui_height();

// Общий масштаб окна со всем содержимым (1 = оригинальный размер)
var s = 1.3;

// Окно по центру снизу, с отступом от края
var margin = 32;
var bw = sprite_get_width(dialogueboxEMPTY) * s;
var bh = sprite_get_height(dialogueboxEMPTY) * s;
var bx = (gw - bw) div 2;
var by = gh - bh - margin;
draw_sprite_ext(dialogueboxEMPTY, 0, bx, by, s, s, 0, c_white, 1);

// Квадрат для портрета внутри рамки (координаты в пикселях спрайта)
var slot_x = 540, slot_y = 9, slot_w = 231, slot_h = 238;
var portrait = lines[page][2];  // спрайт эмоции для этого окна
draw_sprite_stretched(portrait, 0, bx + slot_x * s, by + slot_y * s, slot_w * s, slot_h * s);

// Имя: светло-голубое и крупнее основного текста
draw_set_font(fnt_dialogue);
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
var wrap_w = (530 - 20 - 28) * s;
draw_text_ext_transformed(tx, text_y, lines[page][1], -1, wrap_w / text_scale, text_scale, text_scale, 0);
