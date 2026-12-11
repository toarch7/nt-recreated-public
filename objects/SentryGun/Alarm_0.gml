alarm[0] = 5

if (instance_exists(enemy) || instance_exists(NothingInactive)
	|| instance_exists(VaultStatue) || instance_exists(VenuzTV)
) {
    target = noone

    with (enemy) {
		with (instance_create(x, y, BECOMETARGET)) {
			creator = other.id
		}
    }

    with (NothingInactive) {
	    if (active) {
			with (instance_create(x, y, BECOMETARGET)) {
				creator = other.id
			}
	    }
	}

    with (VaultStatue) {
		with (instance_create(x, y, BECOMETARGET)) {
			creator = other.id
		}
	}

	if (instance_exists(YungVenuzCouch)) {
	    with (VenuzTV) {
			with (instance_create(x, y, BECOMETARGET)) {
				creator = other.id
			}
		}
	}

    with (BECOMETARGET) {
        if (collision_line(x, y, other.x, other.y, Wall, false, false)) {
            instance_destroy()
        }
    }

    if (instance_exists(BECOMETARGET)) {
        target = instance_nearest(x, y, BECOMETARGET).creator
    }

    with (BECOMETARGET) {
		instance_destroy()
	}
	
    if (instance_exists(target)) {
        gunangle = mcr_target_direction

        ammo --

        snd_play(sndEnemyFire)
        snd_play(sndPistol)

        wkick = 4

        with (instance_create(x, y, Shell)) {
            motion_add(other.gunangle + other.right * 100 + random(50) - 25, 2 + random(2))
        }

        with (instance_create(x, y, Bullet1)) {
            motion_add(other.gunangle + random(12) - 6, 16)
            image_angle = direction
            team = other.team
        }

		scr_screenshake(2)
        wkick = 2
    }
}

if (ammo <= 0) instance_destroy()