t = 0;

// timings (frames)
rush_end    = 36;                         // faces finish rushing into him -> everything goes dark
flash_start = rush_end + 40;              // eyes start flashing after a beat of black
hold_start  = flash_start + 28;           // the final flash that stays on
laugh_at    = hold_start + 25;            // laugh starts while the eyes are still lit
fade_len    = 70;                         // eyes fade out over this, under the laugh
end_at      = laugh_at + fade_len + 60;

// flash sounds: quick flickers rise in pitch, the held one lands lower
snd_flash       = snd_eye_telegraph;
flash_pitches   = [1.0, 1.1, 1.2];
snd_hold        = snd_eye_telegraph;      // try snd_dark_odd or snd_hypnosis for a droning hold
hold_pitch      = 0.8;

eye_col_l = make_color_rgb(255, 242, 0);    // Friend's yellow
eye_col_r = make_color_rgb(255, 174, 201);  // Friend's pink

snd_rush = noone;                           // optional: sound of them rushing in
snd_hit  = noone;                           // optional: the moment they enter him

// The faces rush into him: all visible, collapsing inward, spinning fast
with (obj_friend_circle) {
    fc_set(0, 0, 10, 0.12);
    spin = 6;
    face_max = 0.9;
    fade_in = 0.15;
    for (var i = 0; i < count; i++) { face_on[i] = true; face_t[i] = 9999; }
    max_on = count;
}
if (snd_rush != noone) audio_play_sound(snd_rush, 5, false);