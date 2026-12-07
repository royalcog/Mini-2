rx  = lerp(rx, rx_to, grow);
ry  = lerp(ry, ry_to, grow);
ang += spin;
bob_t++;

var _all_gone = true;
for (var i = 0; i < count; i++) {
    // flip between visible and hidden on each face's own timer
    if (!leaving && --face_t[i] <= 0) {
        face_on[i] = !face_on[i];
        face_t[i]  = face_on[i] ? irandom_range(on_min, on_max) : irandom_range(off_min, off_max);
    }
    var _to = (!leaving && face_on[i]) ? face_max : 0;
    face_a[i] = lerp(face_a[i], _to, fade);
    if (face_a[i] > 0.01) _all_gone = false;
}

if (leaving && _all_gone) instance_destroy();