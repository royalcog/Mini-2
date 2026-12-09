if (sil_alpha <= 0 || !instance_exists(obj_ramb)) exit;

var _scx    = display_get_gui_width() / 2;
var _feet   = display_get_gui_height() / 2 + 16 * obj_ramb.scale;
var _mid    = _feet - 16 * obj_ramb.scale;
var _breath = 0.8 + sin(current_time / 900) * 0.2;
var _ga     = sil_alpha * sil_glow * _breath;

// soft haze behind him
gpu_set_blendmode(bm_add);
draw_ellipse_colour(_scx - 70, _mid - 90, _scx + 70, _mid + 90,
    merge_colour(c_black, sil_glow_col, 0.35 * _ga), c_black, false);

with (obj_ramb) {
    var _old = face;
    face = other.sil_face;

    // glowing rim
    gpu_set_fog(true, other.sil_glow_col, 0, 0);
    for (var d = 0; d < 8; d++) {
        draw_char(_scx + lengthdir_x(2, d * 45), _feet + lengthdir_y(2, d * 45), 1, c_white, 0.20 * _ga);
        draw_char(_scx + lengthdir_x(4, d * 45), _feet + lengthdir_y(4, d * 45), 1, c_white, 0.08 * _ga);
    }
    gpu_set_blendmode(bm_normal);

    // the silhouette itself
    gpu_set_fog(true, other.sil_col, 0, 0);
    draw_char(_scx, _feet, 1, c_white, other.sil_alpha);
    gpu_set_fog(false, c_white, 0, 0);

    face = _old;
}
gpu_set_blendmode(bm_normal);