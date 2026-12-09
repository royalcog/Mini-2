var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam), _vy = camera_get_view_y(_cam);
var _vw = camera_get_view_width(_cam), _vh = camera_get_view_height(_cam);

// the gradient: it's just horizontal bands, so stretch it to fill the wider view
draw_sprite_ext(sky, 0, _vx, _vy, _vw / sprite_get_width(sky), _vh / sprite_get_height(sky), 0, c_white, 1);

// the two cloud layers, tiled across and drifting left (far behind near)
var _fw = sprite_get_width(far) * scale;
for (var _x = _vx + far_x; _x < _vx + _vw; _x += _fw)
    draw_sprite_ext(far, 0, _x, _vy + cloud_y, scale, scale, 0, c_white, 1);

var _nw = sprite_get_width(near) * scale;
for (var _x = _vx + near_x; _x < _vx + _vw; _x += _nw)
    draw_sprite_ext(near, 0, _x, _vy + cloud_y, scale, scale, 0, c_white, 1);