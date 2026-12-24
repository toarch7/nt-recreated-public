event_inherited()

scrDrop(20, 0)

var _dir = random_angle

repeat (8) {
    _dir += 45
    
	with (instance_create(x, y, EnemyBullet2)) {
        motion_add(_dir, 4)
        image_angle = direction
        creator = other.id
        team = other.team
        hitid = other.hitid
    }
	
    with (instance_create(x, y, AcidStreak)) {
        motion_add(_dir, 8)
        image_angle = direction
    }
}

scr_screenshake(10)

repeat (3) {
    with (instance_create(x, y, ExploderExplo)) {
		motion_add(random_angle, random(2) + 2)
	}
}

snd_play(sndFrogExplode)