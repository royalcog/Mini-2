if (surface_exists(sil_surf))   surface_free(sil_surf);
if (surface_exists(noise_surf)) surface_free(noise_surf);

// gone without sil_off (room change etc.): don't leave the song playing
if (song_inst != noone && variable_global_exists("scene_song") && global.scene_song == song_inst) scr_scene_song_stop(500);