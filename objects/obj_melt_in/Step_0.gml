t++;
var _fp = fountain_pos();
glow_a   = scr_fountain_glow(_fp);
glow_col = scr_fountain_colour(_fp);
fade_in = max(0, fade_in - 1 / fade_time);

if (t == fade_time + 30) global.cutscene_lock = false;   // next case can start