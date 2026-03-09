if (bullet_type == 1) {image_speed = 1; image_xscale = 1+charge/2; image_yscale = 1+charge/2}

if (bullet_type == 1 && round(target_x/16) == round(x/16) && round(target_y/16) == round(y/16)) {
	collisions = ds_list_create()
	collision_rectangle_list(x-charge*8,y-charge*8,x+charge*8,y+charge*8,Obj_enemy,false,true,collisions,false)
	
	if (collision_rectangle(x-charge*8,y-charge*8,x+charge*8,y+charge*8,Obj_enemy,false,true)) {
		for (i = 0; i < ds_list_size(collisions); i++) {
			j = ds_list_find_value(collisions,i)
			if (true || j.d3 == num || (Obj_master.easy_mode && j.d_pow == abs(num-7))) {instance_destroy(j)}
		}
	}
	ds_list_destroy(collisions)
	instance_destroy(self)
	var exe = instance_create_depth(x,y,depth,Obj_explosion)
	exe.image_xscale = charge
	exe.image_yscale = charge
}