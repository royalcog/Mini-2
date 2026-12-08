// the fountain carries on from exactly where the church's clock is
var _pos = scr_fountain_time();
fountain = -1;
if (_pos < 19.29) {
    fountain = audio_play_sound(snd_titanfountain, 1, false);
    audio_sound_set_track_position(fountain, _pos);
}
glow_a   = scr_fountain_glow(_pos);
glow_col = make_colour_rgb(170, 200, 255);

// quick fade in
fade_in   = 1;
fade_time = 15;

// the glow melting down in front of him
src_x   = 420;          // under Ramb
src_y   = 440;          // just below his feet
drips   = [];
repeat (18) {
    array_push(drips, {
        dx:   random_range(-70, 70),          // spread across the shaft
        len:  0,                              // starts short, grows (the melt)
        max:  random_range(25, 70),
        grow: random_range(0.6, 1.4),
        w:    choose(2, 2, 4),
        ph:   random(2 * pi)
    });
}
t = 0;
global.cutscene_lock = true;