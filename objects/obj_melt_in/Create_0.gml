// the fountain's light holds where the church left it; its sound starts at the burst, right as Ramb gets cut off
hold_pos   = scr_fountain_time();   // where the light is when we arrive
sound_from = 6.45;                  // the moment the fountain is created in snd_titanfountain
sound_t0   = -1;                    // -1 = sound hasn't started yet
fountain   = -1;

fountain_pos = function() {
    if (sound_t0 < 0) return hold_pos;                        // before "What the": hold
    return sound_from + (current_time - sound_t0) / 1000;    // after: locked to the sound
};

fountain_sound_start = function() {
    if (fountain == -1) {
        fountain = audio_play_sound(snd_titanfountain, 1, false);
        audio_sound_set_track_position(fountain, sound_from);
        sound_t0 = current_time;
    }
};
glow_a   = scr_fountain_glow(hold_pos);
glow_col = make_colour_rgb(170, 200, 255);

// quick fade in
fade_in   = 1;
fade_time = 15;

// the glow melting down in front of him
src_x = 420;   // the light comes up from below the bottom of the shaft, under Ramb
t = 0;
global.cutscene_lock = true;

// the petrify, as usual: nothing after it (too high up for Ramb to hear)
petrify_at   = 19.3;    // on the fountain clock, same as Part 4
petrify_done = false;
petrify2_in  = -1;      // countdown to the second hit