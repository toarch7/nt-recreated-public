if (instance_exists(GenCont) || UberCont.opt_prtcls) {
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
motion_add(random_angle, random(2))

friction = 0.3
image_speed = 0
image_index = random(5)

image_xscale = 0.7
image_yscale = 0.7
rot = (1 + random(3)) * choose(1, -1)
growspeed = 0.05 + random(0.05)

if (instance_exists(GameCont) && GameCont.underwater) {
	instance_create(x, y, Bubble)
	instance_destroy(id, false)
}