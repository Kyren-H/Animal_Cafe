if (warning_popup) {
	var dw = display_get_gui_width();
	var dh = display_get_gui_height();
	var remaining = max_warnings - warnings;

	var line1 = "PAYMENT MISSED";
	var line2 = "Warning " + string(warnings) + " of " + string(2);
	var line3 = (remaining > 0)
		? string(remaining) + ((remaining == 1) ? " chance" : " chances") + " remaining"
		: "Miss another payment and your restaurant will be repossed!";

	var bw = 420, bh = 130;
	var bx = dw/2 - bw/2, by = dh/2 - bh/2;

	draw_set_alpha(0.85);
	draw_set_color(c_black);
	draw_rectangle(bx, by, bx + bw, by + bh, false);
	draw_set_alpha(1);

	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_text(dw/2, by + 28, line1);
	draw_text(dw/2, by + 66, line2);
	draw_text(dw/2, by + 96, line3);

	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
}