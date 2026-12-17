player_get_input();

if (press_a)
	jumpBuffer = 15;

jumpBuffer = Approach(jumpBuffer, 0, 1);

if (global.beat && image_blend != c_lime && timerBeat <= 0)
{
image_blend = c_lime;
timerBeat = 1;
}
if (global.beat && image_blend == c_lime && timerBeat <= 0)
{
image_blend = c_white;
timerBeat = 1;
}

timerBeat--;