t++;
if (t == hold && song != noone) scr_scene_song_start(song, fade / game_get_speed(gamespeed_fps) * 1000, song_gain);
if (t >= hold + fade) {
    global.cutscene_lock = false;
    instance_destroy();
}