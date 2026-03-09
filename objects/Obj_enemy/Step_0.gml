switch (d_pow) {
	case 0:
		speed = 1+speed_mod
		direction = point_direction(x,y,Obj_player.x-8,Obj_player.y-8)
		break
	case 1:
		speed = 4+speed_mod
		direction = point_direction(x,y,x_old-8,y_old-8)
		if (charge_cool <= 0) {
			x_old = Obj_player.x
			y_old = Obj_player.y
			charge_cool = cc_max
		}
		charge_cool--
		move_snap(2,2)
		break
	case 2:
		speed = 0
		var x_move = sign(Obj_player.x-x+fake-8)
		var y_move = sign(Obj_player.y-y+fake-8)
		if (x_move == 0 || y_move == 0) {fake = -fake}
		x += x_move
		y += y_move
		break
	case 3:
		speed = 0.5+speed_mod
		direction = point_direction(x,y,Obj_player.x-8+16*sin(pi*wobble),Obj_player.y-8+16*cos(pi*wobble))
		if (wobble < 1) {wobble += wobble_add}
		else {wobble = -1}
		break
	case 4:
		if (irandom_range(0,200) == 0) {
			j = instance_create_depth(x,y,depth,Obj_enemy)
			j.d_pow = 3
			j.d3 = d3
			j.image_index = 3
		}
		break
	case 5:
		break
}

if (Obj_player.x-x > 0) {image_xscale = 1}
else {image_xscale = -1}

if (hp <= 0) {instance_destroy(self)}
depth = 3-inv_frames+depth_mod
speed_mod = 0