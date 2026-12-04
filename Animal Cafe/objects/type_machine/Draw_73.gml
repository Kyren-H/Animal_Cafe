if (player_producing) {
	var produceable = array_filter(can_make, function (val) {
		return array_get_index(global.Unlocked_Menu, val) != -1;
	});
	var count = array_length(produceable);
	
	var slot_size = CELLSIZE;
	var slot_gap = 4;
	var pad = 4
	
	var barw = (count * slot_size) + (count - 1) * slot_gap + (pad * 2);
	var barh = slot_size + (pad * 2);
	var barx = x - (barw/2);
	var bary = y - 48;
	
	draw_set_color(c_dkgray);
	draw_set_alpha(0.8);
	draw_rectangle(barx, bary, barx + barw, bary + barh, false);
	
	draw_set_alpha(1);
	for (var i = 0; i < count; i++) {
		var entry = global.Menu[$ produceable[i]];
		var selected = (i == selected_food);
		
		var slotx1 = barx + pad + (i * (slot_size + slot_gap));
		var sloty1 = bary + pad;
		var slotx2 = slotx1 + slot_size;
		var sloty2 = sloty1 + slot_size;
		
		draw_set_color(selected ? c_ltgray : c_grey);
		draw_rectangle(slotx1, sloty1, slotx2, sloty2, false);
		
		var sprite = object_get_sprite(entry[$ "Reference"]);
		var biggest_dimension = max(sprite_get_width(sprite), sprite_get_height(sprite));
		var scale = ((slot_size - pad) / biggest_dimension);
		var sprx = (slotx1 + slotx2) * 0.5;
		var spry = (sloty1 + sloty2) * 0.5;
		
		var offsetx = (sprite_get_xoffset(sprite) - (sprite_get_width(sprite) * 0.5)) * scale;
		var offsety = (sprite_get_yoffset(sprite) - (sprite_get_height(sprite) * 0.5)) * scale;
		draw_sprite_ext(sprite, 0, sprx + offsetx, spry + offsety, scale, scale, 0, c_white, 1);
	}
}