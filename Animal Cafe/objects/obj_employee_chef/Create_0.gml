state = AISTATES.IDLE;
type = "Chef";

navigator = noone;
holding = noone;
facing = 1;

sought_counter = noone;
returning_hold = false;

timeout = 0;

AIclaims = noone;
tasks = [];
primarytask = noone;

Task = function(task) {
	if (primarytask != noone || state != AISTATES.IDLE) return false;
	if (!employee_manager.Demand(task.item)) return false;
	
	var food = task.item;
	if (!Chef_Seek(food)) {
		return false;
	}
	
	array_push(tasks, task);
	
	primarytask = task;
	state = AISTATES.BUSY;
	BeginCooking();
	
	return true;
}

TaskFinish = function(task) {
	if (primarytask == noone) exit;
	if (is_method(primarytask.callback)) primarytask.callback();
	
	Clear();
}

// Seek necessary material for a task.
Chef_Seek = function (food) {
	var best = noone;
	var best_distance = infinity;
	
	var seeker = id;
	var sought = food;
	with (type_machine) {
		if (AI_claim == noone && !player_producing && timer == noone && (array_get_index(can_make, sought) != -1) && !unreachable) {
			var distance = abs(x - seeker.x) + abs(y - seeker.y);
			if (distance < best_distance) {
				best_distance = distance;
				best = id;
			}
		}
	}
	
	if (best == noone) return false;
	
	best.AI_claim = id;
	AIclaims = best;
	return true;
}

BeginCooking = function() {
	MoveTo(AIclaims, InteractMachine);
}

MoveTo = function(target, callback) {
	if (!instance_exists(navigator)) {
		navigator = instance_create_layer(0, 0, "Instances", util_navigator);
		navigator.permanent = true;
	}
	navigator.pause = false;
	navigator.Traverse(id, target, callback, 1);
}

InteractMachine = function() {
	var result = true;
	if (instance_exists(AIclaims)) {
		result = AIclaims.Interaction(id, primarytask.item);
	}
}

TryReturnToCounter = function(food) {
	if (food == noone) exit;
	
	var seeker = id;
	var sought = noone;
	with (obj_counter) {
		if (AI_claim == noone && holding == noone) {
			AI_claim = seeker;
			sought = id;
			break;
		}
	}
	
	if (instance_exists(sought)) {
		sought_counter = sought;
		MoveTo(sought, InteractCounter);
	} else {
		Drop();
		TaskFinish(primarytask);
		returning_hold = false;
		state = AISTATES.IDLE;
	}
}

InteractCounter = function() {
	if (instance_exists(holding)) {
		holding.Interaction(sought_counter);
	}
	
	TaskFinish(primarytask);
	
	returning_hold = false;
	sought_counter.AI_claim = noone;
	sought_counter = noone;
	holding = noone;
	state = AISTATES.IDLE;
}

OnReady = function(food) {
	if (primarytask == noone) exit;
	if (instance_exists(food) && food.tether == id) {
		holding = food;
		TryReturnToCounter(food);
	} else {
		TaskFinish(primarytask);
	}
}

Drop = function() {
	holding.tether = noone;
	holding.x = convertToGrid(holding.x);
	holding.y = convertToGrid(holding.y + CELLSIZE);
	holding = noone;
}

Pause = function(pointer) {	
	show_debug_message(object_get_name(pointer.object_index));
	if (primarytask != noone && instance_exists(primarytask.customer)) {
		employee_manager.AddTask(primarytask.type, primarytask.item, primarytask.customer, primarytask.callback);
	}
	
	Clear();
}

Clear = function() {
	if (instance_exists(AIclaims) && AIclaims.AI_claim == id) {
		AIclaims.AI_claim = noone;
		AIclaims.PlayerInterventionCallback = noone;
	}
	AIclaims = noone;

	if (primarytask != noone && instance_exists(primarytask.customer) && primarytask.customer.AI_claim == id) {
		primarytask.customer.AI_claim = noone;
		primarytask.customer.PlayerInterventionCallback = noone;
	}

	if (instance_exists(holding) && holding.tether == id) {
		returning_hold = true;
		TryReturnToCounter(holding);
	} else {
		primarytask = noone;
		tasks = [];
	}
	alarm[0] = -1;
	
	if (!returning_hold) {
		state = AISTATES.IDLE;
	}
}

InvalidPathHandler = function() {
	if (returning_hold) {
		returning_hold = false;
		if (instance_exists(sought_counter) && sought_counter.AI_claim == id) sought_counter.AI_claim = noone;
		sought_counter = noone;
		state = AISTATES.IDLE;
		Drop();
	}
	if (primarytask == noone) return;
	if (instance_exists(AIclaims)) AIclaims.unreachable = true;
	Pause(id);
}

Leave = function() {
	instance_destroy();
}

SetFacing = function(_x, _y) {
	if (_x <= -1) {
		sprite_index = spr_employee_walk_32;
		facing = 1;
	} else if (_x > 1) {
		sprite_index = spr_employee_walk_32;
		facing = -1;
	} 
}

SetIdle = function() {
	sprite_index = spr_employee_idle_32;
	facing = 1;
}