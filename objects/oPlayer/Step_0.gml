y_speed += 0.1;
x_speed = 0;

if keyboard_check(vk_left)
{
	x_speed = -1
}

if keyboard_check(vk_right)
{
	x_speed = +1
}

if place_meeting(x, y + 1, oSolid)
{
	y_speed = 0
	if keyboard_check(vk_up)
	{
		y_speed = -2
	}
}

move_and_collide(x_speed, y_speed, oSolid);

if (place_meeting(x, y, oFlag))
{
	room_goto_next();
}

if (place_meeting(x, y, oSpike))
{
	room_restart();
}