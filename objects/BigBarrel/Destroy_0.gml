if (instance_exists(GenCont)) {
	event_inherited()
	exit
}

repeat (40) {
	with (scr_damage_create(x + orandom(1), y + orandom(1), Explosion)) {
		hitid = other.hitid
	}
}

event_inherited()

repeat (14) {
    instance_create(x + orandom(16), y + orandom(16), GroundFlame)
}

snd_play(sndExplosionBigBarrel)