t++;

// "!" above his head
if (t == exc_at + 1) {
    with (instance_create_depth(obj_ramb.x, obj_ramb.y - 32 * obj_ramb.scale - 26, -200, obj_exc)) {
        image_xscale = 2; image_yscale = 2;
        alarm[0] = 30;
    }
    audio_play_sound(snd_b, 5, false);
}

// phase 1: the quick hop back
if (t >= hop_at && back_at < 0) {
    var _k = min(1, (t - hop_at) / hop_time);
    var _e = 1 - power(1 - _k, 3);
    obj_ramb.x = round(lerp(start_x, hop_x, _e));
    obj_ramb.y = round(lerp(start_y, hop_y, _e));
}

// the swords
if (t >= sword_at) {
    for (var i = 0; i < array_length(swords); i++) {
        var _s = swords[i];
        if (_s.stuck) continue;
        _s.vy = min(sword_max, _s.vy + sword_accel);
        _s.y += _s.vy;
        var _tip = _s.y + (48 - sprite_get_yoffset(sword_spr)) * sword_scale;
        if (_tip >= _s.land + sink) {
            _s.y -= _tip - (_s.land + sink);
            _s.stuck = true;
            hit_count++;
            audio_play_sound(impact_snd, 5, false);
            if (hit_count == 1) global.fountain_clock0 = current_time - 4100;   // the clock starts at 4.1s
            if (hit_count == array_length(swords)) back_at = t + stare;    // all in: stare, then back away
        }
    }
}

// the glow, on the fountain's clock
if (variable_global_exists("fountain_clock0")) glow_a = scr_fountain_glow(scr_fountain_time());

// phase 2: backing into the doorway
if (back_at >= 0 && t >= back_at) {
    var _k = min(1, (t - back_at) / back_time);
    var _e = _k * _k * (3 - 2 * _k);   // smooth
    obj_ramb.x = round(lerp(hop_x, goal_x, _e));
    obj_ramb.y = round(lerp(hop_y, goal_y, _e));
}

// his feet reach the dark doorway: quick fade, carrying the fountain's clock over
if (!done && back_at >= 0 && obj_ramb.y <= door_y && obj_ramb.x >= door_x1 && obj_ramb.x <= door_x2) {
    done = true;
    leave_t = 0;
}
if (done) {
    leave_t++;
    if (leave_t >= leave_time) {
        global.fountain_pos = 4.1 + (current_time - impact_time) / 1000;
        room_goto(rm_two);
    }
}