t++;
if (audio_is_playing(fountain)) glow_a = scr_fountain_glow(audio_sound_get_track_position(fountain));
fade_in = max(0, fade_in - 1 / fade_time);

for (var i = 0; i < array_length(drips); i++) {
    var _d = drips[i];
    _d.len = min(_d.max, _d.len + _d.grow);
    _d.ph += 0.05;
}

if (t == fade_time + 30) global.cutscene_lock = false;   // next case can start