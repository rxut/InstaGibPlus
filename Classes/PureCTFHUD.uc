class PureCTFHUD extends ChallengeCTFHUD;

// Server demo playback while following a player: no "Live Feed from <name>"
// line. ChallengeHUD.PostRender draws it when the viewed pawn bIsPlayer, and
// reads bIsPlayer nowhere else for the viewed pawn. A client demo of that
// player shows no such line either. Live spectators keep it.
simulated function PostRender(canvas Canvas)
{
	local bbPlayer Followed;
	local Pawn Dead;
	local Weapon DeadWeapon, DeadPending;
	local Inventory DeadInventory;
	local int DeadArmor, DeadBoots;

	// Dead: draw as stock does once the inventory is gone (see HideDead).
	Dead = class'PureHUDHelper'.static.HideDead(self, DeadWeapon, DeadPending, DeadInventory, DeadArmor, DeadBoots);

	if (PlayerPawn(Owner) != none)
		Followed = bbPlayer(PlayerPawn(Owner).ViewTarget);
	if (Followed != none && Followed.IGPlus_SDIsServerDemoProxy() && Followed.bIsPlayer) {
		Followed.bIsPlayer = false;
		Super.PostRender(Canvas);
		Followed.bIsPlayer = true;
	} else {
		Super.PostRender(Canvas);
	}

	class'PureHUDHelper'.static.RestoreDead(Dead, DeadWeapon, DeadPending, DeadInventory, DeadArmor, DeadBoots);
	class'PureHUDHelper'.static.RestoreDrawnAnims(self);
}

simulated event PreRender(canvas Canvas)
{
	Super.PreRender(Canvas);
	class'PureHUDHelper'.static.HoldDrawnAnims(self);
}

simulated function DrawStatus(Canvas Canvas)
{
	class'PureHUDHelper'.static.DrawStatus(self, Canvas);
}

function Timer()
{
	if ((PawnOwner != None) && PawnOwner.PlayerReplicationInfo.HasFlag != None && PawnOwner.PlayerReplicationInfo.HasFlag.IsA('PureFlag'))
		Super(ChallengeTeamHUD).Timer();
	else
		Super.Timer();
}

// Predicted switching: on the client, UPlayer::Exec offers a bound command to
// myHUD before the PlayerPawn, so IG+ sees the switch binds here first.
// See bbPlayer.IGPlus_ClientWeaponCommand.
exec function SwitchWeapon(byte F) { class'bbPlayer'.static.IGPlus_HUDWeaponCommand(Owner, 1, F, none); }
exec function GetWeapon(class<Weapon> NewWeaponClass) { class'bbPlayer'.static.IGPlus_HUDWeaponCommand(Owner, 2, 0, NewWeaponClass); }
exec function NextWeapon() { class'bbPlayer'.static.IGPlus_HUDWeaponCommand(Owner, 3, 0, none); }
exec function PrevWeapon() { class'bbPlayer'.static.IGPlus_HUDWeaponCommand(Owner, 4, 0, none); }
exec function SwitchToBestWeapon() { class'bbPlayer'.static.IGPlus_HUDWeaponCommand(Owner, 5, 0, none); }
