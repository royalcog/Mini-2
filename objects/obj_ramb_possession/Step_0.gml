t++;

// a sound on each flash
var _f = t - flash_start;
if (_f == 0 || _f == 8) {
    var _snd = audio_play_sound(snd_flash, 5, false);
    audio_sound_set_track_position(_snd, 0.27);   // skip the sound's built-in silence
    audio_sound_pitch(_snd, flash_pitches[_f div 8]);
}
if (t == hold_start) {
    var _snd = audio_play_sound(snd_hold, 5, false);
    audio_sound_set_track_position(_snd, 0.27);
    audio_sound_pitch(_snd, hold_pitch);
}

if (t == rush_end) {
    // they're inside him: faces, silhouette and void effects all gone at once
    with (obj_friend_circle) instance_destroy();
    with (obj_void_atmos) instance_destroy();
    with (obj_gameshow_swordroute) { sil_alpha = 0; sil_target = 0; }
    if (snd_hit != noone) audio_play_sound(snd_hit, 5, false);
}

if (t == laugh_at) audio_play_sound(snd_friendlaugh, 5, false);
if (t == end_at) room_goto(rm_one);   // still black: straight into the church