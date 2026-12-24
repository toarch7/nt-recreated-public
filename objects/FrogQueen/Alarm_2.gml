// egg production
if (ammo > 0) {
    if (instance_number(Exploder) + instance_number(SuperFrog) * 2 < 8) {
        instance_create(x, y, FrogEgg)
    }
    if ((-- ammo) > 0) alarm[2] = 10
}
else {
	// hawk the tuah
	scrTarget()
	if (instance_exists(target)) {
		var _direction = mcr_target_direction
		scr_projectile_create(x, y, MomProjectile, _direction, 4)
		snd_play_gun(sndBallMamaFire, 0)
	}
}