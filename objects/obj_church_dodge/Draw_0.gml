// the fountain's glow: soft, atmospheric light from where the swords stuck
if (glow_a > 0) {
    var _gx = start_x + 10, _gy = land_y;
    var _p  = glow_a * (0.9 + 0.1 * sin(t * 0.04));     // slow breathing
    var _vx = camera_get_view_x(view_camera[0]), _vy = camera_get_view_y(view_camera[0]);
    var _vw = camera_get_view_width(view_camera[0]);
    gpu_set_blendmode(bm_add);

    // faint wash rising from the floor
    var _w = merge_colour(c_black, glow_col, 0.18 * _p);
    draw_rectangle_colour(_vx, _gy - 220, _vx + _vw, _gy + 60, c_black, c_black, _w, _w, false);

    // a soft column of light climbing from the spot
    var _c = merge_colour(c_black, glow_col, 0.22 * _p);
    draw_rectangle_colour(_gx - 70, _vy, _gx, _gy, c_black, _c, _c, c_black, false);
    draw_rectangle_colour(_gx, _vy, _gx + 70, _gy, _c, c_black, c_black, _c, false);

    // big soft bloom, then the core
    draw_ellipse_colour(_gx - 280, _gy - 110, _gx + 280, _gy + 70, merge_colour(c_black, glow_col, 0.35 * _p), c_black, false);
    draw_ellipse_colour(_gx - 120, _gy - 40,  _gx + 120, _gy + 30, merge_colour(c_black, c_white, 0.30 * _p), c_black, false);
    gpu_set_blendmode(bm_normal);
}

// swords: afterimages while falling; once stuck, only the part above the floor shows
var _oy = sprite_get_yoffset(sword_spr);
for (var i = 0; i < array_length(swords); i++) {
    var _s = swords[i];
    if (!_s.stuck) {
        for (var k = 3; k >= 1; k--)
            draw_sprite_ext(sword_spr, 0, _s.x, _s.y - _s.vy * k * 1.5, sword_scale, sword_scale, 0, c_white, 0.35 * (1 - k / 4));
        draw_sprite_ext(sword_spr, 0, _s.x, _s.y, sword_scale, sword_scale, 0, c_white, 1);
    } else {
        var _top = _s.y - _oy * sword_scale;                          // top of the sprite in the room
        var _rows = clamp(floor((_s.land - _top) / sword_scale), 0, sprite_get_height(sword_spr));
        draw_sprite_part_ext(sword_spr, 0, 0, 0, sprite_get_width(sword_spr), _rows,
            _s.x - sprite_get_xoffset(sword_spr) * sword_scale, _top, sword_scale, sword_scale, c_white, 1);
    }
}