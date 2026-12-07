image_xscale = 2;
image_yscale = 2;

// Center in the view (Ch3's layout is centered on a 640x480 view)
var cam = view_camera[0];
x = floor(camera_get_view_x(cam) + camera_get_view_width(cam) / 2);
y = floor(camera_get_view_y(cam) + camera_get_view_height(cam) / 2);

// Screen hole (native res 192x144, drawn at 2x)
screen_w = 192;
screen_h = 144;
screen_surf = -1;

// Glow, same behaviour as Ch3
screencolor = make_color_rgb(150, 175, 255);   // cool CRT blue-white
newcolor = screencolor;
screenalpha = 0.5;
colorchange = 0;
colorchangetime = 5;
char_light = 0.35;   // how lit characters are: 0 = as dark as the room, 1 = full brightness

draw_rim = false;          // only needed if something slides out past the right edge of the screen
reflect = [];              // instances that get the Ch3 floor reflection (set in room creation code)

tv_set_color = function(_col, _time = 5) {
    newcolor = _col;
    colorchangetime = _time;
    colorchange = _time;
};

// Room darkness (lights off, TV is the only light)
dark_surf      = -1;
dark_col       = make_color_rgb(20, 22, 40);   // the colour the room sinks toward (blue-black)
dark_alpha     = 0.75;                         // 0 = lights on, 1 = fully dark
dark_target    = 0.75;
dark_speed     = 0.02;

light_rx       = 340;                          // size of the light pool around the screen
light_ry       = 260;
light_strength = 0.6;                          // brightness of the pool
light_tint     = 0.35;                         // how much the pool takes the screen's colour

flicker     = true;
flicker_t   = 0;
flicker_dip = 0;

tv_set_dark = function(_target, _speed = 0.02) {
    dark_target = _target;
    dark_speed  = _speed;
};

// Eram's text on the screen
eram_text   = "";     // manual text, shown when no "eram" textbox line is active
eram_y      = 16;     // top of the text block, in screen pixels (screen is 192x144)
eram_margin = 12;     // left/right margin, screen pixels
eram_col    = c_white;
eram_scale  = 0.25;   // fnt_8bit at size 27 -> 1 font pixel per screen pixel
tv_was_eram = false;   // was the textbox on an Eram line last frame?
tv_was_stay = false;   // did last frame's Eram line say to keep the screen on?

// Screen life
tv_text_showing = false;

static_idle  = 0.10;   // snow strength with nothing on screen
static_talk  = 0.04;   // snow strength while text is showing
static_alpha = static_idle;
noise_surf   = -1;

scan_y      = 0;       // rolling scanline (screen pixels)
scan_speed  = 0.35;
scan_height = 28;
scan_alpha  = 0.07;

flare        = 0;      // light pulse from Eram's letters
flare_amount = 0.35;   // how strong each pulse is
flare_decay  = 0.82;   // how fast it dies down
last_shown   = 0;

glitch           = 0;  // strength of the glitch right now (set by tagged words)
glitch_burst     = 0;
glitch_cooldown  = 0;
glitch_linger    = 0;  // frames the tearing keeps going after a glitch word finishes
tv_glitch_ranges = [];
// per-letter shake for glitched words (same as the textbox's shake_text)
tv_shake_timer = [];
tv_shake_dir   = [];

// CRT look (measured from Ch3)
crt_split    = 1;                          // RGB fringe in room pixels: red shifts left, blue shifts right
crt_mask     = true;                       // faint diagonal phosphor pattern
crt_mask_col = make_color_rgb(0, 13, 0);
mask_surf    = -1;

// Full blackout (only the TV text shows)
blackout        = 1;
blackout_target = 1;
blackout_frames = 150;   // how long a fade takes (60 = 1 second)

tv_fade_in = function(_frames = 150) {
    tv_power = 1;              // screen is simply on again, no power-on animation
    power_target = 1;
    blackout_frames = _frames;
    blackout_target = 0;
};

tv_fade_out = function(_frames = 90) {
    blackout_delay  = (power_target == 1) ? power_off_frames : 0;   // only wait if it's still on
    tv_power_off();
    blackout_frames = _frames;
    blackout_target = 1;
};

