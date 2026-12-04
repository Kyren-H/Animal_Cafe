StartPath = function (pointer, objective, trim) {
	var steps = [];
	
	if (!instance_exists(objective)) {
		show_debug_message("ASTAR MISSING OBJECTIVE: " + string(objective) + " | exists=" + string(instance_exists(objective)) + " | pointer=" + string(pointer));
	exit;
}
	
	var start_x = convertToGrid(pointer.bbox_left);
	var start_y = convertToGrid(pointer.bbox_bottom - 1);
	
	var goal_x = convertToGrid(objective.bbox_left);
	var goal_y = convertToGrid(objective.bbox_bottom - 1);
	
	var path = aStar(start_x, start_y, goal_x, goal_y);
	
	if (path == undefined) {
		show_debug_message("AAAAAAAAAAAAHHHHH!");
	    return []; 
	}

	for (var i = 0; i < array_length(path); i++) {
		var stepcoords = string_split(path[i], "_");
		array_push(steps, stepcoords);
	}
	if (trim == false) {
		return steps;
	} else {
		var laststep = array_pop(steps);
		return [steps, laststep];
	}
}