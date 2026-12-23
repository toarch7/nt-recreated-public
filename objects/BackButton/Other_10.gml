/// @description click!

if scr_network_handle_event(ev_other, ev_user0)
	exit

if (instance_exists(Leaderboards) && !instance_exists(DailyList)) {
	instance_destroy(Leaderboards)
	
    with (instance_create(0, 0, MainMenuButton)) {
		event_user(0)
	}
	
    instance_destroy()
}
else if (instance_exists(PlayButton) || instance_exists(DailyList)) {
	instance_destroy(PlayButton)
	instance_destroy(DailyList)
	
	if (!instance_exists(Leaderboards)) {
	    with (instance_create(0, 0, Logo)) {
			event_perform(ev_alarm, 1)
		}
		
		instance_destroy()
	}
	
	with (Leaderboards) display = 0
}

if instance_exists(Credits) && !instance_exists(GameCont) {
	instance_destroy(Credits)
	instance_destroy(Logo)
	
	with (instance_create(0, 0, MenuOptions)) {
		scrOptionsMenuChangeCategory(OptionCategory.Game)
	}
	
	scrLetterbox(true, 3)
}

if (instance_exists(DailyList)) {
	instance_destroy(DailyList)
}
else if (instance_exists(Menu) && scr_is_authority()) {
	if (!Menu.loadout_open) {
	    scrCleanupSessionInstances()
		
		scr_camera_set_position(0, 0)
		
	    audio_stop_all()
		
		with (instance_create(0, 0, Logo)) {
			event_perform(ev_alarm, 1)
		}
		
	    UberCont.daily_run = false
	    UberCont.weekly_run = false
		global.crownpick = crwn_none
		
		scr_playerinstance_reset(global.index)
		
		instance_destroy(MusCont)
		instance_create(0, 0, MusCont)
		
	    instance_create(0, 0, SpiralCont)
		
	    instance_destroy()
	}
	else {
		with (Menu) {
			loadout_open = false
			gpadmode = false
		}
	}
}
else if instance_exists(ResourcepackManager) {
	if (!ResourcepackManager.show_details || ResourcepackManager.error != "") {
		with (MenuOptions) wait = true
		
		scrOptionsMenuChangeCategory(OptionCategory.Resourcepacks)
		
		instance_destroy(ResourcepackManager)
		
		snd_play(sndClickBack)
	}
	else {
		with (ResourcepackManager) {
			if (screenshot_view) {
				screenshot_view = false
				break
			}
			
			if (downloading) {
				downloading = false
				pack_download = -1
				downloaded = 0
				
				snd_play(sndCrownRandom, 0.7 + random(0.3))
				
				break
			}
			
			screenshots_cleanup()
			show_details = false
		}
		
		snd_play(sndCrownAppear)
	}
	
}
else if (instance_exists(CustomModeMenu)) {
	with (MenuOptions) {
		last_change = current_frame + 3
		scroll_check = true
	}
	
	instance_destroy(CustomModeMenu)
}
else if (instance_exists(MenuOptions)
	&& (!(UberCont.opt_gamepad
		&& MenuOptions.editing_mode)
		|| instance_exists(CoopController))
) {
    with (MenuOptions) {
		back_pressed = true
        event_perform(ev_keypress, vk_backspace)
    }
	
	instance_destroy(CoopMenu)
}
else if (instance_exists(CoopMenu)) {
	instance_destroy(CoopMenu)

    if (instance_exists(CoopController)) {
        instance_destroy(CoopController)
        instance_create(0, 0, CoopMenu)
    }
	else {
        with (instance_create(0, 0, Logo)) {
            event_perform(ev_alarm, 1)
            instance_destroy()
        }

        instance_destroy()
    }
}

if (instance_exists(PauseButton)) {
    with (PauseButton) {
        if (image_index == 3) {
			repeat (2) event_perform(ev_left_release, 0)
		}
    }

    instance_destroy()
}

if (instance_exists(DrawStats)) {
	instance_destroy(DrawStats)
	
	with (instance_create(0, 0, Logo)) {
		event_perform(ev_alarm, 1)
	}
	
	instance_destroy()
}

if (instance_exists(AchievementsMenu)) {
	instance_destroy(AchievementsMenu)
	
	with (instance_create(0, 0, Logo)) {
		event_perform(ev_alarm, 1)
	}
	
    instance_destroy()
}

if (instance_exists(DrawStats) || instance_exists(StatChar)) {
	instance_destroy(DrawStats)
	instance_destroy(StatChar)
    instance_destroy()
}

with (UberCont) gamepad_ui_selection = 0

snd_play(sndClickBack)