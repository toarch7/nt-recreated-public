if (instance_exists(GenCont) || instance_exists(Spiral) || UberCont.opt_prtcls) {
    instance_destroy()
    exit
}

var _vx = view_xview,
	_vy = view_yview

if (!(x > (_vx - 32) && x < (_vx + view_width + 32)
	&& y > (_vy + 32) && y < (_vy + view_height + 32))
) {
	instance_destroy()
	exit
}

image_angle = random_angle

motion_add(random_angle, random(1) + 0.5)

friction = 0.1
image_speed = 0
image_index = random(5)

image_xscale = 0.8
image_yscale = 0.8
rot = (1 + random(3)) * choose(1, -1)
growspeed = random(0.01) / 2
