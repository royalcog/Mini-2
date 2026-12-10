hold = 150;      // frames of black before it starts fading
fade = 240;      // frames to fade in
t    = 0;
global.cutscene_lock = true;   // no starting dialogue until the scene is visible

// optional: a scene song that starts as the black starts fading, and fades in with it
song      = noone;
song_gain = 1;