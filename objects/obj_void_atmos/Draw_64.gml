// motes
draw_set_colour(mote_col);
for (var i = 0; i < array_length(motes); i++) {
    var _m = motes[i];
    draw_set_alpha(alpha * (0.12 + 0.12 * sin(_m.ph * 3)));
    draw_rectangle(round(_m.x), round(_m.y), round(_m.x) + _m.sz - 1, round(_m.y) + _m.sz - 1, false);
}
draw_set_alpha(1);
draw_set_colour(c_white);

// film grain, using the TV's static texture: tiled at 2x so it stays fine and crisp
if (instance_exists(obj_gameshow_swordroute) && surface_exists(obj_gameshow_swordroute.noise_surf)) {
    var _ns = obj_gameshow_swordroute.noise_surf;
    var _tw = surface_get_width(_ns) * 2;
    var _th = surface_get_height(_ns) * 2;
    var _ox = -irandom(_tw - 1);
    var _oy = -irandom(_th - 1);
    var _gw = display_get_gui_width(), _gh = display_get_gui_height();
    for (var gx = _ox; gx < _gw; gx += _tw) {
        for (var gy = _oy; gy < _gh; gy += _th) {
            draw_surface_ext(_ns, gx, gy, 2, 2, 0, c_white, grain * alpha);
        }
    }
}