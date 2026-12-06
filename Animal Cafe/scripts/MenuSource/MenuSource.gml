global.Unlocked_Menu = ["Croissant", "Cagel", "Coffee", "Soda"];

function UnlockRecipe(name) {
	var item = global.Menu[$ name];
	
	if (array_get_index(global.Unlocked_Menu, name) != -1) return [false, "Already Unlocked."];
	if (strategic_layer_manager.money < item[$ "Price"] * 3) return [false, "Insufficient Funds."];
	
	strategic_layer_manager.money -= item[$ "Price"] * 3;
	array_push(global.Unlocked_Menu, name);
	return [true, "Unlocked!"];
}

global.Menu = {
	"Croissant" : {
		"Price"     : 13,
		"Reference" : obj_croissant
		},
		
	"Cagel"    : {
		"Price"     : 8,
		"Reference" : obj_cagel
		},
		
	"Cake"    : {
		"Price"     : 25,
		"Reference" : obj_cake
		},
		
	"Juice"    : {
		"Price"     : 15,
		"Reference" : obj_juice
		},
		
	"Latte"    : {
		"Price"     : 20,
		"Reference" : obj_latte
		},
		
	"Macaron"    : {
		"Price"     : 20,
		"Reference" : obj_macaron
		},
		
	"Coffee"    : {
		"Price"     : 10,
		"Reference" : obj_coffee
		},
		
	"Pancake"    : {
		"Price"     : 13,
		"Reference" : obj_pancake
		},
		
	"Soda"    : {
		"Price"     : 10,
		"Reference" : obj_soda
		}
}

global.Placeable_Furniture = {
	"obj_chair" : {
		"Name"		: "Chair",
		"Price"		: 15,
		"Reference" : obj_chair,
		"Rotating"  : true,
		"Offset"    : [0, 4],
		"Type"		: "Floor"
		},
		
	"obj_table" : {
		"Name"		: "Table",
		"Price"		: 30,
		"Reference" : obj_table,
		"Rotating"  : false,
		"Offset"    : [0, 0],
		"Type"		: "Floor"
		},
		
	"obj_counter" : {
		"Name"		: "Counter",
		"Price"		: 10,
		"Reference" : obj_counter,
		"Rotating"	: false,
		"Offset"	: [0, 17],
		"Type"		: "Floor"
	},
	
	"obj_drink_prep_shelf" : {
		"Name"		: "Drink Prep Shelf",
		"Price"		: 80,
		"Reference" : obj_drink_prep_shelf,
		"Rotating"	: false,
		"Offset"	: [0, 32],
		"Type"		: "Floor"
	},
	
	"obj_pastry_shelf" : {
		"Name"		: "Pastry Shelf",
		"Price"		: 100,
		"Reference" : obj_pastry_shelf,
		"Rotating"	: false,
		"Offset"	: [0, 32],
		"Type"		: "Floor"
	},
	
	"obj_decor_menu" : {
		"Name"		: "Menu",
		"Price"		: 15,
		"Reference" : obj_decor_menu,
		"Rotating"	: false,
		"Offset"	: [0, 0],
		"Type"		: "Wall"
	},
	
	"obj_decor_flowerpot1" : {
		"Name"		: "Flowerpot 1",
		"Price"		: 8,
		"Reference" : obj_decor_flowerpot1,
		"Rotating"	: false,
		"Offset"	: [0, 0],
		"Type"		: "Floor"
	},
	
	"obj_decor_flowerpot2" : {
		"Name"		: "Flowerpot 2",
		"Price"		: 8,
		"Reference" : obj_decor_flowerpot2,
		"Rotating"	: false,
		"Offset"	: [0, 0],
		"Type"		: "Floor"
	},
	
	"obj_decor_hi_board" : {
		"Name"		: "Greeting Board",
		"Price"		: 5,
		"Reference" : obj_decor_hi_board,
		"Rotating"	: false,
		"Offset"	: [0, 0],
		"Type"		: "Floor"
	},
	
	"obj_decor_modern_art" : {
		"Name"		: "Modern Art",
		"Price"		: 10,
		"Reference" : obj_decor_modern_art,
		"Rotating"	: false,
		"Offset"	: [0, 16],
		"Type"		: "Wall"
	}
}

global.EmployeeData = {
	"Chef"	: {
		"Reference" : obj_employee_chef,
		"Wage"		: 40
	},
	"Server": {
		"Reference" : obj_employee_server,
		"Wage"		: 25
	}
}