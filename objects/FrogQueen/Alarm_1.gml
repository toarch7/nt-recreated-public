alarm[1] = 30 + random(20)

if (ammo > 0) exit

walk = 0

scrTarget()

if (instance_exists(target)) {
	var _vision = (!collision_line(x, y, target.x, target.y, Wall, 0, 0))
	
    if (!_vision) {
        direction = ((mcr_target_direction + random(20)) - 10)
    }
	else {
		direction = random_angle
	}
	
    if (random(4) < 1) {
		alarm[2] = 6 / image_speed
        sprite_index = spr_fire
		image_index = 0
    }
	else {
        walk = 50
		
        if (random(3) < 1 && !_vision) || (point_distance(x, y, target.x, target.y) < 160) {
			var _in_view = (x > view_xview && y > view_yview && x < view_xview + view_width && y < view_yview + view_height)
			
            if (!intro && GameCont.loops == 1 && (_in_view || hp < max_hp * 0.95)) {
                with (MusCont) {
					alarm[2] = 1
				}
				
                scrBossIntro(5)
                intro = true
            }

            walk += 30
            alarm[1] = walk
            ammo = 2 + GameCont.loops
            alarm[2] = 10
        }
    }
} else {
    direction = random_angle
    if (random(8) < 1) walk = 50
}