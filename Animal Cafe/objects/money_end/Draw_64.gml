// ----------------------------
//          UI SETTINGS
// ----------------------------
draw_set_alpha(1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// ----------------------------
//          TITLE AREA
// ----------------------------
draw_set_font(font_title);
draw_set_color(make_color_rgb(130, 75, 55));

draw_text(center_x, title_y, "Animal Cafe");

draw_set_font(font_ui);

var money = instance_exists(strategic_layer_manager)
    ? strategic_layer_manager.money : 0;

draw_set_color(make_color_rgb(110, 70, 55));

draw_text_transformed(
    center_x, money_y,
    "Money Earned: $" + string(money),
    1.5, 1.5, 0
);


// ----------------------------
//          BUTTON AREA
// ----------------------------
for (var i = 0; i < btn_count; i++) {

    var active = (i == selected) || (i == hover);

    // Button coordinates
    var x1 = btn_left(i);
    var y1 = btn_y;
    var x2 = x1 + btn_w;
    var y2 = y1 + btn_h;

    // Button background
    draw_set_alpha(active ? 0.95 : 0.85);

    draw_set_color(
        active
        ? make_color_rgb(255, 215, 185)
        : make_color_rgb(255, 245, 231)
    );

    draw_roundrect(x1, y1, x2, y2, false);

    // Button border
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(190, 130, 105));

    draw_roundrect(x1, y1, x2, y2, true);

    // Button text
    draw_set_color(make_color_rgb(110, 70, 55));

    draw_text(
        x1 + btn_w / 2,
        y1 + btn_h / 2,
        options[i]
    );
}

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
//       END SCREEN UI
// ----------------------------
if (room == ENDROOM_WIN || room == ENDROOM_LOSS) {

    // Box dimensions
    var box_w = gui_w * 0.30;
    var box_h = gui_h * 0.36;

    var box_x1 = center_x - box_w / 2;
    var box_x2 = center_x + box_w / 2;

    var box_y1 = center_y - box_h / 2;
    var box_y2 = center_y + box_h / 2;

    // ----------------------------
    //        TEXT BOX
    // ----------------------------

    // Opaque cream background
    draw_set_alpha(1);
    draw_set_color(make_colour_rgb(255, 239, 218));

    draw_roundrect(
        box_x1, box_y1,
        box_x2, box_y2,
        false
    );

    // Soft brown border
    draw_set_color(make_colour_rgb(190, 130, 105));

    draw_roundrect(
        box_x1, box_y1,
        box_x2, box_y2,
        true
    );

    // ----------------------------
    //          TEXT
    // ----------------------------
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(make_colour_rgb(130, 75, 55));

    draw_set_font(font_title);

    if (room == ENDROOM_WIN) {

        draw_text(
            center_x, center_y - 65,
            "Congratulations!"
        );

        draw_set_font(font_ui);

        draw_text(
            center_x, center_y + 5,
            "You've paid off your loan!"
        );

        draw_text(
            center_x, center_y + 45,
            "Your cafe is a success!"
        );
    }

    else if (room == ENDROOM_LOSS) {

        draw_text(
            center_x, center_y - 65,
            "Game Over"
        );

        draw_set_font(font_ui);

        draw_text(
            center_x, center_y + 5,
            "You've missed two loan payments..."
        );

        draw_text(
            center_x, center_y + 45,
            "Your cafe is now closed."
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