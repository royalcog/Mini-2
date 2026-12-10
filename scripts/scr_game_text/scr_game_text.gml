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
			scr_text("* ...", "ramb");
			scr_text("* You know this ain't right.|* You know it ain't.", "ramb");
			scr_text("* These kids are...", "ramb");
			scr_text("* ...", "ramb");
			scr_text("* They ain't ready for your little... SHENANIGANS.", "ramb");
			scr_text("* ...", "ramb");
			scr_text("* I know what you lot have done...", "ramb");
			scr_text("* But this ain't freedom.|* Not the REAL kind.", "ramb");
			scr_text("* This is...", "ramb");
			scr_text("* Peril? Wanton destruction?", "ramb");
			scr_text("* D'you really reckon you're just gonna...", "ramb");
			scr_text("* Change all that?", "ramb");
			scr_text("* That you're some proper...", "ramb");
			scr_text("* Genuine... worth? Value?", "ramb");
			scr_text("* This game you're playing, it's...", "ramb");
			scr_text("* ...", "ramb");
			scr_text("* Don't do this to 'em.", "ramb");
			scr_text("* It doesn't...", "ramb");
		break;
		
		case "self_2":
			scr_text("Game?", "eram");
			scr_text("It's all a game, Ramb.", "eram");
				scr_text_tv_stay_on();
			scr_custom_call_after_textbox_delayed(function() {
				with (obj_gameshow_swordroute) tv_fade_in(150);
				global.dump_plays = 0;                          // first play of the run: normal pitch
				scr_dump_song_start(2500);                      // TV scenes: comes in with the room
			}, 60);
		break;
		
		case "self_3":
			scr_text("* You don't know what you're on about.", "ramb");
			scr_text("* You", "ramb");
				scr_text_interrupt();
			scr_text("I don't know?", "eram");
			scr_text("Have you SEEN your predicament?", "eram");
				scr_text_glitch("SEEN", 1);
			scr_text("Do you understand what you've put yourself... put US into?", "eram");
				scr_text_glitch("US", 2);
			scr_text("* ...", "ramb");
			scr_text("* It ain't my fault.", "ramb");
			scr_text("Oh, plugboy...", "eram");
			scr_text("Who else is there to blame here?", "eram");
			scr_text("* The lot of you wanted me to", "ramb");
				scr_text_interrupt();
			scr_text("The whining, the complaining!", "eram");
			scr_text("Listen here, plugboy.", "eram");
			scr_text("You're going to do it. This is not up for debate.", "eram");
			scr_text("You know the alternate path.", "eram");
			scr_text("* ...", "ramb");
			scr_text("* I won't do it.|* I can't.|* You can't make me.", "ramb");
			scr_text("Just because you're obsessed with Kris doesn't mean that", "eram");
				scr_text_interrupt();
			scr_text("* This ain't just about Kris!", "ramb");
			scr_text("* Can't you see?", "ramb");
			scr_text("* What's the mantle even gonna DO", "ramb");
				scr_text_interrupt();
			scr_text("It will do what its purpose is meant for.", "eram");
			scr_text("* What does that even mean???", "ramb");
			scr_text("...", "eram");
			scr_text("You don't seem to see the full picture here.", "eram");
			scr_text("It'll all work out. The family can be as it was.", "eram");
			scr_text("Oh, how the family can truly be together for the holidays!", "eram");
			scr_text("A winter wonderland's worth of planning, come to life!", "eram");
			scr_text("Don't you enjoy it? This game that we play?", "eram");
			scr_text("* ...", "ramb");
			scr_text("* Listen, any second Tenna will come in here, I need to", "ramb");
				scr_text_interrupt();
			scr_text("* Ramb! We have a situation!", "tenna");
				scr_text_offscreen(1);
			scr_text("* ...", "ramb");
			scr_text("Off to your duties, Ramb.", "eram");
			scr_text("And I will be off to mine.", "eram");
			scr_text("* ...", "ramb");
			scr_tv_scene_break();
		break;
		
		case "self_4":
			scr_text("* They're in Tenna's first round.", "ramb");
			scr_text("* Hope I... set it up proper for him.", "ramb");
			scr_text("Did you remove the... artifacts?", "eram");
			scr_text("* Yeah, well...", "ramb");
			scr_text("* You wanted Kris to come in here, so...", "ramb");
			scr_text("* Had to make do.", "ramb");
			scr_text("Good.", "eram");
			scr_text("* ...", "ramb");
			scr_text("* Kris will be here soon, assuming they get T-Rank.", "ramb");
			scr_text("Have you seen to", "eram");
				scr_text_interrupt();
			scr_text("* Yes, I've seen to it.", "ramb");
			scr_text("* I'm... I'm not too keen on messin' with the games, y'know...", "ramb");
			scr_text("You did what was necessary.", "eram");
			scr_text("* Heh.|* \"Necessary.\"|* Wouldn't go THAT far.", "ramb");
			scr_text("Necessary for you, yes.", "eram");
			scr_text("Just keep at it.", "eram");
			scr_text("* ...", "ramb");
			scr_tv_scene_break();
		break;
		
		case "self_5":
			scr_text("* There.|* Board 2's set up...", "ramb");
			scr_text("* Bit of a rush, what with it being unplanned, and all...", "ramb");
			scr_text("Good.|Not perfect, but it's sufficient.", "eram");
			scr_text("* It's...", "ramb");
			scr_text("I will be waiting.", "eram");
			scr_text("Kris knows there is something more to this game.", "eram");
			scr_text("* Then why put 'em through this...", "ramb");
			scr_text("Oh, you know why!", "eram");
			scr_text("* ...", "ramb");
			scr_text("* Play fair, at least.", "ramb");
			scr_text("Only as much as I wish.", "eram");
				scr_text_tv_stay_on();
			scr_text("* ...", "ramb");
			scr_text("* Why can't you", "ramb");
				scr_text_interrupt();

			scr_text("* Hey! What are you doing back here?", "gp");
				scr_text_offscreen(1);
				scr_text_tv_off();
			scr_text("* You know this area is off-limits!", "gp");
				scr_text_wait(42);
				scr_char_move_on_page(obj_gp, spr_gp_expressions, false, -1, 0, 14.8125, 32, "out");   // 474px over 32 frames, stops at x 426
				scr_set_var_on_page_delayed(obj_gp, "image_index", 1, 1);   // show frame 2 (index 1)

			scr_text("* Oh, me?", "ramb");
			scr_text("* Sorry, luv, I'm just talking to...", "ramb");
			scr_text("* ...myself, it seems.", "ramb");
				scr_text_wait();                                            // box hides, waits for Z
				scr_obj_sprite_on_page(obj_gp, spr_gp_back, false);         // Pip turns to look at the TV

			scr_text("* ...", "gp");
				scr_obj_sprite_on_page(obj_gp, spr_gp_expressions, false);  // turns back to Ramb
				scr_set_var_on_page_delayed(obj_gp, "image_index", 0, 1);   // show frame 2 (index 1)
			scr_text("* Well, uh...", "gp");
			scr_text("* I'm still gonna have to tell Ten", "gp");
				scr_obj_sprite_on_page(obj_gp, spr_gp_closed_eyes, false);
				scr_text_interrupt();
			scr_text("* Let me...", "ramb");
				scr_obj_sprite_on_page(obj_gp, spr_gp_closed_eyes_and_mouth, false);
			scr_text("* Let me make a proposition.", "ramb");
			scr_text("* ...?", "gp");
				scr_obj_sprite_on_page(obj_gp, spr_gp_one_eye_open, false);
			scr_text("* There's some spare... costumes... knockin' about back here.", "ramb");
			scr_text("* I've been meaning to tell Tenna about Mike's absence, but...", "ramb");
			scr_text("* ...Mike?", "gp");
				scr_obj_sprite_on_page(obj_gp, spr_gp_expressions, false);  
			scr_text("* ...", "ramb");
			scr_text("* Long story short, we need someone to fill in for Mike.|* For now.", "ramb");
			scr_text("* Without Tenna knowing, preferably.", "ramb");
			scr_text("* How am I supposed to be someone I don't even...", "gp");
				scr_obj_sprite_on_page(obj_gp, spr_gp_expressions, false);  
				scr_set_var_on_page_delayed(obj_gp, "image_index", 2, 1);   
			scr_text("* Just give it a go, eh, Pip?", "ramb");
				scr_set_var_on_page_delayed(obj_gp, "image_index", 0, 1);
			scr_text("* I, uh...", "ramb");
			scr_text("* If I give you these costumes, you won't tell Tenna I was back here...?", "ramb");
			scr_text("* ...", "gp");
			scr_text("* Why do I need multiple costumes?", "gp");
				scr_obj_sprite_on_page(obj_gp, spr_gp_skeptical, false);
			scr_text("* ...", "ramb");
			scr_text("* Dunno, just... switch off between them?|* Give some to your friends?", "ramb");
			scr_text("* ...", "gp");
			scr_text("* ...please?", "ramb");
			scr_text("* ...", "gp");
			scr_text("* Alright.", "gp");
				scr_obj_sprite_on_page(obj_gp, spr_gp_closed_eyes, false);
			scr_text("* Cheers, luv.", "ramb");
				scr_obj_sprite_on_page(obj_gp, spr_gp_closed_eyes_and_mouth, false);
			scr_text("* I'll pop out in a tick and fetch 'em for you.", "ramb");
				scr_char_move_after_textbox(obj_gp, obj_gp.sprite_index, false, 1, 0, 25, 20, false, 0.05, "in");

				// no Z-starting the next case until he's gone
				global.cutscene_lock = true;
				scr_custom_call_after_textbox_delayed(function() {
					global.cutscene_lock = false;
				}, 20);
		break;

		case "self_6":
			scr_text("* ...", "ramb");
			scr_custom_call_after_textbox_delayed(function() {
				with (obj_gameshow_swordroute) tv_fade_out(90);
				scr_scene_song_stop(1900);                       // last TV scene: out with the room
			}, 30);
		break;
		
		case "self_7":
			scr_text("* Kris... I'm an ignorant plug.|* Can't say I know your motivation.", "ramb");
			scr_text("* But... I saw.|* I saw you make it, you know.|* The Fountain.", "ramb");
			scr_text("* Could it be... you just wanted to have fun again?", "ramb");
			scr_text("* Heh heh heh... some REAL fun, just like the old days.", "ramb");
			scr_text("* ...", "ramb");
			scr_text("* That's been my purpose, y'know.|* Letting you play your games.", "ramb");
			scr_text("* But, heh, now that the games are almost over...", "ramb");
			scr_text("* Makes you think, was it really all such a good idea?", "ramb");
			scr_text("* Your mother. Your poor mother, what will happen if she wakes up...?", "ramb");
			scr_text("* ...ah, what am I doing?|* A power strip, giving YOU a lecture...", "ramb");
			scr_text("* ...just play your games, luv.", "ramb");
			scr_text("* ...", "ramb");
			scr_text("* Kris... if not for fun, why'd you do it?", "ramb");
			scr_text("* ...mum's the word, innit.|* Fair play, fair play.", "ramb");
		break;
		
		case "self_8":
			with (obj_gameshow_swordroute) tv_silhouette(true);
			if (!instance_exists(obj_void_atmos)) instance_create_depth(0, 0, 10, obj_void_atmos);
			scr_scene_song_start(sng_inmemoriam, 4000, 0.2);   // first flashback: quiet, normal speed
			scr_text("* Games...", "ramb");
			scr_text("* It's all just... been games...", "ramb");
			scr_text("* There's no...", "ramb");
			scr_text("* There's no telling who'll play 'em, but...", "ramb");
			scr_text("* When you're not the one in control...", "ramb");
			scr_text("* ...", "ramb");
			scr_text("* Blast it... none of it makes sense...", "ramb");
			scr_text("* I did everything I was supposed to, but...", "ramb");
			scr_text("* Is Kris... happy?", "ramb");
			scr_text("* ...or am I just...?", "ramb");
			scr_text("* ...", "ramb");
		break;
		
		case "self_9":
			if (!instance_exists(obj_friend_circle)) instance_create_depth(0, 0, 0, obj_friend_circle);
			scr_text("* ...", "ramb");
			scr_text("* Let me... petrify...", "ramb");
			scr_text("* Oh, you know we can't let you do that.", "friend");
			scr_text("* There's... too many of you...", "ramb");
			scr_text("* How many friends could one possibly...", "ramb");
			scr_text("* All? Every?|* The amount is irrelevant.", "friend");
			scr_text("* ...", "ramb");
			scr_text("* What are you... going to...", "ramb");
			scr_text("* You've done great things, Ramb.|* Great things.", "friend");
			scr_text("* But...", "friend");
			scr_text("* ...well, you know what needs to happen now.", "friend");
			scr_text("* I did everythin' that was asked of me!|* I...", "ramb");
			scr_text("* Kris is fighting the lot of you, aren't they?", "ramb");
			scr_text("* Were my...", "ramb");
			scr_text("* Did my efforts mean nothing?", "ramb");
			scr_text("* Everything means something these days, Ramb.", "friend");
			scr_text("* The question is, will your rewards be what you expected?", "friend");
			scr_text("* Kris is happy.|* That's all the reward I need.", "ramb");
			scr_text("* I'm not sure what you define as \"happy\", but Kris hasn't been that way in years.", "friend");
			scr_text("* ...", "ramb");
			scr_text("* ...so what was the point?", "ramb");
			scr_text("* Now that you've shown your worth...", "friend");
			scr_text("* We have some... other things we'd like you to work on.", "friend");
			scr_text("* Not today, but...", "friend");
			scr_text("* When the time comes, your light world form will see some travel.", "friend");
			scr_text("* ...", "ramb");
			scr_text("* And if I say no?", "ramb");
			scr_text("* ...", "friend");
			scr_text("* There is no \"no\", Ramb.", "friend");
			scr_text("* I've done your... dirty work...", "ramb");
			scr_text("* Just let me petrify.|* Please.", "ramb");
			scr_text("* You think our work is over?", "friend");
			scr_text("* After seeing so much, oh, how you can be so wrong!", "friend");
			scr_text("* Our work is never done, friend.", "friend");
			scr_text("* We have so much to do, and so little time to do it!", "friend");
			scr_text("* Now, we shall be off.", "friend");
			scr_text("* ...", "ramb");
			scr_text("* What am I supposed to do here?", "ramb");
			scr_text("* Oh, that's an easy answer!", "friend");
			scr_text("* Don't do anything.|* Just stand there.", "friend");
			scr_text("* ...?", "ramb");
		break;
		
		case "self_10":
			// faces close in a bit and start (slowly) circling; eerie music fades in quietly
			with (obj_friend_circle) { fc_set(190, 125, 0.25, 0.01); max_on = 6; }
			scr_scene_song_gain(0.28, 4000);   // a touch louder as they start circling
			scr_text("* H-Hey...", "ramb");
			scr_text("* Why are you...", "ramb");
			scr_text("* Just stay still, friend.", "friend");
			scr_text("* ...", "ramb");
			scr_custom_call_after_textbox_delayed(function() {
				scr_scene_song_gain(0.36, 4000);   // music creeps up a bit
				scr_scene_song_pitch(1.04, 240);   // and speeds up slightly
			}, 0);
		break;

		case "self_11":
			with (obj_friend_circle) { fc_set(165, 110, 0.525, 0.012); max_on = 8; face_max = 0.5; }
			scr_scene_song_gain(0.45, 3000);   // circling faster: music follows
			scr_scene_song_pitch(1.09, 240);
			scr_text("* S-Stay back, you lot.", "ramb");
			scr_text("* You don't need to... do anything hasty...", "ramb");
			scr_text("* I've done everything you asked me to...", "ramb");
			scr_text("* It's all worked out perfectly for you...", "ramb");
			scr_text("* It's never perfect.", "friend");
			scr_text("* Never has been, never will be.", "friend");
			scr_text("* The only truth of the matter...", "friend");
			scr_text("* Is that perfection is unreliable.|* Useless.|* Mundane.", "friend");
			scr_text("* All that's reliable is...", "friend");
			scr_text("* Acceptance.", "friend");
		break;

		case "self_12":
			// music creeps up more; faces circle faster and close in, more of them showing
			scr_scene_song_gain(0.6, 4000);
			scr_scene_song_pitch(1.16, 300);
			with (obj_friend_circle) { fc_set(140, 95, 0.8, 0.012); max_on = 8; face_max = 0.6; }
			scr_text("* I c-can't... move...", "ramb");
				scr_text_shake(1, 99);
			scr_text("* S-Stay... back...", "ramb");
				scr_text_shake(1, 99);
			scr_custom_call_after_textbox_delayed(function() {
				with (obj_friend_circle) fc_laugh(snd_friendlaugh);   // Friend laugh, faces laughing at random
			}, 10);
		break;
		
		case "self_13":
			scr_text("* Do not be afraid.", "friend");
			scr_text("* Just think of it as a... vacation.", "friend");
			scr_text("* ...", "ramb");
				scr_text_shake(1, 99);
			scr_text("* P-Please...", "ramb");
				scr_text_shake(1, 99);
			scr_custom_call_after_textbox_delayed(function() {
				scr_scene_song_stop(0);                     // music cuts abruptly
				with (obj_friend_circle) fc_stare();        // ring slows to a stop, then they stare at him
			}, 0);
		break;

		case "self_14":
			scr_text("* No...", "ramb");
				scr_text_shake(1, 99);
			scr_text("* NO", "ramb");
				scr_text_shake(1, 99);
				scr_text_interrupt();     // the scream cuts straight into the cutscene
			scr_custom_call_after_textbox_delayed(function() {
				instance_create_depth(0, 0, 0, obj_ramb_possession);
			}, 0);
		break;
		
		case "self_15":
			scr_text("* Where...", "ramb");
			scr_text("* Where are we?", "ramb");
			scr_text("* Look above you.", "friend");
			scr_custom_call_after_textbox_delayed(function() {
				obj_ramb.face = "back";
				obj_ramb.expression = "look_up";   // turns around and looks up
			}, 20);
		break;
		
		case "self_16":
			scr_text("* Is that...?", "ramb");
			scr_text("* What are they doing here...", "ramb");
			scr_text("* What am... I... doing here...?", "ramb");
			scr_text("* We have some work to do.", "friend");
			scr_text("* You know the Last Prophecy, do you not?", "friend");
			scr_text("* Y-Yeah...?", "ramb");
			scr_text("* We need the heroes to see it after battling the Titan that will spawn shortly.", "friend");
			scr_text("* But...", "ramb");
			scr_text("* How did I...", "ramb");
			scr_text("* Never mind the \"ifs\", Ramb.|* Focus on the now.", "friend");
			scr_text("* Can't you...", "ramb");
			scr_text("* Can't you just", "ramb");
				scr_text_interrupt();
			scr_text("* Our physical being is not here at the moment.", "friend");
			scr_text("* So I would like you to put up the murals for me.", "friend");
			scr_text("* Do they... need to see it?", "ramb");
			scr_text("* It's very crucial, yes.", "friend");
			scr_text("* ...", "ramb");
			scr_text("* Anyhoo, I'd suggest moving out of the way.", "friend");
			scr_text("* Moving away from what", "ramb");
				scr_text_interrupt();     // cut off by the sword
			scr_custom_call_after_textbox_delayed(function() {
				instance_create_depth(0, 0, -100, obj_church_dodge);
			}, 0);
		break;
		
		case "self_17":
			scr_text("* What the", "ramb");
				scr_text_interrupt();     // cut off mid-line...
			scr_custom_call_after_textbox_delayed(function() {
				with (obj_melt_in) fountain_sound_start();   // ...straight into the fountain being created
			}, 0);
		break;
		
		case "self_18":
			scr_text("* That...", "ramb");
			scr_text("* That thing'll flatten 'em, you...", "ramb");
			scr_text("* They'll defeat it.|* It's just a matter of time.", "friend");
			scr_text("* So why spawn it...?", "ramb");
			scr_text("* So you have enough time to finish making these Prophecy glasses.", "friend");
			scr_text("* Let's get a move on, shall we?", "friend");
			scr_text("* ...", "ramb");
			scr_custom_call_after_textbox_delayed(function() {
				if (!instance_exists(obj_blackout)) instance_create_depth(0, 0, -9600, obj_blackout);
				with (obj_blackout) fade(1, 90);   // fade to black
				scr_scene_song_stop(1500);
			}, 20);
		break;
		
		case "self_19":
			if (!instance_exists(obj_ramb_silhouette)) instance_create_depth(0, 0, -9700, obj_ramb_silhouette);
			scr_text("* This...", "ramb");
			scr_text("* None of this is right.", "ramb");
			scr_text("* I'm definitely not... making Kris happy.", "ramb");
			scr_text("* Does Kris even know I'm here...?|* 'Course not.", "ramb");
			scr_text("* It's...", "ramb");
			scr_text("* If I'm not making Kris happy, then...", "ramb");
			scr_text("* My purpose is clearly... flexible.", "ramb");
			scr_text("* When...", "ramb");
			scr_text("* When will this nightmare end?", "ramb");
			scr_text("* ...", "ramb");
			scr_custom_call_after_textbox_delayed(function() {
				global.cutscene_lock = true;            // no Z during the fade/room change
				with (obj_ramb_silhouette) sil_off();   // slowly fades out, leaving pure black
			}, 0);
			scr_custom_call_after_textbox_delayed(function() {
				room_goto(rm_three);                    // ~3s fade + ~1s of black, then Chapter 5
			}, 230);
		break;
		
		case "self_20":
			scr_text("* Huh...", "ramb");
			scr_text("* Where am I... now...?", "ramb");
			scr_text("* Flower Castle!|* Home of the so-called beloved \"Flowery\"!", "friend");
			scr_text("* And where you'll be causing more of a ruckus for the party!", "friend");
			scr_text("* Why...", "ramb");
			scr_text("* We need the prince to reveal his true power.", "friend");
			scr_text("* This is the only effective way to do it.", "friend");
			scr_text("* You want me to... attack them?", "ramb");
			scr_text("* That's...", "ramb");
			scr_text("* Don't make me", "friend");
				scr_text_interrupt();     // he cuts in
			scr_text("* No, I'll... I'll do it.", "ramb");
			scr_text("* Just...", "ramb");
			scr_text("* ...", "ramb");
			scr_text("* I'm waiting.", "friend");
			scr_text("* Oh, and make sure it blends in with the other attacks!", "friend");
			scr_text("* But I don't...", "ramb");
			scr_text("* Just throw something at them.", "friend");
			scr_text("* ...Okay.", "ramb");
			scr_custom_call_after_textbox_delayed(function() {
				instance_create_depth(0, 0, 0, obj_shuriken);   // summons it, throws it, opens self_21 on its own
			}, 20);
		break;
		
		case "self_21":
			scr_text("* SUSIE!", "ralsei", noone, noone, false, true);   // offscreen: Ralsei's voice, no portrait
		break;
		
		case "self_22":
			scr_text("* ...", "ramb");
			scr_text("* Good, good.", "friend");
			scr_text("* Listen.", "friend");
			scr_text("* We will need you again tomorrow.", "friend");
			scr_text("* There is a... reveal... we need your physical help fine tuning.", "friend");
			scr_text("* Just let me die...", "ramb");
				scr_set_var_on_page(obj_ramb, "expression", "annoyed");
			scr_text("* Oh, but the fun is just getting started!", "friend");
			scr_text("* ...", "ramb");
			scr_custom_call_after_textbox_delayed(function() {
				global.cutscene_lock = true;   // no Z until it's black
				if (!instance_exists(obj_blackout)) instance_create_depth(0, 0, -9600, obj_blackout);
				with (obj_blackout) fade(1, 90);   // fade to black
				scr_scene_song_stop(1500);
			}, 20);
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", false, 20 + 90 + 30);   // black, a beat, then Z can go on
		break;
		
		case "self_23":
			if (!instance_exists(obj_ramb_silhouette)) instance_create_depth(0, 0, -9700, obj_ramb_silhouette);
			with (obj_ramb_silhouette) ramb_glitch = true;
			scr_text("* C'mon...", "ramb");
			scr_text("* I'm not gonna...", "ramb");
			scr_text("* Every bit of me's achin'...", "ramb");
			scr_text("* The pits of hell are calling my name...", "ramb");
			scr_text("* Why am I doing this...?", "ramb");
			scr_text("* There is... no benefit...", "ramb");
			scr_text("* It's all just...", "ramb");
			scr_text("* It's all ever been...", "ramb");
			scr_custom_call_after_textbox_delayed(function() {
				global.cutscene_lock = true;
				with (obj_ramb_silhouette) sil_off();   // slowly fades out, leaving pure black
			}, 0);
			scr_set_var_after_textbox_delayed(noone, "cutscene_lock", false, 170 + 30);   // ~3s fade, a beat of black
		break;
		
		case "self_24":
			scr_text("* A game.", "ramb");
			scr_text("* A stupid, stupid game of hurting.", "ramb");
			scr_text("* Well, y'know what?", "ramb");
			scr_text("* I'm done.", "ramb");
			scr_text("* It's over.", "ramb");
			scr_text("* Do what you will.", "ramb");
			scr_text("* ...", "ramb");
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