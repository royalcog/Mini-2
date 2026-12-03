// scr_text_shake(23, 28); -> Shake the letters between (and indcluding) x and y
// scr_text_color(23, 28, color, color, color, color); -> Turn the letters between (and indcluding) x and y different colors
// scr_text_face_spr(LEFT, spr_noelle_left_happy); -> Turning a sprite a direction (4-directional only)
// scr_obj_spawn_after_textbox(obj_desscircle, 680, 215, "Instances"); -> Spawning an object after the full textbox is done
// scr_obj_sprite_after_textbox(obj_dess, spr_dess_intro_body, false, snd_appear, 0.7); -> Sprite animation after textbox is done
// scr_obj_sprite_after_textbox_delayed(obj_dess, spr_dess_drool, true, 60); -> Same as above, but with a delay
// scr_text_speaker_shake(.5, 1); -> Shake the speaker during the line of text
// scr_text_cutoff_slow(11, 11, 0.1); -> Slows down the text, and cuts it off at letter x

/// @param text_id
function scr_game_text(_text_id)
{
	switch (_text_id)
	{
		case "self_1":
			scr_text("* I think...", "asgore", 29);
			scr_text("* I think I need to take a short break from this.", "asgore", 30);
			scr_text("* Sure, buddy.", "flowery", 0);
			scr_text("* Take all the time you need.", "flowery", 2);
				scr_text_voice_clip(snd_flowery_myking);
			scr_text("* ...", "asgore", 36);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_left_look_down, false);
		break;
		
		case "self_2":
			scr_text("* What's on your mind, Gorey?", "flowery", 10);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_sad_down_left, false);
			scr_text("* Nothing much, Flowery.", "asgore", 14);
			scr_text("* I'm just...", "asgore", 21);
			scr_text("* Remembering what happened.", "asgore", 19);
			scr_text("* ...", "asgore", 20);
				scr_obj_sprite_after_textbox(obj_asgore, spr_asgore_armor_walk_up, false);
		break;
		
		case "self_3":
			scr_text("* I pushed everyone away.", "asgore", 43);		
			scr_text("* Toriel, the Holidays...", "asgore", 44);
			scr_text("* It's all mostly been a blur, but...", "asgore", 45);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_up_expressions, false, 3);
			scr_text("* ...", "asgore", 24);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_up_expressions, false, 2);
			scr_text("* ...", "flowery", 35);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_up, false);
			scr_text("* I'm here for you, Asgore.", "flowery", 13);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_walk_down_left, false);
			scr_text("* Talk to me.", "flowery", 12);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_pose_left, false);
				scr_text_voice_clip(snd_flowery_leafittome);
			scr_text("* ...", "asgore", 19);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_walk_down_left, false);
		break;
		
		case "self_4":
			scr_flashback_dark(true);   // fade to black + no portraits from here on
			scr_scene_song_stop(1500);  // sng_asgorecastle fades out with the screen
			scr_text("* After... that day...", "asgore");
			scr_text("* There was another incident.", "asgore");
			scr_text("* More driven \"craziness\", as they called it.", "asgore");
			scr_text("* I was... at home, one night.", "asgore");
			scr_text("* The Holidays were over, and the kids were all asleep.", "asgore");
		break;
		
		case "self_5":
			scr_flashback_dark(false, 0.02, rm_one, sng_thatdaygated, 2000);
		break;
		
		case "self_6":
			scr_text("* Asgore, we're getting worried about you.", "rudy", 1);
			scr_text("* This is... all you do.", "rudy", 4);
			scr_text("* The flower shop is growing vines on it, buddy.", "rudy", 3);
			scr_text("* ...", "asgorepol", 12);
			scr_text("* Don't you all see?", "asgorepol", 8);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_gesture_right, false);
			scr_text("* These fountains aren't just a means of transportation.", "asgorepol", 21);
			scr_text("* You can talk to inanimate objects! Speak with people from the dead!", "asgorepol", 20);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_double_gesture_right, false);
			scr_text("* This isn't some... conspiracy.", "asgorepol", 8);
			scr_text("* Why is it so hard for all of you to just...", "asgorepol", 13);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_gesture_right, false);
			scr_text("* BELIEVE me???", "asgorepol", 2);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_yelling_right, false);
			scr_text("* Asgore, I think you have had a little too much to drink.", "toriel", 6);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_down_worried, false);
			scr_text("* Tori, please.", "asgorepol", 32);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_right, false);
			scr_text("* This is real.|* I know it is.", "asgorepol", 25);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_double_gesture_right, false);
			scr_text("* Isn't there...", "asgorepol", 24);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* Shouldn't there be trust in a marriage!?", "asgorepol", 32);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_walk_up, false);
			scr_text("* Asgore, this craziness is not part of the man I married.", "toriel", 7);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_down_upset, false);
			scr_text("* I've forgiven you for many things before, but this?", "toriel", 5);
			scr_text("* You don't spend any time with me or the children anymore.", "toriel", 6);
			scr_text("* You barely leave this house,", "toriel", 7);
			scr_text("* and when you do it's to wander towards that bunker at the bottom of town.", "toriel", 10);
			scr_text("* The only phone calls you make are to Officer Undyne these days...", "toriel", 11);
			scr_text("* ...", "carol", 0);
			scr_text("* Carol, was there something you would like to say?", "toriel", 12);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right, false);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_right, false);
			scr_text("* He's been calling me too.", "carol", 6);
			scr_text("* To talk about... all of this.", "carol", 9);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_right, false);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_right_upset, false);
			scr_text("* ...", "toriel", 3);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_mad_right, false);
			scr_text("* Tori, I can explain", "asgorepol", 12);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
				scr_text_cutoff_skip(21);
			scr_text("* Do not \"Tori\" me, Asgore.", "toriel", 6);
			scr_text("* Undyne is one thing, but Carol too?", "toriel", 7);
			scr_text("* It was only once or twice... I had some mayoral questions I needed to", "asgorepol", 10);
				scr_text_cutoff_skip(71);
			scr_text("* Enough with the excuses.", "toriel", 13);
			scr_text("* Just... tell me the truth.", "toriel", 5);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_right_upset, false);
			scr_text("* Is it... me?", "toriel", 15);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_down_worried, false);
			scr_text("* No, no. This is nothing of that sort, Toriel.", "asgorepol", 16);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_walk_up, false);
			scr_text("* This is real, solid proof I've been collecting.", "asgorepol", 17);
			scr_text("* Trust me, when this comes into the light...", "asgorepol", 20);
			scr_text("* It will open up so many areas of study.|* Of research.", "asgorepol", 21);
			scr_text("* Don't you want that?", "asgorepol", 16);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* You're a teacher, you should...", "asgorepol", 22);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_walk_up, false);
			scr_text("* I think it's getting a bit late.", "rudy", 25);
			scr_text("* Carol, do you wanna...", "rudy", 0);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right, false);
			scr_text("* Yes.", "carol", 0);
			scr_text("* Let me walk you out.", "toriel", 14);
				// Toriel heads toward the Holidays (x 310 -> 400, about halfway to them)
				scr_char_move_on_page(obj_toriel, spr_toriel_walk_right_upset, true, 1, 0, 2, 45);
				// as soon as that walk ends, back to her standing frame (frame 0)
				scr_obj_sprite_on_page_delayed(obj_toriel, spr_toriel_walk_right_upset, false, 0, 46);
			scr_text("* We're... okay.", "rudy", 9);
				// in case the last page got skipped before she finished: standing frame here too
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_right_upset, false);
			
			// --- Rudy and Carol head for the door (x 1000, just offscreen right) ---
			// Z can't start self_7 until Rudy's out the door
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", true, 0);
			
			// Carol: down to Rudy's level first (y 304 -> 356 = 52px at 2px/frame = 26 frames),
			// then right, stopping just before the edge of the screen (x 470 -> 790 = 320px = 160 frames, stops at frame 186)
			scr_char_move_after_textbox(obj_carol, spr_carol_walk_down,  true, 0, 1, 2, 26);
			scr_char_move_after_textbox(obj_carol, spr_carol_walk_right, true, 1, 0, 2, 160);
			
			// Rudy: a little slower, so he's still on screen and walking when Carol stops (he's at ~841 then)
			// keeps going offscreen to the door (x 516 -> 1000 = 484px at 1.75px/frame = 277 frames)
			scr_custom_call_after_textbox_delayed(function()
			{
				scr_char_move_now(obj_rudy, spr_rudy_walk_right_worried, true, 1, 0, 1.75, 277);
			}, 0);
			
			// Rudy reaches the door
			scr_custom_call_after_textbox_delayed(function()
			{
				audio_play_sound(snd_dooropen, 1, false);
			}, 277);
			
			// Z can open self_7 now
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", false, 280);
		break;
		
		// (Rudy and Carol start walking out, but Carol stops right before going offscreen)
		case "self_7":
			scr_text("* One more thing.", "carol", 1);
			scr_text("* Next time you call me, Asgore.", "carol", 2);
			scr_text("* Hang up the phone afterwards.", "carol", 8);
			scr_text("* ...", "asgorepol", 15);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_right, false);
			
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", true, 0);
			
			// --- Carol leaves (x 790 -> the door at 1000 = 210px = 105 frames) ---
			scr_char_move_after_textbox(obj_carol, spr_carol_walk_right, true, 1, 0, 2, 105);
			
			// she reaches the door: closes it behind her
			scr_custom_call_after_textbox_delayed(function()
			{
				audio_play_sound(snd_doorclose, 1, false);
			}, 106);
			
			// --- Toriel goes after them, just a little (starts once the door's shut) ---
			// down to the Holidays' level (y 304 -> 356 = 26 frames)
			scr_custom_call_after_textbox_delayed(function()
			{
				scr_char_move_now(obj_toriel, spr_toriel_walk_down_upset, true, 0, 1, 2, 26);
			}, 115);
			// then right, stopping halfway between the middle of the screen and the right edge (x 400 -> 640 = 120 frames)
			scr_custom_call_after_textbox_delayed(function()
			{
				scr_char_move_now(obj_toriel, spr_toriel_walk_right_upset, true, 1, 0, 2, 120);
			}, 141);
			
			// Toriel's stopped: Z can open self_8
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", false, 263);
		break;
		
		// Carol leaves
		case "self_8":
			scr_text("* ...", "toriel", 6);
			scr_text("* Asgore...?", "toriel", 15);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_left_worried, false);
			scr_text("* It was nothing, I was just...", "asgorepol", 15);
			scr_text("* ...", "asgorepol", 14);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* It was nothing.|* Really.", "asgorepol", 29);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right, false);
			scr_text("* ...", "toriel", 10);
			scr_text("* How can I trust you?", "toriel", 16);
			scr_text("* ...", "asgorepol", 21);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* Toriel, if you just let me explain all of this to you...", "asgorepol", 20);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right_accuse, false);
			scr_text("* You've tried, Asgore.|* So many times.", "toriel", 13);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right, false);
			scr_text("* But this all just sounds like some...", "toriel", 1);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* ...conspiratory garba", "toriel", 2);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_handsonface_right, false);
				scr_text_cutoff_skip(23);
			scr_text("* This is NOT conspiratory! This is NOT garbage!", "asgorepol", 2);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_yelling_right, false);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_shocked_left, false);
			scr_text("* This is real, damn it!", "asgorepol", 25);
			scr_text("* I've. Seen. The fountains!", "asgorepol", 8);
			scr_text("* One was in my own SHOP, for crying out loud!", "asgorepol", 3);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_yelling_right_crying, false);
			scr_text("* And I made it! It wasn't even that hard to make!", "asgorepol", 0);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_left_worried, false);
			scr_text("* Asgore, you're spiraling again.", "toriel", 16);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_crying_right, false);
			scr_text("* I'm...", "asgorepol", 30);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_onknees_extraheaddown_crying_right, false);
			scr_text("* ...", "asgorepol", 28);
		break;
		
		case "self_9":
			scr_text("* So come with me.|* Let me show you the truth of the matter.", "asgorepol", 17);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_gettingup_extraheaddown_handsonface_right, false);
			scr_text("* ...What do you mean?", "toriel", 6);
			scr_text("* I can make another fountain right now.|* At the Flower Shop.", "asgorepol", 16);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_gesture_right, false);
			scr_text("* You just need to co", "asgorepol", 20);
				scr_text_cutoff_skip(21);
			scr_text("* If what you say is true, Asgore...", "toriel", 6);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right, false);
			scr_text("* I am NOT leaving these kids alone in the house.", "toriel", 7);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_mad_left, false);
			scr_text("* If these \"fountains\" are truly as dangerous as you say they are,", "toriel", 6);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_left_worried, false);
			scr_text("* then clearly something isn't right in our neighborhood.", "toriel", 15);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_mad_left, false);
			scr_text("* Our family will not be vulnerable to what's out there.", "toriel", 7);
			scr_text("* ...", "toriel", 10);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_left_worried, false);
			scr_text("* But it's not true.|* None of it is.", "toriel", 16);
			scr_text("* Toriel, that's not fair", "asgorepol", 10);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_double_gesture_right, false);
				scr_text_cutoff_skip(25);
			scr_text("* Fair?", "toriel", 6);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_mad_left, false);
			scr_text("* Don't bring up \"fair\", Asgore.", "toriel", 7);
			scr_text("* ...", "asgorepol", 15);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_right, false);
			scr_text("* I would never compromise our safety just for proof, Toriel.", "asgorepol", 14);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* But you still need to believe me.", "asgorepol", 10);
			scr_text("* If you just come with me to the Flower Shop, I can", "asgorepol", 32);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_gesture_right, false);
				scr_text_cutoff_skip(52);
			scr_text("* Asgore.", "toriel", 7);
			scr_text("* This is...", "toriel", 15);
			scr_text("* ...", "toriel", 6);
			scr_text("* Why are you doing this?", "toriel", 10);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_walk_left_worried, false);
			scr_text("* It's...", "asgorepol", 25);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* I...", "asgorepol", 24);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_left, false);
			scr_text("* You what?", "toriel", 5);
			scr_text("* I'll... write it down.", "asgorepol", 29);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right, false);
			scr_text("* I'd prefer not to... say it out loud.", "asgorepol", 21);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			
			// --- Asgore writes it down and leaves it on the oven, Toriel goes to read it ---
			// (the house is drawn at 2x around its centre (520, 240), so the oven's bottom at 457, 253 in the
			//  room editor is really at 394, 266 in-game; the stovetop is around y 195-228)
			// the table/chairs/couch are obj_torhousechairs, drawn in front, so walking behind them is fine
			// each move is worked out from wherever they actually are, so they always land on the same spots;
			// the last two args on each move (keep_frame, keep_going) keep the walk cycle running from one leg into the next
			// Z can't start self_10 until Toriel's looking at the paper
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", true, 0);
			
			var _write = 180; // extra frames he spends writing at the oven before stepping away (60 = 1 second)
			
			// Asgore: right along the floor, over to the oven (to x 395), 72 frames (starts mid-step)
			scr_custom_call_after_textbox_delayed(function()
			{
				var _dur = 72;
				obj_asgore.image_index = 1;
				scr_char_move_now(obj_asgore, spr_asgore_police_walk_right, true, (395 - obj_asgore.x) / _dur, 0, 1, _dur, false, 0.05, "none", true, true);
			}, 0);
			// then up to the oven (to y 290), 35 frames
			scr_custom_call_after_textbox_delayed(function()
			{
				var _dur = 35;
				scr_char_move_now(obj_asgore, spr_asgore_police_walk_up, true, 0, (290 - obj_asgore.y) / _dur, 1, _dur, false, 0.05, "none", true, false);
			}, 73);
			// there: stand still, facing the oven
			scr_custom_call_after_textbox_delayed(function()
			{
				with (obj_asgore) { sprite_index = spr_asgore_police_walk_up; image_index = 0; image_speed = 0; }
			}, 109);
			
			// puts the paper down on the stovetop (he's in front of it, so it shows once he steps away)
			scr_custom_call_after_textbox_delayed(function()
			{
				instance_create_depth(395, 212, -101, obj_paper);
			}, 130);
			
			// (writes for _write frames)
			
			// steps off to the left (395 -> 295 = 100px at 2px/frame = 50 frames; stays clear of the fridge)
			scr_custom_call_after_textbox_delayed(function()
			{
				obj_asgore.image_index = 1;
				scr_char_move_now(obj_asgore, spr_asgore_police_walk_left, true, -1, 0, 2, 50, false, 0.05, "none", true, false);
			}, 150 + _write);
			// turns back to face Toriel
			scr_custom_call_after_textbox_delayed(function()
			{
				with (obj_asgore) { sprite_index = spr_asgore_police_right; image_index = 0; image_speed = 0; }
			}, 201 + _write);
			
			// --- Toriel: left along the floor, over to the oven (to x 400), 120 frames (starts mid-step) ---
			scr_custom_call_after_textbox_delayed(function()
			{
				var _dur = 120;
				obj_toriel.image_index = 1;
				scr_char_move_now(obj_toriel, spr_toriel_walk_left_worried, true, (400 - obj_toriel.x) / _dur, 0, 1, _dur, false, 0.05, "none", true, true);
			}, 225 + _write);
			// then up to the oven (to y 290), 33 frames
			scr_custom_call_after_textbox_delayed(function()
			{
				var _dur = 33;
				scr_char_move_now(obj_toriel, spr_toriel_walk_up, true, 0, (290 - obj_toriel.y) / _dur, 1, _dur, false, 0.05, "none", true, false);
			}, 345 + _write);
			// stands looking at the paper
			scr_custom_call_after_textbox_delayed(function()
			{
				with (obj_toriel) { sprite_index = spr_toriel_walk_up; image_index = 0; image_speed = 0; }
			}, 379 + _write);
			
			// Z can open self_10
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", false, 400 + _write);
		break;
		
		// (Asgore writes it down, and Toriel walks over to look at it)
		case "self_10":
			scr_text("* ...", "toriel", 3);
			scr_text("* !", "toriel", 8);
			scr_text("* A-Asgore...", "toriel", 18);
				scr_text_shake(0, 999);
			scr_text("* This can't be...", "toriel", 17);
				scr_text_shake(0, 999);
			scr_text("* You...", "toriel", 14);
				scr_text_shake(0, 999);
			scr_text("* You wanted the truth.", "asgorepol", 25);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* I told you... I'm ashamed of what happened.", "asgorepol", 29);
			scr_text("* But that's why I need to prove these fountains!", "asgorepol", 16);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_gesture_right, false);
			scr_text("* I need to show everyone that these things are evil.", "asgorepol", 20);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_double_gesture_right, false);
			scr_text("* I...", "asgorepol", 20);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_head_down_right, false);
			scr_text("* Asgore.", "toriel", 6);
			scr_text("* ...", "asgorepol", 18);
			scr_text("* You should... get some rest.", "toriel", 9);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_right_surprised, false);
			scr_text("* You...", "asgorepol", 26);
			scr_text("* You STILL don't believe me?", "asgorepol", 2);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_yelling_right, false);
			scr_text("* I think you've been working a little too hard lately.", "toriel", 10);
			scr_text("* You need a mental refresh.", "toriel", 12);
			scr_text("* ...", "asgorepol", 15);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_police_dark_extraheaddown_right, false);
			
			// --- Asgore turns and walks down, away from the oven (y 290 -> 356 = 66px at 2px/frame = 33 frames) ---
			// (down to the same line Rudy and Carol left along, so he can run straight out to the door)
			// Z can't start self_11 until he's stopped
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", true, 0);
			scr_custom_call_after_textbox_delayed(function()
			{
				var _dur = 33;
				obj_asgore.image_index = 1;   // mid-step
				scr_char_move_now(obj_asgore, spr_asgore_police_dark_walk_down, true, 0, (356 - obj_asgore.y) / _dur, 1, _dur, false, 0.05, "none", true, false);
			}, 0);
			// stops, still facing down
			scr_custom_call_after_textbox_delayed(function()
			{
				with (obj_asgore) { sprite_index = spr_asgore_police_dark_walk_down; image_index = 0; image_speed = 0; }
			}, 34);
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", false, 40);
		break;
		
		// (Asgore runs out of the house)
		case "self_11":
			scr_text("* Asgore!", "toriel", 19);
				audio_play_sound(snd_escaped, 1, false);
				scr_obj_sprite_on_page(obj_toriel, spr_toriel_shocked_right, false);
				
				// the moment her line comes up, he bolts for the door (x 1000, just offscreen right, same as Rudy and Carol)
				// everything after this runs on timers (call_later), so it carries on whether or not her textbox is still open
				array_push(obj_cutscenehandler_midfightattacks.sprite_queue_delayed, {
					page: global.page_number - 1,
					delay: 1,
					is_custom_call: true,
					call_func: function()
					{
						global.cutscene_lock = true;   // locked until rm_two has faded in
						
						var _run_speed = 6;                                     // px per frame
						var _run_frames = ceil((1000 - obj_asgore.x) / _run_speed);
						var _door_gap  = 60;                                    // frames between the door opening and closing (~1 second)
						var _fade_wait = 25;                                    // frames after the door shuts before the screen starts fading
						
						scr_char_move_now(obj_asgore, spr_asgore_police_dark_running, true, 1, 0, _run_speed, _run_frames);
						// the running sprite's only 5fps, which looks slow at this speed: play it double speed
						call_later(2, time_source_units_frames, function() { if (instance_exists(obj_asgore)) obj_asgore.image_speed = 2; });
						
						// reaches the door: yanks it open...
						call_later(_run_frames, time_source_units_frames, function() { audio_play_sound(snd_dooropen, 1, false); });
						// ...and slams it shut behind him
						call_later(_run_frames + _door_gap, time_source_units_frames, function() { audio_play_sound(snd_doorclose, 1, false); });
						
						// then the screen fades out, holds on black for a second, and fades back in outside the Flower Shop
						call_later(_run_frames + _door_gap + _fade_wait, time_source_units_frames, function()
						{
							if (instance_exists(obj_cutscenefade)) return;
							// sng_thatdaygated fades out with the screen (100 frames ~ 1.7s); no music outside the shop
							scr_scene_song_stop(1700);
							var _f = instance_create_depth(0, 0, -9999, obj_cutscenefade);
							_f.fade_target   = 1;
							_f.target_room   = rm_two;
							_f.wait_duration = 240; // frames on black before rm_two (60 = 1 second, so 4 seconds)
							_f.spawn_list = scr_flowershop_spawn_list();
						});
					}
				});
		break;
		
		// (outside the Flower Shop, Asgore facing it)
		case "self_12":
			scr_text("* No one believes me.", "asgorepol", 13);
			scr_text("* But these papers...", "asgorepol", 10);
			scr_text("* This work...", "asgorepol", 8);
			scr_text("* ...", "asgorepol", 17);
			scr_text("* If no one up here will listen to what I have to say, then...", "asgorepol", 16);
			
			// --- Asgore walks into the shop ---
			// Z can't start self_13 until the door's shut behind him
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", true, 0);
			scr_custom_call_after_textbox_delayed(function()
			{
				var _door = scr_town_north_to_room(1268, 118); // the base of the door
				var _spd  = 1.5;                               // px per frame
				var _dur  = ceil((obj_asgore.y - _door[1]) / _spd);
				
				// across the street and up to the door (starts mid-step);
				// the moment his feet touch the base of the door he fades into the dark (and is destroyed)
				obj_asgore.image_index = 1;
				scr_char_move_now(obj_asgore, spr_asgore_police_walk_up, true, 0, -1, _spd, _dur, true, 0.08, "none", true, false);
				
				// the doorway goes dark right before he gets there...
				call_later(max(1, _dur - 8), time_source_units_frames, function() { with (obj_flowershop_fx) door_target = 1; });
				// ...and closes behind him
				call_later(_dur + 35, time_source_units_frames, function() { with (obj_flowershop_fx) door_target = 0; });
				// Z can open self_13
				call_later(_dur + 65, time_source_units_frames, function() { global.cutscene_lock = false; });
			}, 20);
		break;
		
		// (from inside the shop)
		case "self_13":
			scr_text("* ...maybe you all will.", "asgorepol", 6);
			
			// the dark fountain gets made: sfx, the shop window goes black, then back to the real world
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", true, 0);
			scr_custom_call_after_textbox_delayed(function()
			{
				var _open_at = 96;  // frames into snd_fountain_make when the window starts going black (96 = 1.6s, the thump)
				var _back_at = 540; // frames into it when we head back to rm_zero (9s, once it's died down)
				
				audio_play_sound(snd_fountain_make, 1, false);
				call_later(_open_at, time_source_units_frames, function() { with (obj_flowershop_fx) window_target = 1; });
				
				// fade out, hold on black, fade back into rm_zero with Asgore & Flowery where we left them
				call_later(_back_at, time_source_units_frames, function()
				{
					if (instance_exists(obj_cutscenefade)) return;
					global.flashback_done = true;
					var _f = instance_create_depth(0, 0, -9999, obj_cutscenefade);
					_f.fade_target   = 1;
					_f.target_room   = rm_zero;
					_f.wait_duration = 240; // frames on black (4 seconds)
					
					// Z can open self_14 once rm_zero's faded in (100 out + 240 black + 100 in)
					call_later(445, time_source_units_frames, function() { global.cutscene_lock = false; });
				});
			}, 40);
		break;
		
		// (back in the real world)
		case "self_14":
			scr_text("* ...", "asgore", 20);
			scr_text("* ...and I regret it to this day.", "asgore", 21);
			scr_text("* Listen, buddy.", "flowery", 5);
			scr_text("* I know we're not perfect.|* Us flowers.", "flowery", 13);
			scr_text("* And I know we're not in your real world.", "flowery", 10);
			scr_text("* But we're trying to make this all better for you.", "flowery", 7);
				scr_text_voice_clip(snd_flowery_smileagain);
			scr_text("* Your research is great, and I think you should keep at it.", "flowery", 8);
			scr_text("* But to the point of self-destruction?", "asgore", 27);
				// turns to face Flowery (his armor sprites only face left, so right = flipped)
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_up_expressions, false, 2);
			scr_text("* I can't...", "asgore", 15);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_up_expressions, false, 3);
			scr_text("* I don't understand why I've done this to myself.", "asgore", 22);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_up, false);
			scr_text("* It's the only way to prove your worth to them, Gorey.", "flowery", 11);
			scr_text("* And, hey. You can try talking about it to Carol or Undyne again.", "flowery", 4);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_shrug_down_left, false);
			scr_text("* I doubt they'll mind.", "flowery", 3);
				scr_text_voice_clip(snd_flowery_callingforhelp);
			scr_text("* ...", "asgore", 47);
			scr_text("* Flowery, I appreciate the naivety, but...", "asgore", 44);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_up_expressions, false, 3);
			scr_text("* ...", "asgore", 30);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_up, false);
			scr_text("* I think...", "asgore", 47);
			scr_text("* I think I'm gonna go back to work.", "asgore", 45);
			scr_text("* Come on, Asgore", "flowery", 9);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_sad_down_left, false);
				scr_text_cutoff_skip(17);
			scr_text("* Flowery.", "asgore", 31);
			scr_text("* I've already been here too long.", "asgore", 32);
			scr_text("* And, as you said...", "asgore", 30);
			scr_text("* You're not real.", "asgore", 13);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_down, false);
			scr_text("* None of this is.", "asgore", 14);
			scr_text("* The only thing here that is real is my proof...", "asgore", 21);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_right_look_down, false);
			scr_text("* ...which you've conveniently blown all over the place.", "asgore", 25);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_right_mad, false);
			scr_text("* Did you mix the letters up too?", "asgore", 28);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_yell, false);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_brave_shocked, false);
			scr_text("* Did you", "asgore", 28);
				scr_text_cutoff_skip(9);
			scr_text("* Asgore, I would never do that to you.", "flowery", 15);
				scr_text_voice_clip(snd_flowery_imonlytryingtohelpyou);
			scr_text("* Things get transformed when they enter a Dark World from the Light.", "flowery", 14);
			scr_text("* Then why aren't my papers alive as well?", "asgore", 28);
			scr_text("* Well, that's", "flowery", 15);
				scr_text_cutoff_skip(14);
			scr_text("* And what about all of the other objects as well?", "asgore", 41);
			scr_text("* What about my gardening cans, or my tools, or", "asgore", 42);
				scr_text_cutoff_skip(47);
			scr_text("* Some of the things did change, Asgore.", "flowery", 18);
			scr_text("* Just not all of them.", "flowery", 19);
			scr_text("* And who controls that?", "asgore", 28);
			scr_text("* Nobody.", "flowery", 20);
			scr_text("* It's predetermined when a Dark World is created,", "flowery", 25);
			scr_text("* regardless of who actually creates it.", "flowery", 18);
			scr_text("* ...", "asgore", 30);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_right_mad, false);
			scr_text("* This fountain was never meant to come back to reality.", "asgore", 29);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_right_look_down, false);
			scr_text("* Gorey, I", "flowery", 9);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_sad_down_left, false);
				scr_text_cutoff_skip(10);
			scr_text("* Enough, Flowery.", "asgore", 31);
			scr_text("* I need to figure out what happened here.", "asgore", 32);
			scr_text("* Let me get back to my work.", "asgore", 26);
			scr_text("* ...", "asgore", 13);
			scr_text("* And next time, don't blow my papers away.", "asgore", 27);
				scr_obj_sprite_on_page(obj_asgore, spr_asgore_armor_walk_right_mad, false);
			scr_text("* ...", "flowery", 36);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_sad_down_left, false, 1);
			scr_text("* Sorry, Goregore.", "flowery", 10);
			scr_text("* I'll help you find your papers.", "flowery", 7);
				scr_obj_sprite_on_page(obj_flowery, spr_flowery_walk_down_left, false);
			scr_text("* ...", "asgore", 48);
			scr_text("* Thank you.", "asgore", 29);
			
			// --- they walk off to the right (back to his work), then fade to black ---
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", true, 0);
			scr_custom_call_after_textbox_delayed(function()
			{
				// Asgore: 430 -> 910, 2px/frame (starts mid-step)
				obj_asgore.image_index = 1;
				scr_char_move_now(obj_asgore, spr_asgore_armor_walk_right_mad, true, 1, 0, 2, 240, false, 0.05, "none", true, false);
			}, 20);
			scr_custom_call_after_textbox_delayed(function()
			{
				// Flowery waits until Asgore walks past him, holds a second, then follows him out
				var _follow_wait = 60; // frames after Asgore passes before Flowery starts walking (60 = 1 second)
				
				var _ts = time_source_create(time_source_game, 1, time_source_units_frames, function(_wait)
				{
					if (!instance_exists(obj_asgore) || !instance_exists(obj_flowery)) return;
					if (obj_asgore.x < obj_flowery.x) return; // hasn't passed him yet
					
					// he's passed: Flowery turns to watch him go
					obj_flowery.sprite_index = spr_flowery_sad_down_right;
					obj_flowery.image_index  = 0;
					
					call_later(_wait, time_source_units_frames, function()
					{
						// Flowery follows: 560 -> 960
						obj_flowery.image_index = 1;
						scr_char_move_now(obj_flowery, spr_flowery_walk_down_right, true, 1, 0, 2, 200, false, 0.05, "none", true, false);
						
						// once he's offscreen too
						call_later(205, time_source_units_frames, function()
						{
							scr_fade_out_to_black(c_black, true);
						});
					});
					
					time_source_destroy(global.flowery_follow_ts);
				}, [_follow_wait], -1);
				
				global.flowery_follow_ts = _ts;
				time_source_start(_ts);
			}, 21);
		break;
