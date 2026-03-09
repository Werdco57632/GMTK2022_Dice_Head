function button(x,y,func){
	if (point_in_rectangle(mouse_x*3.2,mouse_y*3.2,x-128,y,x+128,y+64)) {
		if (mouse_check_button_released(mb_left)) {
			switch (func) {
				case 0:
					Obj_master.menu_num = 1
					break
				case 1:
					Obj_master.menu_num = 2
					break
				case 2:
					Obj_master.options = true
					break
				case 3:
					game_end()
					break
				case 4:
					Obj_master.menu_num = 0
					break
				case 5:
					room_goto(Room_1)
					break
				case 6:
					room_goto(Room_2)
					break
				case 7:
					room_goto(Room_3)
					break
				case 8:
					Obj_master.menu_num = clamp(Obj_master.menu_num-1,2,14)
					break
				case 9:
					Obj_master.menu_num = clamp(Obj_master.menu_num+1,2,14)
					break
			}
		}
		if (mouse_check_button(mb_left)) {return (c_gray)}
		else {return (c_ltgray)}
	} else {return (c_white)}
}