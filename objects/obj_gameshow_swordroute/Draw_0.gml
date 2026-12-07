// Fade the screen colour toward newcolor
if (colorchange > 0) {
    screencolor = merge_color(newcolor, screencolor, colorchange / colorchangetime);
    colorchange--;
}

var sx = x - 192;
var sy = y - 208;

// 1. Screen content, stretched to fill the hole exactly
if (!surface_exists(screen_surf)) screen_surf = surface_create(screen_w, screen_h);
surface_set_target(screen_surf);
draw_clear(c_black);
if (is_callable(screen_draw)) screen_draw(screen_w, screen_h);
surface_reset_target();
var _w = screen_w * 2;
var _h = screen_h * 2;

// RGB split: draw each colour channel separately, red left, blue right
gpu_set_colorwriteenable(true, false, false, false);
draw_surface_stretched(screen_surf, sx - crt_split, sy, _w, _h);
gpu_set_colorwriteenable(false, true, false, false);
draw_surface_stretched(screen_surf, sx, sy, _w, _h);
gpu_set_colorwriteenable(false, false, true, false);
draw_surface_stretched(screen_surf, sx + crt_split, sy, _w, _h);
gpu_set_colorwriteenable(true, true, true, true);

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
    draw_surface_ext(mask_surf, sx, sy, 1, 1, 0, c_white, 1 - blackout);
    gpu_set_blendmode(bm_normal);
}

// 2. Frame
draw_self();

// 3. Floor glow, tinted by the screen colour
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_gameshow_swordroute_tv_glow, 0, x, y + 160, 2, 2, 0, screencolor, screenalpha);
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
        else draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, -image_yscale, image_angle, c_black, 0.8);
    }
}

// then the characters, back to front
for (var i = 0; i < array_length(_chars); i++) {
    with (_chars[i]) {
        if (variable_instance_exists(id, "draw_char")) draw_char(x, y, 1, c_white, 1);
        else draw_self();
    }
}

// 6. Black band under the floor (cuts off the glow and reflections)
draw_set_color(c_black);
draw_rectangle(camera_get_view_x(view_camera[0]) - 20, y + 140,
               camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0]) + 20, y + 260, false);
draw_set_color(c_white);