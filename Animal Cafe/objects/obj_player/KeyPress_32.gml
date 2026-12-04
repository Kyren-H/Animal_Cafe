if (evening_manager.night_menu_open or evening_manager.placing_furniture or production_movement_lock) {
	exit;
}

var interact_target = ds_list_create();
var dslist = instance_position_list(x + interactoffset_x, y + interactoffset_y, obj_customer, interact_target, false);
if (!ds_list_empty(interact_target)) {
	for (var i = 0; i < ds_list_size(interact_target); i++) {
		if (holding != noone) {
			interact_target[| i].Interaction(id, holding);
			if (holding.tether != id) {
				holding = noone;
			}
		} else {
			interact_target[| i].Interaction(id);
		}
	}
	ds_list_destroy(interact_target);
} else {
	ds_list_destroy(interact_target);
	interact_target = instance_position(x + interactoffset_x, y + interactoffset_y, type_food);
	if (interact_target != noone) {
		interact_target.Interaction(id);
		holding = interact_target.id;
	} else {
		interact_target = instance_position(x + interactoffset_x, y + interactoffset_y, type_furniture);
		if (interact_target != noone) {
			var interact_type = interact_target.object_index;
			if (object_is_ancestor(interact_type, type_machine)) {
				interact_target.Interaction(id);
			} else if (interact_type == obj_counter && holding != noone) {
				holding.Interaction(interact_target);
			}
		}
	}
}