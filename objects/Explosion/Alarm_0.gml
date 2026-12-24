/// @description Create scorchmark

if (position_meeting(x, y, Floor)) {
	if (object_index != SmallExplosion && object_index != PopoExplosion) {
		instance_create(x, y, Scorch)
	}
}