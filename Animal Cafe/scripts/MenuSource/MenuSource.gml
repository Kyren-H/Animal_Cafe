global.Menu = {
	"Koissant" : {
		"Price"     : 8,
		"Reference" : obj_koissant
		},
		
	"Cagel"    : {
		"Price"     : 10,
		"Reference" : obj_cagel
		},
		
}

global.Placeable_Furniture = {
	"obj_chair" : {
		"Name"		: "Chair",
		"Price"		: 15,
		"Reference" : obj_chair,
		"Rotating"  : true,
		"Offset"    : [0, 32],
		"Type"		: "Floor"
		},
		
	"obj_table" : {
		"Name"		: "Table",
		"Price"		: 30,
		"Reference" : obj_table,
		"Rotating"  : false,
		"Offset"    : [0, 16],
		"Type"		: "Floor"
		},
		
	"obj_counter" : {
		"Name"		: "Counter",
		"Price"		: 10,
		"Reference" : obj_counter,
		"Rotating"	: false,
		"Offset"	: [0, 8],
		"Type"		: "Floor"
	}
}

global.EmployeeData = {
	"Chef"	: {
		"Reference" : obj_employee_chef,
		"Wage"		: 50
	},
	"Server": {
		"Reference" : obj_employee_server,
		"Wage"		: 30
	}
}