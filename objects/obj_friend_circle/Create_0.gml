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