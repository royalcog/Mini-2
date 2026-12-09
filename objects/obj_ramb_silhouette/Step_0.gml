sil_alpha = (sil_alpha < sil_target) ? min(sil_target, sil_alpha + sil_speed) : max(sil_target, sil_alpha - sil_speed);
if (sil_target == 0 && sil_alpha <= 0) instance_destroy();