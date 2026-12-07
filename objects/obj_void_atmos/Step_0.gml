alpha = lerp(alpha, alpha_to, 0.02);
var _gw = display_get_gui_width(), _gh = display_get_gui_height();
for (var i = 0; i < array_length(motes); i++) {
    var _m = motes[i];
    _m.y -= _m.spd;
    _m.x += sin(_m.ph) * 0.15;
    _m.ph += 0.02;
    if (_m.y < -4) { _m.y = _gh + 4; _m.x = random(_gw); }
}
if (alpha_to == 0 && alpha < 0.01) instance_destroy();