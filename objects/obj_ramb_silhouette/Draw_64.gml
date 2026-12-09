if (sil_alpha <= 0 || !instance_exists(obj_ramb)) exit;

var _gw = display_get_gui_width(), _gh = display_get_gui_height();
if (!surface_exists(sil_surf)) sil_surf = surface_create(_gw, _gh);
if (!surface_exists(noise_surf)) make_noise();

var _scx    = _gw / 2 + jit_x;
var _feet   = _gh / 2 + 16 * obj_ramb.scale;
var _mid    = _feet - 16 * obj_ramb.scale;
var _breath = 0.8 + sin(current_time / 900) * 0.2;
var _ga     = sil_glow * _breath;

// --- build the whole scene on its own surface (full strength; faded when drawn) ---
surface_set_target(sil_surf);
draw_clear(c_black);
gpu_set_colorwriteenable(true, true, true, false);   // keep the surface opaque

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
    draw_char(_scx, _feet, 1, c_white, 1);
    gpu_set_fog(false, c_white, 0, 0);

    face = _old;
}
gpu_set_blendmode(bm_normal);

// motes
draw_set_colour(mote_col);
for (var i = 0; i < array_length(motes); i++) {
    var _m = motes[i];
    draw_set_alpha(0.12 + 0.12 * sin(_m.ph * 3));
    draw_rectangle(round(_m.x), round(_m.y), round(_m.x) + _m.sz - 1, round(_m.y) + _m.sz - 1, false);
}
draw_set_alpha(1);
draw_set_colour(c_white);

// film grain: the static texture tiled at 2x, new offset every frame
var _tw = 128, _th = 128;
var _ox = -irandom(_tw - 1), _oy = -irandom(_th - 1);
for (var gx = _ox; gx < _gw; gx += _tw) {
    for (var gy = _oy; gy < _gh; gy += _th) {
        draw_surface_ext(noise_surf, gx, gy, 2, 2, 0, c_white, grain);
    }
}

gpu_set_colorwriteenable(true, true, true, true);
surface_reset_target();

// --- draw it, faded ---
draw_surface_ext(sil_surf, 0, 0, 1, 1, 0, c_white, sil_alpha);

// --- glitch pockets, cut from the scene itself ---
var _all = array_concat(pockets, rpockets);
for (var i = 0; i < array_length(_all); i++) {
    var _p = _all[i];
    switch (_p.kind) {
        case "tear":     // the strip slides sideways
            draw_surface_part_ext(sil_surf, _p.x, _p.y, _p.w, _p.h, _p.x + _p.off, _p.y, 1, 1, c_white, sil_alpha);
        break;

        case "split":    // red and blue pull apart
            var _o = sign(_p.off) * ((_p[$ "big"] == true) ? 6 : 3);
            gpu_set_colorwriteenable(true, false, false, false);
            draw_surface_part_ext(sil_surf, _p.x, _p.y, _p.w, _p.h, _p.x - _o, _p.y, 1, 1, c_white, sil_alpha);
            gpu_set_colorwriteenable(false, false, true, false);
            draw_surface_part_ext(sil_surf, _p.x, _p.y, _p.w, _p.h, _p.x + _o, _p.y, 1, 1, c_white, sil_alpha);
            gpu_set_colorwriteenable(true, true, true, true);
        break;

        case "static":   // a burst of snow
            draw_surface_part_ext(noise_surf, irandom(32), irandom(32), min(64, _p.w), min(64, _p.h), _p.x, _p.y,
                _p.w / min(64, _p.w), _p.h / min(64, _p.h), c_white, 0.55 * sil_alpha);
        break;

        case "drop":     // signal dropout
            draw_set_colour(c_black);
            draw_set_alpha(sil_alpha);
            draw_rectangle(_p.x, _p.y, _p.x + _p.w - 1, _p.y + 1, false);
            draw_set_alpha(1);
            draw_set_colour(c_white);
        break;
    }
}