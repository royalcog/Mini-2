var _fw = sprite_get_width(far)  * scale;
var _nw = sprite_get_width(near) * scale;
far_x  -= far_speed;  if (far_x  <= -_fw) far_x  += _fw;
near_x -= near_speed; if (near_x <= -_nw) near_x += _nw;