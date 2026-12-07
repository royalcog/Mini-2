// only ever one of these
if (instance_number(obj_case_skip) > 1) { instance_destroy(); exit; }

skip_fps   = 2000;     // speed while fast-forwarding
vsync_on   = true;     // match your Game Options > "Use synchronization to avoid tearing"
settle     = 0;        // frames the "ready to stop" check has held

// read the target written just before the restart (a file survives game_restart, globals may not)
ini_open("case_skip.ini");
skip_target = ini_read_real("skip", "target", 0);
ini_section_delete("skip");
ini_close();

global.skip_target = skip_target;
global.skip_mode   = (skip_target > 1);

if (global.skip_mode) {
    display_reset(0, false);                 // vsync would cap the speed at 60
    game_set_speed(skip_fps, gamespeed_fps);
    audio_set_master_gain(0, 0);
    if (room == rm_menu) room_goto(rm_zero);
}

// put any state the game leaves behind in globals back to how a fresh start has it
reset_globals = function() {
    global.dialogue_self       = 0;
    global.cutscene_lock       = false;
    global.warp_pending        = false;
    global.fight_seq_starting  = false;
    global.fight_seq_ui_done   = false;
    global.ui_sequence_active  = false;
    global.fight_attack_active = false;
    global.hide_face           = false;
    global.textbox_top         = false;
    global.textbox_plat        = false;
};