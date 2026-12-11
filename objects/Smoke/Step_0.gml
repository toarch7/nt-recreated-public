if (lockstep_stop) exit

image_xscale += growspeed
image_yscale += growspeed

growspeed -= 0.001
image_angle += rot

if (image_xscale < 0) {
	instance_destroy()
}
else if ((current_frame % 10) < timescale && position_meeting(x, y, TopSmall)) {
	instance_destroy()
}