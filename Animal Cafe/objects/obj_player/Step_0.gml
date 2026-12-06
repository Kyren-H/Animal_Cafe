depth = -bbox_bottom - 8;

if (!evening_manager.night_menu_open && !production_movement_lock) {
	// Input
	var ix = keyboard_check(vk_right) - keyboard_check(vk_left);
	var iy = keyboard_check(vk_down) - keyboard_check(vk_up);
	var shift = keyboard_check(vk_shift);

	// Delta
	var dx = 0;
	var dy = 0;

	if (ix != 0) {
		dx = ix;
		dy = 0;
		interactoffset_x = ix * CELLSIZE;
		interactoffset_y = 0;
	} else if (iy != 0) {
		dx = 0;
		dy = iy;
		interactoffset_x = 0;
		interactoffset_y = iy * CELLSIZE;
	}

	if (!moving) {
		if (delaypass) {
			delaypass = false;
		} else {
			sprite_index = spr_owner_idle_32;
			facing = 1;
		}
		
		if (!shift) {
			if (dx != 0 || dy != 0) {
				tx = convertToGrid(x) + (dx * CELLSIZE);
				ty = convertToGrid(y) + (dy * CELLSIZE);
		
				var data = tilemap_get_at_pixel(layer_tilemap_get_id(ACTIVE_MAP), tx, ty);
				if ((data & tile_index_mask) == 8) {
					if (floor_manager.furniture.get(tx, ty) == undefined) {
						moving = true;
					}
				}
			}
		}
	} else {
		delaypass = true;
		if (ix <= -1 || iy <= -1) {
			sprite_index = spr_owner_walk_32;
			facing = 1;
		} else if (ix >= 1 || iy >= 1) {
			sprite_index = spr_owner_walk_32;
			facing = -1;
		} else {
			sprite_index = spr_owner_idle_32;
			facing = 1;
		}
		
		var distance = point_distance(x, y, tx, ty);
	
		if (distance < 1) {
			x = tx;
			y = ty;
		
			moving = false;
		} else {
			x = lerp(x, tx, 0.33);
			y = lerp(y, ty, 0.33);
		}
	}
}