// Wrap the full line up front so words never jump lines while typing.
// Every space/newline it splits on counts as 1 character, so typed counts stay in sync.
tv_wrap = function(_str, _maxw) {
    var _paras = string_split(_str, "\n");
    var _lines = [];
    for (var p = 0; p < array_length(_paras); p++) {
        var _words = string_split(_paras[p], " ");
        var _line = "";
        for (var i = 0; i < array_length(_words); i++) {
            var _try = (i == 0) ? _words[i] : _line + " " + _words[i];
            if (i > 0 && string_width(_try) * eram_scale > _maxw) {
                array_push(_lines, _line);
                _line = _words[i];
            } else {
                _line = _try;
            }
        }
        array_push(_lines, _line);
    }
    return _lines;
};

// One static texture, made once and shifted around every frame
tv_make_noise = function() {
    noise_surf = surface_create(screen_w, screen_h);
    var _buf = buffer_create(screen_w * screen_h * 4, buffer_fixed, 1);
    for (var i = 0; i < screen_w * screen_h; i++) {
        var _v = irandom(255);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, _v);
        buffer_write(_buf, buffer_u8, 255);
    }
    buffer_set_surface(_buf, noise_surf, 0);
    buffer_delete(_buf);
};

// Draws rows _top.._top+_rows of the screen at room x _x, with the RGB split
tv_draw_channels = function(_top, _rows, _x, _split) {
    var _yy = (y - 208) + _top * 2;
    gpu_set_colorwriteenable(true, false, false, false);
    draw_surface_part_ext(screen_surf, 0, _top, screen_w, _rows, _x - _split, _yy, 2, 2, c_white, 1);
    gpu_set_colorwriteenable(false, true, false, false);
    draw_surface_part_ext(screen_surf, 0, _top, screen_w, _rows, _x,          _yy, 2, 2, c_white, 1);
    gpu_set_colorwriteenable(false, false, true, false);
    draw_surface_part_ext(screen_surf, 0, _top, screen_w, _rows, _x + _split, _yy, 2, 2, c_white, 1);
    gpu_set_colorwriteenable(true, true, true, true);
};

// What's on the screen: Eram's text, typed in step with the textbox
screen_draw = function(w, h) {
    var _full  = eram_text;
    var _shown = string_length(_full);
    var _gw    = [];

    // Follow the textbox when it's on an "eram" page
    if (instance_exists(obj_textbox)) {
        with (obj_textbox) {
            if (variable_instance_exists(id, "on_tv") && on_tv[page]) {
                _full  = text[page];
                _shown = ceil(text_cutoff[page] != noone ? min(draw_char, text_cutoff[page]) : draw_char);
                if (variable_instance_exists(id, "glitch_words")) _gw = glitch_words[page];
            }
        }
    }
    tv_glitch_ranges = _gw;

    // Glitch while a tagged word is typing, then linger a moment
    var _active = 0;
    for (var g = 0; g < array_length(_gw); g++) {
        if (_shown >= _gw[g].s && _shown <= _gw[g].e + 1) _active = max(_active, _gw[g].amt);
    }
    if (_active > 0) { glitch = _active; glitch_linger = 20; }
    else if (glitch_linger > 0) glitch_linger--;
    else glitch = 0;

    tv_text_showing = (_full != "" && _shown > 0);

    // Light flare on every new letter (not spaces or control characters)
    if (_shown > last_shown && _shown <= string_length(_full)) {
        var _c = string_char_at(_full, _shown);
        if (_c != " " && _c != "|" && _c != "^") flare = 1;
    }
    last_shown = _shown;

    if (!tv_text_showing) return;

    _full = string_replace_all(_full, "|", "\n");   // your | line break works here too

    draw_set_font(fnt_8bit);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_colour(eram_col);

    var _lines = tv_wrap(_full, w - eram_margin * 2);
    var _lh    = string_height("A") * eram_scale;
    var _left  = _shown;
    var _base  = 1;   // position of this line's first letter in the full text

    for (var i = 0; i < array_length(_lines) && _left > 0; i++) {
        var _line = _lines[i];
        var _lx   = floor(w / 2 - string_width(_line) * eram_scale / 2);   // centred on the FULL line
        var _n    = min(_left, string_length(_line));

        for (var k = 1; k <= _n; k++) {
            var _ch = string_char_at(_line, k);
            if (_ch == "^") continue;
            var _cx = _lx + string_width(string_copy(_line, 1, k - 1)) * eram_scale;
            var _cy = eram_y + i * _lh;

            // tagged letters shake like the textbox's shake_text
            var _pos = _base + k - 1;
            for (var g = 0; g < array_length(tv_glitch_ranges); g++) {
                var _r = tv_glitch_ranges[g];
                if (_pos >= _r.s && _pos <= _r.e) {
                    if (array_length(tv_shake_timer) <= _pos) {
                        tv_shake_timer[_pos] = 0;
                        tv_shake_dir[_pos]   = 0;
                    }
                    tv_shake_timer[_pos]--;
                    if (tv_shake_timer[_pos] <= 0) {
                        tv_shake_timer[_pos] = irandom_range(4, 8);
                        tv_shake_dir[_pos]   = irandom(360);
                    }
                    if (tv_shake_timer[_pos] <= 2) {
                        _cx += round(lengthdir_x(1, tv_shake_dir[_pos]));
                        _cy += round(lengthdir_y(1, tv_shake_dir[_pos]));
                    }
                }
            }
            draw_text_transformed(_cx, _cy, _ch, eram_scale, eram_scale, 0);
        }

        _left -= string_length(_line) + 1;
        _base += string_length(_line) + 1;
    }

    draw_set_colour(c_white);
};

