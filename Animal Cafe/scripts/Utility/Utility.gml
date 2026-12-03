#macro CELLSIZE 32 // Grid cell size in pixels.
#macro ACTIVE_MAP global.active_tilemap

enum AISTATES {
	IDLE,
	BUSY
}

global.expansion_layers = ["exp0", "exp1", "exp2"];
global.expansion_cost = [0, 300, 600];
global.expansion_level = 0;
global.active_tilemap = global.expansion_layers[global.expansion_level];
global.expansion_views = [
	{x: 475, y: 300, w: 500, h: 400},	// 0
	{x: 425, y: 232, w: 590, h: 450},	// 1
	{x: 425, y: 100, w: 875, h: 600}	// 2
]

function AdjustCamera(level) {
	var camerasettings = global.expansion_views[level];
	var camera = view_camera[0];
	
	var aspect_ratio = view_wport[0] / view_hport[0];
	var width = camerasettings.w;
	var height = camerasettings.h
	
	if (width / height < aspect_ratio) {
		width = height * aspect_ratio;
	} else {
		height = width / aspect_ratio;
	}
	
	width = ceil(width);
	height = ceil(height);
	
	camera_set_view_size(camera, width, height);
	camera_set_view_pos(camera, floor(camerasettings.x + camerasettings.w/2 - width/2), floor(camerasettings.y + camerasettings.h/2 - height/2));
}

function Expand(level) {
	level = clamp(level, 0, array_length(global.expansion_layers) - 1);
	global.expansion_level = level;
	global.active_tilemap = global.expansion_layers[level];
	
	for (var i = 0; i < array_length(global.expansion_layers); i++) {
		layer_set_visible(global.expansion_layers[i], i == level);
	}
	
	AdjustCamera(level);
}

function ExpansionLevelUp() {
	var next = global.expansion_level + 1;
	if (next >= array_length(global.expansion_layers)) return [false, "Maximum level!"];
	if (strategic_layer_manager.money < global.expansion_cost[next]) return [false, "Insufficient Funds."];
	
	strategic_layer_manager.money -= global.expansion_cost[next];
	Expand(next);
	return [true, "Successful!"];
}

function convertToGrid(input_coordinate) {
	return int64(floor(input_coordinate / CELLSIZE) * CELLSIZE); 
}