if (!tv_reflect) {
    draw_char(x, y, 1, c_white, 1);

    // Friend's face laid over his own, faint and unsteady
    if (possessed) {
        possess_t++;
        var _fa = possess_alpha * (0.75 + 0.25 * sin(possess_t * 0.07)) * ((irandom(40) == 0) ? 0.4 : 1);
        var _hx = x + irandom_range(-1, 1) * ((irandom(12) == 0) ? 1 : 0);
        draw_sprite_ext(spr_friend_lookforward, 1, _hx, y - 23 * scale, scale, scale, 0, c_white, _fa);
    }
}