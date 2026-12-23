// The cylinders that draw the hitboxes in hitbox debug mode, one of each kind per
// player. The reduced hitbox and its head show while the player who looks holds
// a weapon that uses them, the full one while they hold any other.
class bbHitboxCylinder extends Actor
	abstract;

var Pawn PawnRef;
var PlayerPawn CachedLocalPlayerPawn;
var bool bLocalPlayerPawnCached;
var bool bRegistered;   // with the local player, to be placed after the players are drawn
var bool bReduced;      // a cylinder of the reduced hitbox

var IGPlus_WeaponImplementationBase WImpBase;   // found on the client too
var WeaponSettingsRepl WSettings;

replication
{
	reliable if (Role == ROLE_Authority)
		PawnRef;
}

simulated final function WeaponSettingsRepl FindWeaponSettings() {
	local WeaponSettingsRepl S;

	foreach AllActors(class'WeaponSettingsRepl', S)
		return S;

	return none;
}

simulated final function WeaponSettingsRepl GetWeaponSettings() {
	if (WSettings != none)
		return WSettings;

	WSettings = FindWeaponSettings();
	return WSettings;
}

simulated function IGPlus_WeaponImplementationBase FindWImpBase() {
	if (WImpBase == none)
		foreach AllActors(class'IGPlus_WeaponImplementationBase', WImpBase)
			break;
	return WImpBase;
}

simulated function PlayerPawn GetLocalPlayerPawn()
{
	local PlayerPawn P;

	if (bLocalPlayerPawnCached)
		return CachedLocalPlayerPawn;

	foreach AllActors(class'PlayerPawn', P)
	{
		if ( Viewport(P.Player) != none )
		{
			CachedLocalPlayerPawn = P;
			bLocalPlayerPawnCached = true;
			return P;
		}
	}

	bLocalPlayerPawnCached = true;
	CachedLocalPlayerPawn = none;
	return none;
}

simulated function bool WeaponUsesReducedHitbox(PlayerPawn P) {
	if (P == none || P.Weapon == none)
		return false;
	return P.Weapon.IsA('SniperRifle') && WSettings.SniperUseReducedHitbox
		|| P.Weapon.IsA('ShockRifle') && WSettings.ShockBeamUseReducedHitbox
		|| P.Weapon.IsA('Enforcer') && WSettings.EnforcerUseReducedHitbox;
}

simulated function bool NothingToShow() {
	return PawnRef == none || PawnRef.bHidden || WSettings == none || PawnRef.PlayerReplicationInfo == none || PawnRef.PlayerReplicationInfo.bIsSpectator;
}

// Puts the cylinder on PawnRef. False: there is none to draw.
simulated function bool PlaceCylinder() {
	return false;
}

simulated event Tick(float DeltaTime) {
	local rotator NewRot;
	local PlayerPawn LocalP;

	Super.Tick(DeltaTime);
	// On a client it is placed again where the model is drawn (bbPlayer.IGPlus_LocationOffsetFix_AfterAll).
	if (bRegistered == false && Role < ROLE_Authority && bbPlayer(GetLocalPlayerPawn()) != none) {
		bbPlayer(GetLocalPlayerPawn()).IGPlus_AddDebugHitbox(self);
		bRegistered = true;
	}

	bHidden = true;
	if (NothingToShow() || Role == ROLE_Authority)
		return;

	LocalP = GetLocalPlayerPawn();
	if (WeaponUsesReducedHitbox(LocalP) != bReduced)
		return;
	if (LocalP != none && LocalP.ViewTarget == PawnRef && !LocalP.bBehindView)
		return;
	if (PlaceCylinder() == false)
		return;

	NewRot.Yaw = PawnRef.Rotation.Yaw;
	SetRotation(NewRot);
	bHidden = false;
}

simulated event PostNetBeginPlay() {
	Super.PostNetBeginPlay();

	GetWeaponSettings(); // Get WSettings

	bHidden = NothingToShow() || WeaponUsesReducedHitbox(GetLocalPlayerPawn()) != bReduced;
}

defaultproperties
{
	DrawType=DT_Mesh
	Mesh=Mesh'IGPlus_HitboxCylinder'
	AnimSequence=All
	DrawScale=1.0
	bUnlit=True
	RemoteRole=ROLE_SimulatedProxy
	bAlwaysRelevant=true
	bOwnerNoSee=True
}
