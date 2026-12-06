// Inherit the parent event
event_inherited();
timer = noone;

AI_claim = noone;
player_producing = false;
producer = noone;
foodd = noone;

unreachable = false;

// Each machine should populate this list.
can_make = [];
selected_food = 0;
request_delay_frame = false;

Interaction = function (pointer, request = noone) {	
	producer = pointer;
	if (producer.object_index == obj_player && AI_claim == noone) {
		AI_claim = producer;
		player_producing = true;
		request_delay_frame = true;
		producer.production_movement_lock = true;
	} else if (producer.object_index != obj_player) {
		Produce(producer, request);
	}
}

Produce = function (pointer, request) {
	if (pointer.object_index == obj_player) {
		employee_manager.CancelTaskByType("Chef", request);
	}
	
	foodd = global.Menu[$ request][$ "Reference"];
	
	if (timer == noone) {
		timer = instance_create_layer(x, y, "Instances", util_timer);
		timer.InitializeTime(120, function(pointer = id, foo = foodd, other_entity = producer) {
			pointer.timer = noone;
			var food = instance_create_layer(convertToGrid(x), convertToGrid(y + CELLSIZE * 2), "Instances", foo);
			food.AI_claim = producer;
			var counters = [floor_manager.furniture.get(x - CELLSIZE, y), floor_manager.furniture.get(x + CELLSIZE, y)];
			if (array_any(counters, function (val) {return val != undefined})) {
				for (var i = 0; i < 2; i++) {
					if (instance_exists(counters[i]) && counters[i].object_index == obj_counter && counters[i].holding == noone) {
						food.AI_claim = noone;
						food.Interaction(counters[i]);
						
						if (other_entity.object_index == obj_employee_chef) {
							other_entity.OnReady(food);
						}
						exit;
					}
				}
				var distance = point_distance(x, y, other_entity.x, other_entity.y);
				if (distance < 16) {
					food.Interaction(other_entity);
					if (other_entity.object_index == obj_employee_chef) {
						other_entity.OnReady(food);
					}
				} else {
					food.AI_claim = noone;
					if (other_entity.object_index == obj_employee_chef) {
						other_entity.OnReady(food);
					}
				}
			} else {
				var distance = point_distance(x, y, other_entity.x, other_entity.y);
				if (distance < 16) {
					food.Interaction(other_entity);
					if (other_entity.object_index == obj_employee_chef) {
						other_entity.OnReady(food);
					}
				} else {
					food.AI_claim = noone;
					if (other_entity.object_index == obj_employee_chef) {
						other_entity.OnReady(food);
					}
				}
			}
		});
		return true;
	} else {
		return false;
	}
}
