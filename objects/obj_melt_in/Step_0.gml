t++;
glow_a = scr_fountain_glow(scr_fountain_time());
glow_col = scr_fountain_colour(scr_fountain_time());
fade_in = max(0, fade_in - 1 / fade_time);

if (t == fade_time + 30) global.cutscene_lock = false;   // next case can start