agent_astar = instance_create_layer(0, 0, "Instances", util_agent_astar_stepper);
path = [];
finalstep = noone;
parent = noone;
callback = noone;
permanent = false;
pause = false;
cachey = 0;
tx = noone;
ty = noone;

Traverse = function(pointer, target, callbk, trim = false) {
	tx = noone;
	ty = noone;
	
	parent = pointer;
	callback = callbk;
	InitializePathing(pointer, target, trim);
}

InitializePathing = function(pointer, target, trim) {
	path = agent_astar.StartPath(pointer, target, trim);
	
	if (array_length(path) == 0) {
		parent.InvalidPathHandler();
		instance_destroy();
	}
	
	if (trim) {
		finalstep = path[1];
		path = path[0];
		
		if (array_length(path) == 0) {
			if (is_method(callback)) callback(parent);
		}
	}
}

Cancel = function() {
	path = [];
	finalstep = noone;
	parent = noone;
	callback = noone;
	permanent = false;
	pause = false;
	tx = noone;
	ty = noone;
}