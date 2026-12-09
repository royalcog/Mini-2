t++;

switch (state) {
    case "summon":
        // pops in with a little overshoot
        var _k  = min(1, t / summon_time);
        var _c1 = 1.70158, _c3 = _c1 + 1;
        var _e  = 1 + _c3 * power(_k - 1, 3) + _c1 * power(_k - 1, 2);
        image_xscale = shuri_scale * _e;
        image_yscale = shuri_scale * _e;
        y = hover_y + sin(t * 0.1) * 3;
        if (t >= summon_time) { state = "hover"; t = 0; }
    break;

    case "hover":
        y = hover_y + sin(t * 0.1) * 3;
        image_angle = sin(t * 0.15) * 6;
        if (t >= hover_time) {
            state = "loop"; t = 0;
            x0 = x; y0 = y;
            audio_play_sound(snd_heavyswing, 5, false);
        }
    break;

    case "loop": {
        // quadratic curve: out to the right and up, curling back down
        var _k  = min(1, t / loop_time);
        var _e  = 1 - power(1 - _k, 2);                                  // fast out, slowing into the curl
        var _p1x = x0 + loop_out * 1.4,  _p1y = y0 - loop_up * 1.6;      // the curve's pull point
        var _p2x = x0 + loop_out * (1 - loop_back) + 40,  _p2y = y0 + loop_drop;
        var _px = x, _py = y;
        x = sqr(1 - _e) * x0 + 2 * (1 - _e) * _e * _p1x + sqr(_e) * _p2x;
        y = sqr(1 - _e) * y0 + 2 * (1 - _e) * _e * _p1y + sqr(_e) * _p2y;
        image_angle += 10;
        array_push(trail, { x: x, y: y, i: image_index, a: image_angle });
        if (array_length(trail) > 6) array_delete(trail, 0, 1);
        if (_k >= 1) {
            state = "aim"; t = 0;
            aim_dir = point_direction(_px, _py, x, y);   // leaves the curl the way it was already moving
            aim_spd = aim_speed;
        }
    } break;

    case "aim": {
        // swings onto the party and speeds up
        var _want = point_direction(x, y, target_x, target_y);
        aim_dir += angle_difference(_want, aim_dir) * aim_turn;
        aim_spd  = min(aim_max, aim_spd + aim_accel);
        x += lengthdir_x(aim_spd, aim_dir);
        y += lengthdir_y(aim_spd, aim_dir);
        image_angle += 10;
        array_push(trail, { x: x, y: y, i: image_index, a: image_angle });
        if (array_length(trail) > 6) array_delete(trail, 0, 1);
        if (x < -150 || y > room_height + 150) {
            state = "gone"; t = 0;
            drawn = false;
            trail = [];
        }
    } break;

    case "gone":
        if (t >= gone_wait) {
            global.textbox_plat = true;      // Ralsei's line uses the climb's special textbox
            create_textbox("self_21");
            global.dialogue_self = 21;       // so the next Z opens self_22
            state = "talk";
        }
    break;

    case "talk":
        if (!instance_exists(obj_textbox)) {
            global.textbox_plat = false;     // back to the normal box for Ramb/Friend
            state = "blast"; t = 0;
            audio_play_sound(snd_firespell, 5, false);
        }
    break;

    case "blast":
        if (t == 12) {
            audio_play_sound(snd_explosion, 5, false);
            glow_a = 1;
            obj_ramb.expression = "surprised";
            hop_v = -4;               // startled little hop
        }
        if (t > 12) glow_a = max(0, glow_a - 0.02);

        if (hop_v != 0 || hop_y < 0) {
            hop_y += hop_v;
            hop_v += 0.5;
            if (hop_y >= 0) { hop_y = 0; hop_v = 0; }
        }
        obj_ramb.y = ramb_y0 + hop_y;

        if (t >= 90) {
            global.cutscene_lock = false;
            instance_destroy();
        }
    break;
}