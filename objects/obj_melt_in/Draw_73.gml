// the fountain's light pouring up from the church below, bathing the alley in its colour
if (glow_a <= 0) exit;
var _vx = camera_get_view_x(view_camera[0]), _vy = camera_get_view_y(view_camera[0]);
var _vw = camera_get_view_width(view_camera[0]), _vh = camera_get_view_height(view_camera[0]);
var _p  = glow_a * (0.9 + 0.1 * sin(t * 0.04));     // slow breathing
var _bx = _vx + src_x, _by = _vy + _vh;              // source: just below the bottom of the screen

// the alley (from rm_two's background): the shaft, and the corridor along its top
var _sx1 = _vx + 380, _sx2 = _vx + 459;              // shaft walls
var _cy1 = _vy + 240, _cy2 = _vy + 280;              // corridor
var _lit  = merge_colour(c_black, glow_col, 0.75 * _p);
var _half = merge_colour(c_black, glow_col, 0.35 * _p);

// 1. "screen" blend: colours the alley's stone without blowing it out
gpu_set_blendmode_ext(bm_inv_dest_colour, bm_one);
draw_rectangle_colour(_sx1, _cy1, _sx2, _by, _half, _half, _lit, _lit, false);                 // shaft: brightest at the bottom
draw_rectangle_colour(_sx2, _cy1, _sx2 + 260, _cy2, _half, c_black, c_black, _half, false);   // corridor, fading away from the shaft

// 2. soft light in the air around it
gpu_set_blendmode(bm_add);
var _w = merge_colour(c_black, glow_col, 0.15 * _p);
draw_rectangle_colour(_vx, _vy + _vh * 0.35, _vx + _vw, _by, c_black, c_black, _w, _w, false);
draw_ellipse_colour(_bx - 300, _by - 240, _bx + 300, _by + 160, merge_colour(c_black, glow_col, 0.35 * _p), c_black, false);
draw_ellipse_colour(_bx - 110, _by - 90,  _bx + 110, _by + 60,  merge_colour(c_black, c_white,  0.25 * _p), c_black, false);

// 3. Ramb catches the light too
if (instance_exists(obj_ramb)) {
    var _ra = 0.3 * _p;
    with (obj_ramb) {
        gpu_set_fog(true, other.glow_col, 0, 0);
        draw_char(x, y, 1, c_white, _ra);
        gpu_set_fog(false, c_white, 0, 0);
    }
}
gpu_set_blendmode(bm_normal);