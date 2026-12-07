alpha    = 0;
alpha_to = 1;
grain    = 0.035;                                   // film grain strength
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

fx_stop = function() { alpha_to = 0; };