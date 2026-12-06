if lockstep_stop
	exit

var _x = x, _y = y,
	
	_color = (available ? (hover ? c_white : c_uigray) : c_uidark),
	
	_name = scrMenuButtonName(sprite_index, num),
	
	_offset = appear + hover

draw_sprite(sprMainMenuSplat, splat, _x, _y)

if (image_blend != c_white) _color = image_blend

if (is_string(_name)) {
	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	
	draw_text_bigname(_x, ceil(_y - _offset + 3), _name, _color)
	
	draw_set_halign(fa_left)
	draw_set_valign(fa_top)
}
else {
	_y -= _offset
	
	draw_sprite_ext(sprite_index, image_index, _x + 1, _y + 1, 1, 1, 0, c_black, 1)
	draw_sprite_ext(sprite_index, image_index, _x, _y + 1, 1, 1, 0, c_black, 1)
	
	draw_sprite_ext(sprite_index, image_index, _x, _y, 1, 1, 0, _color, 1)
}
