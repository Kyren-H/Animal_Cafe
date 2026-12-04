tether = noone;

AI_claim = noone;
PlayerInterventionCallback = noone;

Interaction = function(pointer) {
	if (pointer.object_index == obj_player && AI_claim != noone) {
		if (is_method(PlayerInterventionCallback)) PlayerInterventionCallback(id);
	}
	
	if (tether != noone && instance_exists(tether)) {
		if (tether.holding == id) tether.holding = noone;
	}
	
	if (pointer.holding != noone && pointer.holding != id) {
		var otherfood = pointer.holding;
		otherfood.tether = noone;
		otherfood.x = convertToGrid(otherfood.x);
		otherfood.y = convertToGrid(otherfood.y + CELLSIZE);
		pointer.holding = noone;
	}
	
	tether = pointer;
	pointer.holding = id;
}