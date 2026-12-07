// CRT power: on whenever Eram is talking; off right after his last line in the current dialogue
// (unless that line used scr_text_tv_stay_on)
var _cur = false, _ahead = false, _last = -1, _stay = false;
if (instance_exists(obj_textbox)) {
    with (obj_textbox) {
        if (variable_instance_exists(id, "on_tv")) {
            _cur = on_tv[page];
            for (var p = page + 1; p < array_length(on_tv); p++) if (on_tv[p]) { _ahead = true; break; }
            for (var p = 0;        p < page;               p++) if (on_tv[p]) _last = p;
            if (_cur) _stay = tv_stay_on[page];
            else if (_last >= 0) _stay = tv_stay_on[_last];
            if (tv_off_here[page]) other.tv_power_off();
        }
    }
    if (_cur)                               { tv_power = 1; power_target = 1; }  // Eram talking: on
    else if (_last >= 0 && !_ahead && !_stay) tv_power_off();                    // past his last line
}
else if (tv_was_eram && !tv_was_stay) {
    tv_power_off();                                                              // closed on his last line
}
tv_was_eram = _cur;
tv_was_stay = _stay;

tv_power = (tv_power < power_target) ? power_target : max(power_target, tv_power - 1 / power_off_frames);

// Fade the screen colour toward newcolor
if (colorchange > 0) {
    screencolor = merge_color(newcolor, screencolor, colorchange / colorchangetime);
    colorchange--;
}

var sx = x - 192;
var sy = y - 208;

// 1. Screen content
var _w    = screen_w * 2;
var _h    = screen_h * 2;
var _live = 1 - blackout;          // static, scanline and glitches stay hidden in the blackout

flare *= flare_decay;

// Glitch bursts (glitch is set by screen_draw from the tagged words)
if (glitch > 0 && _live > 0.5) {
    if (glitch_burst > 0) glitch_burst--;
    else if (--glitch_cooldown <= 0) {
        glitch_burst    = irandom_range(3, 6);                 // frames of tearing
        glitch_cooldown = irandom_range(20, 60) / glitch;      // stronger = more often
    }
} else {
    glitch_burst = 0;
    glitch_cooldown = 0;
}

if (!surface_exists(screen_surf)) screen_surf = surface_create(screen_w, screen_h);
if (!surface_exists(noise_surf)) tv_make_noise();

static_alpha = lerp(static_alpha, tv_text_showing ? static_talk : static_idle, 0.1);

surface_set_target(screen_surf);
draw_clear(c_black);

// Snow: the static texture at a new random offset every frame (4 copies so it wraps)
var _nx = irandom(screen_w - 1);
var _ny = irandom(screen_h - 1);
var _na = static_alpha * _live * tv_power;
draw_surface_ext(noise_surf, -_nx,            -_ny,            1, 1, 0, c_white, _na);
draw_surface_ext(noise_surf, screen_w - _nx,  -_ny,            1, 1, 0, c_white, _na);
draw_surface_ext(noise_surf, -_nx,            screen_h - _ny,  1, 1, 0, c_white, _na);
draw_surface_ext(noise_surf, screen_w - _nx,  screen_h - _ny,  1, 1, 0, c_white, _na);

// Rolling scanline band
scan_y += scan_speed;
if (scan_y > screen_h + scan_height) scan_y = -scan_height;
var _sc = merge_colour(c_black, c_white, scan_alpha * _live * tv_power);
gpu_set_blendmode(bm_add);
draw_rectangle_colour(0, scan_y - scan_height / 2, screen_w, scan_y, c_black, c_black, _sc, _sc, false);
draw_rectangle_colour(0, scan_y, screen_w, scan_y + scan_height / 2, _sc, _sc, c_black, c_black, false);
gpu_set_blendmode(bm_normal);

// Text and whatever else is on screen
screen_draw(screen_w, screen_h);
surface_reset_target();

// Screen hole is black underneath (what shows when the TV is off)
draw_set_colour(c_black);
draw_rectangle(sx, sy, sx + _w - 1, sy + _h - 1, false);
draw_set_colour(c_white);

if (tv_power >= 1) {
    // Fully on: RGB split, plus torn strips during a glitch burst
    var _split = crt_split + ((glitch_burst > 0) ? glitch * 2 : 0);
    if (glitch_burst > 0) {
        for (var _row = 0; _row < screen_h; _row += 12) {
            var _off = irandom_range(-glitch * 3, glitch * 3);
            tv_draw_channels(_row, 12, sx + _off, _split);
        }
    } else {
        tv_draw_channels(0, screen_h, sx, _split);
    }
}
else if (tv_power > 0) {
    // Turning on or off
    tv_draw_power(sx, sy, _w, _h);
}

// Phosphor mask: every 3rd pixel on a diagonal gets a hint of green
if (crt_mask) {
    if (!surface_exists(mask_surf)) {
        mask_surf = surface_create(_w, _h);
        surface_set_target(mask_surf);
        draw_clear_alpha(c_black, 0);
        draw_set_colour(crt_mask_col);
        for (var yy = 0; yy < _h; yy++) {
            for (var xx = (3 - (yy mod 3)) mod 3; xx < _w; xx += 3) {
                draw_point(xx, yy);
            }
        }
        draw_set_colour(c_white);
        surface_reset_target();
    }
    gpu_set_blendmode(bm_add);
    draw_surface_ext(mask_surf, sx, sy, 1, 1, 0, c_white, _live);
    gpu_set_blendmode(bm_normal);
}

// 2. Frame
draw_self();

// 3. Floor glow, tinted by the screen colour, pulsing with Eram's letters
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_gameshow_swordroute_tv_glow, 0, x, y + 160, 2, 2, 0, screencolor, min(1, screenalpha * (1 + flare * flare_amount)) * lerp(off_light, 1, tv_power));
gpu_set_blendmode(bm_normal);

// 4. Optional right-rim occluder
if (draw_rim) draw_sprite_ext(spr_gameshow_tvRim_sidemarker, 0, x + 214, y - 104, 2, 2, 0, c_white, 1);

// 5. Characters standing in front of the TV, with the Ch3 reflection.
//    Sorted by feet position so whoever's further back (closer to the TV) draws first.
var _chars = [];
for (var i = 0; i < array_length(reflect); i++) {
    with (reflect[i]) array_push(_chars, id);
}
array_sort(_chars, function(a, b) { return a.y - b.y; });

// reflections first, so a reflection never covers someone standing in front of it
for (var i = 0; i < array_length(_chars); i++) {
    with (_chars[i]) {
        if (variable_instance_exists(id, "draw_char")) draw_char(x, y, -1, c_black, 0.8);
        else if (sprite_index >= 0) draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, -image_yscale, image_angle, c_black, 0.8);
    }
}

// then the characters, back to front
for (var i = 0; i < array_length(_chars); i++) {
    with (_chars[i]) {
        if (variable_instance_exists(id, "draw_char")) draw_char(x, y, 1, c_white, 1);
        else if (sprite_index >= 0) draw_self();
    }
}

// 6. Black band under the floor (cuts off the glow and reflections)
draw_set_color(c_black);
draw_rectangle(camera_get_view_x(view_camera[0]) - 20, y + 140,
               camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0]) + 20, y + 260, false);
draw_set_color(c_white);