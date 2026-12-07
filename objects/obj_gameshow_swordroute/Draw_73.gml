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