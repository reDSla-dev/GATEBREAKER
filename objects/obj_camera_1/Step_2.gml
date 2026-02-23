if instance_exists(target)
{

var _target_x = target.x - (width /2)
var _target_y = target.y - (height /2) - offset_y

_target_x = clamp(_target_x,0,room_width - width);
_target_y = clamp(_target_y,0,room_height - height);

cam_x = _target_x
cam_y = _target_y

camera_set_view_pos(view_camera[0],cam_x,cam_y)
// camera_set_view_border(view_camera[0],width /2,borda_v)

//PARALLAX_INICIO
if layer_exists("Bg_ceu_plax_2") or layer_exists("Bg_ceu_plax_2")
{
layer_x("Bg_ceu_plax_2", cam_x * .2)
layer_x("Bg_ceu_plax_1", cam_x * .4)
}





}