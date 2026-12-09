// the fountain's light carries on from the church's clock; its sound waits for "What the..."
sound_from = 0;   // where in snd_titanfountain to start (seconds): 0 = the very top

fountain_pos = function() {
    if (sound_t0 < 0) return hold_pos;
    return max(hold_pos, sound_from + (current_time - sound_t0) / 1000);
};

fountain_sound_start = function() {
    if (fountain == -1) {
        fountain = audio_play_sound(snd_titanfountain, 1, false);
        audio_sound_set_track_position(fountain, sound_from);
        sound_t0 = current_time;
    }
};
glow_a   = scr_fountain_glow(_pos);
glow_col = make_colour_rgb(170, 200, 255);

// quick fade in
fade_in   = 1;
fade_time = 15;

// the glow melting down in front of him
src_x = 420;   // the light comes up from below the bottom of the shaft, under Ramb
t = 0;
global.cutscene_lock = true;