image_yscale = image_xscale

if (image_xscale <= 0.4) {
	instance_destroy()
}

instance_create(
	random_range(bbox_left - 10, bbox_right + 10),
	random_range(bbox_top - 10, bbox_bottom + 10),
	PlasmaTrail)