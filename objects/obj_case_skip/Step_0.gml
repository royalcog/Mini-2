// F2: jump to a case
if (keyboard_check_pressed(vk_f2)) {
    var _n = get_integer("Jump to case:", 1);
    if (_n >= 1) {
        ini_open("case_skip.ini");
        ini_write_real("skip", "target", _n);
        ini_close();
        audio_stop_all();
        reset_globals();
        game_restart();
        exit;
    }
}

// While fast-forwarding: stop once everything before the target case has fully played out
if (global.skip_mode) {
    var _done = variable_global_exists("dialogue_self") && global.dialogue_self >= skip_target - 1;
    var _idle = !instance_exists(obj_textbox) && !global.cutscene_lock && !global.warp_pending;

    // nothing still queued to happen after the last textbox (fades, moves, etc.)
    if (instance_exists(obj_cutscenehandler_midfightattacks)) {
        with (obj_cutscenehandler_midfightattacks) {
            if (array_length(after_textbox_delayed_queue) > 0 || array_length(pending_delayed_queue) > 0) _idle = false;
        }
    }

    settle = (_done && _idle) ? settle + 1 : 0;
    if (settle > 30) {
        global.skip_mode = false;
        game_set_speed(60, gamespeed_fps);
        display_reset(0, vsync_on);
        audio_set_master_gain(0, 1);
        settle = 0;
    }
}