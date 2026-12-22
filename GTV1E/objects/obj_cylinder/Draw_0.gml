
draw_self();

var current_shadow = shadow_sprites[rotation];

draw_sprite_ext(
    current_shadow,
    0,
    shadow_x,
    shadow_y,
    shadow_scale,
    shadow_scale,
    0,
    c_black,
    0.65
);
