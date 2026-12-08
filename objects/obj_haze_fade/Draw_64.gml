var _a = (t < hold) ? 1 : 1 - (t - hold) / fade;
draw_set_colour(c_black);
draw_set_alpha(_a);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
draw_set_alpha(1);
draw_set_colour(c_white);