tooltip_visible = _mouseHover()

with (MemoryPopUp)
{
    visible = other.tooltip_visible;
}

ysp += grav

if(place_meeting(x, y -2, temp_floor)){
	ysp = 0	
}

move_and_collide(xsp, ysp, temp_floor)