// CRT power: always on; shuts off at the end of a scene (in tv_fade_out)
tv_power         = 1;      // 0 = off, 1 = on
power_target     = 1;
power_off_frames = 26;     // how fast it shuts off
off_light        = 0.3;    // how much room light remains with the screen off
snd_tv_off       = snd_tv_turn_off;
snd_tv_off_vol   = 0.8;
blackout_delay   = 0;      // fade-out waits for the shut-off to finish

tv_power_off = function() {
    if (power_target == 1) {
        power_target = 0;
        flare = 1;
        if (snd_tv_off != noone) audio_play_sound(snd_tv_off, 5, false, snd_tv_off_vol);
    }
};

// The power-on/off animation: picture squashes to a line, line to a dot, dot fades
tv_draw_power = function(_sx, _sy, _w, _h) {
    var _cx = _sx + _w / 2;
    var _cy = _sy + _h / 2;
    draw_set_colour(c_white);

    if (tv_power > 0.5) {
        // picture squashing vertically and washing out to white
        var _k  = (tv_power - 0.5) / 0.5;
        var _hh = max(2, round(_h * _k * _k));
        draw_surface_stretched(screen_surf, _sx, _cy - _hh / 2, _w, _hh);
        gpu_set_blendmode(bm_add);
        draw_set_alpha(1 - _k);
        draw_rectangle(_sx, _cy - _hh / 2, _sx + _w - 1, _cy + _hh / 2 - 1, false);
        gpu_set_blendmode(bm_normal);
    }
    else if (tv_power > 0.15) {
        // bright line shrinking toward the centre
        var _k  = (tv_power - 0.15) / 0.35;
        var _ww = max(2, round(_w * _k * _k));
        draw_set_alpha(1);
        draw_rectangle(_cx - _ww / 2, _cy - 1, _cx + _ww / 2 - 1, _cy, false);
    }
    else {
        // the last dot fading
        draw_set_alpha(tv_power / 0.15);
        draw_rectangle(_cx - 2, _cy - 2, _cx + 1, _cy + 1, false);
    }
    draw_set_alpha(1);
};

// Ramb's silhouette in the middle of the black screen
sil_alpha  = 0;
sil_target = 0;
sil_speed  = 0.05;                         // fade speed (per frame)
sil_col    = make_color_rgb(90, 95, 120);  // the silhouette's colour against the black
sil_face   = "front";                      // which way he faces in it
sil_glow_col = make_color_rgb(110, 130, 210);   // colour of his glow
sil_glow     = 1;                               // glow strength (0 = off)

tv_silhouette = function(_on, _speed = 0.05) {
    sil_target = _on ? 1 : 0;
    sil_speed  = _speed;
};