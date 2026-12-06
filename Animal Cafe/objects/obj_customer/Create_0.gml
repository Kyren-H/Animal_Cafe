navigator = noone;
timer = noone;
order = noone;
holding = noone;
gots = false;
served = false;
has_paid = false;

chair = noone;
facing = 1;

AI_claim = noone;
PlayerInterventionCallback = noone;

MoveTo = function(target, callback) {
	chair = (target.object_index == obj_chair) ? target : noone;
	navigator = instance_create_layer(0, 0, "Instances", util_navigator);
	navigator.Traverse(id, target, callback);
}

Interaction = function(pointer, object = noone) {
	if (pointer.object_index == obj_player && AI_claim != noone) {
		if (is_method(PlayerInterventionCallback)) PlayerInterventionCallback();
		AI_claim = noone;
		PlayerInterventionCallback = noone;
	}
	
	if (gots == false && object != noone) {
		if (pointer.object_index == obj_player) {
			employee_manager.CancelTaskByCustomer(id);
		}
		
		if (object.object_index == global.Menu[$ order][$ "Reference"]) {
			holding = object;
			holding.tether = id;
			gots = true;
			timer = instance_create_layer(x, y, "Instances", util_timer);
			timer.InitializeTime(180, function(pointer = id, food = holding) {
				pointer.served = true;
				pointer.timer = noone;
				instance_destroy(food);
			})
		}
	} else if (served == true && has_paid == false) {
		strategic_layer_manager.money += global.Menu[$ order][$ "Price"];
		show_debug_message(strategic_layer_manager.money);
		has_paid = true;
	}
}

InvalidPathHandler = function() {
	day_manager.Customer_InvalidPathRemoval(id);
}

SetFacing = function(_x, _y) {
	if (_x <= -1 || _y <= -1) {
		sprite_index = spr_customer1_walk_32;
		facing = 1;
	} else {
		sprite_index = spr_customer1_walk_32;
		facing = -1;
	} 
}

SetIdle = function() {
	if (chair != noone && instance_exists(chair)) {
		if (chair.image_index == 0 || chair.image_index == 1) {
			facing = -1;
		} else {
			facing = 1;
		}
	}
	sprite_index = spr_customer1_sit_32;
}