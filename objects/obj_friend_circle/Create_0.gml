count = 12;                          // faces in the ring
rx = 230;  ry = 150;                 // ring size
rx_to = rx; ry_to = ry;
grow  = 0.02;                        // how fast fc_set changes take effect
ang   = 0;
spin  = 0.15;                        // degrees per frame

face_spr   = spr_friend_lookforward;
face_index = 1;
scale      = 2;
face_dark  = 0.3;                    // 0 = full colour, 1 = black
face_max   = 0.45;                   // how opaque a fully faded-in face gets

// faces appear in a random order, at random intervals
order   = array_create(count, 0);
for (var i = 0; i < count; i++) order[i] = i;
array_shuffle_ext(order);
shown   = 0;
spawn_t = irandom_range(10, 40);
face_a  = array_create(count, 0);
face_ph = array_create(count, 0);
for (var i = 0; i < count; i++) face_ph[i] = random(2 * pi);
on      = array_create(count, false);

bob_t   = 0;
leaving = false;

fc_set = function(_rx, _ry, _spin, _grow = 0.02) {
    rx_to = _rx; ry_to = _ry; spin = _spin; grow = _grow;
};
fc_leave = function() { leaving = true; };   // all faces fade out, then it removes itself