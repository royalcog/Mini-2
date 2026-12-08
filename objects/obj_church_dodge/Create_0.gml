global.cutscene_lock = true;
t = 0;

// --- timing (frames) ---
exc_at     = 0;     // "!" pops (he's still facing the door)
hop_at     = 24;    // he hurries toward the door
hop_time   = 18;
sword_at   = 34;    // swords start falling behind him
drift_time = 170;   // then he backs slowly the rest of the way
turned     = false;

// --- positions ---
door_x1 = 318;  door_x2 = 546;
door_y  = 255;
start_x = obj_ramb.x;  start_y = obj_ramb.y;
hop_x   = start_x;     hop_y   = start_y - 70;
goal_x  = 432;         goal_y  = 230;
drift_at = hop_at + hop_time;
leave_t    = 0;
leave_time = 12;   // quick fade to black before the room changes

// --- swords ---
sword_spr   = spr_roark_sword2;
sword_scale = 2;
land_y      = start_y + 4;        // where he was standing
sink        = 16;
swords = [];
var _xs = [-84, -42, 0, 42, 84];
for (var i = 0; i < 5; i++) {
    array_push(swords, {
        x: start_x + _xs[i] + 10,
        y: -100 - i * 45,            // staggered: they hit one after another
        land: land_y + choose(-6, 0, 6),
        vy: 0,
        stuck: false
    });
}
sword_accel = 1.4;                   // slower: you see them coming
sword_max   = 34;
impact_snd  = snd_impact;
hit_count   = 0;

// --- the fountain glow (same clock as snd_titanfountain) ---
impact_time = -1;
glow_a      = 0;
glow_col    = make_colour_rgb(170, 200, 255);

done = false;