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