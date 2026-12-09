var _mouseHovercheck = point_in_rectangle(
    mouse_x,
    mouse_y,
    bbox_left,
    bbox_top,
    bbox_right,
    bbox_bottom
);

if (instance_exists(popupID))
{
    popupID.visible = _mouseHovercheck;
}

// Pick up the ball
if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)) {
    dragging = true;
    drag_offset_x = x - mouse_x;
    drag_offset_y = y - mouse_y;
}

// Drag and drop
if (dragging) {
    x = mouse_x + drag_offset_x;
    y = mouse_y + drag_offset_y;

    if (mouse_check_button_released(mb_left)) {
        dragging = false;

        var _table = instance_place(x, y, table);
        if (_table != noone) {
            y = _table.bbox_top - (bbox_bottom - y);   // sit on top of the slot
        }
    }
}