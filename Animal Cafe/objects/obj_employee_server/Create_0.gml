state = AISTATES.IDLE;
type = "Server";

navigator = noone;
holding = noone;
facing = 1;

sought_counter = noone;
returning_hold = false;

AIclaims = noone;
tasks = [];
primarytask = noone;

Task = function(task) {
	if (primarytask != noone || state != AISTATES.IDLE) return false;
	
	var food = global.Menu[$ task.item][$ "Reference"];
	if (!Server_Seek(food)) {
		return false;
	}
	
	array_push(tasks, task);
	primarytask = task;
	primarytask.customer.AI_claim = id;
	primarytask.customer.PlayerInterventionCallback = Clear;
	state = AISTATES.BUSY;
	BeginDelivery();
	
	return true;
}

TaskFinish = function(task) {
	navigator.Cancel();
	if (is_method(primarytask.callback)) primarytask.callback();
	
	Clear();
}

// Seek necessary material for a task.
Server_Seek = function (food) {
	var seeker = id;
	var sought = food;
	with (sought) {
		if (AI_claim == noone && (tether == noone || instance_exists(tether) && tether.object_index == obj_counter)) {
			AI_claim = seeker;
			PlayerInterventionCallback = seeker.Pause;
			seeker.AIclaims = id;
			return true;
		}
	}
	return false;
}

BeginDelivery = function() {
	MoveTo(AIclaims, InteractFood);
}

MoveTo = function(target, callback, trim = 1) {
	if (!instance_exists(navigator)) {
		navigator = instance_create_layer(0, 0, "Instances", util_navigator);
		navigator.permanent = true;
	}
	navigator.Traverse(id, target, callback, trim);
}

InteractFood = function() {
	if (primarytask == noone) return;
	attempts = 2;
	var food = AIclaims;
	
	if (!instance_exists(food) || food.AI_claim != id || !instance_exists(primarytask.customer)) {
		Pause(id);
		return;
	}
	
	food.Interaction(id);
	
	if (instance_exists(holding)) {
		MoveTo(primarytask.customer, InteractCustomer);
	} else { 
		Pause(id);
	}
}

InteractCustomer = function() {
	if (primarytask == noone) return;
	if (instance_exists(holding)) {
		primarytask.customer.Interaction(id, holding);
	} else {
		Pause(id);
		return;
	}
	if (holding != noone && holding.tether != id) {
		holding = noone;
	}
	
	TaskFinish(primarytask);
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
		returning_hold = false;
		state = AISTATES.IDLE;
	}
}

InteractCounter = function() {
	if (instance_exists(holding)) {
		holding.Interaction(sought_counter);
	}
	
	returning_hold = false;
	sought_counter.AI_claim = noone;
	sought_counter = noone;
	holding = noone;
	state = AISTATES.IDLE;
}

Drop = function() {
	holding.tether = noone;
	holding.x = convertToGrid(holding.x);
	holding.y = convertToGrid(holding.y + CELLSIZE);
	holding = noone;
}

Pause = function(pointer) {	
	if (primarytask != noone && instance_exists(primarytask.customer)) {
		employee_manager.AddTask(primarytask.type, primarytask.item, primarytask.customer, primarytask.callback);
	}

	Clear();
}

Clear = function() {
	if (instance_exists(navigator)) navigator.Cancel();

	if (instance_exists(AIclaims) && AIclaims.AI_claim == id) {
		AIclaims.AI_claim = noone;
		AIclaims.PlayerInterventionCallback = noone;
	}
	AIclaims = noone;

	if (primarytask != noone && instance_exists(primarytask.customer) && primarytask.customer.AI_claim == id) {
		primarytask.customer.AI_claim = noone;
		primarytask.customer.PlayerInterventionCallback = noone;
	}

	if (instance_exists(sought_counter) && sought_counter.AI_claim == id) sought_counter.AI_claim = noone;
	sought_counter = noone;

	alarm[0] = -1;
	primarytask = noone;
	tasks = [];

	if (instance_exists(holding) && holding.tether == id) {
		returning_hold = true;
		TryReturnToCounter(holding);
	} else {
		holding = noone;
		returning_hold = false;
	}

	if (!returning_hold) state = AISTATES.IDLE;
}

Leave = function() {
	instance_destroy();
}

InvalidPathHandler = function() {
	if (returning_hold) {
		returning_hold = false;
		if (instance_exists(sought_counter) && sought_counter.AI_claim == id) sought_counter.AI_claim = noone;
		sought_counter = noone;
		state = AISTATES.IDLE;
		Drop();
	} else if (instance_exists(AIclaims)) {
		MoveTo(AIclaims, InteractFood, 2);
	} else {
		Pause(id);
	}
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