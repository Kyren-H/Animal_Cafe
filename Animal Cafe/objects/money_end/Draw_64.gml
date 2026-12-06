// ----------------------------
//          UI SETTINGS
// ----------------------------
draw_set_alpha(1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// ----------------------------
//          TITLE AREA
// ----------------------------

// Animal Cafe - Top Left
draw_set_font(font_title);
draw_set_halign(fa_left);
draw_set_color(make_color_rgb(130, 75, 55));

draw_text(
    35, 45,
    "Animal Cafe"
);
var money = instance_exists(strategic_layer_manager)
    ? strategic_layer_manager.money : 0;

draw_set_font(font_ui);
draw_set_halign(fa_right);
draw_set_color(make_color_rgb(110, 70, 55));

draw_text_transformed(
    gui_w - 35, 45,
    "Money Earned: $" + string(money),
    1.2, 1.2, 0
);

// ----------------------------
//          BUTTON AREA
// ----------------------------
if (room != ENDROOM_WIN && room != ENDROOM_LOSS) {

    for (var i = 0; i < btn_count; i++) {

        var active = (i == selected) || (i == hover);

        var x1 = btn_left(i);
        var y1 = btn_y;
        var x2 = x1 + btn_w;
        var y2 = y1 + btn_h;

        // Button background
        draw_set_alpha(active ? 0.95 : 0.85);

        draw_set_color(
            active
            ? make_colour_rgb(255, 215, 185)
            : make_colour_rgb(255, 245, 231)
        );

        draw_roundrect(x1, y1, x2, y2, false);

        // Button border
        draw_set_alpha(1);
        draw_set_color(make_colour_rgb(190, 130, 105));

        draw_roundrect(x1, y1, x2, y2, true);

        // Button text
        draw_set_color(make_colour_rgb(110, 70, 55));

        draw_text(
            x1 + btn_w / 2,
            y1 + btn_h / 2,
            options[i]
        );
    }
}

// ----------------------------
//       RESET DRAW SETTINGS
// ----------------------------
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_font(-1);