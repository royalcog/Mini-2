// new pocket now and then
if (array_length(pockets) < max_pockets && irandom(chance) == 0) {
    var _gw = display_get_gui_width(), _gh = display_get_gui_height();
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