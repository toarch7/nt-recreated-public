event_inherited()
typ = 1 //0 = normal, 1 = deflectable, 2 = destructable, 3 = deflectable

damage = 27

if (scr_skill_get(mut_laser_brain)) {
	image_xscale += 0.4
	image_yscale += 0.4
}

image_speed = 0.5
sleep(100)
