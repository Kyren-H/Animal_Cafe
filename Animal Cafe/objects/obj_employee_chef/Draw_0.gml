var width = sprite_get_width(sprite_index);
var xoffset = sprite_get_xoffset(sprite_index);

if (facing == 1) {
	draw_sprite_ext(sprite_index, image_index, x, y, 1, image_yscale, image_angle, image_blend, image_alpha);
} else {
	draw_sprite_ext(sprite_index, image_index, x - 2 * xoffset + width, y, -1, image_yscale, image_angle, image_blend, image_alpha);
}