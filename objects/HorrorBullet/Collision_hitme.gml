if (instance_is(other, ProtoStatue)) {
    instance_create(x, y, Rad)
    instance_destroy()
	exit
}

if (scr_projectile_generic_hit(true, false)) {
	with (other) raddrop ++
}