sil_alpha    = 0;
sil_target   = 1;
sil_speed    = 0.05;
sil_col      = make_color_rgb(90, 95, 120);    // the silhouette against the black
sil_glow_col = make_color_rgb(110, 130, 210);  // his glow
sil_glow     = 1;
sil_face     = "front";

// static (same feel as the first silhouette)
grain    = 0.05;                               // film grain strength
mote_col = make_color_rgb(150, 160, 210);
motes = [];
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
repeat (45) {
    array_push(motes, {
        x: random(_gw), y: random(_gh),
        spd: random_range(0.08, 0.35),
        ph: random(2 * pi),
        sz: choose(1, 1, 2)
    });
}

// glitching (same as the church)
pockets     = [];
chance      = 30;        // roughly 1-in-this per frame that a new pocket appears
max_pockets = 3;

sil_surf   = -1;
noise_surf = -1;
make_noise = function() {
    noise_surf = surface_create(64, 64);
    var _buf = buffer_create(64 * 64 * 4, buffer_fixed, 1);
    for (var i = 0; i < 64 * 64; i++) {
        var _v = irandom(255);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, 255);
    }
    buffer_set_surface(_buf, noise_surf, 0);
    buffer_delete(_buf);
};

// slow fade out by default (0.006 = about 3 seconds)
// music: only plays while the silhouette is up. fades in with him, fades out with him
song      = sng_insomememory;
song_gain = 1;
song_inst = noone;
if (song != noone) {
    scr_scene_song_start(song, 1500, song_gain);
    song_inst = global.scene_song;
}

// slow fade out by default (0.006 = about 3 seconds); the song fades out over the same time
sil_off = function(_speed = 0.006) {
    sil_target = 0;
    sil_speed  = _speed;
    if (song_inst != noone && global.scene_song == song_inst)
        scr_scene_song_stop(sil_alpha / _speed / game_get_speed(gamespeed_fps) * 1000);
    song_inst = noone;
};

// extra glitching on Ramb himself (off unless turned on)
ramb_glitch = false;
ramb_chance = 6;      // roughly 1-in-this per frame that a pocket lands on him (general ones are 1-in-30)
ramb_max    = 4;      // how many can be on him at once
rpockets    = [];
jit_x       = 0;      // whole-figure jitter
jit_t       = 0;