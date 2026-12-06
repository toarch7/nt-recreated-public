/* TODO: NTu101: figure out ultra plasma projectle.
         everything about it is a total larp for now */

if (scr_skill_get(mut_laser_brain)) {
    snd_play_hit_big(sndPlasmaBigExplodeUpg, 0.2)
}

snd_play_hit_big(sndPlasmaUltraExplode, 0.2)

var _ang = random_angle

repeat (4) {
    with (scr_projectile_create(xprevious, yprevious, PlasmaHuge, _ang)) {
        image_angle = direction
    }
	
    _ang += 360 / 4
}

with (scr_damage_create(xprevious, yprevious, PlasmaImpact)) {
	sprite_index = sprPlasmaImpactUltra
}

with (instance_create(x, y, PortalClear)) {
	image_xscale *= 5
	image_yscale *= 5
}
