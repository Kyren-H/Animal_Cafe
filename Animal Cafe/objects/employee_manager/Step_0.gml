if (array_length(open_tasks) == 0) exit;

var taskindex = 0;
while (taskindex < array_length(open_tasks)) {
	var task = open_tasks[taskindex];
	var assigned = false;
	for (var i = 0; i < array_length(employees); i++) {
		var employee = employees[i];
		if (!instance_exists(employee) || employee.state != AISTATES.IDLE || employee.primarytask != noone || employee.type != task.type) {
			continue;
		}
		if (AssignTask(employee, task)) { 
			assigned = true; 
			break; 
		}
	}
	if (!assigned) taskindex++;
}