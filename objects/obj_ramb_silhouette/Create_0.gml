sil_alpha    = 0;
sil_target   = 1;
sil_speed    = 0.05;
sil_col      = make_color_rgb(90, 95, 120);    // the silhouette against the black
sil_glow_col = make_color_rgb(110, 130, 210);  // his glow
sil_glow     = 1;
sil_face     = "front";

sil_off = function(_speed = 0.03) { sil_target = 0; sil_speed = _speed; };