/*

*/


		/*array_push(obj_cutscenehandler_midfightattacks.after_textbox_queue, {
			type: "tenna_battle_intro"
			});*/
				
	
		/* Warp Code:
		if (instance_exists(obj_cutscenehandler_midfightattacks))
			    {
			        obj_cutscenehandler_midfightattacks.waiting_for_warp = true;
			    }
		*/
		
		/* Pitching Music:
			global.song = { sound: sng_?, bpm: ?, beats: ? };
			global.music = audio_play_sound(sng_?, 1, true);
			audio_sound_pitch(global.music, 0.7);
			global.song_start = current_time;
		*/
		/* Summoning UI (Not in battle):
			if (instance_exists(obj_UI))
			{
			    instance_destroy(obj_UI);
			}
			instance_create_depth(0, 0, -5000, obj_UI);
		    audio_stop_all();
		    global.song = { sound: sng_cmmm, bpm: 130, beats: 9999 };
			global.music = audio_play_sound(sng_cmmm, 1, true);
			audio_sound_pitch(global.music, 1.25);
			global.song_start = current_time;
		*/
		
		/* Movement Queue:
			scr_queue_movement_group_after_textbox([
				   { obj: obj_gerson, sprite: spr_gerson_hammer_walkright_lantern, loop: true, dx: 15, dy: 3, speed: .2, duration: 75 },
				   { obj: obj_mewmew, sprite: spr_ghost_shocked_left, loop: false, dx: 0, dy: -10, speed: .2, duration: 75 }
			]);
		*/
		
		// Battle Example:
		/* case "self_18":
			if (instance_exists(obj_UI))
			{
			    instance_destroy(obj_UI);
			}
			instance_create_depth(0, 0, -5000, obj_UI);
		    obj_UI.sprite_index = spr_UI_Pink;
			obj_mewmew.sprite_index = spr_ghost_shocked_left;
		    var pink = obj_mewmew;
		    var _seq = instance_create_depth(0, 0, 0, obj_fight_sequencer);
		    _seq.sequence = [
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
		        { type: "talk", batch: [ { speaker: pink, text: "Hey! Hey!!! HEY!!!"} ] },
				{ type: "talk", batch: [ { speaker: pink, text: "GERSON!!! I'M ON YOUR SIDE!!!" } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "WHAT'S GOING ON???" } ] },
		        { type: "attack", attacker: obj_sound_of_justice, data: global.atk_sound_of_justice_hammers },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
		        { type: "talk", batch: [ { speaker: pink, text: "DIDN'T WE PLAN TO DO THIS???" } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "WHY ARE YOU ATTACKING ME???" } ] },
		        { type: "attack", kind: "custom", start_func: scr_start_giant_hammer_attack },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
				{ type: "talk", batch: [ { speaker: pink, text: "You know I can't take damage... right???" } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "So... quit it!!!" } ] },
				{ type: "attack", kind: "custom", start_func: scr_start_falling_hammer_attack },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_wistful },
				{ type: "talk", batch: [ { speaker: pink, text: "We need to... find my body..." } ] },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_yelling_right },
				{ type: "talk", batch: [ { speaker: pink, text: "Damn it, Gerson, don't you double-cross me too!!!" } ] },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_shocked_left },
				{ type: "attack", kind: "custom", start_func: scr_start_gavel_slam_attack },
				{
			        type: "ui_sequence",
			        steps: [
			            { sprite: spr_UI_Pink, delay: 30 },
			            { sprite: spr_UI_Pink_Defend, snd: snd_select_reverb, delay: 30 },
			        ]
			    },
				{ type: "sprite", target: obj_mewmew, new_sprite: spr_ghost_wistful },
				{ type: "talk", batch: [ { speaker: pink, text: "Come on, Gerson. I don't want to fight you." } ] },
				{ type: "talk", batch: [ { speaker: pink, text: "So stop fighting me..." } ] },
		        // add more talk/attack pairs as you write more dialogue/attacks
		    ];		
		break;
		
		case "self_19":
			scr_ui_reverse(sng_empty);
			audio_stop_all();
			scr_text("* Please...", "mewmewghost");
				scr_portrait_on_page(spr_pinkghost_scared);
	        scr_portrait_tail_off();
	        scr_snd_after_textbox(snd_sojlaugh, 1);
	        scr_obj_sprite_after_textbox(obj_sound_of_justice, spr_sound_of_justice_laugh, true);
	        scr_custom_call_after_textbox_delayed(scr_spawn_soj_hit_hammer, 113); // mid-laugh hammer hit
			scr_obj_sprite_after_textbox_delayed(obj_mewmew, spr_ghost_shocked_left, false, 120);
	        scr_custom_call_after_textbox_delayed(scr_start_pan_and_reveal_left, 150); // shortly after the hit
		break;
	*/
	}
}