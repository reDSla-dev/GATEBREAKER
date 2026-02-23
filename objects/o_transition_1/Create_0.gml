
enum states {

OUT,
IN
	
}
state = states.OUT

spr = s_trans_sq;
spr_w = sprite_get_width(spr);
spr_h = sprite_get_height(spr);

//sprites maximos para x
xmax = display_get_gui_width()	/ spr_w
//sprites maximos para y
ymax = display_get_gui_height() / spr_h

//indice maximo
imax = sprite_get_number(spr) 

//setar a image speed
sub_img_index_inc = sprite_get_speed(spr) / room_speed;
sub_image_index = 0;

//cor da transição
col = c_black

target_room = noone	

