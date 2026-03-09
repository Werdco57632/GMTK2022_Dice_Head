if (inv_frames > 0) {var color = $0000AA; inv_frames--}
else {var color = c_white}
draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,color,image_alpha)

draw_set_font(font_2)
//draw_text(x,y,d3)
draw_set_font(Font1)

//if (d3 == Obj_player.dice_1+Obj_player.dice_2 || (Obj_master.easy_mode && d_pow == abs((Obj_player.dice_1+Obj_player.dice_2)-7))) {draw_sprite(Spr_cross,Obj_player.cross,x,y)}