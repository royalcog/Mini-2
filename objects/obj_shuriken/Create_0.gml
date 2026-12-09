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
x      = obj_ramb.x;
y      = obj_ramb.y - 64 - 50;        // above his head
hover_y = y;
image_xscale = 0;
image_yscale = 0;
image_speed  = 0.5;
trail  = [];
glow_a = 0;

ramb_y0 = obj_ramb.y;
hop_y   = 0;
hop_v   = 0;

audio_play_sound(snd_spell_pacify, 5, false);