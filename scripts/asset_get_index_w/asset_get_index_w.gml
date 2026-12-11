global.__asset_index_cache = undefined

function asset_index_cache_init() {
	global.__asset_index_cache = {}
	
	array_foreach([
		asset_get_ids(asset_sprite),
		asset_get_ids(asset_sound),
	], function(_array) {
		array_foreach(_array, function(_asset) {
			var _name, _type = asset_get_type(_asset);
			
			switch (_type) {
				case asset_sprite:
					_name = sprite_get_name(_asset)
					break
				case asset_sound:
					_name = audio_get_name(_asset)
					break
				default:
					assert(false, "Unhandled asset {0} (type={1})", _asset, _type)
			}
		
			global.__asset_index_cache[$ _name] = _asset
			global.__asset_index_cache[$ string_lower(_name)] = _asset
		})
	})
}

function asset_get_index_w(_asset_name) {
	if (global.__asset_index_cache == undefined) {
		asset_index_cache_init()
	}
	
	return global.__asset_index_cache[$ _asset_name] ?? -1
}
