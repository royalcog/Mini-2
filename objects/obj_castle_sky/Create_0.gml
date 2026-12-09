sky   = spr_castle_clouds_4_new;   // the sunset gradient
far   = spr_castle_clouds_6;       // far clouds
near  = spr_castle_clouds_5;       // near clouds
scale = 2;                         // Deltarune draws these at 2x

// drift: Deltarune moves them 3 and 4 px a frame at 30fps -> half that at our 60
far_speed  = 0.2;    // further back = slower
near_speed = 0.3;
far_x  = 0;
near_x = 0;
cloud_y = 0;                       // nudge both cloud layers up/down