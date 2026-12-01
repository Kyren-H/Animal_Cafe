#macro CELLSIZE 32 // Grid cell size in pixels.
#macro ACTIVE_MAP global.active_tilemap
global.active_tilemap = "exp0";

function convertToGrid(input_coordinate) {
	return int64(floor(input_coordinate / CELLSIZE) * CELLSIZE); 
}