event_inherited()
typ = 1 //0 = normal, 1 = deflectable, 2 = destructable, 3 = deflectable

damage = 100

if (scr_skill_get(mut_laser_brain)) {
	image_xscale += 0.2
	image_yscale += 0.2
}

image_speed = 0.5
sleep(100)
