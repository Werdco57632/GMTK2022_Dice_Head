with (Obj_player) {
	bullets_left = 8
	bullet_type = irandom_range(1,3)
	image_speed = 1
	alarm_set(0,40)
}
instance_destroy(Obj_item)