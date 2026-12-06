furniture = new CoordinateKeyDictionary();
decor = new CoordinateKeyDictionary();

// data structure -- id of the table object as a (stringified) key, array of chairs as value.
tables = {};
debug_cover = [];

AddFurniture = function(_x, _y, pointer) {
	//show_debug_message("Instantiating " + string(pointer) + " at " + string(convertToGrid(_x)) + ", " + string(convertToGrid(_y)));
	//layer_sprite_create("TESTING", convertToGrid(_x), convertToGrid(_y), spr_TESTDISPLAY);
	furniture.set(_x, _y, pointer);
	if (pointer.object_index == obj_chair or pointer.object_index == obj_table) {
		AssignTable(_x, _y, pointer);
	}
}

AddDecor = function(_x, _y, pointer) {
	decor.set(_x, _y, pointer);
}


AssignTable = function(_x, _y, pointer) {
	_x = convertToGrid(_x);
	_y = convertToGrid(_y);
	
	// 0 is right-facing, 1 is down-facing, 2 is left-facing, 3 is up-facing
	var directions = [
		{xx : CELLSIZE, yy : 0},
		{xx : 0, yy : CELLSIZE},
		{xx : -CELLSIZE, yy : 0},
		{xx : 0, yy : -CELLSIZE},
	];
		
	if (pointer.object_index == obj_chair) {
		var try_other = instance_position(_x + directions[pointer.image_index].xx, _y + directions[pointer.image_index].yy, obj_table);
		if (try_other != noone) {
			if (!struct_exists(tables, string(try_other.id))) {
				tables[$ string(try_other.id)] = [];
			}
			
			if (!array_contains(tables[$ string(try_other.id)], pointer)) {
				array_push(tables[$ string(try_other.id)], pointer);
			}
		}
	} else if (pointer.object_index == obj_table) {
		if (!struct_exists(tables, string(pointer))) {
			tables[$ string(pointer)] = [];
		}
		
		for (var i = 0; i < array_length(directions); i++) {
			var try_other = instance_position(_x + directions[i].xx, _y + directions[i].yy, obj_chair);
			if (try_other != noone) {
				if (!array_contains(tables[$ string(pointer)], try_other)) {
					array_push(tables[$ string(pointer)], try_other.id);
				}
			}
		}
	}
	//show_debug_message("--- Sequence Ended.")
	//show_debug_message(string(tables));
}

RemoveFurniture = function (pointer) {
	var _y = pointer.bbox_top + pointer.px_overlap;
	var _x = pointer.bbox_left;

	var coverage = [];

	var width = pointer.bbox_right - pointer.bbox_left;
	var height = (pointer.bbox_bottom - pointer.bbox_top) - pointer.px_overlap;

	for (var py = 0; py < height; py += CELLSIZE) {
		for (var px = 0; px < width; px += CELLSIZE) {
			array_push(coverage, [_x + px, _y + py]);
		}
	}

	for (var i = 0; i < array_length(coverage); i++) {
		furniture.remove(coverage[i][0], coverage[i][1]);
	}
	
	if (pointer.object_index == obj_table) {
		struct_remove(tables, string(pointer.id));
	}
	
	if (pointer.object_index == obj_chair) {
		var names = struct_get_names(tables);
		
		for (var i = 0; i < array_length(names); i++) {
			var table = names[i];
			var chairs = tables[$ table];
			if (!is_array(chairs)) {
				continue;
			}
			
			var index = array_get_index(chairs, pointer);
			if (index != -1) {
				array_delete(chairs, index, 1);
			}
		}
	}
}

GetFootprint = function (pointer, _x, _y, index = 0) {
	var coverage = [];

	var obj = instance_exists(pointer) ? pointer.object_index : pointer;
	var sprite = object_get_sprite(obj);
	var width = sprite_get_width(sprite);
	var height = sprite_get_height(sprite) - global.Placeable_Furniture[$ object_get_name(obj)][$ "Offset"][1];
	var originx = _x - sprite_get_xoffset(sprite);
	var originy = _y - sprite_get_yoffset(sprite) + global.Placeable_Furniture[$ object_get_name(obj)][$ "Offset"][1];

	for (var py = 0; py < height; py += CELLSIZE) {
		for (var px = 0; px < width; px += CELLSIZE) {
			array_push(coverage, [originx + px, originy + py]);
		}
	}
	debug_cover = coverage;
	return coverage;
}

GetAnyInArea = function (array) {
	var count = array_length(array);
	var output = [];
	for (var i = 0; i < count; i++) {
		var tryget = furniture.get(array[i][0], array[i][1]);
		if (tryget != undefined) {
			array_push(output, tryget);
		}
	}
	return output;
}