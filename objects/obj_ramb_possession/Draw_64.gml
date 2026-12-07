// Eye flashes: 3 quick flickers, a gap, then a held glow that fades out under the laugh
var _f = t - flash_start;
var _on = (_f >= 0  && _f < 4)
       || (_f >= 8  && _f < 12)
       || (_f >= 16 && _f < 20)
       || (t >= hold_start);
if (!_on) exit;

var _ea = (t < laugh_at) ? 1 : max(0, 1 - (t - laugh_at) / fade_len);
if (_ea <= 0) exit;
var _s    = instance_exists(obj_ramb) ? obj_ramb.scale : 2;
var _cx   = display_get_gui_width() / 2;
var _feet = display_get_gui_height() / 2 + 16 * _s;

// eye rectangles, from the front head sprite (relative to his feet, art pixels)
var _ly1 = _feet - 23 * _s, _ly2 = _feet - 19 * _s - 1;
var _lx1 = _cx - 3.5 * _s,  _lx2 = _cx - 1.5 * _s - 1;
var _rx1 = _cx + 1.5 * _s,  _rx2 = _cx + 3.5 * _s - 1;

// glow
gpu_set_blendmode(bm_add);
draw_set_alpha(0.25 * _ea);
draw_set_colour(eye_col_l); draw_rectangle(_lx1 - 3, _ly1 - 3, _lx2 + 3, _ly2 + 3, false);
draw_set_colour(eye_col_r); draw_rectangle(_rx1 - 3, _ly1 - 3, _rx2 + 3, _ly2 + 3, false);
draw_set_alpha(0.12 * _ea);
draw_set_colour(eye_col_l); draw_rectangle(_lx1 - 7, _ly1 - 7, _lx2 + 7, _ly2 + 7, false);
draw_set_colour(eye_col_r); draw_rectangle(_rx1 - 7, _ly1 - 7, _rx2 + 7, _ly2 + 7, false);
gpu_set_blendmode(bm_normal);

// the eyes themselves
draw_set_alpha(_ea);
draw_set_colour(eye_col_l); draw_rectangle(_lx1, _ly1, _lx2, _ly2, false);
draw_set_colour(eye_col_r); draw_rectangle(_rx1, _ly1, _rx2, _ly2, false);
draw_set_colour(c_white);