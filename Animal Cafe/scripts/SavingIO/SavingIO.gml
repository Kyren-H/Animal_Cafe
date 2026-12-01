function LoadFromJSON() {
	var preexisting_save = "restaurantsave.json";
	var default_save = working_directory + "default.json";
	var path = file_exists(preexisting_save) ? preexisting_save : default_save;
	
	var buffer = buffer_load(path);
	var json = buffer_read(buffer, buffer_text);
	buffer_delete(buffer);
	
	return json_parse(json);
}

function SaveToJSON(data) {
	var json = json_stringify(data, true);
	var buffer = buffer_create(string_byte_length(json) + 1, buffer_grow, 1);
	
	buffer_write(buffer, buffer_text, json);
	buffer_save(buffer, "restaurantsave.json");
	buffer_delete(buffer);
}