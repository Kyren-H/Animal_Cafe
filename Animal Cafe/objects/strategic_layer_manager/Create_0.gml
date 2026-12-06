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
	
	money -= NightlyCost();
	
	if (money < loan_payment) {
		warnings++;
		warning_popup = true;
		alarm[1] = 240;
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
	
	day_manager.InitializeTables();
	employee_manager.OnDayStart();
	alarm[0] = alarmtime * game_get_speed(gamespeed_fps);
}

StartDay = function() {
	day_manager.InitializeTables();
	employee_manager.OnDayStart();
	alarm[0] = alarmtime * game_get_speed(gamespeed_fps);
}

NightlyCost = function() {
	var cost = 0;
	var employees = employee_manager.data_employees;
	for (var i = 0; i < array_length(employees); i++) {
		cost += global.EmployeeData[$ employees[i].type][$ "Wage"];
	}

	cost += loan_payment;
	return cost;
}

GameOver = function() {
	room_goto(ENDROOM_LOSS);
}

GameWin = function() {
	room_goto(ENDROOM_WIN);
}