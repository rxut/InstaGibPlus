// The combo window's stand-in (ST_ShockRifle.IGPlus_WindowBall): the ball it
// stands for has exploded on a player, and its owner's beam still makes the
// combo the owner's screen showed. It only carries that blast
// (ST_ShockProj.SuperExplosion), in the tick it is made: it touches nothing,
// is sent to nobody and is not a ball of anyone's records.
class ST_ShockProjWindow extends ST_ShockProj;

simulated function PostBeginPlay() {
	ForEach AllActors(Class'IGPlus_WeaponImplementation', WImp)
		break;
	IGPlus_bWindowCombo = true;
}

defaultproperties
{
	RemoteRole=ROLE_None
	bHidden=True
	bCollideActors=False
	bCollideWorld=False
	bProjTarget=False
	Physics=PHYS_None
	AmbientSound=None
	LightType=LT_None
	LifeSpan=0.3
}
