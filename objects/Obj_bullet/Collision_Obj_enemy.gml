/*
if (other.d3 == num || (Obj_master.easy_mode && other.d_pow == abs(num-7))) {
	instance_destroy(other)
	if (charge <= 0) {instance_destroy(self)}
	if (other.d_pow == 5) {(instance_create_depth(other.x,other.y,10,Obj_item))}
}*/

other.hp--
other.inv_frames = 10
if (instance_exists(other)) {}
else {audio_play_sound(Snd_kill,5,false)}
if (bullet_type <= 0) {instance_destroy(self)}