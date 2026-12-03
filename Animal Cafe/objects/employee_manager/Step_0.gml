if (array_length(open_tasks) == 0) exit;

for (var t = 0; t < array_length(open_tasks); t++) {
	if (open_tasks[t].type == "Chef") {
		var chefs = array_filter(employees, function(empl, index) {
			return instance_exists(empl) && empl.object_index == obj_employee_chef;
		});
		for (var i = 0; i < array_length(chefs); i++) {
			if (chefs[i].state == AISTATES.IDLE) {
				AssignTask(chefs[i], open_tasks[t]);
				t--;
				break;
			}
		}
	} else {
		var servers = array_filter(employees, function(empl, index) {
			return instance_exists(empl) && empl.object_index == obj_employee_server;
		});
		for (var i = 0; i < array_length(servers); i++) {
			if (servers[i].state == AISTATES.IDLE) {
				AssignTask(servers[i], open_tasks[t]);
				t--;
				break;
			}
		}
	}
}