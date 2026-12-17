
if (selected)
{
    if (keyboard_check_pressed(ord("A")))
    {
        rotation = (rotation + 2) mod 3;
    }

    if (keyboard_check_pressed(ord("D")))
    {
        rotation = (rotation + 1) mod 3;
    }
}
