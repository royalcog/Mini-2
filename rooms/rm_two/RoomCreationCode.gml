// Ramb, surprised, at the bottom of the shaft, looking back down at the glow
obj_ramb.tv_reflect = false;
obj_ramb.face = "front";
obj_ramb.expression = "surprised";
obj_ramb.possessed = true;

// same haze as the church
with (instance_create_depth(0, 0, -14000, obj_dream_overlay)) {
    post_soft = 0.6;  post_spread = 2.2;  post_glow = 1.4;  post_glow_spread = 10;
    post_thresh = 0.18;  vignette_alpha = 0.9;  mote_alpha = 0.25;
}
instance_create_depth(0, 0, -9500, obj_glitch_pockets);

// the church melts into this room, the glow lingers below him
instance_create_depth(0, 0, -13000, obj_melt_in);