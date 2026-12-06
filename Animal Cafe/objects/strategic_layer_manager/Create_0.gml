loan_principle = 3000;
loan_payment = 60;
max_warnings = 2;
warnings = 0;
warning_popup = false;

money = 400;
day = 1;

TransitionToNight = function() {
	evening_manager.is_night = true;
	employee_manager.OnNightStart();
}

TransitionToDay = function() {
	day++;
	
	money -= NightlyCost("Wage");
	
	if (money < loan_payment) {
		warnings++;
		warning_popup = true;
		alarm[1] = 180;
	}
	
	loan_principle -= loan_payment;
	
	if (loan_principle < 0) {
		GameWin();
		exit;
	}
	
	if (warnings > max_warnings) {
		GameOver();
		exit;
	}
	
	with (type_machine) {
		var startx = convertToGrid(obj_entrance.bbox_left);
		var starty = convertToGrid(obj_entrance.bbox_top + 1);
		var goalx = convertToGrid(bbox_left);
		var goaly = convertToGrid(bbox_bottom - 1);
		unreachable = (aStar(startx, starty, goalx, goaly) == undefined);
	}
	
	day_manager.InitializeTables();
	employee_manager.OnDayStart();
	alarm[0] = alarmtime * game_get_speed(gamespeed_fps);
}

StartDay = function() {
	day_manager.InitializeTables();
	employee_manager.OnDayStart();
	alarm[0] = alarmtime * game_get_speed(gamespeed_fps);
}

NightlyCost = function(type = noone) {
	var cost = 0;
	var employees = employee_manager.data_employees;
	for (var i = 0; i < array_length(employees); i++) {
		cost += global.EmployeeData[$ employees[i].type][$ "Wage"];
	}
	if (type = "Wage") return cost;
	
	cost += loan_payment;
	return cost;
}

GameOver = function() {
	room_goto(ENDROOM_LOSS);
}

GameWin = function() {
	room_goto(ENDROOM_WIN);
}