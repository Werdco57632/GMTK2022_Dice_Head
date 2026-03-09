depth_mod = random_range(0,1)
speed_mod = 0
font_2 = font_add_sprite_ext(Spr_num,"0123456789",1,1)

d1 = irandom_range(1,6)
d2 = irandom_range(1,6)
d3 = d1+d2
d_pow = abs(d3-7)

image_index = d_pow

//spesifics
if (instance_count > 5 && false) {
	if (d_pow == 3 && instance_nearest(x,y,Obj_enemy).d_pow != 4) {
		repeat (instance_count) {
			i = instance_nearest(irandom_range(0,room_width),irandom_range(0,room_height),Obj_enemy)
			if (i.d_pow == 4) {
				j = instance_create_depth(i.x,i.y,i.depth,Obj_enemy)
				j.d_pow = 3
				j.d3 = d3
				j.image_index = 3
				instance_destroy()
			}
		}
		instance_destroy()
	}
}
wobble = 0
wobble_add = 0.1

fake = -8

x_old = Obj_player.x
y_old = Obj_player.y

cc_max = 120
charge_cool = cc_max
hp = 3
inv_frames = 10