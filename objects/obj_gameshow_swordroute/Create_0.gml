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
screen_draw = undefined;   // function(w, h) { ... } draws the screen's content

// Glow, same behaviour as Ch3
screencolor = make_color_rgb(150, 175, 255);   // cool CRT blue-white
newcolor = screencolor;
screenalpha = 0.5;
colorchange = 0;
colorchangetime = 5;
char_light = 0.35;   // how lit characters are: 0 = as dark as the room, 1 = full brightness

draw_rim = false;          // only needed if something slides out past the right edge of the screen
reflect = [];              // instances that get the Ch3 floor reflection (e.g. [obj_ramb])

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

eram_text   = "";     // manual text, shown when no "eram" textbox line is active
eram_y      = 16;     // top of the text block, in screen pixels (screen is 192x144)
eram_margin = 12;     // left/right margin, screen pixels
eram_col    = c_white;
eram_scale  = 0.25;   // fnt_8bit at size 27 -> 1 font pixel per screen pixel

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

screen_draw = function(w, h) {
    var _full  = eram_text;
    var _shown = string_length(_full);

    // Follow the textbox when it's on an "eram" page
    if (instance_exists(obj_textbox)) {
        with (obj_textbox) {
            if (variable_instance_exists(id, "on_tv") && on_tv[page]) {
                _full  = text[page];
                _shown = ceil(text_cutoff[page] != noone ? min(draw_char, text_cutoff[page]) : draw_char);
            }
        }
    }
    if (_full == "" || _shown <= 0) return;

    _full = string_replace_all(_full, "|", "\n");   // your | line break works here too

    draw_set_font(fnt_8bit);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_colour(eram_col);

    var _lines = tv_wrap(_full, w - eram_margin * 2);
    var _lh    = string_height("A") * eram_scale;
    var _left  = _shown;

    for (var i = 0; i < array_length(_lines) && _left > 0; i++) {
        var _line = _lines[i];
        var _lx   = floor(w / 2 - string_width(_line) * eram_scale / 2);   // centred on the FULL line
        var _part = string_replace_all(string_copy(_line, 1, _left), "^", "");
        draw_text_transformed(_lx, eram_y + i * _lh, _part, eram_scale, eram_scale, 0);
        _left -= string_length(_line) + 1;
    }

    draw_set_colour(c_white);
};

// CRT look (measured from Ch3)
crt_split    = 1;                          // RGB fringe in room pixels: red shifts left, blue shifts right
crt_mask     = true;                       // faint diagonal phosphor pattern
crt_mask_col = make_color_rgb(0, 13, 0);
mask_surf    = -1;

// Full blackout (only the TV text shows); fades in when blackout_target goes to 0
blackout        = 1;
blackout_target = 1;
blackout_frames = 150;   // how long the fade-in takes (60 = 1 second)

tv_fade_in = function(_frames = 150) {
    blackout_frames = _frames;
    blackout_target = 0;
};

tv_fade_out = function(_frames = 90) {
    blackout_frames = _frames;
    blackout_target = 1;
};