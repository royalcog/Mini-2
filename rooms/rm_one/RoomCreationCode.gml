// Ramb, possessed, standing in the church facing us
obj_ramb.tv_reflect = false;      // no TV here: he draws himself
obj_ramb.face = "front";
obj_ramb.possessed = true;
obj_ramb.expression = "annoyed";

// heavy haze (the Mini-1 dream filter, turned up)
with (instance_create_depth(0, 0, -14000, obj_dream_overlay)) {
    post_soft        = 0.6;
    post_spread      = 2.2;
    post_glow        = 1.4;
    post_glow_spread = 10;
    post_thresh      = 0.18;
    vignette_alpha   = 0.9;
    mote_alpha       = 0.25;
}

// black, then a slow fade into the haze
with (instance_create_depth(0, 0, -9000, obj_haze_fade)) song = sng_crumblingtower_echo;
instance_create_depth(0, 0, -9500, obj_glitch_pockets);