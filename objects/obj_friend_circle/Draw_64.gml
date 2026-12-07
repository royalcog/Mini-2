var _cx   = display_get_gui_width() / 2;
var _cy   = display_get_gui_height() / 2;
var _dark = merge_colour(c_white, c_black, face_dark);

for (var i = 0; i < count; i++) {
    if (face_a[i] < 0.01) continue;
    var _a  = ang + i * 360 / count;
    var _px = round(_cx + lengthdir_x(rx, _a));
    var _py = round(_cy + lengthdir_y(ry, _a) + sin(bob_t * 0.05 + i * 1.3) * 3);
    var _spr = face_laugh[i] ? laugh_spr : face_spr;
    var _idx = face_laugh[i] ? (laugh_anim[i] div laugh_speed) mod 2 : face_index;
    if (look_amt > 0 && !face_laugh[i]) {
        draw_look_face(_px, _py, _dark, face_a[i], point_direction(_px, _py, _cx, _cy), look_amt);
    } else {
        var _spr = face_laugh[i] ? laugh_spr : face_spr;
        var _idx = face_laugh[i] ? (laugh_anim[i] div laugh_speed) mod 2 : face_index;
        draw_sprite_ext(_spr, _idx, _px, _py, scale, scale, 0, _dark, face_a[i]);
    }
}