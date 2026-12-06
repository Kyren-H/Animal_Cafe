agent_astar = instance_create_layer(0, 0, "Instances", util_agent_astar_stepper);
path = [];
finalstep = noone;
parent = noone;
callback = noone;
permanent = false;
pause = false;
arrived = false;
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
	pathh = agent_astar.StartPath(pointer, target, trim);
	
	if (array_length(pathh) == 0) {
		callback = noone;
		if (!permanent) instance_destroy();
		parent.InvalidPathHandler();
		return;
	}
	
	if (trim > 0) {
		finalstep = pathh[1];
		path = pathh[0];
		
		if (array_length(pathh) == 0) {
			arrived = true;
		}
	} else {
		path = pathh;
	}
}

Cancel = function() {
	if (instance_exists(parent)) {
		parent.SetIdle();
	}
	path = [];
	finalstep = noone;
	callback = noone;
	pause = false;
	tx = noone;
	ty = noone;
	arrived = false;
}