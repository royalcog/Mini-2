alpha    = 0;
alpha_to = 0;
rate     = 1 / 60;

fade = function(_to, _frames = 90) {
    alpha_to = _to;
    rate = abs(_to - alpha) / max(1, _frames);
};