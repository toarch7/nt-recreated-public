scrBulletHitFX(sprFlakHit)

repeat (16) {
    scr_projectile_create(x, y, Bullet2, random_angle, [ 8, 16 ])
}

sleep(20)

repeat (6) {
    with (instance_create(x, y, Smoke)) {
		motion_add(random_angle, random(3))
	}
}

scr_screenshake(8)

snd_play_hit(sndFlakExplode, 0.2)