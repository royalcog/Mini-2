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
draw_surface_stretched(screen_surf, sx, sy, screen_w * 2, screen_h * 2);

// 2. Frame
draw_self();

// 3. Floor glow, tinted by the screen colour
gpu_set_blendmode(bm_add);
draw_sprite_ext(spr_gameshow_swordroute_tv_glow, 0, x, y + 160, 2, 2, 0, screencolor, screenalpha);
gpu_set_blendmode(bm_normal);

// 4. Optional right-rim occluder
if (draw_rim) draw_sprite_ext(spr_gameshow_tvRim_sidemarker, 0, x + 214, y - 104, 2, 2, 0, c_white, 1);

// 5. Characters standing in front of the TV, with the Ch3 reflection
for (var i = 0; i < array_length(reflect); i++) {
    with (reflect[i]) {
        if (variable_instance_exists(id, "draw_char")) {
            draw_char(x, y,  1, c_white, 1);
            draw_char(x, y, -1, c_black, 0.8);
        } else {
            draw_self();
            draw_sprite_ext(sprite_index, image_index, x, y + 2, image_xscale, image_yscale, image_angle, c_gray, 1);
            draw_sprite_ext(sprite_index, image_index, x, y + sprite_height * 2 - 4, image_xscale, -image_yscale, image_angle, c_black, 0.8);
        }
    }
}

// 6. Black band under the floor (cuts off the glow and reflections)
draw_set_color(c_black);
draw_rectangle(camera_get_view_x(view_camera[0]) - 20, y + 140,
               camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0]) + 20, y + 260, false);
draw_set_color(c_white);