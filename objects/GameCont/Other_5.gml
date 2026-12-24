var _race = Race.Random,
	_went_crib = false

if (instance_exists(Player)) {
	same_weapons_for ++
	
	with (Player) {
		if (scr_player_is_local(index)) _race = race
		
		if (scrPlayerUpdateSameWeaponsFor(id)) {
			GameCont.same_weapons_for = 0
		}
	}
}

snd_stop(sndSalamanderFire)
snd_stop(sndSalamanderFireLoop)
snd_stop(sndLightningCannonLoop)
snd_stop(sndEyesLoop)
snd_stop(sndEyesLoopUpg)
snd_stop(sndHorrorLoop)
snd_stop(sndHorrorLoopTB)

fromcrib = false
gonna_oasis = 0
want_oasis = 0
spawn_vans = 0
vans = 0

if (gocrib) {
    gocrib = false
	if (area != area_crib) {
		lastarea = area
		lastsubarea = subarea
	}
    area = area_crib
    subarea = 1
    waypnt[waypoints] = area
    waysub[waypoints] = subarea
    waylps[waypoints] = loops
    waypoints ++
	scrRaceUnlock(Race.Cuz)
	_went_crib = true
}

maxsubarea = scrAreaGetMaxSubarea(area)
finalsubarea = (subarea == maxsubarea)

if (!can_advance_stage) {
	can_advance_stage = true
	exit
}

var _is_secret = (area >= 100)

if (_is_secret && !_went_crib) {
	if (subarea == 1) {
	    if area == area_crib {
	        area = lastarea
	        subarea = lastsubarea
	        fromcrib = true
	    }
		
	    if area == area_jungle {
	        area = area_city
	        subarea = scrAreaGetMaxSubarea(area)
	    }
		
	    if area == area_cursed_caves {
	        area = area_city
	        subarea = 0
	    }
		
	    if area == area_mansion || area == area_oasis {
	        area = area_scrapyards
	        subarea = scrAreaGetMaxSubarea(area)
	    }
		
	    if area == area_pizza_sewers {
	        area = area_scrapyards
	        subarea = 0
	    }
	}
}
else if (!_went_crib && area != area_crib) {
    lastarea = area
    lastsubarea = subarea
}

var _max_subarea = scrAreaGetMaxSubarea(area)
if (subarea >= _max_subarea) {
	if (!_is_secret) {
		if (area < area_palace) {
			#region B-theme
			var _proto = 0
			
			if (crownvisits < 3) with (Player) {
				if (random(1) < 0.05 || hp <= 1) {
			        _proto = true
				}
			}
			
			if (!loops && (area == area_desert || area == area_palace)) _proto = false
			
			proto = _proto
			#endregion
			
		    area ++
			
		    if area == area_caves && scrPlayerCountCursed(all) {
		        area = area_cursed_caves
		    }
		}
		else {
		    loops ++
			area = area_campfire
			
		    scrAchievementUnlock(Achievement.GAME_LOOPED)
			
			if (!scrGameIsCustomMode()) {
			    UberCont.ctot_loop[_race] ++
				
			    if (loops > UberCont.cbst_loop[_race]) {
					UberCont.cbst_loop[_race] = loops
				}
				
				scrUnlocksWinOrLoop()
			}
		}

		subarea = 1
	}
}
else subarea ++

hard += scrGameIsHardmode() ? 2 : 1

waypnt[waypoints] = area
waysub[waypoints] = subarea
waylps[waypoints] = loops
waypoints ++

if instance_exists(Player) {
	if (instance_exists(WeaponChest) || instance_exists(BigWeaponChest)) && !(area == 1 && subarea == 1) {
	    nochest ++
	}
	
	if instance_exists(RadChest) || instance_exists(RadChestBig) || instance_exists(RadMaggotChest) {
		noradch ++
	}
	else noradch = 0
}

if scrGameIsHardmode() && _race == Race.Chicken && area == area_sewers {
    scrRaceUnlockSkin(Race.Chicken, SkinLetter.B)
}

if (loops >= 2 && !UberCont.hardgot && !scrGameIsCustomMode()) {
    save_set_value("etc", "hard", true)
	
	scrShowUnlockPopup(
		loc("Unlock:Hardmode:1", "@wHARD MODE UNLOCKED"),
		loc("Unlock:Hardmode:2", "@sFOR REACHING LOOP 2"))
	
    scrAchievementUnlock(Achievement.GO_HARD)
	
    UberCont.hardgot = true
	scrSave()
}

maxsubarea = scrAreaGetMaxSubarea(area)
finalsubarea = (subarea == maxsubarea)
