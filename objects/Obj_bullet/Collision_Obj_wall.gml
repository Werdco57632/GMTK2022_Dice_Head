instance_destroy(self)
if (bullet_type == 1) {
	var exe = instance_create_depth(x,y,depth,Obj_explosion)
	exe.image_xscale = charge
	exe.image_yscale = charge
}