
if (selected)
{
    if (keyboard_check_pressed(ord("A")))
    {
        rotation = (rotation + 3) mod 4;
    }

    if (keyboard_check_pressed(ord("D")))
    {
        rotation = (rotation + 1) mod 4;
    }
}
