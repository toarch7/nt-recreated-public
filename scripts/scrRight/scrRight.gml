function scrRight(_check_gunangle) {
	gml_pragma("forceinline")
    right = ((_check_gunangle)
		? ((gunangle > 270 || (gunangle > 0 && gunangle < 90)) ? 1 : -1)
		: (hspeed == 0 ? right : sign(hspeed)));
}