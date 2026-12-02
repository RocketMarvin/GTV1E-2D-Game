var _ball = instance_find(MemoryBall, 0);

if (_ball != noone)
{
    x = _ball.x;
    y = _ball.y - offset_y;

    visible = _ball.tooltip_visible;
}

