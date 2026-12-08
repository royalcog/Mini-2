var _p = glow_a * (0.9 + 0.1 * sin(t * 0.15));
gpu_set_blendmode(bm_add);

// soft pool of light in front of him
draw_ellipse_colour(src_x - 110, src_y - 18, src_x + 110, src_y + 40,
    merge_colour(c_black, glow_col, 0.5 * _p), c_black, false);

// light dripping down, wavering
for (var i = 0; i < array_length(drips); i++) {
    var _d  = drips[i];
    var _x  = round(src_x + _d.dx + sin(_d.ph) * 2);
    var _len = _d.len * (0.85 + 0.15 * sin(_d.ph * 1.7));
    var _top = merge_colour(c_black, glow_col, 0.55 * _p);
    draw_rectangle_colour(_x, src_y, _x + _d.w - 1, src_y + _len, _top, _top, c_black, c_black, false);
}
gpu_set_blendmode(bm_normal);