event_inherited()

if (hspeed != 0) right = sign(hspeed)

var _maxspeed = 1.5 + GameCont.loops * 0.5

if (sprite_index == spr_fire) {
	if ((image_index + image_speed * timescale) >= (sprite_get_number(sprite_index) - 1)) {
		sprite_index = spr_idle
	}
	else {
		_maxspeed = 0
		walk = 0
	}
}

if (speed > _maxspeed) speed = _maxspeed

if (walk) {
    if (sprite_index != spr_hurt) {
        motion_add(direction, 0.6)
    }

    walk -= timescale
}

if (!sndhalfhp && hp < max_hp * 0.5) {
    snd_play(sndBallMamaHalfHP)
    sndhalfhp = true
}

if (!sndlowhp && hp < max_hp * 0.25) {
    snd_play(sndBallMamaLowHP)
    sndlowhp = true
}

if (!instance_exists(Player) && !sndtaunt) {
    if (tauntdelay > 50) {
        snd_play(sndBallMamaTaunt)
        sndtaunt = true
    }

    tauntdelay += timescale
}