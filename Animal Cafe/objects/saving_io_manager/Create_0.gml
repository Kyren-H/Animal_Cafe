Save = function () {
	var money = strategic_layer_manager.money;
	var day = strategic_layer_manager.day;
	var is_night = evening_manager.is_night;
	var expansion = global.expansion_level;
	var employees = employee_manager.data_employees;
	
	var data = {
		"day"       : day,
		"money"     : money,
		"is_night"  : is_night,
		"expansion" : expansion,
		"employees" : employees,
		"furniture" : ListifyFurniture()
	}
	
	SaveToJSON(data);
}

Load = function (callback) {
	var data = LoadFromJSON();
	strategic_layer_manager.day = data[$ "day"];
	evening_manager.is_night = data[$ "is_night"];
	strategic_layer_manager.money = data[$ "money"];
	employee_manager.data_employees = data[$ "employees"];
	Expand(data[$ "expansion"]);
	
	array_foreach(data[$ "furniture"], function (value) {
		var iobject = instance_create_layer(value[$ "x"], value[$ "y"], "Instances", asset_get_index(value[$ "obj"]));
		iobject.image_index = value[$ "image_index"];
		iobject.Register();
	});
	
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