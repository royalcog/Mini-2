if (tv_reflect) exit;

possess_t++;
var _hx = x;
var _hy = y - 23 * scale;   // centre of his head

// draws the faces on one side of the loop: behind him (-1) or in front (1)
var _draw_orbit = function(_side, _hx, _hy) {
    for (var i = 0; i < orbit_count; i++) {
        var _a     = possess_t * orbit_speed + i * 360 / orbit_count;
        var _front = dsin(_a) >= 0;               // lower half of the loop = in front of him
        if ((_side == 1) != _front) continue;

        var _depth = 0.5 + 0.5 * dsin(_a);        // 0 at the back, 1 at the front
        var _px = _hx + lengthdir_x(orbit_rx, _a);
        var _py = _hy - lengthdir_y(orbit_ry, _a) + sin(possess_t * 0.06 + i * 2.1) * 4;
        var _s  = orbit_scale * lerp(0.8, 1, _depth);
        var _fa = orbit_alpha * lerp(0.45, 1, _depth) * ((irandom(60) == 0) ? 0.3 : 1);
        var _c  = merge_colour(c_white, c_black, lerp(0.5, 0, _depth));

        draw_sprite_ext(spr_friend_lookforward, 1, round(_px), round(_py), _s, _s, 0, _c, _fa);
    }
};

if (possessed) _draw_orbit(-1, _hx, _hy);   // the ones behind his head
draw_char(x, y, 1, c_white, 1);
if (possessed) _draw_orbit(1, _hx, _hy);    // the ones in front