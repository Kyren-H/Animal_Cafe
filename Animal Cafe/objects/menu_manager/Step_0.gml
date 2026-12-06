var buttons = GetGUIButtons();

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

if (mouse_check_button_pressed(mb_left)) {

    for (var i = 0; i < array_length(buttons); i++) {

        var b = buttons[i];

        if (point_in_rectangle(
            mx, my,
            b.x, b.y,
            b.x + b.w, b.y + b.h
        )) {

            switch (b.action) {

                case "start":
                    NewOrContinueGame();
                    break;

                case "howto":
                    menu_page = "howto";
                    break;

                case "credits":
                    menu_page = "credits";
                    break;

                case "back":
                    menu_page = "main";
                    break;

                case "exit":
                    game_end();
                    break;

                case "title":
                    BackToMenu();
                    break;
            }

            break;
        }
    }
}

// Existing fade functionality
var target = gotoblack ? 1 : 0;
fade_alpha = lerp(fade_alpha, target, fade_speed);