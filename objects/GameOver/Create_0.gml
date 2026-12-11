scrLetterbox(true)

text = loc("GameOver:Text:0", "YOU DID NOT REACH THE NUCLEAR THRONE")

if (GameCont.area == area_palace && GameCont.subarea == GameCont.maxsubarea) {
	text = loc("GameOver:Text:1", "YOU ALMOST REACHED THE NUCLEAR THRONE")
}
else if (GameCont.loops > 0) {
	text = loc("GameOver:Text:3", "THE STRUGGLE CONTINUES")
}

if (GameCont.win) {
    if (instance_exists(Cinematic)) {
        text = loc("GameOver:Text:2", "YOU REACHED THE NUCLEAR THRONE")
    }
	else if (GameCont.area == area_hq && GameCont.subarea == GameCont.maxsubarea) {
        text = loc("GameOver:Text:4", "THE STRUGGLE IS OVER")
    }
}

var _index = 0, _num = 2

repeat (_num) {
	var _px = floor(view_width * 0.5),
		_py = floor(view_height - (_num - _index) * 32)
	
	with (instance_create(
		view_xview + _px, view_yview + _py, PauseButton)
	) {
		gameover_screen_x = _px
		gameover_screen_y = _py
        image_index = _index
		appear = 3 + _index
    }
	
	_index ++
}

if (scrGameIsEventRun()) {
	with (instance_find(PauseButton, 1)) {
		sprite_index = sprGameOverResult
		gameover_screen_y -= 6
		y -= 6
	}
	
	if (!scrGameIsWeeklyRun()) {
	    instance_destroy(instance_find(PauseButton, 0))
	}
	else {
		with (instance_find(PauseButton, 0)) image_index = 1
	}
}

gameovertime = 0
splatimg = 0
death_pos = 0
offsety = 128

image_speed = 0.4

instance_destroy(MobileUI)

if (instance_exists(Credits)) depth = -102

file_delete(savegame_file)