count = 12;                          // faces in the ring
rx = 230;  ry = 150;                 // ring size
rx_to = rx; ry_to = ry;
grow  = 0.02;                        // how fast fc_set changes take effect
ang   = 0;
spin      = 0;                       // not circling yet
spin_to   = 0;
spin_ease = 0.008;                   // how gradually it speeds up / slows down

face_spr   = spr_friend_lookforward;
face_index = 1;
scale      = 2;
face_dark  = 0.3;                    // 0 = full colour, 1 = black
face_max   = 0.45;                   // how opaque a face gets at its most visible

// each face fades in and out on its own random cycle (frames)
on_min   = 60;   on_max  = 180;      // how long a face stays visible
off_min  = 120;  off_max = 300;      // how long a face stays gone after fading out
fade_in  = 0.012;                    // slow fade in (~3 seconds)
fade_out = 0.025;                    // fade out speed
max_on   = 5;                        // never more than this many faces showing at once                    // fade speed

face_a  = array_create(count, 0);
face_on = array_create(count, false);
face_t  = array_create(count, 0);
for (var i = 0; i < count; i++) face_t[i] = irandom_range(5, off_max);   // staggered first appearances

bob_t   = 0;
leaving = false;

fc_set = function(_rx, _ry, _spin, _grow = 0.02) {
    rx_to = _rx; ry_to = _ry; spin_to = _spin; grow = _grow;
};
fc_leave = function() { leaving = true; };   // all faces fade out, then it removes itself

// laughing
laugh_inst   = noone;
face_laugh   = array_create(count, false);
laugh_anim   = array_create(count, 0);
laugh_spr    = spr_friend_laugh;
laugh_speed  = 8;                    // frames per laugh-animation frame (higher = slower)

fc_laugh = function(_snd = snd_friendlaugh) {
    laugh_inst = audio_play_sound(_snd, 5, false);

    // pick a random number of the faces that are showing, and they laugh the whole time
    var _visible = [];
    for (var i = 0; i < count; i++) {
        face_laugh[i] = false;
        if (face_on[i]) array_push(_visible, i);
    }
    array_shuffle_ext(_visible);
    var _n = irandom_range(3, max(1, array_length(_visible)));
    for (var k = 0; k < min(_n, array_length(_visible)); k++) {
        face_laugh[_visible[k]] = true;
        laugh_anim[_visible[k]] = irandom(laugh_speed * 2);   // out of sync with each other
    }
};

// slowing to a stop, then staring at Ramb
stare_pending = false;
look_amt      = 0;                   // 0 = normal, 1 = pupils fully turned to Ramb
look_to       = 0;
look_speed    = 0.04;
look_surf     = -1;

// eye interiors of spr_friend_lookdown: [row, first x, last x] (sprite pixels)
eye_y_rows = [[2,7,10],[3,6,11],[4,5,11],[5,5,11],[6,5,11],[7,6,9]];      // yellow eye
eye_p_rows = [[2,18,21],[3,17,22],[4,17,22],[5,17,22],[6,17,22],[7,18,21]]; // pink eye

fc_stare = function(_ease = 0.02) {
    spin_to = 0;
    spin_ease = _ease;
    stare_pending = true;
};

// Pixel-exact filled rectangle: covers x..x+w-1, y..y+h-1 with no missing edge
px_rect = function(_x, _y, _w, _h) {
    draw_primitive_begin(pr_trianglelist);
    draw_vertex(_x,      _y);
    draw_vertex(_x + _w, _y);
    draw_vertex(_x,      _y + _h);
    draw_vertex(_x + _w, _y);
    draw_vertex(_x + _w, _y + _h);
    draw_vertex(_x,      _y + _h);
    draw_primitive_end();
};

// Draws one face with its pupils pointing in direction _dir (by _amt, 0..1)
draw_look_face = function(_px, _py, _col, _a, _dir, _amt) {
    var _s = scale;
    var _w = 28 * _s, _h = 24 * _s;
    if (!surface_exists(look_surf)) look_surf = surface_create(_w, _h);

    surface_set_target(look_surf);
    draw_clear_alpha(c_black, 0);
    draw_set_alpha(1);
    draw_sprite_ext(spr_friend_lookdown, 0, 14 * _s, 12 * _s, _s, _s, 0, _col, 1);

    // repaint the eye interiors (wipes the sprite's own pupils completely)
    var _f = 1 - face_dark;
    draw_set_colour(make_colour_rgb(255 * _f, 242 * _f, 0));
    for (var r = 0; r < array_length(eye_y_rows); r++) {
        var _row = eye_y_rows[r];
        px_rect(_row[1] * _s, _row[0] * _s, (_row[2] - _row[1] + 1) * _s, _s);
    }
    draw_set_colour(make_colour_rgb(255 * _f, 174 * _f, 201 * _f));
    for (var r = 0; r < array_length(eye_p_rows); r++) {
        var _row = eye_p_rows[r];
        px_rect(_row[1] * _s, _row[0] * _s, (_row[2] - _row[1] + 1) * _s, _s);
    }

    // pupils: 2x2 sprite pixels, starting centred, sliding toward _dir
    var _dx = round(lengthdir_x(2 * _amt, _dir));
    var _dy = round(lengthdir_y(2 * _amt, _dir));
    if (abs(_dx) == 2 && abs(_dy) == 2) _dy = sign(_dy);   // keep them inside the round eye
    draw_set_colour(c_black);
    px_rect((7 + _dx) * _s,  (4 + _dy) * _s, 2 * _s, 2 * _s);
    px_rect((19 + _dx) * _s, (4 + _dy) * _s, 2 * _s, 2 * _s);
    draw_set_colour(c_white);
    surface_reset_target();

    draw_surface_ext(look_surf, _px - 14 * _s, _py - 12 * _s, 1, 1, 0, c_white, _a);
};