is_night = false;
night_menu_open = false;
screen = "main";
submenu_selected = 0;
recipes = struct_get_names(global.Menu);
employee_types = ["Chef", "Server"];

placing_furniture = false;

furniture_options = struct_get_names(global.Placeable_Furniture);
selected_furniture = 0;
placement_delay_frame = false;

menu_text_override = "";
upgrade_button_text_override = "";

selected_button = 0;
GUI_buttons = [
	{
		label: "Customize",
		action: function() {
			placing_furniture = true;
			night_menu_open = false;
			placement_delay_frame = true;
		}
	},
	{
		label: "Upgrade Shop Size",
		action: function() {
			var results = ExpansionLevelUp();
			upgrade_button_text_override = results[1];
			alarm[0] = 90;
		}
	},
	{
		label: "Manage Employees",
		action: function() {
			screen = "employees";
			submenu_selected = 0;
		}
	},
	{
		label: "Unlock Recipes",
		action: function() {
			screen = "recipes";
			submenu_selected = 0;
		}
	},
	{
		label: "Next Day",
		action: function() {
			is_night = false;
			night_menu_open = false;
			placing_furniture = false;
			strategic_layer_manager.TransitionToDay();
		}
	},
	{
		label: "Save and Quit",
		action: function() {
			saving_io_manager.Save();
			is_night = false;
			night_menu_open = false;
			placing_furniture = false;
			call_later(0.1, time_source_units_seconds, menu_manager.BackToMenu);
			room_goto(TITLE);
		}
	}
]

CountEmployees = function(type) {
	var hired = employee_manager.data_employees;
	var number = 0;
	
	for (var i = 0; i < array_length(hired); i++) {
		if (hired[i].type == type) {
			number++;
		}
	}
	
	return number;
}

BalanceProjection = function() {
	return strategic_layer_manager.money - strategic_layer_manager.NightlyCost();
}

targetx = 0;
targety = 0;
ghost_direction = 0;
ghost_x = 0;
ghost_y = 0;

