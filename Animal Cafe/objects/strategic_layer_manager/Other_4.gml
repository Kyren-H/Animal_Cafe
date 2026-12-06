if (room == RESTAURANT) {
	window_set_size(1500, 1200);
	surface_resize(application_surface, 1500, 1200);
	display_set_gui_size(1000, 800);
} else {
	window_set_size(1500, 800);
	surface_resize(application_surface, 1500, 800);
	display_set_gui_size(1500, 800);
}