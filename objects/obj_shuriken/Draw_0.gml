// summon shimmer behind it
if (state == "summon" || state == "hover") {
    var _ga = (state == "summon") ? 1 - t / summon_time : 0.25 + sin(t * 0.2) * 0.1;
    gpu_set_blendmode(bm_add);
    draw_ellipse_colour(x - 40, y - 40, x + 40, y + 40,
        merge_colour(c_black, make_colour_rgb(255, 90, 170), max(0, _ga)), c_black, false);
    gpu_set_blendmode(bm_normal);
}

// red afterimages while it flies
var _n = array_length(trail);
for (var i = 0; i < _n; i++) {
    var _tr = trail[i];
    draw_sprite_ext(sprite_index, _tr.i, _tr.x, _tr.y, image_xscale, image_yscale, _tr.a, c_red, 0.12 * (i + 1) / _n);
}

if (drawn) draw_self();

// the blast, offscreen below: just its light coming up
if (glow_a > 0) {
    gpu_set_blendmode(bm_add);
    draw_ellipse_colour(blast_x - 260, room_height - 120, blast_x + 260, room_height + 200,
        merge_colour(c_black, make_colour_rgb(255, 150, 60), glow_a), c_black, false);
    gpu_set_blendmode(bm_normal);
}