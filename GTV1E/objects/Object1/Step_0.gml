// To Pick Up the object
if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {
    dragging = true;
    drag_offset_x = x - mouse_x;
    drag_offset_y = y - mouse_y;
    attached_to = noone;   // To detach the object
}

if (dragging) {
    x = mouse_x + drag_offset_x;
    y = mouse_y + drag_offset_y;

    // To drop the object in the scene
    if (mouse_check_button_released(mb_left)) {
        dragging = false;

        var _table = instance_place(x, y, table);   // the object that this object must snap to
        if (_table != noone) {
 
            y = _table.bbox_top - (bbox_bottom - y);

            // Stay within the table's width
            x = clamp(x, _table.bbox_left + (x - bbox_left), _table.bbox_right - (bbox_right - x));

            // Remember where I am relative to the table
            attached_to = _table;
            attach_dx = x - _table.x;
            attach_dy = y - _table.y;
        }
    }
}
// Follow the table if it moves
else if (attached_to != noone) {
    if (instance_exists(attached_to)) {
        x = attached_to.x + attach_dx;
        y = attached_to.y + attach_dy;
    } else {
        attached_to = noone;
    }
}