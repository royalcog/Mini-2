scale = 2;

head_sprite = spr_ramb_head_happy_front;
head_index  = 0;
body_sprite = spr_ramb_body_front;
body_index  = 0;

tv_reflect = true;   // the TV draws him (with reflection), so his own Draw stays quiet

// Draws both pieces with (_x, _y) at his feet (bottom centre).
// _flip = 1 normal, -1 mirrored downward from _y (for the floor reflection).
draw_char = function(_x, _y, _flip, _col, _alpha) {
    var _s  = scale;
    var _sy = _s * _flip;

    // Offsets are the top-left of each piece in art pixels, relative to his feet.
    // Head goes first so the collar's outline sits over the chin.
    // Body first, head on top (matches Ch3)
    var _parts = [
        [body_sprite, body_index, -11.5, -13],
        [head_sprite, head_index, -13.5, -32]
    ];

    for (var i = 0; i < 2; i++) {
        var _spr = _parts[i][0];
        var _px = _x + _parts[i][2] * _s  + sprite_get_xoffset(_spr) * _s;
        var _py = _y + _parts[i][3] * _sy + sprite_get_yoffset(_spr) * _sy;
        draw_sprite_ext(_spr, _parts[i][1], _px, _py, _s, _sy, 0, _col, _alpha);
    }
};