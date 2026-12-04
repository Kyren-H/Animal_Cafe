randomize();

// Customer spawning loop stuff.
is_day = false;
cooling_down = false;
rampup = 0;

// Table management stuff.
open_tables = noone;
closed_tables = {};

CustomerOrder = function(pointer) {
	var order = global.Unlocked_Menu[irandom(array_length(global.Unlocked_Menu) - 1)];
	pointer.order = order;
	var context = {order: order, customer: pointer};
	show_debug_message(string(context));
	employee_manager.AddTask("Chef", order, noone, method(context, function() {
		show_debug_message(order + " " + string(customer));
		show_debug_message("--- COOKING PROGRESSING TO DELIVERY");
		employee_manager.AddTask("Server", order, customer, noone);
	}));
}

CustomerExit = function(pointer) {
	instance_destroy(pointer);
}

InitializeTables = function() {
	open_tables = struct_get_names(floor_manager.tables);
	is_day = true;
	alarm[1] = 60;
	alarm[2] = 120;
}

ReturnTable = function(key) {
	show_debug_message("RETURNED");
	struct_remove(closed_tables, key);
	
	array_push(open_tables, key);
}

CreateTable = function() {
	if (array_length(open_tables) > 0) {
		var table_index = irandom(array_length(open_tables) - 1);
		var table_id = open_tables[table_index];
		array_delete(open_tables, table_index, 1);
	
		closed_tables[$ table_id] = [];
		var number_of_customers = irandom_range(1, array_length(floor_manager.tables[$ table_id]));
		
		var spawned = [];
		for (var i = 0; i < number_of_customers; i++) {
			var customer = instance_create_layer(convertToGrid(obj_entrance.x), convertToGrid(obj_entrance.y - CELLSIZE), "Customers", obj_customer);
			array_push(closed_tables[$ table_id], customer);
			array_push(spawned, customer);
		}
		for (var i = 0; i < array_length(spawned); i++) {
			if (instance_exists(spawned[i])) {
				spawned[i].MoveTo(floor_manager.tables[$ table_id][i], CustomerOrder);
			}
		}
		
		if (alarm[1] <= 0) {
			alarm[1] = 60;
		}
		
	} else {
		//show_debug_message("No Open Tables");
	}
}

Customer_InvalidPathRemoval = function (customer_pointer) {
	var tables = struct_get_names(closed_tables);
	for (var i = 0; i < array_length(tables); i++) {
		var group = closed_tables[$ tables[i]];
		var customer = array_get_index(group, customer_pointer);
		if (customer != -1) {
			array_delete(group, customer, 1);
			
			if (array_length(group) == 0) {
				ReturnTable(tables[i]);
			}
			break;
		}
	}
	
	if (instance_exists(customer_pointer.navigator)) {
		instance_destroy(customer_pointer.navigator);
	}
	instance_destroy(customer_pointer);
}