cross = (cross+0.1) mod 2
draw_set_alpha((1-(hp+2)/(max_hp+2))/2)
draw_set_color(c_red)
draw_rectangle(0,0,1024,768,false)
draw_set_alpha(1)
draw_set_color(c_white)

draw_sprite_ext(Spr_r,(8-bullets_left),128,640,8,8,0,c_white,1)
draw_sprite_ext(Spr_weapon,(bullet_type),128,640,8,8,0,c_white,1)