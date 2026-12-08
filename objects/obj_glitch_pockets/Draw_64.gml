if (!surface_exists(application_surface) || array_length(pockets) == 0) exit;
if (!surface_exists(noise_surf)) make_noise();

var _k = surface_get_width(application_surface) / display_get_gui_width();   // app surface pixels per GUI pixel

for (var i = 0; i < array_length(pockets); i++) {
    var _p = pockets[i];
    var _sx = _p.x * _k, _sy = _p.y * _k, _sw = _p.w * _k, _sh = _p.h * _k;

    switch (_p.kind) {
        case "tear":     // the strip slides sideways
            draw_surface_part_ext(application_surface, _sx, _sy, _sw, _sh, _p.x + _p.off, _p.y, 1 / _k, 1 / _k, c_white, 1);
        break;

        case "split":    // red and blue pull apart
            var _o = sign(_p.off) * 3;
            gpu_set_colorwriteenable(true, false, false, false);
            draw_surface_part_ext(application_surface, _sx, _sy, _sw, _sh, _p.x - _o, _p.y, 1 / _k, 1 / _k, c_white, 1);
            gpu_set_colorwriteenable(false, false, true, false);
            draw_surface_part_ext(application_surface, _sx, _sy, _sw, _sh, _p.x + _o, _p.y, 1 / _k, 1 / _k, c_white, 1);
            gpu_set_colorwriteenable(true, true, true, true);
        break;

        case "static":   // a burst of snow
            draw_surface_part_ext(noise_surf, irandom(32), irandom(32), min(64, _p.w), min(64, _p.h), _p.x, _p.y,
                _p.w / min(64, _p.w), _p.h / min(64, _p.h), c_white, 0.55);
        break;

        case "drop":     // signal dropout
            draw_set_colour(c_black);
            draw_rectangle(_p.x, _p.y, _p.x + _p.w - 1, _p.y + 1, false);
            draw_set_colour(c_white);
        break;
    }
}