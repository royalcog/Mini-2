pockets     = [];
chance      = 30;        // roughly 1-in-this per frame that a new pocket appears
max_pockets = 3;
noise_surf  = -1;

make_noise = function() {
    noise_surf = surface_create(64, 64);
    var _buf = buffer_create(64 * 64 * 4, buffer_fixed, 1);
    for (var i = 0; i < 64 * 64; i++) {
        var _v = irandom(255);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, 255);
    }
    buffer_set_surface(_buf, noise_surf, 0);
    buffer_delete(_buf);
};