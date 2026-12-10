// Ramb on the roof above the top platform
obj_ramb.tv_reflect = false;      // no TV here: he draws himself
obj_ramb.face = "front";
obj_ramb.expression = "annoyed";
obj_ramb.possessed = true;

// heavy haze (same as the church)
with (instance_create_depth(0, 0, -14000, obj_dream_overlay)) {
    post_soft        = 0.6;
    post_spread      = 2.2;
    post_glow        = 1.4;
    post_glow_spread = 10;
    post_thresh      = 0.18;
    vignette_alpha   = 0.9;
    mote_alpha       = 0.25;
}

// starts black, then fades in; dialogue is locked until it's visible
with (instance_create_depth(0, 0, -9000, obj_haze_fade)) song = sng_runningsky_echo;
instance_create_depth(0, 0, -9500, obj_glitch_pockets);

// the sunset sky behind everything (between the map's BG layer at 300 and the black Background layer at 400)
instance_create_depth(0, 0, 350, obj_castle_sky);