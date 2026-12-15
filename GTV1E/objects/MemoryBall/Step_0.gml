var _mouseHovercheck = point_in_rectangle(
    global.cursor_x,
    global.cursor_y,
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
if (global.cursor_pressed && position_meeting(global.cursor_x, global.cursor_y, id)) {
    dragging = true;
    drag_offset_x = x - global.cursor_x;
    drag_offset_y = y - global.cursor_y;
}

// Drag and drop
if (dragging) {
    x = global.cursor_x + drag_offset_x;
    y = global.cursor_y + drag_offset_y;

    if (global.cursor_released) {
        dragging = false;

        var _table = instance_place(x, y, Slot);
        if (_table != noone) {
            y = _table.bbox_top - (bbox_bottom - y);   // sit on top of the slot
        }
    }
}