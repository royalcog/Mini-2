image_xscale = 2;
image_yscale = 2;

// Center in the view (Ch3's layout is centered on a 640x480 view)
var cam = view_camera[0];
x = camera_get_view_x(cam) + camera_get_view_width(cam) / 2;
y = camera_get_view_y(cam) + camera_get_view_height(cam) / 2;

// Screen hole (native res 192x144, drawn at 2x)
screen_w = 192;
screen_h = 144;
screen_surf = -1;
screen_draw = undefined;   // function(w, h) { ... } draws the screen's content

// Glow, same behaviour as Ch3
screencolor = make_color_rgb(255, 124, 124);
newcolor = screencolor;
screenalpha = 0.5;
colorchange = 0;
colorchangetime = 5;

draw_rim = false;          // only needed if something slides out past the right edge of the screen
reflect = [];              // instances that get the Ch3 floor reflection (e.g. [obj_ramb])

tv_set_color = function(_col, _time = 5) {
    newcolor = _col;
    colorchangetime = _time;
    colorchange = _time;
};