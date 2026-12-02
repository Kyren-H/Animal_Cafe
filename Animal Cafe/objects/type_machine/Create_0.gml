// Inherit the parent event
event_inherited();

Interaction = function (pointer) {
	throw("Interact() must be implemented for " + string(object_get_name(object_index)));
}