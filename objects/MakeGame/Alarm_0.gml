if (instance_exists(UberCont)) {
    with (UberCont) {
		scrSetViewSize()
	}
	
    instance_destroy()
    room_goto(romGame)
    exit
}

var _check = false

if (os_type == os_android) {
    _check = android_check_storage_permission()
	
    //if _check == os_permission_denied or request_perm {
	if (request_perm) {
		var _str = "The game needs access to read and write files for customization and saving progress." +
				  "\nIt is not strictly necessary if you're just a regular player - you can deny or revoke this permission" +
				  "in the System Preferences in case if you experience problems with your game data.",
			
			_key = "Intro:FilesystemAccess";
		
		if (legacy) {
			_str = "Previous game installation detected. Due to internal API version changes, the game now" +
				  "requires you to provide file a system access permission in order to import your current game progress." +
				  "\n\nYou can do this now and revoke the permission shortly after the game is loaded," +
				  "in case if you don't need to edit your save file."
			
			_key = "Intro:FilesystemAccessV3Update"
		}
		
		message = show_message_async(loc(_key, _str))
		
        request_perm = false
        alarm[0] = -1

        exit
    }
}

if (alarm[0] > 0) exit

if (os_type == os_android && _check) {
    game_directory = "/sdcard/games/com.toncho.nuclearthrone/files/"

    if (!directory_exists(game_directory)) {
        directory_create(game_directory)
    }
}
else {
	game_directory = string_replace_all(game_save_id, "//", "/")
	if (GM_is_sandboxed) game_directory = ""
}

my_player = undefined

with (instance_create(0, 0, UberCont)) {
	scrInitPostGamestart()
}

//
var _info = os_get_info(), _udid;
if (!ds_map_empty(_info)) {
	_udid = scrGenerateUID(_info[? "udid"])
	save_set_value("general", "uid", _udid)
}
ds_map_destroy(_info)

//
randomize()

if (!loading) {
	if (save_get_value("etc", "disclaimer", false)) {
		if (!disclaimer) room_goto(romGame)
	}
	else {
		disclaimer = true
	}
	exit
}

scrVolume()

try {
	instance_create(0, 0, GameCont)
	
	scrSavegameLoad()
	
	with (Player) {
		var _pinst = scr_playerinstance_find(index)
		if (is_struct(_pinst)) _pinst.hp = hp
	}
	
	instance_create(0, 0, SpiralCont)
	instance_create(0, 0, TopCont)
	
	scrLetterbox(true)
    
	depth = UberCont.depth - 1
}
catch(e) {
	/// @loc:token [R:Intro] LoadGameFailure "Failed to load saved run."
    print_exception(loc("R:Intro:LoadGameFailure", "Failed to load saved run."), e)
	event_user(0)
}