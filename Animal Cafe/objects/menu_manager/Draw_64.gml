if (fade_alpha > 0) {
	var guiw = display_get_gui_width();
	var guih = display_get_gui_height();
	
	draw_set_alpha(fade_alpha);
	draw_set_color(c_black);
	
	draw_rectangle(0, 0, guiw, guih, false);
	
	draw_set_alpha(1);
	draw_set_alpha(c_black);
}