if (!is_night) exit;

var dw = display_get_gui_width();
var dh = display_get_gui_height();

if (night_menu_open && !placing_furniture && screen == "main") {
	var menux = dw/8;
	var menuy = dh/8;
	var button_gap = 20;
	var buttonw = 160;
	var buttonh = 60;
	var menuw = 200;
	var menuh = button_gap + array_length(GUI_buttons) * (buttonh + button_gap);
	
	draw_set_color(c_dkgray);
	draw_set_alpha(0.8);
	draw_rectangle(menux, menuy, menux + menuw, menuy + menuh, false);
	
	draw_set_alpha(1);
	for (var i = 0; i < array_length(GUI_buttons); i++) {
		var button_y = menuy + button_gap + (i * (buttonh + button_gap));
		var selected = (i == selected_button);
		
		draw_set_color(selected ? c_ltgrey : c_grey);
		draw_rectangle(menux + button_gap, button_y, menux + buttonw, button_y + buttonh, false);
		
		draw_set_color(c_black);
		if (GUI_buttons[i].label == "Upgrade Shop Size") {
			if (string_length(upgrade_button_text_override) > 0) {
				draw_text(menux + button_gap, button_y + 30, upgrade_button_text_override);
			} else {
				draw_text(menux + button_gap, button_y + 30, GUI_buttons[i].label);
			}
			draw_set_color(c_ltgray);
			var subbuttonw = 100;
			var subbuttonh = 20;
			draw_rectangle(menux + button_gap + subbuttonw/2 - 6, button_y + buttonh/2 + 20, menux + button_gap + subbuttonw - 6, button_y + buttonh/2 + subbuttonh + 20, false);
			draw_set_color(c_black);
			var level = (global.expansion_level != array_length(global.expansion_layers) - 1) ? global.expansion_cost[global.expansion_level + 1] : 0;
			DrawCoins(menux + button_gap + subbuttonw/2 - 6, button_y + buttonh/2 + 20, level, 1/16)
		} else {
			draw_text(menux + button_gap, button_y + 30, GUI_buttons[i].label);
		}
	}
	
	var bw = 240;
	var bh = 154;
	var bx = dw - bw - 24;
	var by = 24;
	var projected = BalanceProjection();

	draw_set_color(c_dkgray); draw_set_alpha(0.8);
	draw_rectangle(bx, by, bx + bw, by + bh, false);
	draw_set_alpha(1);

	draw_set_color(c_white);
	draw_text(bx + 12, by + 12, "Loan");
	DrawCoins(bx + 120, by + 12, strategic_layer_manager.loan_principle, 1/16);
	
	draw_text(bx + 12, by + 62, "Balance");
	DrawCoins(bx + 120, by + 62, strategic_layer_manager.money, 1/16);

	draw_text(bx + 12, by + 116, "Next day");
	draw_set_color(projected < 0 ? c_red : c_white);
	DrawCoins(bx + 120, by + 116, projected, 1/16);
	
	draw_set_color(c_white);
	draw_set_alpha(1);
}

if (night_menu_open && !placing_furniture && screen == "recipes") {
	var rowh = 56;
	var pad = 10;
	var iconsize = rowh - 6;
	
	var menuw = pad + iconsize + 210; 
	var menux = dw/8;
	var menuy = dh/8;
	var rows = array_length(recipes);
	
	draw_set_color(c_dkgray);
	draw_set_alpha(0.8);
	draw_rectangle(menux, menuy, menux + menuw, menuy + (pad * 2) + (rows * rowh), false);
	draw_set_alpha(1);
	
	for (var i = 0; i < rows; i++) {
		var name = recipes[i];
		var entry = global.Menu[$ name];
		var recipey = menuy + pad + (i * rowh);
		
		draw_set_color((i == submenu_selected) ? c_ltgray : c_grey);
		draw_rectangle(menux + pad, recipey, menux + pad + iconsize, recipey + iconsize, false);
		
		DrawFittedSprite(object_get_sprite(entry[$ "Reference"]), menux + pad + iconsize/2, recipey + iconsize/2, 36);
		
		draw_set_color(c_black);
		draw_text(menux + pad + iconsize + 10, recipey + 4, name);
		draw_text(menux + pad + iconsize + 10, recipey + 24, "Sale Price: ");
		DrawCoins(menux + pad + iconsize + 100, recipey + 24, entry[$ "Price"], 1/16);
		
		if (array_get_index(global.Unlocked_Menu, name) != -1) {
			draw_text(menux + pad + iconsize + 150, recipey + 16, "Owned");
		} else {
			DrawCoins(menux + pad + iconsize + 160, recipey + 16, entry[$ "Price"] * 3, 1/16);
		}
	}
}

if (night_menu_open && !placing_furniture && screen == "employees") {
	var rowh = 56;
	var pad = 16;
	var panelw = 460;
	var menux = dw/8;
	var menuy = dh/8;
	var rows = array_length(employee_types);

	draw_set_color(c_dkgray); 
	draw_set_alpha(0.8);
	draw_rectangle(menux, menuy, menux + panelw, menuy + (pad * 2) + (rows * rowh), false);
	draw_set_alpha(1);

	for (var i = 0; i < rows; i++) {
		var type = employee_types[i];
		var employeey = menuy + pad + i * rowh;

		draw_set_color(i == submenu_selected ? c_ltgrey : c_grey);
		draw_rectangle(menux + pad, employeey, menux + panelw - pad, employeey + rowh - 6, false);

		draw_set_color(c_black);
		draw_text(menux + pad + 12, employeey + 4, type + "Current: " + string(CountEmployees(type)));
		draw_text(menux + pad + 12, employeey + 24, "Wage/day");
		DrawCoins(menux + pad + 90, employeey + 24, global.EmployeeData[$ type][$ "Wage"], 1/16);
		draw_text(menux + panelw - pad - 190, employeey + 16, "[<] Fire 1   [>] Hire 1");
	}
}

if (placing_furniture) {
	var count = array_length(furniture_options);
	
	var slot_size = CELLSIZE;
	var slot_gap = 15;
	var pad = 10
	
	var barw = (count * slot_size) + (count - 1) * slot_gap + (pad * 2);
	var barh = slot_size + (pad * 2) + 20;
	var barx = dw/2  - barw/2;
	var bary = dh - barh - 24; 
	
	draw_set_color(c_dkgray);
	draw_set_alpha(0.8);
	draw_rectangle(barx, bary, barx + barw, bary + barh, false);
	
	draw_set_alpha(1);
	for (var i = 0; i < count; i++) {
		var entry = global.Placeable_Furniture[$ furniture_options[i]];
		var selected = (i == selected_furniture);
		
		var slotx1 = barx + pad + (i * (slot_size + slot_gap));
		var sloty1 = bary + pad;
		var slotx2 = slotx1 + slot_size;
		var sloty2 = sloty1 + slot_size;
		
		draw_set_color(selected ? c_ltgray : c_grey);
		draw_rectangle(slotx1, sloty1, slotx2, sloty2, false);
		
		var sprite = object_get_sprite(entry[$ "Reference"]);
		var sprx = (slotx1 + slotx2) * 0.5;
		var spry = (sloty1 + sloty2) * 0.5;
		
		DrawFittedSprite(sprite, sprx, spry, slot_size);
		
		draw_set_color(c_white);
		DrawCoins(slotx1 - 8, sloty2 + 4, entry[$ "Price"], 1/16);
	}
}

draw_set_color(c_white);
draw_set_alpha(1);