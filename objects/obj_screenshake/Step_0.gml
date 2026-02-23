if (treme != 0.1)
{
	
	var _x = random_range(-treme,treme)
	
	view_set_xport(view_current,_x)
	
}
else
{
treme = 0
	view_set_xport(view_current,0)
}

treme = lerp(treme,0,.1)