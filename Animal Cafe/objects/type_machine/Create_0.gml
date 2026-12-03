// Inherit the parent event
event_inherited();

AI_claim = noone;

// Each machine should populate this list.
can_make = [];

Interaction = function (pointer) {
	throw("Interact() must be implemented for " + string(object_get_name(object_index)));
}