if (!is_night) exit;

var dw = display_get_gui_width();
var dh = display_get_gui_height();

if (night_menu_open && !placing_furniture) {
	var menux = dw/8;
	var menuy = dh/6;
	var menuw = 200;
	var menuh = 540;
	var buttonw = 160;
	var buttonh = 60;
	var button_gap = 40;
	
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
			var subbuttonw = 80;
			var subbuttonh = 20;
			draw_rectangle(menux + button_gap + subbuttonw/2, button_y + buttonh/2 + 20, menux + button_gap + subbuttonw, button_y + buttonh/2 + subbuttonh + 20, false);
			draw_set_color(c_black);
			draw_text(menux + button_gap + subbuttonw/2, button_y + buttonh/2 + 20, (global.expansion_level != array_length(global.expansion_layers) - 1) ?
				"$" + string(global.expansion_cost[global.expansion_level + 1]) :
				"Max");
		} else {
			draw_text(menux + button_gap, button_y + 30, GUI_buttons[i].label);
		}
	}
	
	draw_set_color(c_black);
	draw_set_alpha(1);
}

if (placing_furniture) {
	var count = array_length(furniture_options);
	
	var slot_size = 32;
	var slot_gap = 10;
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
		var biggest_dimension = max(sprite_get_width(sprite), sprite_get_height(sprite));
		var scale = ((slot_size - pad) / biggest_dimension);
		var sprx = (slotx1 + slotx2) * 0.5;
		var spry = (sloty1 + sloty2) * 0.5;
		
		var offsetx = (sprite_get_xoffset(sprite) - (sprite_get_width(sprite) * 0.5)) * scale;
		var offsety = (sprite_get_yoffset(sprite) - (sprite_get_height(sprite) * 0.5)) * scale;
		draw_sprite_ext(sprite, 0, sprx + offsetx, spry + offsety, scale, scale, 0, c_white, 1);
		
		draw_set_color(c_white);
		draw_text(slotx1 + 4, sloty2 + 4, "$" + string(entry[$ "Price"]));
	}
}

draw_set_color(c_white);
draw_set_alpha(1);