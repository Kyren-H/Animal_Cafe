if (player_producing) {
	if (request_delay_frame) {
		request_delay_frame = false;
		exit;
	}
	
	var produceable = array_filter(can_make, function (val) {
        return array_get_index(global.Unlocked_Menu, val) != -1;
    });
    var item = produceable[selected_food];
	
	if (keyboard_check_pressed(ord("Q")) || keyboard_check_pressed(vk_left)) {
		selected_food = ((selected_food - 1) + array_length(produceable)) mod array_length(produceable);
	}
	
	if (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_right)) {
		selected_food = (selected_food + 1) mod array_length(produceable);
	}
	
	if (keyboard_check_pressed(vk_tab)) {
		producer.production_movement_lock = false;
		player_producing = false;
		AI_claim = noone;
	}
	
	if (keyboard_check_pressed(vk_space)) {
		Produce(producer, item);
		producer.production_movement_lock = false;
		player_producing = false;
		AI_claim = noone;
	}
}