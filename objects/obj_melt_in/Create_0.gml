// the fountain's light carries on from the church's clock; its sound waits for "What the..."
var _pos = scr_fountain_time();
fountain = -1;
glow_a   = scr_fountain_glow(_pos);
glow_col = scr_fountain_colour(_pos);

// starts the Titan sound at wherever the scene's clock is now
fountain_sound_start = function() {
    var _p = scr_fountain_time();
    if (fountain == -1 && _p < 19.29) {
        fountain = audio_play_sound(snd_titanfountain, 1, false);
        audio_sound_set_track_position(fountain, _p);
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