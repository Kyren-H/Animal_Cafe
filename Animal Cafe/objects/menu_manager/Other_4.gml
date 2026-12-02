if (!loaded && gotoblack) {
	saving_io_manager.Load( function() {
		gotoblack = false;
		call_later(0.2, time_source_units_seconds, function () {
			if (!evening_manager.is_night) {
				strategic_layer_manager.StartDay();
			}
		})
	});
	
	show_debug_message("LOADED TABLES: " + json_stringify(floor_manager.tables));

	loaded = true;
}