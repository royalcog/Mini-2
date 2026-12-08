// glow pooling where the swords hit
if (glow_a > 0) {
    var _gx = start_x + 10, _gy = land_y;
    gpu_set_blendmode(bm_add);
    var _p = glow_a * (0.9 + 0.1 * sin(t * 0.2));
    draw_ellipse_colour(_gx - 150, _gy - 40, _gx + 150, _gy + 40, merge_colour(c_black, glow_col, 0.55 * _p), c_black, false);
    draw_ellipse_colour(_gx - 70,  _gy - 18, _gx + 70,  _gy + 18, merge_colour(c_black, c_white,  0.45 * _p), c_black, false);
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