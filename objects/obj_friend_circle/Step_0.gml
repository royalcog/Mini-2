rx  = lerp(rx, rx_to, grow);
ry  = lerp(ry, ry_to, grow);
spin = lerp(spin, spin_to, spin_ease);
ang += spin;
bob_t++;

var _all_gone = true;
var _on_now = 0;
for (var i = 0; i < count; i++) if (face_on[i]) _on_now++;

for (var i = 0; i < count; i++) {
    if (!leaving && --face_t[i] <= 0) {
        if (face_on[i]) {
            face_on[i] = false;
            face_t[i]  = irandom_range(off_min, off_max);
            _on_now--;
        }
        else if (_on_now < max_on) {
            face_on[i] = true;
            face_t[i]  = irandom_range(on_min, on_max);
            _on_now++;
        }
        else {
            face_t[i] = irandom_range(30, 90);   // ring is at its limit: try again a bit later
        }
    }
    var _to = (!leaving && face_on[i]) ? face_max : 0;
    face_a[i] = lerp(face_a[i], _to, (face_a[i] < _to) ? fade_in : fade_out);
    if (face_a[i] > 0.01) _all_gone = false;
}

if (leaving && _all_gone) instance_destroy();