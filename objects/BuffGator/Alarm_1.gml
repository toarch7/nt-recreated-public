alarm[1] = 10 + random(10)

scrTarget()

if (!instance_exists(target)) {
	if (random(10) < 1) {
	    motion_add(random_angle, 0.4)
	    walk = 20 + random(10)
	    alarm[1] = walk + 10 + random(30)
	    gunangle = direction
		scrRight(true)
	}
	
	exit
}

if (scrTargetIsVisible(target, 160) && random(2) < 1) {
    alarm[2] = 10
	alarm[1] = 40 + irandom(5)
    gunangle = mcr_target_direction
    instance_create(x, y, AssassinNotice)
	walk = 0
}
else if (random(3) < 1) {
    direction = random_angle
    speed = 0.4
    walk = 40 + random(10)
    gunangle = mcr_target_direction
}

scrRight(true)