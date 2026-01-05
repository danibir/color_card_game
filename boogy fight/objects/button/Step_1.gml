state = "inactive"
if mouse_x > bbox_left and mouse_x < bbox_right
and mouse_y > bbox_top and mouse_y < bbox_bottom
{
	state = "hover"
	if mouse_check_button(mb_left)
	{
		state = "active"
	}
	if mouse_check_button_released(mb_left)
	{
		state = "release"
	}
}
switch state
{
	case "inactive":
	image_blend = c_ltgray
	break
	case "hover":
	image_blend = c_white
	break
	case "active":
	image_blend = c_dkgray
	break
}
