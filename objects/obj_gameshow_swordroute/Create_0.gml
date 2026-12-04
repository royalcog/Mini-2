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

eram_text = "";

screen_draw = function(w, h) {
    if (eram_text == "") return;
    draw_set_font(fnt_8bit);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_colour(c_white);
    draw_text_transformed(w / 2, h / 2, eram_text, 0.25, 0.25, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
};