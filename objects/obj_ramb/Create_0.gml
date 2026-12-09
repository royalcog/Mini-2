scale = 2;

face = "back";        // "front" or "back" (back = facing the TV)
head_index = 0;
body_index = 0;

possessed     = false;
possess_t     = 0;
orbit_count   = 3;        // faces circling his head
orbit_rx      = 30;       // how wide the loop is
orbit_ry      = 10;       // how "tilted" it looks (smaller = flatter)
orbit_speed   = 1.4;      // degrees per frame
orbit_alpha   = 0.55;     // how visible they are (front of the loop)
orbit_scale   = 1;        // face size (1 = small, 2 = Ramb's scale)

// Sprite pairs per facing. Add new expressions here as they come in.
heads = {
    happy:   { front: spr_ramb_head_happy_front,   back: spr_ramb_head_back },
    surprised: { front: spr_ramb_head_surprised, back: spr_ramb_head_back },
	annoyed: { front: spr_ramb_head_annoyed, back: spr_ramb_head_back },
	look_up: { front: spr_ramb_head_surprised, back: spr_ramb_head_back_up },
};
bodies = { front: spr_ramb_body_front, back: spr_ramb_body_back };
expression = "happy";

tv_reflect = true;

tv_reflect = true;   // the TV draws him (with reflection), so his own Draw stays quiet

// Draws both pieces with (_x, _y) at his feet (bottom centre).
// _flip = 1 normal, -1 mirrored downward from _y (for the floor reflection).
draw_char = function(_x, _y, _flip, _col, _alpha) {
    var _s  = scale;
    var _sy = _s * _flip;

    // Offsets are the top-left of each piece in art pixels, relative to his feet.
    // Head goes first so the collar's outline sits over the chin.
    // Body first, head on top (matches Ch3)
    var _set  = heads[$ expression] ?? heads.happy;   // unknown expression -> happy instead of crashing
    var _head = _set[$ face];
    var _body = bodies[$ face];

    // Body first, head on top (same join for front and back)
    var _parts = [
        [_body, body_index, -13.5, -13],
        [_head, head_index, -13.5, -32]
    ];

    for (var i = 0; i < 2; i++) {
        var _spr = _parts[i][0];
        var _px = _x + _parts[i][2] * _s  + sprite_get_xoffset(_spr) * _s;
        var _py = _y + _parts[i][3] * _sy + sprite_get_yoffset(_spr) * _sy;
        draw_sprite_ext(_spr, _parts[i][1], _px, _py, _s, _sy, 0, _col, _alpha);
    }
};