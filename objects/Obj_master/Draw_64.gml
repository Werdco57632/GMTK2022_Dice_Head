if (room == Room_intro) {
	draw_sprite_ext(Spr_intro,intro_timer/4,0,96,32/15,32/15,0,$FFFFFF,1)
	if (intro_timer < 163) {intro_timer++}
	else {room_goto(Room_menu)}
}

if (keyboard_check_pressed(vk_enter)) {room_goto(Room_menu)}

if (room == Room_menu) {
	if (!audio_is_playing(Mus_menu)) {audio_play_sound(Mus_menu,100,true)}
	
	switch (menu_num) {
		case 0: //main
			draw_sprite_ext(Spr_splash,0,512,32,4,4,0,c_black,1)
			sprite_counter = (sprite_counter+1) mod spc_max
			if (sprite_counter >= 260) {draw_sprite_ext(Spr_player,floor((sprite_counter-260)/5),512,96,4,4,0,c_white,1)}
			else {{draw_sprite_ext(Spr_player,0,512,96,4,4,0,c_white,1)}}
			draw_sprite_ext(Spr_button,0,512,320,4,4,0,button(512,320,0),1)
			draw_sprite_ext(Spr_button,1,512,416,4,4,0,button(512,416,1),1)
			draw_sprite_ext(Spr_button,2,512,512,4,4,0,button(512,512,2),1)
			draw_sprite_ext(Spr_button,3,512,608,4,4,0,button(512,608,3),1)
			draw_set_color(c_white)
			if (options) {draw_sprite_ext(Spr_lol,0,512,512,4,4,0,c_white,1)}
			break
		case 1: //level select
			draw_sprite_ext(Spr_levels,0,512,128,4,4,0,button(512,128,5),1)
			draw_sprite_ext(Spr_levels,1,512,320,4,4,0,button(512,320,6),1)
			draw_sprite_ext(Spr_levels,2,512,512,4,4,0,button(512,512,7),1)
			draw_sprite_ext(Spr_button,4,512,640,4,4,0,button(512,640,4),1)
			break
		default:
			draw_sprite(Spr_help,menu_num-2,512,64)
			draw_sprite_ext(Spr_button,5,64,320,4,4,0,button(192,320,8),1)
			draw_sprite_ext(Spr_button,6,960,320,4,4,0,button(832,320,9),1)
			draw_sprite_ext(Spr_button,4,512,640,4,4,0,button(512,640,4),1)
			break
	}
} else {audio_stop_sound(Mus_menu)}