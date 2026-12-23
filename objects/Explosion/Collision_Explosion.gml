if (object_index == PopoExplosion && other.object_index != PopoExplosion) exit

var _dir = point_direction(other.x + orandom(1), other.y + orandom(1), x, y)

if (other.object_index == SmallExplosion) {
	x += lengthdir_x(6, _dir)
    y += lengthdir_y(6, _dir)
}
else if (other.object_index == PopoExplosion) {
	x += lengthdir_x(16, _dir)
    y += lengthdir_y(16, _dir)
}
else {
	x += lengthdir_x(8, _dir)
    y += lengthdir_y(8, _dir)
}