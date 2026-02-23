

switch(state)
{
	
	case states.OUT:
if (sub_image_index < imax + xmax)
{
sub_image_index += sub_img_index_inc
}
	else
		{
			state = states.IN
			if room_exists(target_room) room_goto(target_room)	
							
		}
break

///////

case states.IN:

//SE O INDICE DA SPR É MAIOR QUE 0
if sub_image_index > 0 {
	
	sub_image_index -= sub_img_index_inc;
	
} else instance_destroy();

break

}