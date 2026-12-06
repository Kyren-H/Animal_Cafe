if (!is_night) exit;

if (keyboard_check_pressed(vk_tab)) {
	if (placing_furniture) {
		placing_furniture = false;
		night_menu_open = true;
	} else if (screen != "main") {
		screen = "main";
	} else {
		night_menu_open = !night_menu_open;
	}
}

if (night_menu_open && !placing_furniture) {
	if (screen = "main") {
		var options = array_length(GUI_buttons);
	
		if (keyboard_check_pressed(vk_down)) {
			selected_button = (selected_button + 1) mod options;
		}
		if (keyboard_check_pressed(vk_up)) {
			selected_button = ((selected_button - 1) + options) mod options;
		}
		if (keyboard_check_pressed(vk_space)) {
			var button = GUI_buttons[selected_button];
			if (is_method(button.action)) {
				method(id, button.action)();
			}
		}
	} else {
		var rows = (screen == "recipes") ? array_length(recipes) : array_length(employee_types);
		
		if (keyboard_check_pressed(vk_down)) {
			submenu_selected = (submenu_selected + 1) mod rows;
		}
		if (keyboard_check_pressed(vk_up)) {
			submenu_selected = (submenu_selected - 1 + rows) mod rows;
		}
		if (screen = "recipes") {
			if (keyboard_check_pressed(vk_space)) {
				menu_text_override = UnlockRecipe(recipes[submenu_selected]);
				alarm[1] = 120;
			}
		} else {
			var type = employee_types[submenu_selected];
			if (keyboard_check_pressed(vk_right)) {
				employee_manager.RegisterEmployee(type);
				
				strategic_layer_manager.money -= global.EmployeeData[$ type][$ "Wage"];
			}
			if (keyboard_check_pressed(vk_left)) {
				employee_manager.FireEmployee(type);
				
				strategic_layer_manager.money += global.EmployeeData[$ type][$ "Wage"];
			}
		}
	}
}

if (placing_furniture) {
	if (placement_delay_frame) {
		placement_delay_frame = false;
		exit;
	}
	
	var item = furniture_options[selected_furniture];
	
	if (keyboard_check_pressed(ord("Q"))) {
		selected_furniture = ((selected_furniture - 1) + array_length(furniture_options)) mod array_length(furniture_options);
		ghost_direction = 0;
	}
	
	if (keyboard_check_pressed(ord("E"))) {
		selected_furniture = (selected_furniture + 1) mod array_length(furniture_options);
		ghost_direction = 0;
	}
	
	if (keyboard_check_pressed(ord("R")) && global.Placeable_Furniture[$ item][$ "Rotating"]) {
		ghost_direction = (ghost_direction + 1) mod sprite_get_number(object_get_sprite(global.Placeable_Furniture[$ item][$ "Reference"]));
	}
	
	var playerpointx = obj_player.x + obj_player.interactoffset_x;
	var playerpointy = obj_player.y + obj_player.interactoffset_y;
	targetx = playerpointx;
	targety = playerpointy;
	
	var furnname = global.Placeable_Furniture[$ item][$ "Name"]
	if (furnname == "Table" || furnname == "Menu") {
		var sprite = object_get_sprite(global.Placeable_Furniture[$ item][$ "Reference"]);
		var sprw = sprite_get_width(sprite);
		var sprh = sprite_get_height(sprite);
		targety += CELLSIZE;
		
		if (obj_player.interactoffset_x < 0) {
			targetx -= CELLSIZE; //sprw - CELLSIZE;
		}
		if (obj_player.interactoffset_y > 0) {
			targety += CELLSIZE; //sprh - CELLSIZE;
		}
	}
	
	var itemname = global.Placeable_Furniture[$ item][$ "Name"]
	if (itemname == "Counter" || itemname == "Chair" || itemname == "Modern Art") {
		targety += 32;
	}
	
	if (global.Placeable_Furniture[$ item][$ "Name"] == "Cagel Machine" || global.Placeable_Furniture[$ item][$ "Name"] == "Koissant Machine") {
		targety += global.Placeable_Furniture[$ item][$ "Offset"][1];
	}
	
	ghost_x = lerp(ghost_x, targetx, 0.33);
	ghost_y = lerp(ghost_y, targety, 0.33);
	
	var gridx = convertToGrid(targetx);
	var gridy = convertToGrid(targety);
	if (keyboard_check_pressed(vk_space)) {
		var typecheck = (global.Placeable_Furniture[$ item][$ "Type"] == "Floor");
		var coverage = floor_manager.GetFootprint(global.Placeable_Furniture[$ item][$ "Reference"], gridx, gridy, ghost_direction);
		var validity = true;
		if (typecheck) {
			for (var i = 0; i < array_length(coverage); i++) {
				validity = validity && (IsValid(coverage[i][0], coverage[i][1]));
			}
		} else {
			for (var i = 0; i < array_length(coverage); i++) {
				validity = validity && !(IsValid(coverage[i][0], coverage[i][1]));
			}
		}
		
		if (array_length(floor_manager.GetAnyInArea(coverage)) == 0 && validity) {
			var newinstance = instance_create_layer(gridx, gridy, "Instances", global.Placeable_Furniture[$ item][$ "Reference"]);
			newinstance.image_index = ghost_direction;
			newinstance.Register();
			
			strategic_layer_manager.money -= global.Placeable_Furniture[$ item][$ "Price"];
		}
	}
	
	if (keyboard_check_pressed(vk_delete)) {
		var tryother = floor_manager.furniture.get(playerpointx, playerpointy);
		if (tryother != undefined) {
			floor_manager.RemoveFurniture(tryother);
			strategic_layer_manager.money += global.Placeable_Furniture[$ object_get_name(tryother.object_index)][$ "Price"];
			instance_destroy(tryother);
		} else {
			var tryotherdeco = floor_manager.decor.get(playerpointx, playerpointy);
			if (tryotherdeco != undefined) {
				floor_manager.RemoveFurniture(tryotherdeco);
				strategic_layer_manager.money += global.Placeable_Furniture[$ object_get_name(tryotherdeco.object_index)][$ "Price"];
				instance_destroy(tryotherdeco);
			}
		}
	}
}