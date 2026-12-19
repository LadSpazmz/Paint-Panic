scr_collision_init();
timer = 0;

#region MOVEMENT

SpdAcc = .35;
SpdAccRUN = .7;
WalkCap = 5.5;
currentSpd = WalkCap;
grav = .5;
grounded = false;

#endregion MOVEMENT

#region IMAGE

image_speed = .25;

depth = -11;

DirXscale = image_xscale;
DirYscale = image_yscale;

angle = 0;

#endregion IMAGE

#region COMBAT

Attacking = false;

#endregion COMBAT

#region STATES

enum evilot_states
{
	idle,
	notice,
	chase
}

idleTimer = 0;
noticeTimer = 0;
afterimageTimer = 0;

sc_SELF_Idle = function()	{
idleTimer += .65;	hsp = (dsin(idleTimer + .5));

if (point_distance(x, y, ob_Player.x, ob_Player.y) <= 320)	{
noticeTimer = 23;	state = evilot_states.notice;	}
}

sc_SELF_Notice = function()	{
hsp = Approach(hsp,0,.65);	vsp = Approach(vsp,0,.65);

if (noticeTimer >= 0)
noticeTimer--;	else state = evilot_states.chase;
}

sc_SELF_Chase = function()	{
if (point_distance(x, y, ob_Player.x, ob_Player.y) >= 520)
state = evilot_states.idle;

if (instance_exists(ob_Player))	{
if (ob_Player.x != x)	DirXscale = sign(ob_Player.x - x);	hsp = Approach(hsp,2.5*DirXscale,.15)	}
if (afterimageTimer >= 0)	
afterimageTimer--;	else {	afterimageTimer = 5;	with(instance_create_layer(x,y,"instances",ob_Afterimage))	{	sprite_index = other.sprite_index	image_index = other.image_index	image_angle = other.angle	palSprite = sp_Enemy_Evilot_Afterimage_Palette	PaletteSelect = choose(1,2)	}	}
}

state = evilot_states.idle;
enemy_states = []
enemy_states[evilot_states.idle] = sc_SELF_Idle
enemy_states[evilot_states.notice] = sc_SELF_Notice
enemy_states[evilot_states.chase] = sc_SELF_Chase

#endregion STATES

turnAngle = 0;
visuals = function() {
if (state = evilot_states.idle)	{	timer += 1;	angle = (dsin(timer - 2.5) * 17);	}
if (state = evilot_states.notice)	{	timer = 0;	angle = Approach(angle,0,1);	}
if (state = evilot_states.chase)	{	timer = 0;	if (ob_Player.x != x)	{	DirXscale = sign(ob_Player.x - x);	turnAngle = lerp(turnAngle,27.5,.0015);	angle = Approach(angle,-27.5*DirXscale,turnAngle);	}	}	else	turnAngle = 0;
}