// Keeps track of all existing employee instances for saving.
// Structure: {type:...}
data_employees = [];

employees = [];

open_tasks = [];

// Adds a task to tasks[].
// Example; day_manager assigns an order to a customer. It then assigns one task:
// tasks[0] = {}
// Task type is implicit to the first argument. "Chef" invokes chef-type employees, which will
// automatically try to find a workstation that can make argument 2 ("Koissant"). Callback
// will be structured to be another "addtask", adding ["Server","Koissant",Customer.id] to tasks.
// Meanwhile, "Server" invokes servers, who will try to find an unclaimed instance of argument 2,
// Then bring it to customers.
AddTask = function(type, item, customer = noone, callback = noone) {
	var task = {
		type: type,
		item: item,
		customer: customer,
		callback: callback
	}
	array_push(open_tasks, task);
}

CancelTaskByCustomer = function(customer) {
	for (var i = 0; i < array_length(open_tasks); i++) {
		if (open_tasks[i].customer == customer) {
			array_delete(open_tasks, i, 1);
			break;
		}
	}
	with (type_employee) {
		if (primarytask != noone) {
			if (primarytask.customer == customer) {
				Clear();
			}
		}
	}
}

CancelTaskByType = function(type, item) {
	for (var i = 0; i < array_length(open_tasks); i++) {
		var task = open_tasks[i];
		if (task.type == type && task.item == item) {
			array_delete(open_tasks, i, 1);
			var cb = task.callback;
			if (is_callable(cb)) {
				method_call(cb, []);
			}
			break;
		}
	}
}

AssignTask = function(pointer, task) {
	var index = array_get_index(open_tasks, task);
	if (index = -1) return false;
	array_delete(open_tasks, index, 1);
	
	var assignment = pointer.Task(task);
	if (assignment) {
		return true;
	} else {
		array_insert(open_tasks, index, task);
		return false;
	}
}

Demand = function(item) {
	var demand = 0;
	for (var i = 0; i < array_length(open_tasks); i++) {
		if (open_tasks[i].type == "Server" && open_tasks[i].item == item) {
			demand++;
		}
	}
	if (demand == 0) return false;
	
	var supply = 0;
	with (global.Menu[$ item][$ "Reference"]) {
		if (AI_claim == noone && (tether == noone || (instance_exists(tether) && tether.object_index == obj_counter))) supply++;
	}
	
	var inprogress = 0;
	for (var i = 0; i < array_length(employees); i++) {
		var employee = employees[i];
		if (instance_exists(employee) && employee.type == "Chef" && employee.primarytask != noone && employee.primarytask.item == item) inprogress++;
	}
	
	return demand > supply + inprogress;
}

// For hiring employees. Only callable during the night phase.
RegisterEmployee = function(type) {
	array_push(data_employees, {type: type});
}

// For firing employees. Only callable during the night phase.
FireEmployee = function(type) {
	for (var i = 0; i < array_length(data_employees); i++) {
		if (data_employees[i].type == type) {
			array_delete(data_employees, i, 1);
			break;
		}
	}
}

// Instantiates each employee on day start and pushes them into the daily employee list.
OnDayStart = function() {
	employees = [];
	for (var i = 0; i < array_length(data_employees); i++) {
		var ref = global.EmployeeData[$ data_employees[i].type][$ "Reference"];
		var employed = instance_create_layer(convertToGrid(obj_entrance.x), convertToGrid(obj_entrance.y - CELLSIZE),"Employees",ref);
		array_push(employees, employed);
	}
}

// Tasks all employees with leaving. Clears any tasks and holds they have first.
OnNightStart = function() {
	show_debug_message("CLEARING TASKS");
	for (var i = 0; i < array_length(employees); i++) {
		employees[i].Clear();
		employees[i].MoveTo(obj_entrance, employees[i].Leave);
	}
	open_tasks = [];
	employees = [];
	
	show_debug_message(string(open_tasks));
}