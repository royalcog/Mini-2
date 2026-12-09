t++;
var _fp = fountain_pos();
glow_a   = scr_fountain_glow(_fp);
glow_col = scr_fountain_colour(_fp);
fade_in = max(0, fade_in - 1 / fade_time);

if (t == fade_time + 30) global.cutscene_lock = false;   // next case can start

// it petrifies: same two hits as Part 4, and that's the last thing he hears
if (!petrify_done && sound_t0 >= 0 && _fp >= petrify_at) {
    petrify_done = true;
    audio_play_sound(snd_petrify, 1, false, 0.8, 0, 0.5);
    petrify2_in = 10;   // 5 of Deltarune's frames (30fps) = 10 of ours
}
if (petrify2_in > 0 && --petrify2_in == 0) {
    audio_play_sound(snd_petrify, 1, false, 0.8, 0, 0.45);
}