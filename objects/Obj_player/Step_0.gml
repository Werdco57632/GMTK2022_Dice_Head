if (mouse_x < x) {image_xscale = -1}
else {image_xscale = 1}

var x_move = x+spd*(keyboard_check(ord("D"))-keyboard_check(ord("A")))
var y_move = y+spd*(keyboard_check(ord("S"))-keyboard_check(ord("W")))
if (!collision_rectangle(x_move-8,y_move,x_move+8,y_move,Obj_wall,false,true)) {x = x_move}
if (!collision_rectangle(x_move,y_move-8,x_move,y_move+8,Obj_wall,false,true)) {y = y_move}

x = clamp(x,8,room_width-8)
y = clamp(y,8,room_height-8)

if (mouse_check_button_pressed(mb_left) && bullet_cool <= 0) {
	bullet = instance_create_depth(x-8+b_co[0],y-8+b_co[1],-2,Obj_bullet)
	//bullet.num = dice_1+dice_2
	bullet.charge = 0
	audio_play_sound(Snd_shot,20,false)
}

if (mouse_check_button(mb_left) && bullet_cool <= 0 && bullet_type > 0) {bullet_charge = clamp(bullet_charge+1,0,105)}
if (mouse_check_button_released(mb_left) && bullet_cool <= 0) {
	if (bullet_type == 1 && floor(bullet_charge/30-0.5) > 0) {
		bullet = instance_create_depth(x-8+b_co[0],y-8+b_co[1],-2,Obj_bullet)
		bullet.charge = floor(bullet_charge/30-0.5)
		bullet.bullet_type = 1
		if (bullet.charge > 0) {bullet.speed = 1.5}
		bullets_left--
	}
	if (bullet_type == 2 && floor(bullet_charge/30-0.5) > 0) {
		for (i = 0; i < floor(bullet_charge/30-0.5)*2+1; i++) {
			bullet = instance_create_depth(x-8+b_co[0],y-8+b_co[1],-2,Obj_bullet)
			bullet.direction += (i-floor(bullet_charge/30-0.5))*8
			bullet.charge = 0
			bullet.bullet_type = 2
		}
		bullets_left--
	}
	if (bullet_type == 3 && floor(bullet_charge/30-0.5) > 0) {
		for (i = 0; i < 8; i++) {
			bullet = instance_create_depth(x-8+b_co[0],y-8+b_co[1],-2,Obj_bullet)
			bullet.direction = 45*i
			bullet.image_angle = 45*i
			bullet.speed = floor(bullet_charge/30-0.5)
			bullet.charge = 0
			bullet.bullet_type = 3
		}
		bullets_left--
		audio_play_sound(Snd_shot_big,30,false)
	}
	bullet_charge = 0
	bullet_cool = bc_max
}

if (enemy_cool <= 0) {
	var e_x = 0
	var e_y = 0
	var can_spawn = false
	repeat (16) {
		e_x = irandom_range(0,room_width-16)
		e_y = irandom_range(0,room_height-16)
		if (e_x != clamp(e_x,x-safe_rad,x+safe_rad) && e_y != clamp(e_y,y-safe_rad,y+safe_rad)) {can_spawn = true; break}
	}
	if (can_spawn && irandom_range(1,instance_count) < 100) {instance_create_depth(e_x,e_y,3,Obj_enemy)}
	enemy_cool = ec_max
}

bullet_cool = clamp(bullet_cool-1,0,bc_max)
enemy_cool = clamp(enemy_cool-1,0,ec_max)

inv_frames = clamp(inv_frames-1,0,120)
hp = clamp(hp+1/3600,0,3)
if (hp <= 0 || keyboard_check_released(vk_escape)) {room_goto(Room_menu); audio_stop_all()}

if (bullets_left <= 0) {bullet_type = 0}