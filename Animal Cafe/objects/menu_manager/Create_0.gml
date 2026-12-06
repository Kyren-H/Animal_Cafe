gotoblack = false;
loaded = false;

// GUI settings
fade_alpha = 0;
menu_page = "main";

// Button dimensions
button_w = 240;
button_h = 55;

// Start Game
NewOrContinueGame = function() {
    gotoblack = true;
    room_goto(RESTAURANT);
};

// Return to Title
BackToMenu = function() {
    loaded = false;
    menu_page = "main";
    gotoblack = false;
    room_goto(TITLE);
};

// Generate buttons depending on the current screen
GetGUIButtons = function() {
    var guiw = display_get_gui_width();
    var guih = display_get_gui_height();

    var bw = button_w;
    var bh = button_h;

    var center_x = guiw * 0.69;
    var start_y = guih * 0.44;
    var spacing = 12;

    var buttons = [];

    // TITLE SCREEN
    if (room == TITLE) {

        if (menu_page == "main") {
            array_push(buttons,
                {label: "Start Game", action: "start",
                x: center_x - bw/2, y: start_y,
                w: bw, h: bh});

            array_push(buttons,
                {label: "How To Play", action: "howto",
                x: center_x - bw/2, y: start_y + bh + spacing,
                w: bw, h: bh});

            array_push(buttons,
                {label: "Credits", action: "credits",
                x: center_x - bw/2, y: start_y + (bh + spacing)*2,
                w: bw, h: bh});

            array_push(buttons,
                {label: "Exit", action: "exit",
                x: center_x - bw/2, y: start_y + (bh + spacing)*3,
                w: bw, h: bh});
        }
        else {
            // Popup back button
            array_push(buttons,
                {label: "Back", action: "back",
                x: guiw/2 - bw/2, y: guih * 0.78,
                w: bw, h: bh});
        }
    }

    // WIN SCREEN
    else if (room == ENDROOM_WIN) {
        array_push(buttons,
            {label: "Back to Title", action: "title",
            x: guiw/2 - bw/2, y: guih * 0.83,
            w: bw, h: bh});
    }

    // LOSE SCREEN
    else if (room == ENDROOM_LOSS) {
        array_push(buttons,
            {label: "Back to Title", action: "title",
            x: guiw/2 - bw/2, y: guih * 0.83,
            w: bw, h: bh});
    }

    return buttons;
};