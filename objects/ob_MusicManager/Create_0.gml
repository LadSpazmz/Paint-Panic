time = 0;
beats = 0;
bgm = mu_TEST;
MuTime = 0;

if (bgm == mu_TEST)
bpm = 114;

global.bgm_play = audio_play_sound(bgm, 0, true);

off_beat = false;

global.delta_game_factor = 1;
global.delta_real_factor = global.delta_game_factor;
global.beat = false;