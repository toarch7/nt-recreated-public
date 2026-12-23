#macro compactor_texturepage_width 2048
#macro compactor_texturepage_height 2048

function CustomTexturePageRect(_name, _image, _max_images, _width, _height, _sprite, _is_dynamic) constructor {
	assert(is_numeric(_sprite) && _sprite >= 0, _name)
	
	name = _name
	image_index = _image
	image_number = _max_images
	
	width = _width
	height = _height
	
	sprite = _sprite
	
	dynamic = false
	
	x = 0
	y = 0
	
	// frame background color for debugging purposes
	image_blend = c_white
	
	is_sorted = false
	sort_index = -1
	
	is_cropped = false
	
	crop_l = 0
	crop_t = 0
	crop_r = 0
	crop_b = 0
	
	fully_transparent = false
	
	static get_width = function() {
		return is_cropped ? (crop_r - crop_l) : width
	}
	
	static get_height = function() {
		return is_cropped ? (crop_b - crop_t) : height
	}
	
	static do_sprite_information_processing = function() {
		static _buffer = buffer_create(65_536, buffer_grow, 1)
		
		var _cache_key = $"{name}:{image_index}",
			_info = global.__resourcepack_sprite_frame_props[$ _cache_key]
		
		if (is_struct(_info)) {
			fully_transparent = _info.is_transparency_frame
			
			var _cropping = _info.cropping
			
			if (_cropping.is_cropped) {
				is_cropped = true
				crop_l = _cropping.crop_l
				crop_t = _cropping.crop_t
				crop_r = _cropping.crop_r
				crop_b = _cropping.crop_b
			}
			
			exit
		}
		else _info = {}
		
		sprite_prefetch(sprite)
		
		//
		var _subimage = image_index,
			
			_width = width,
			_height = height,
			
			_surface = surface_create(_width, _height),
			
			_ox = sprite_get_xoffset(sprite),
			_oy = sprite_get_yoffset(sprite),
			
			_size = 4 * _width * _height,
			_width_size = 4 * _width;
		
		//
		surface_set_target(_surface)
		draw_clear_alpha(c_black, 0)
		draw_sprite(sprite, _subimage, _ox, _oy)
		surface_reset_target()
		
		//
		buffer_get_surface(_buffer, _surface, 0)
		
		//
		var _is_transparent = true,
			
			_pixel_index = 0,
			_crop_l = infinity,
			_crop_t = infinity,
			_crop_r = -infinity,
			_crop_b = -infinity
		
		for (var _offset = 0; _offset < _size; _offset += 4) {
			if (buffer_peek(_buffer, _offset + 3, buffer_u8) != 0) {
				var _crop_x = _pixel_index % _width,
					_crop_y = _pixel_index div _width
				
				_crop_l = min(_crop_l, _crop_x)
				_crop_r = max(_crop_r, _crop_x)
				
				_crop_t = min(_crop_t, _crop_y)
				_crop_b = max(_crop_b, _crop_y)
				
				if (_is_transparent) _is_transparent = false
			}
			
			_pixel_index ++
		}
		
		var _is_cropped = (!(_crop_l == infinity || _crop_t == infinity || _crop_r == -infinity || _crop_b == -infinity))
		
		if (!_is_cropped) {
			_crop_l = 0
			_crop_t = 0
			_crop_r = 0
			_crop_b = 0
		}
		else {
			if (_crop_l > 0) _crop_l --
			if (_crop_t > 0) _crop_t --
			_crop_r ++
			_crop_b ++
		}
		
		//
		fully_transparent = _is_transparent
		_info.is_transparency_frame = _is_transparent
		
		//
		is_cropped = _is_cropped
		crop_l = _crop_l
		crop_t = _crop_t
		crop_r = _crop_r
		crop_b = _crop_b
		_info.cropping = {
			crop_l: _crop_l, crop_t: _crop_t,
			crop_r: _crop_r, crop_b: _crop_b,
			is_cropped: _is_cropped
		}
		
		//
		global.__resourcepack_sprite_frame_props[$ _cache_key] = _info
		
		//
		surface_free(_surface)
	}
	
	//
	do_sprite_information_processing()
	
	//
	static get_weight = function() {
		var _h = get_height()
		return get_width() * _h * _h
	}
	
	//
	static to_frame_entry = function(_texturepage_index) {
		if (fully_transparent) {
			return {
				"x": 0,
				"y": 0,
				"w": 0,
				"h": 0,
				"original_width": width,
				"original_height": height,
				"tp": _texturepage_index
			}
		}
		
		if (is_cropped) {
			var _w = get_width(), _h = get_height();
			
			return {
				"x": x,
				"y": y,
				"w": _w,
				"h": _h,
				// this shit was confusing
				"crop_width": _w,
				"crop_height": _h,
				"x_offset": crop_l,
				"y_offset": crop_t,
				"tp": _texturepage_index
			}
		}
		
		return {
			"x": x,
			"y": y,
			"w": get_width(),
			"h": get_height(),
			"tp": _texturepage_index
		}
	}
}

