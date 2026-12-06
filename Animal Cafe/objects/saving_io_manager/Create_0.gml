Save = function () {
	var money = strategic_layer_manager.money;
	var day = strategic_layer_manager.day;
	var warnings = strategic_layer_manager.warnings;
	var loan = strategic_layer_manager.loan_principle;
	var is_night = evening_manager.is_night;
	var expansion = global.expansion_level;
	var employees = employee_manager.data_employees;
	var unlocked = global.Unlocked_Menu;
	
	var data = {
		"day"       : day,
		"money"     : money,
		"loan"		: loan,
		"warnings"	: warnings,
		"is_night"  : is_night,
		"expansion" : expansion,
		"employees" : employees,
		"unlocked"	: unlocked,
		"decor"		: ListifyDecor(),
		"furniture" : ListifyFurniture()
	}
	
	SaveToJSON(data);
}

Load = function (callback) {
	var data = LoadFromJSON();	
	
	floor_manager.furniture.erase();
	floor_manager.tables = {};
	floor_manager.decor.erase();
	
	strategic_layer_manager.day = data[$ "day"];
	evening_manager.is_night = data[$ "is_night"];
	strategic_layer_manager.money = data[$ "money"];
	strategic_layer_manager.warnings = data[$ "warnings"];
	strategic_layer_manager.loan_principle = data[$ "loan"];
	employee_manager.data_employees = data[$ "employees"];
	global.Unlocked_Menu = data[$ "unlocked"];
	Expand(data[$ "expansion"]);
	
	if (is_array(data[$ "furniture"])) {
		array_foreach(data[$ "furniture"], function (value) {
			var iobject = instance_create_layer(value[$ "x"], value[$ "y"], "Instances", asset_get_index(value[$ "obj"]));
			iobject.image_index = value[$ "image_index"];
			iobject.Register();
		});
	}
	
	if (is_array(data[$ "decor"])) {
		array_foreach(data[$ "decor"], function (value) {
			var iobject = instance_create_layer(value[$ "x"], value[$ "y"], "Instances", asset_get_index(value[$ "obj"]));
			iobject.image_index = value[$ "image_index"];
			iobject.Register();
		});
	}
	
	if (is_method(callback)) {
		callback();
	}
}

ListifyFurniture = function() {
	var output_list = [];
	
	with (type_furniture) {
		array_push(output_list, {
			"obj" : object_get_name(object_index),
			"x"   : x,
			"y"   : y,
			"image_index" : image_index
		});
	}
	
	return output_list;
}

ListifyDecor = function() {
	var output_list = [];
	
	with (type_decor) {
		array_push(output_list, {
			"obj" : object_get_name(object_index),
			"x"   : x,
			"y"   : y,
			"image_index" : image_index
		});
	}
	
	return output_list;
}