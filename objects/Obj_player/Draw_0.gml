if (inv_frames mod 10 >= 5) {var color = c_red}
else {var color = c_white}
draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,color,image_alpha)

var cha = floor(bullet_charge/30-0.5)*8
draw_set_color(c_blue)
if (cha > 0 && bullet_type == 1) {draw_rectangle(mouse_x-cha,mouse_y-cha,mouse_x+cha,mouse_y+cha,true)}
if (cha > 0 && bullet_type == 2) {draw_line(mouse_x-(y-mouse_y)*cha/32,mouse_y+(x-mouse_x)*cha/32,mouse_x+(y-mouse_y)*cha/32,mouse_y-(x-mouse_x)*cha/32)}
if (cha > 0 && bullet_type == 3) {draw_circle(x,y,cha*2,true)}

draw_set_color(c_white)