// The balls read global.cursor_x / cursor_pressed, which obj_mouse_cursor sets.
// Make sure exactly one cursor exists, whichever room the game starts in.
if (!instance_exists(obj_mouse_cursor)) {
    instance_create_depth(0, 0, -10000, obj_mouse_cursor);
}

memoryText = ""
popupID = noone

tooltip_visible = false;

dragging = false;       // true while the piece is being held
drag_offset_x = 0;      // gap between mouse and piece when you clicked
drag_offset_y = 0;
attached_to = noone;    // which slot the piece sits on (noone = none)
attach_dx = 0;          // position relative to the Area of the slot
attach_dy = 0;