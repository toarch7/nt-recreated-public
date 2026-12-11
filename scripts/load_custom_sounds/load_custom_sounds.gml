function load_custom_sounds(_path) {
    var _status = 0

    if (!file_exists(_path + ".nomedia")) {
        var f = file_text_open_write(_path + ".nomedia")
        file_text_write_string(f, "")
        file_text_close(f)
    }
	
	var _list = directory_read(_path + "*.ogg"),
		_count = array_length(_list)
	
    for(var i = 0; i < _count; i ++) {
		var _find = _list[i]
		
        if (_find != "musThemeB.ogg" && string_copy(_find, 1, 7) != "musBoss" && string_copy(_find, 1, 3) == "mus") {
            _find = string_replace(_find, "B.ogg", "b.ogg")
        }

        var _asset = asset_get_index_w(string_replace(_find, ".ogg", ""))

        if (audio_exists(_asset)) {
            var _stream = audio_create_stream(_path + _find)

            if (!_stream) {
                print("!!! Unable to create audio stream for", _find);
                _status = 1
			}
			else {
	            global.custom_sounds[$ string(_asset)] = _stream
	        }
		}
		else {
            print("!!! Unable to find sound in game: ", _find)
            _status = 1
        }
    }

    file_find_close()

    return _status
}