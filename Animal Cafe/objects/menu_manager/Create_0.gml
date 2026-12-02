gotoblack = false;
loaded = false;

//GUI field
fade_alpha = 0;

NewOrContinueGame = function () {
	room_goto(RESTAURANT);
	
	gotoblack = true;
}

BackToMenu = function () {
	loaded = false;
}