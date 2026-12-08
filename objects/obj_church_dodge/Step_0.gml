t++;

// "!" above his head
if (t == exc_at + 1) {
    with (instance_create_depth(obj_ramb.x, obj_ramb.y - 32 * obj_ramb.scale - 26, -200, obj_exc)) {
        image_xscale = 2; image_yscale = 2;
        alarm[0] = 30;
    }
    audio_play_sound(snd_b, 5, false);
}

// phase 1: hurry toward the door
if (t >= hop_at && t < drift_at) {
    var _k = min(1, (t - hop_at) / hop_time);
    var _e = 1 - power(1 - _k, 3);
    obj_ramb.x = round(lerp(start_x, hop_x, _e));
    obj_ramb.y = round(lerp(start_y, hop_y, _e));
}
// phase 2: keep backing slowly toward it
if (t >= drift_at) {
    var _k = min(1, (t - drift_at) / drift_time);
    var _e = _k * _k * (3 - 2 * _k);
    obj_ramb.x = round(lerp(hop_x, goal_x, _e));
    obj_ramb.y = round(lerp(hop_y, goal_y, _e));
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
        }
    }
}

// the first sword hitting: he spins round to face them
if (!turned && hit_count > 0) {
    turned = true;
    obj_ramb.face = "front";
    obj_ramb.expression = "surprised";
}

// the glow, on the fountain's clock
if (variable_global_exists("fountain_clock0")) glow_a = scr_fountain_glow(scr_fountain_time());
if (variable_global_exists("fountain_clock0")) glow_col = scr_fountain_colour(scr_fountain_time());

// through the door once he's there AND the fountain has burst (so you see the glow start here)
var _all_in = (hit_count >= array_length(swords));
if (!done && _all_in && scr_fountain_time() >= 6.6
    && obj_ramb.y <= door_y && obj_ramb.x >= door_x1 && obj_ramb.x <= door_x2) {
    done = true;
    leave_t = 0;
}
if (done) {
    leave_t++;
    if (leave_t >= leave_time) {
        room_goto(rm_two);
    }
}