if lockstep_stop
	exit

if !instance_exists(GenCont) {
	if scrChestOpened() exit
	
	var p = instance_nearest(x, y, Player)

	with other {
	    if headloses > 0 {
	        headloses --
	        max_hp ++
	    }
	}
	
	instance_create(x, y, FXChestOpen)
	
	snd_play(scr_skill_get(mut_second_stomach) ? sndHealthChestBig : sndHealthChest)
	
	with (p) {
		with (instance_create(x, y, HealFX)) {
			sprite_index = (scr_skill_get(mut_second_stomach) ? sprHealGiantFX : sprHealBigFX)
		}
	}
	
	scrPlayerHeal(p, num, true)
	
	instance_destroy()
}

