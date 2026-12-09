sil_alpha = (sil_alpha < sil_target) ? min(sil_target, sil_alpha + sil_speed) : max(sil_target, sil_alpha - sil_speed);

// motes drift up
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
for (var i = 0; i < array_length(motes); i++) {
    var _m = motes[i];
    _m.y -= _m.spd;
    _m.x += sin(_m.ph) * 0.15;
    _m.ph += 0.02;
    if (_m.y < -4) { _m.y = _gh + 4; _m.x = random(_gw); }
}

// glitch pockets
if (array_length(pockets) < max_pockets && irandom(chance) == 0) {
    var _w = irandom_range(20, 120);
    var _h = choose(irandom_range(3, 10), irandom_range(10, 30));
    array_push(pockets, {
        x: irandom(_gw - _w), y: irandom(_gh - _h), w: _w, h: _h,
        life: irandom_range(3, 9),
        kind: choose("tear", "tear", "split", "static", "drop"),
        off: choose(-1, 1) * irandom_range(4, 14)
    });
}
for (var i = array_length(pockets) - 1; i >= 0; i--) {
    if (--pockets[i].life <= 0) array_delete(pockets, i, 1);
}

// pockets on Ramb himself, stronger than the general ones
if (ramb_glitch && sil_alpha > 0 && instance_exists(obj_ramb)) {
    var _s    = obj_ramb.scale;
    var _cx   = _gw / 2;
    var _feet = _gh / 2 + 16 * _s;
    if (array_length(rpockets) < ramb_max && irandom(ramb_chance) == 0) {
        var _h = irandom_range(3, 12);
        var _w = irandom_range(30, 70);
        array_push(rpockets, {
            x: round(_cx - _w / 2 + irandom_range(-10, 10)),
            y: irandom_range(_feet - 64, _feet - _h),
            w: _w, h: _h,
            life: irandom_range(2, 6),
            kind: choose("tear", "tear", "split", "split", "static"),
            off: choose(-1, 1) * irandom_range(6, 18),
            big: true
        });
    }
    // now and then the whole figure jumps sideways for a couple of frames
    if (jit_t <= 0 && irandom(40) == 0) {
        jit_x = choose(-1, 1) * irandom_range(2, 5);
        jit_t = irandom_range(2, 4);
    }
}
for (var i = array_length(rpockets) - 1; i >= 0; i--) {
    if (--rpockets[i].life <= 0) array_delete(rpockets, i, 1);
}
if (jit_t > 0 && --jit_t == 0) jit_x = 0;

if (sil_target == 0 && sil_alpha <= 0) instance_destroy();