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

// While the laugh plays, each face randomly switches between laughing and not
var _laughing = (laugh_inst != noone && audio_is_playing(laugh_inst));
for (var i = 0; i < count; i++) {
    if (_laughing) {
        if (--laugh_t[i] <= 0) {
            face_laugh[i] = !face_laugh[i];
            laugh_t[i]    = irandom_range(8, 35);
        }
        laugh_anim[i]++;
    } else {
        face_laugh[i] = false;
    }
}
if (!_laughing) laugh_inst = noone;

// Once the ring has fully slowed to a stop, the pupils turn to Ramb
if (stare_pending && spin_to == 0 && abs(spin) < 0.01) {
    spin = 0;
    stare_pending = false;
    look_to = 1;
}
look_amt = (look_amt < look_to) ? min(look_to, look_amt + look_speed) : max(look_to, look_amt - look_speed);

if (leaving && _all_gone) instance_destroy();