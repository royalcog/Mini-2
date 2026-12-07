var _cam = view_camera[0];
var _vx = camera_get_view_x(_cam);
var _vy = camera_get_view_y(_cam);
var _vw = camera_get_view_width(_cam);
var _vh = camera_get_view_height(_cam);

dark_alpha = lerp(dark_alpha, dark_target, dark_speed);
if (blackout_delay > 0) blackout_delay--;
else blackout = (blackout > blackout_target)
    ? max(blackout_target, blackout - 1 / blackout_frames)
    : min(blackout_target, blackout + 1 / blackout_frames);
if (dark_alpha <= 0.001 && blackout <= 0.001) exit;

// Flicker: slow pulse plus an occasional short dip
var _f = 1;
if (flicker) {
    flicker_t++;
    if (flicker_dip <= 0 && irandom(240) == 0) flicker_dip = irandom_range(3, 7);
    var _dip = (flicker_dip > 0) ? 0.75 : 1;
    if (flicker_dip > 0) flicker_dip--;
    _f = (1 + sin(flicker_t * 0.05) * 0.05) * _dip;
}

_f *= 1 + flare * flare_amount * (1 - blackout);
_f *= lerp(off_light, 1, tv_power);

var _cx = x - _vx;
var _cy = (y - 64) - _vy;

if (!surface_exists(dark_surf)) dark_surf = surface_create(_vw, _vh);
surface_set_target(dark_surf);

// Base light level of the whole room
draw_clear(merge_colour(c_white, dark_col, dark_alpha));

// Light from the TV, added on top
gpu_set_blendmode(bm_add);
var _lc = merge_colour(c_black, merge_colour(c_white, screencolor, light_tint), light_strength * _f);
draw_ellipse_colour(_cx - light_rx, _cy - light_ry, _cx + light_rx, _cy + light_ry, _lc, c_black, false);
draw_ellipse_colour(_cx - light_rx * 0.6, _cy - light_ry * 0.6, _cx + light_rx * 0.6, _cy + light_ry * 0.6, _lc, c_black, false);
draw_sprite_ext(spr_gameshow_swordroute_tv_glow, 0, x - _vx, (y + 160) - _vy, 2, 2, 0, c_white, 0.9 * _f);
gpu_set_blendmode(bm_normal);

// The screen itself stays at full brightness
draw_set_colour(c_white);
draw_set_alpha(1);
draw_rectangle(x - 192 - _vx, y - 208 - _vy, x + 191 - _vx, y + 79 - _vy, false);

// Characters get one even light level, so no light edges cut across them
var _base = merge_colour(c_white, dark_col, dark_alpha);
var _cl   = merge_colour(_base, c_white, char_light * _f);

gpu_set_fog(true, _cl, 0, 0);   // draws sprites as a solid colour
for (var i = 0; i < array_length(reflect); i++) {
    with (reflect[i]) {
        if (variable_instance_exists(id, "draw_char")) {
            draw_char(x - _vx, y - _vy, 1, c_white, 1);
        } else {
            draw_sprite_ext(sprite_index, image_index, x - _vx, y - _vy, image_xscale, image_yscale, image_angle, c_white, 1);
        }
    }
}
gpu_set_fog(false, c_white, 0, 0);

// Blackout: everything goes black except the screen itself
if (blackout > 0) {
    draw_set_colour(c_black);
    draw_set_alpha(blackout);
    draw_rectangle(0, 0, _vw, _vh, false);
    draw_set_alpha(1);

    // The screen opening stays visible (only Eram's text shows on it)
    draw_set_colour(c_white);
    draw_rectangle(x - 192 - _vx, y - 208 - _vy, x + 191 - _vx, y + 79 - _vy, false);

    // Characters overlapping the screen edge: redraw them at their normal light,
    // faded by exactly the same amount as everything else (one pass, not two)
    gpu_set_fog(true, merge_colour(_cl, c_black, blackout), 0, 0);
    for (var i = 0; i < array_length(reflect); i++) {
        with (reflect[i]) {
            if (variable_instance_exists(id, "draw_char")) {
                draw_char(x - _vx, y - _vy, 1, c_white, 1);
            } else {
                draw_sprite_ext(sprite_index, image_index, x - _vx, y - _vy, image_xscale, image_yscale, image_angle, c_white, 1);
            }
        }
    }
    gpu_set_fog(false, c_white, 0, 0);
}

surface_reset_target();

// Multiply the room by the light map
gpu_set_blendmode_ext(bm_dest_colour, bm_zero);
draw_surface(dark_surf, _vx, _vy);
gpu_set_blendmode(bm_normal);
// Ramb's silhouette, centred on screen, glowing, drawn over the darkness/blackout
sil_alpha = (sil_alpha < sil_target)
    ? min(sil_target, sil_alpha + sil_speed)
    : max(sil_target, sil_alpha - sil_speed);

if (sil_alpha > 0 && instance_exists(obj_ramb)) {
    var _scx    = _vx + _vw / 2;
    var _feet   = _vy + _vh / 2 + 16 * obj_ramb.scale;
    var _mid    = _feet - 16 * obj_ramb.scale;
    var _breath = 0.8 + sin(current_time / 900) * 0.2;
    var _ga     = sil_alpha * sil_glow * _breath;

    // soft haze behind him
    gpu_set_blendmode(bm_add);
    draw_ellipse_colour(_scx - 70, _mid - 90, _scx + 70, _mid + 90,
        merge_colour(c_black, sil_glow_col, 0.35 * _ga), c_black, false);

    with (obj_ramb) {
        var _old = face;
        face = other.sil_face;

        // glowing rim: his outline drawn a few pixels out in every direction
        gpu_set_fog(true, other.sil_glow_col, 0, 0);
        for (var d = 0; d < 8; d++) {
            draw_char(_scx + lengthdir_x(2, d * 45), _feet + lengthdir_y(2, d * 45), 1, c_white, 0.20 * _ga);
            draw_char(_scx + lengthdir_x(4, d * 45), _feet + lengthdir_y(4, d * 45), 1, c_white, 0.08 * _ga);
        }
        gpu_set_blendmode(bm_normal);

        // the silhouette itself
        gpu_set_fog(true, other.sil_col, 0, 0);
        draw_char(_scx, _feet, 1, c_white, other.sil_alpha);
        gpu_set_fog(false, c_white, 0, 0);

        face = _old;
    }
    gpu_set_blendmode(bm_normal);
}