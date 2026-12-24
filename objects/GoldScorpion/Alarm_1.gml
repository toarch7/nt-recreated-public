alarm[1] = 30 + random(10)

scrTarget()

if (!instance_exists(target)) {
	if (random(10) < 1) {
	    motion_add(random_angle, 0.4)
		walk = 10 + random(10)
		alarm[1] = walk + 10 + random(30)
		if (hspeed != 0) right = sign(hspeed)
	}
	
	exit
}

if (scrTargetIsVisible(target, 230) && random(2) < 1) {
    ammo = 20
    walk = 0
    alarm[2] = 1
    snd_play(sndGoldScorpionFire)
    gunangle = mcr_target_direction
    alarm[1] = 20 + random(5)
}

direction = point_direction(target.x, target.y, x, y) + random(120) - 60
speed = 0.4

if (point_distance(x, y, target.x, target.y) < 64) {
    direction = point_direction(target.x, target.y, x, y) + orandom(10)
    walk = 40
}
else if (!ammo) {
	motion_add(mcr_target_direction, 0.3)
	walk = 10 + random(10)
}

if (hspeed != 0) right = sign(hspeed)