function CustomTexturePageCompactor() constructor {
	rectangles = undefined
	
	static populate_textures = function(_texture_rects) {
		var _count = array_length(_texture_rects)
		
		rectangles = array_create(_count)
		
		array_copy(rectangles, 0, _texture_rects, 0, _count)
	}
	
	static find_tiniest_fit = function(_min_width, _max_height, _from_index = 0) {
		var _rectangles = rectangles,
			_count = array_length(_rectangles),
			
			_result_index = -1,
			_max_width = 0
		
		for(var i = _from_index; i < _count; ++i) {
			var _rectangle = _rectangles[i],
				_w = _rectangle.get_width(),
				_h = _rectangle.get_height()
			
			if (!_rectangle.is_sorted && !_rectangle.fully_transparent
				&& _w < _min_width && _w > _max_width && _h <= _max_height
			) {
				_max_width = _w
				_result_index = i
			}
		}
		
		if (_result_index >= 0) {
			var _result = _rectangles[_result_index]
			array_delete(_rectangles, _result_index, 1)
			array_insert(_rectangles, _from_index, _result)
			return _result
		}
		
		return undefined
	}
	
	static process_texture_pages = function () {
		var _rectangles = rectangles,
			_rectangle_count = array_length(_rectangles),
			_texture_pages = [];
		
		array_sort(_rectangles, function(a, b) {
			var _d = b.get_weight() - a.get_weight()
			if (_d == 0) {
				_d = (b.image_number - a.image_number)
				if (_d == 0) {
					return (a.name > b.name) ? -1 : 1
				}
			}
			return sign(_d)
		})
		
		var _px = 0,
			_py = 0,
			
			_grid_width = compactor_texturepage_width,
			_grid_height = compactor_texturepage_height,
			
			_max_rect_height = 0,
			
			_rectangle_index = 0,
			_skipped_index_start = -1,
			
			_sprite_data = {}
		
		while (_rectangle_index < _rectangle_count) {
			var _rectangle = _rectangles[_rectangle_index]
			
			if (_rectangle.is_sorted) {
				_rectangle_index ++
				continue
			}
			
			var _sprite_name = _rectangle.name,
				
				_width = _rectangle.get_width(),
				_height = _rectangle.get_height(),
				
				_is_transparent = _rectangle.fully_transparent,
				
				_is_present = variable_struct_exists(_sprite_data, _sprite_name),
				
				_all_good = true,
				_cannot_fit_whole = false,
				_new_page_requested = false
			
			if (!_is_transparent) {
				// skip if we can't fit this sprite vertically
				if ((_py + _rectangle.height) >= _grid_height) {
					_new_page_requested = true
					_cannot_fit_whole = true
					_all_good = false
				}
			}
			else {
				// fully transparent frames don't occupy space so they don't need sorting
				_rectangle.sort_index = _rectangle_index
				_rectangle.is_sorted = true
			}
			
			if (_all_good && !_is_transparent) {
				_rectangle.x = _px
				_rectangle.y = _py
				
				_rectangle.sort_index = _rectangle_index
				_rectangle.is_sorted = true
				
				_max_rect_height = max(_height, _max_rect_height)
				
				if ((_px + _width) >= _grid_width) {
					var _leftover = _width - ((_px + _width) - _grid_width),
						_base_rectangle_index = _rectangle_index
					
					for (;;) {
						var _fit = find_tiniest_fit(_leftover, _max_rect_height, _rectangle_index + 1)
						
						if (_fit == undefined) break
						
						_fit.x = _px
						_fit.y = _py
						
						_fit.is_sorted = true
						_fit.image_blend = c_gray
						_fit.sort_index = ++ _rectangle_index
						
						if (variable_struct_exists(_sprite_data, _fit.name)) {
							array_push(_sprite_data[$ _fit.name], _fit)
						}
						else {
							_sprite_data[$ _fit.name] = [ _fit ]
						}
						
						_leftover -= _fit.get_width()
						if (_leftover <= 0) break
						
						_px += _fit.get_width()
					}
					
					if ((_py + _max_rect_height + _height) > _grid_height) {
						_new_page_requested = true
						_cannot_fit_whole = true
						_all_good = false
					}
					else {
						_px = 0
						_py += _max_rect_height
						
						_max_rect_height = _height
						
						if (_py > _grid_height) {
							_rectangle.is_sorted = false
							_skipped_index_start = _base_rectangle_index
							_new_page_requested = true
							_cannot_fit_whole = true
							_all_good = false
						}
						else {
							_rectangle.x = _px
							_rectangle.y = _py
						}
					}
				}
				
				_px += _width
			}
			
			if (_new_page_requested) {
				_sprite_data = {}
				
				array_push(_texture_pages, _sprite_data)
				
				if (_skipped_index_start >= 0) {
					_rectangle_index = _skipped_index_start
					_skipped_index_start = -1
				}
				
				_px = 0
				_py = 0
			}
			else if (_all_good) {
				if (_is_present) {
					array_push(_sprite_data[$ _sprite_name], _rectangle)
				}
				else {
					_sprite_data[$ _sprite_name] = [ _rectangle ]
				}
				_rectangle_index ++
			}
		}
		
		if (variable_struct_get_names(_sprite_data) != 0 && !array_contains(_texture_pages, _sprite_data)) {
			array_push(_texture_pages, _sprite_data)
		}
		
		file_write(game_directory + "texture_pages.json", json_stringify(_texture_pages, true))
		
		return _texture_pages
	}
	
	static write_texturegroup_info_and_textures = function(_texture_pages, _sprite_prefix = undefined) {
		var _grid_width = compactor_texturepage_width,
			_grid_height = compactor_texturepage_height,
			
			_surface = surface_create(_grid_width, _grid_height),
			
			_texture_page_count = array_length(_texture_pages),
			
			_texturegroup_textures = [],
			_texturegroup_sprite_data = {}
		
		#macro debug_render_custom_texturepage_backgrounds false
		#macro debug_texture_text_scale 1
		
		if (debug_render_custom_texturepage_backgrounds) {
			draw_set_font(fntSmaller)
		}
		
		for(var _texturepage_index = 0; _texturepage_index < _texture_page_count; ++_texturepage_index) {
			surface_set_target(_surface)
			draw_clear_alpha(c_black, 0)
			
			var _texturepage_sprites = _texture_pages[_texturepage_index],
				_keys = variable_struct_get_names(_texturepage_sprites)
			
			for(var i = array_length(_keys) - 1; i >= 0; --i) {
				var _key = _keys[i],
					
					_sprite_name = (is_string(_sprite_prefix) ? ($"{_sprite_prefix}{_key}") : _key),
					
					_frames = _texturepage_sprites[$ _key],
					
					_frame_count = array_length(_frames),
					
					_sprite_frames;
				
				if (variable_struct_exists(_texturegroup_sprite_data, _sprite_name)) {
					_sprite_frames = _texturegroup_sprite_data[$ _sprite_name].frames
				}
				else {
					_sprite_frames = array_create(_frame_count, undefined)
				}
				
				for(var j = _frame_count - 1; j >= 0; --j) {
					var _frame = _frames[j], _sprite = _frame.sprite;
					
					if (debug_render_custom_texturepage_backgrounds) {
						draw_set_color(_frame.image_blend)
						draw_rectangle(_frame.x, _frame.y, _frame.x + _frame.width, _frame.y + _frame.height, !_frame.is_sorted)
					}
					
					draw_sprite_part(
						_sprite, _frame.image_index,
						
						_frame.crop_l,
						_frame.crop_t,
						
						_frame.get_width(),
						_frame.get_height(),
						
						_frame.x,
						_frame.y)
					
					if (debug_render_custom_texturepage_backgrounds) {
						//
						if (_frame.is_cropped) {
							draw_set_color(c_red)
							
							draw_rectangle(
								_frame.x + _frame.crop_l, _frame.y + _frame.crop_t,
								_frame.x + _frame.crop_r, _frame.y + _frame.crop_b, true)
							
							draw_set_color(c_white)
						}
						
						//
						var _str = $"{string_trim_start(_sprite_name, [ resourcepack_texturegen_prefix ])}\n{_frame.image_index}"
						
						draw_set_color(c_black)
						draw_text_transformed(_frame.x + 4, _frame.y + 3, _str, debug_texture_text_scale, debug_texture_text_scale, 0)
						draw_text_transformed(_frame.x + 4, _frame.y + 4, _str, debug_texture_text_scale, debug_texture_text_scale, 0)
						draw_text_transformed(_frame.x + 2, _frame.y + 4, _str, debug_texture_text_scale, debug_texture_text_scale, 0)
						draw_text_transformed(_frame.x + 3, _frame.y + 2, _str, debug_texture_text_scale, debug_texture_text_scale, 0)
						draw_text_transformed(_frame.x + 3, _frame.y + 4, _str, debug_texture_text_scale, debug_texture_text_scale, 0)
						draw_text_transformed(_frame.x + 2, _frame.y + 3, _str, debug_texture_text_scale, debug_texture_text_scale, 0)
						
						draw_set_color(c_white)
						draw_text_transformed(_frame.x + 3, _frame.y + 3, _str, debug_texture_text_scale, debug_texture_text_scale, 0)
					}
					
					_sprite_frames[_frame.image_index] = _frame.to_frame_entry(_texturepage_index)
				}
				
				// this seems to be caused by sprites being spread between several texturepages
				// so we should just wait for the first texture entry to insert itself
				if (!is_undefined(_sprite_frames[0])) {
					variable_struct_set(_texturegroup_sprite_data, _sprite_name,
						{
							"width": _sprite_frames[0].w,
							"height": _sprite_frames[0].h,
							"frames": _sprite_frames
						})
				}
			}
			
			surface_reset_target()
			
			var _texture_name = $"{game_directory}/texturepage_{_texturepage_index}.png"
			array_push(_texturegroup_textures, _texture_name)
			surface_save(_surface, _texture_name)
		}
		
		if (debug_render_custom_texturepage_backgrounds) {
			draw_reset_font()
		}
		
		surface_free(_surface)
		
		return {
			textures: _texturegroup_textures,
			sprite_data: _texturegroup_sprite_data
		}
	}
}
