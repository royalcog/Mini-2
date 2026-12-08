// the fountain's glow pouring up from the church below: soft, atmospheric
if (glow_a <= 0) exit;
var _vx = camera_get_view_x(view_camera[0]), _vy = camera_get_view_y(view_camera[0]);
var _vw = camera_get_view_width(view_camera[0]), _vh = camera_get_view_height(view_camera[0]);
var _p  = glow_a * (0.9 + 0.1 * sin(t * 0.04));     // slow breathing
var _bx = _vx + src_x, _by = _vy + _vh;              // source: just below the bottom of the screen

gpu_set_blendmode(bm_add);

// faint wash over the lower half of the screen, fading upward
var _w = merge_colour(c_black, glow_col, 0.2 * _p);
draw_rectangle_colour(_vx, _vy + _vh * 0.35, _vx + _vw, _by, c_black, c_black, _w, _w, false);

// big soft bloom from below, then the core at the shaft's bottom
draw_ellipse_colour(_bx - 340, _by - 260, _bx + 340, _by + 180, merge_colour(c_black, glow_col, 0.4 * _p), c_black, false);
draw_ellipse_colour(_bx - 130, _by - 110, _bx + 130, _by + 70,  merge_colour(c_black, c_white,  0.3 * _p), c_black, false);

gpu_set_blendmode(bm_normal);