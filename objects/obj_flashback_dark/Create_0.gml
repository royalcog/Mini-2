dark_alpha  = 0;
dark_target = 1;
dark_speed  = 0.02;   // per frame. 0.02 = about 50 frames to fully black
depth = -15000;       // draws after everything else in the room (still under the textbox)
goto_room = noone;
goto_song = noone;      // song to fade in once we've switched to goto_room
goto_song_fade = 2000;  // ms