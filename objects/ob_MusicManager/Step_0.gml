time += global.delta_game_factor;

if (audio_is_playing(global.bgm_play))
{
var _bgm = global.bgm_play;
    
if (audio_is_playing(_bgm) && bpm != -4)
{
var _bgmPos = audio_sound_get_track_position(_bgm);
var _beat = false;
        
while (_bgmPos >= (time_bpm_to_seconds(bpm) * beats))
{
beats++;
_beat = true;
}
        
if (_beat)
global.beat = true;
else
global.beat = false;
}
}

global.delta_game_factor = (delta_time / 1000000) * 60;
global.delta_game_factor = 1;
global.delta_real_factor = global.delta_game_factor;