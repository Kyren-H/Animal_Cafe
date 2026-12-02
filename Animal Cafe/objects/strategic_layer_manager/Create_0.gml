money = 0;
day = 1;

unlocked_recipes = [
	"Cagel",
	"Koissant"
];

TransitionToNight = function() {
	evening_manager.is_night = true;
}

TransitionToDay = function() {
	day++;
	day_manager.InitializeTables();
	alarm[0] = alarmtime * game_get_speed(gamespeed_fps);
}

StartDay = function() {
	day_manager.InitializeTables();
	alarm[0] = alarmtime * game_get_speed(gamespeed_fps);
}