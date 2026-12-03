if (tether == noone) {
	depth = -bbox_bottom;
} else if (tether != noone) {
	depth = -tether.bbox_bottom - 9;
	x = tether.x;
	y = (tether.object_index == obj_counter) ? tether.y - 6 : tether.y + 16;
}