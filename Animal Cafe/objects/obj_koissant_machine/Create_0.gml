event_inherited();

timer = noone;

can_make = ["Koissant"];

Interaction = function() {
	if (timer == noone) {
		timer = instance_create_layer(x, y, "Instances", util_timer);
		timer.InitializeTime(120, function(pointer = id) {
			instance_create_layer(convertToGrid(x + CELLSIZE), convertToGrid(y), "Instances", obj_koissant);
			pointer.timer = noone;
		});
	}
}