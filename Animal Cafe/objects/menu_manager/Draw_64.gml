var guiw = display_get_gui_width();
var guih = display_get_gui_height();

// Button settings
var buttons = GetGUIButtons();

draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Draw buttons
for (var i = 0; i < array_length(buttons); i++) {

    var b = buttons[i];

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    var hovering = point_in_rectangle(
        mx, my,
        b.x, b.y,
        b.x + b.w, b.y + b.h
    );

    // Button background
    draw_set_color(hovering ? make_color_rgb(255, 222, 190)
                            : make_color_rgb(255, 245, 231));

    draw_roundrect(
        b.x, b.y,
        b.x + b.w, b.y + b.h,
        false
    );

    // Button border
    draw_set_color(make_color_rgb(190, 130, 105));

    draw_roundrect(
        b.x, b.y,
        b.x + b.w, b.y + b.h,
        true
    );

    // Button text
    draw_set_color(make_color_rgb(110, 70, 55));

    draw_text(
        b.x + b.w/2,
        b.y + b.h/2,
        b.label
    );
}
// TITLE SCREEN POPUPS
if (room == TITLE && menu_page != "main") {

    // Darkened background
    draw_set_alpha(0.65);
    draw_set_color(c_black);
    draw_rectangle(0, 0, guiw, guih, false);

    draw_set_alpha(1);

    // Popup background
    // Popup background - same dimensions for both menus
var pw = guiw * 0.65;
var ph = guih * 0.55;

var px = (guiw - pw) / 2;
var py = (guih - ph) / 2;

    draw_set_color(make_color_rgb(255, 239, 218));
    draw_roundrect(px, py, px + pw, py + ph, false);

    draw_set_color(make_color_rgb(190, 130, 105));
    draw_roundrect(px, py, px + pw, py + ph, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    if (menu_page == "howto") {

    var column_width = (pw - 70) / 2;
    var column_y = py + 105;

    var left_column_x = px + pw * 0.27;
    var right_column_x = px + pw * 0.73;

    draw_set_color(make_color_rgb(130, 75, 55));
    draw_text_transformed(
        guiw/2, py + 35,
        "How To Play",
        2, 2, 0
    );

    draw_set_color(make_color_rgb(190, 110, 90));
    draw_text_transformed(
        left_column_x, py + 75,
        "DAYTIME",
        1.3, 1.3, 0
    );

    draw_text_transformed(
        right_column_x, py + 75,
        "NIGHTTIME",
        1.3, 1.3, 0
    );

    draw_set_valign(fa_top);
    draw_set_halign(fa_center);
    draw_set_color(make_color_rgb(110, 70, 55));

    // DAYTIME INSTRUCTIONS
    draw_text_ext(
        left_column_x, column_y,
        "Arrow keys move, hold shift to stand still and change interact direction.\n\nSPACE interacts with production\nmachines and customers.\n\nAt a machine, Q/E or LEFT/RIGHT\ncycles options.\nSPACE confirms; TAB backs out.\n\nGive customers the food they ordered.",
        20, column_width
    );

    // NIGHTTIME INSTRUCTIONS
    draw_text_ext(
        right_column_x, column_y,
        "TAB opens the restaurant\nmanagement menu.\n\nUP/DOWN moves between options.\nSPACE confirms; TAB closes the menu.\n\nIn a submenu, TAB returns to the\nmain menu.",
        20, column_width
    );
}

    else if (menu_page == "credits") {

        draw_set_valign(fa_middle);
        draw_set_color(make_color_rgb(130, 75, 55));

        draw_text_transformed(
            guiw/2, py + 55,
            "Credits",
            1.8, 1.8, 0
        );

        draw_text(
            guiw/2, py + 130,
            "Animal Cafe"
        );

        draw_text(
            guiw/2, py + 200,
            "Game Development Team: \n Music made by Kyren \n Art made by Abi \n Programer is Connor \n Level design is Walter"
        );

        draw_text(
            guiw/2, py + 300,
            "Thank you for playing!"
        );
    }
}
