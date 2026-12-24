if (UberCont.opt_prtcls) {
    alarm[0] = 30
    exit
}

alarm[0] = 1 + random(60)

area = GameCont.area

var _xview = view_xview,
	_yview = view_yview,
	
	_width = view_width,
	_height = view_height,
	
	_half_w = _width div 2,
	_half_h = _height div 2

if (area == area_city || UberCont.xmas) {
    instance_create(
		_xview + random(_width * 2) - _half_w,
		_yview + random(_height * 2) - _half_h,
		SnowFlake)
    
	alarm[0] = 2
	
	with (Player) {
		if (!(race == Race.Robot || race == Race.Plant)
			&& (random(50) < 1 || (scr_skill_get(mut_stress) && hp < max_hp && random(max_hp + 2) > 1))
		) {
			with (instance_create(x, y, Breath)) {
                image_xscale = other.right
			}
		}
	}
	
	exit
}
else if (area == area_campfire) {
    with (instance_nearest(_xview + random(_width), _yview + random(_height), Floor)) {
        if (place_meeting(x - 32, y, Floor)
			&& place_meeting(x + 32, y, Floor)
			&& place_meeting(x, y - 32, Floor)
			&& place_meeting(x, y + 32, Floor)
		) {
	        instance_create(x + random(32), y + random(32), WindNight)
	    }
	}
}
else if (area == area_desert) {
    with (instance_nearest(_xview + random(_width), _yview + random(_height), Floor)) {
		if (place_meeting(x - 32, y, Floor)
			&& place_meeting(x + 32, y, Floor)
			&& place_meeting(x, y - 32, Floor)
			&& place_meeting(x, y + 32, Floor)
		) {
			instance_create(x + random(32), y + random(32), Wind)
		}
	}
}
else if (area == area_sewers) {
    alarm[0] = 1 + random(120)

    with (instance_nearest(_xview + random(_width), _yview + random(_height), Floor)) {
        instance_create(x + random(24) + 8, y + random(24) + 8, Drip)
    }
}
else if (area == area_scrapyards) {
    alarm[0] = 1

    repeat (3) {
        instance_create(_xview + random(_width * 2) - _half_w, _yview + random(_height * 2) - _half_h, RainDrop)
    }
}
else if (area == area_caves || area == area_mansion || area == area_cursed_caves || area == area_crib) {
    with instance_nearest(_xview + random(_width), _yview + random(_height), Floor)
    instance_create(x + random(24) + 8, y + random(24) + 8, CaveSparkle)
}
else if (area == area_pizza_sewers) {
    alarm[0] = 1 + random(120)

    with (instance_nearest(_xview + random(_width), _yview + random(_height), Floor)) {
        with (instance_create(x + random(16) + 8, y + random(16) + 8, Drip)) {
            sprite_index = sprCheeseDrip
        }
    }
}
else if (GameCont.underwater) {
	alarm[0] = 30 + random(20)
    
	if (random(4) < 1 && instance_exists(Player)) {
		with (Player) {
		    if (race != Race.Robot) instance_create(x, y, Bubble)
		}
	}
	else {
		with (instance_nearest(_xview + random(_width), _yview + random(_height), Floor)) {
		    instance_create(x + random(32), y + random(32), Bubble)
		}
	}
}
else if (GameCont.area == area_vault) {
	with (instance_nearest(_xview + random(_width), _yview + random(_height), Floor)) {
		if (place_meeting(x - 32, y, Floor)
			&& place_meeting(x + 32, y, Floor)
			&& place_meeting(x, y - 32, Floor)
			&& place_meeting(x, y + 32, Floor)
		) {
	        instance_create(x + random(32), y + random(32), FireFly)
	    }
	}
	
	alarm[0] /= 2
}