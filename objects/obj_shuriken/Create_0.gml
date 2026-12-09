global.cutscene_lock = true;          // no Z until the whole thing's done
sprite_index = spr_shuriken;
depth = obj_ramb.depth - 1;

shuri_scale = 0.6;                    // the original draws it at 1 (120x180), which dwarfs Ramb: tune to taste
summon_time = 30;                     // frames to pop in
hover_time  = 50;                     // frames it hovers before he throws it
gone_wait   = 40;                     // frames after it leaves before "SUSIE!"
blast_x     = 150;                    // the party's off to the bottom-left

state  = "summon";
t      = 0;
drawn  = true;
spawn_gap = 12;   // px of space between the top of his head and the bottom of the shuriken
x       = obj_ramb.x;
y       = obj_ramb.y - 64 - (sprite_get_height(spr_shuriken) * shuri_scale) / 2 - spawn_gap;
hover_y = y;
image_xscale = 0;
image_yscale = 0;
image_speed  = 0.5;
trail  = [];
glow_a = 0;

ramb_y0 = obj_ramb.y;
hop_y   = 0;
hop_v   = 0;

// boomerang out to the right...
loop_time = 36;      // frames for the swing
loop_out  = 260;     // how far right it swings
loop_up   = 110;     // how high it rises on the way out
loop_back = 0.55;    // how far it curls back (0 = ends at its widest point, 1 = all the way back over Ramb)
loop_drop = 40;      // how far below its start the curl ends

// ...then straight at the party (below him, off to the left)
target_x   = -120;
target_y   = room_height + 80;
aim_speed  = 5;      // starting speed out of the curve
aim_accel  = 0.6;    // speeds up every frame...
aim_max    = 16;     // ...to this
aim_turn   = 0.25;   // how quickly it swings onto the target (1 = instantly)

audio_play_sound(snd_spell_pacify, 5, false);