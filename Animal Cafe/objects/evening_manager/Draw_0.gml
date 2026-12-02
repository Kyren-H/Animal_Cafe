if (array_length(debug_coords) > 0) {
	draw_sprite(spr_TESTDISPLAY, 0, debug_coords[0], debug_coords[1]);
}

if (is_night && placing_furniture) {
	var item = furniture_options[selected_furniture];
	var sprite = object_get_sprite(global.Placeable_Furniture[$ item][$ "Reference"]);
	
	if (sprite != -1) {
		draw_sprite_ext(sprite, ghost_direction, ghost_x, ghost_y, 1, 1, 0, c_white, 0.5);
	}
}