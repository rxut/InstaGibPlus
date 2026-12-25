class PureHUDHelper extends Actor;

var bool bInOvertime;
var int OvertimeOffset;
var int EndOfGameTime;
var bool bPaused;
var float GRISecondCountOffset;

// Dead: the server keeps our weapons and inventory for the trade window
// (2 x MaxTradeTimeMargin, bbPlayer state Dying) and they keep reaching us
// until it discards them. Stock discards them in Died. So for one HUD draw,
// the dead pawn the HUD is about to show (ChallengeHUD.HUDSetup's PawnOwner)
// goes without them: no ammo count, weapon bar or its pending switch, armor
// or boots once the health reads 0. Someone else's armor and boots come from
// their PRI (spectators, demos), which updates once a second, so those go
// too. RestoreDead puts it all back after the draw (traded shots still need
// the weapons). Returns None for the living and for spectators.
static function Pawn HideDead(HUD H, out Weapon W, out Weapon Pending, out Inventory Inv, out int Armor, out int Boots) {
	local PlayerPawn PP;
	local Pawn P;
	local bbPlayerReplicationInfo PRI;

	PP = PlayerPawn(H.Owner);
	if (PP == none)
		return none;
	P = PP;
	if (PP.ViewTarget != none && PP.ViewTarget.bIsPawn)
		P = Pawn(PP.ViewTarget);
	if (P.Health > 0 || P.PlayerReplicationInfo == none || P.PlayerReplicationInfo.bIsSpectator)
		return none;

	W = P.Weapon;
	Pending = P.PendingWeapon;
	Inv = P.Inventory;
	P.Weapon = none;
	P.PendingWeapon = none;
	P.Inventory = none;
	PRI = bbPlayerReplicationInfo(P.PlayerReplicationInfo);
	if (PRI != none) {
		Armor = PRI.Armor;
		Boots = PRI.Boots;
		PRI.Armor = 0;
		PRI.Boots = 0;
	}
	return P;
}

static function RestoreDead(Pawn P, Weapon W, Weapon Pending, Inventory Inv, int Armor, int Boots) {
	local bbPlayerReplicationInfo PRI;

	if (P == none)
		return;
	if (P.Weapon == none)
		P.Weapon = W;
	if (P.PendingWeapon == none)
		P.PendingWeapon = Pending;
	if (P.Inventory == none)
		P.Inventory = Inv;
	PRI = bbPlayerReplicationInfo(P.PlayerReplicationInfo);
	if (PRI != none) {
		if (PRI.Armor == 0)
			PRI.Armor = Armor;
		if (PRI.Boots == 0)
			PRI.Boots = Boots;
	}
}

// Demo playback: FlipAnimationFix drew each player with an animation of its
// own (bbPlayer.IGPlus_FlipFix_Plain), and the viewer (udemo's
// DemoPlaybackSpec) has no PostRender of ours to put the engine's back, as
// bbPlayer and bbCHSpectator do. Put back here, after the draw and before the
// engine plays the next frame. Drawn without this HUD, the engine plays that
// frame on the drawn animation, and bbPlayer.IGPlus_PB_Tick steps the
// player's own on. Server and client demos:
// both get this HUD (IGPlus_DemoClock.IGPlus_UsePureHUD). Not live, where
// bbPlayer and bbCHSpectator do it later in the frame. The HUD's owner does
// not tell: udemo gives it to the recorded player in a client demo's first
// person view.
static function RestoreDrawnAnims(HUD H) {
	local bbPlayer P;

	if (H.Level.NetMode != NM_Client)
		return;
	foreach H.AllActors(class'bbPlayer', P)
		if (P.Role == ROLE_SimulatedProxy && P.IGPlus_InDemoPlayback())
			P.IGPlus_AnimRestore();
}

// Armor, health, boots and the clock of all Pure HUDs, each of which calls this
// from its own DrawStatus.
static function DrawStatus(ChallengeHUD H, Canvas C)
{
	local float StatScale, ChestAmount, ThighAmount, H1, H2, X, Y, DamageTime;
	Local int ArmorAmount,i;
	Local inventory Inv;
	local bool bChestArmor, bShieldbelt, bThighArmor, bJumpBoots, bHasDoll;
	local Bot BotOwner;
	local TournamentPlayer TPOwner;
	local texture Doll, DollBelt;
	local int BootCharges;

	ArmorAmount = 0;
	i = 0;
	for( Inv=H.PawnOwner.Inventory; Inv!=None; Inv=Inv.Inventory )
	{
		if (Inv.bIsAnArmor)
		{
			if ( Inv.IsA('UT_Shieldbelt') )
				bShieldbelt = true;
			else if ( Inv.IsA('Thighpads') )
			{
				ThighAmount += Inv.Charge;
				bThighArmor = true;
			}
			else
			{
				bChestArmor = true;
				ChestAmount += Inv.Charge;
			}
			ArmorAmount += Inv.Charge;
		}
		else if ( Inv.IsA('UT_JumpBoots') )
		{
			bJumpBoots = true;
			BootCharges = Inv.Charge;
		}

		// Every item counts, armor and boots too: the list can loop for a moment
		// in netplay, and no player carries more than 100 items.
		i++;
		if ( i > 100 )
			break;
	}

	// Someone else's pawn (spectating, demos): their inventory never reaches
	// us, the boots come with their PlayerReplicationInfo (like the armor).
	if (bJumpBoots == false
		&& (H.PawnOwner.IsA('PlayerPawn') == false || PlayerPawn(H.PawnOwner).Player == none || PlayerPawn(H.PawnOwner).Player.IsA('ViewPort') == false)
		&& bbPlayerReplicationInfo(H.PawnOwner.PlayerReplicationInfo) != none
		&& bbPlayerReplicationInfo(H.PawnOwner.PlayerReplicationInfo).Boots > 0) {
		bJumpBoots = true;
		BootCharges = bbPlayerReplicationInfo(H.PawnOwner.PlayerReplicationInfo).Boots;
	}

	if ( !H.bHideStatus )
	{
		TPOwner = TournamentPlayer(H.PawnOwner);
		if ( C.ClipX < 400 )
			bHasDoll = false;
		else if ( TPOwner != None)
		{
			Doll = TPOwner.StatusDoll;
			DollBelt = TPOwner.StatusBelt;
			bHasDoll = true;
		}
		else
		{
			BotOwner = Bot(H.PawnOwner);
			if ( BotOwner != None )
			{
				Doll = BotOwner.StatusDoll;
				DollBelt = BotOwner.StatusBelt;
				bHasDoll = true;
			}
		}
		if ( bHasDoll )
		{
			C.Style = ERenderStyle.STY_Translucent;
			StatScale = H.Scale * H.StatusScale;
			X = C.ClipX - 128 * StatScale;
			C.SetPos(X, 0);
			if (H.PawnOwner.DamageScaling > 2.0)
				C.DrawColor = H.PurpleColor;
			else
				C.DrawColor = H.HUDColor;
			C.DrawTile(Doll, 128*StatScale, 256*StatScale, 0, 0, 128.0, 256.0);
			if ( bShieldBelt )
			{
				C.DrawColor = H.BaseColor;
				C.DrawColor.B = 0;
				C.SetPos(X, 0);
				C.DrawIcon(DollBelt, StatScale);
			}
			if ( bChestArmor )
			{
				ChestAmount = FMin(0.01 * ChestAmount,1);
				C.DrawColor = H.HUDColor * ChestAmount;
				C.SetPos(X, 0);
				C.DrawTile(Doll, 128*StatScale, 64*StatScale, 128, 0, 128, 64);
			}
			if ( bThighArmor )
			{
				ThighAmount = FMin(0.02 * ThighAmount,1);
				C.DrawColor = H.HUDColor * ThighAmount;
				C.SetPos(X, 64*StatScale);
				C.DrawTile(Doll, 128*StatScale, 64*StatScale, 128, 64, 128, 64);
			}
			if ( bJumpBoots )
			{
				C.DrawColor = H.HUDColor;
				C.SetPos(X, 128*StatScale);
				C.DrawTile(Doll, 128*StatScale, 64*StatScale, 128, 128, 128, 64);
			}
			C.Style = H.Style;
			if ( (H.PawnOwner == H.PlayerOwner) && H.Level.bHighDetailMode && !H.Level.bDropDetail )
			{
				for ( i=0; i<4; i++ )
				{
					DamageTime = H.Level.TimeSeconds - H.HitTime[i];
					if ( DamageTime < 1 )
					{
						C.SetPos(X + H.HitPos[i].X * StatScale, H.HitPos[i].Y * StatScale);
						if ( (H.HUDColor.G > 100) || (H.HUDColor.B > 100) )
							C.DrawColor = H.RedColor;
						else
							C.DrawColor = (H.WhiteColor - H.HudColor) * FMin(1, 2 * DamageTime);
						C.DrawColor.R = 255 * FMin(1, 2 * DamageTime);
						C.DrawTile(Texture'BotPack.HudElements1', StatScale * H.HitDamage[i] * 25, StatScale * H.HitDamage[i] * 64, 0, 64, 25.0, 64.0);
					}
				}
			}
		}
	}
	if ( H.bHideStatus && H.bHideAllWeapons )
	{
		X = 0.5 * C.ClipX;
		Y = C.ClipY - 64 * H.Scale;
	}
	else
	{
		X = C.ClipX - 128 * StatScale - 160 * H.Scale;
		Y = 64 * H.Scale;
	}
	C.SetPos(X,Y);
	if ( H.PawnOwner.Health < 50 )
	{
		H1 = 1.5 * H.TutIconBlink;
		H2 = 1 - H1;
		C.DrawColor = H.WhiteColor * H2 + (H.HUDColor - H.WhiteColor) * H1;
	}
	else
		C.DrawColor = H.HUDColor;
	C.DrawTile(Texture'BotPack.HudElements1', 148*H.Scale, 64*H.Scale, 128, 128, 128.0, 64.0);

	if ( H.PawnOwner.Health < 50 )
	{
		H1 = 1.5 * H.TutIconBlink;
		H2 = 1 - H1;
		C.DrawColor = C.DrawColor * H2 + (H.WhiteColor - C.DrawColor) * H1;
	}
	else
		C.DrawColor = H.WhiteColor;

	H.DrawBigNum(C, Max(0, H.PawnOwner.Health), X + 14 * H.Scale, Y + 16 * H.Scale, 1);

	C.DrawColor = H.HUDColor;

	if ( H.bHideStatus && H.bHideAllWeapons )
	{
		X = 0.5 * C.ClipX - 128 * H.Scale;
		Y = C.ClipY - 64 * H.Scale;
	}
	else
	{
		X = C.ClipX - 128 * StatScale - 160 * H.Scale;
		Y = 0;
	}
	C.SetPos(X, Y);
	C.DrawTile(Texture'BotPack.HudElements1', 148*H.Scale, 64*H.Scale, 0, 192, 128.0, 64.0);
	if ( H.bHideStatus && bShieldBelt )
		C.DrawColor = H.GoldColor;
	else
		C.DrawColor = H.WhiteColor;
	if (H.PawnOwner.IsA('PlayerPawn') == false || PlayerPawn(H.PawnOwner).Player == none || PlayerPawn(H.PawnOwner).Player.IsA('ViewPort') == false) {
		if (H.PawnOwner.PlayerReplicationInfo.IsA('bbPlayerReplicationInfo'))
			ArmorAmount = bbPlayerReplicationInfo(H.PawnOwner.PlayerReplicationInfo).Armor;
	}
	H.DrawBigNum(C, ArmorAmount, X + 14 * H.Scale, Y + 16 * H.Scale, 1);

	// Spectators, and demo playback viewers (udemo's DemoPlaybackSpec, the
	// stock CHSpectator of console demoplay).
	if ((bbPlayer(H.PlayerOwner) != None && bbPlayer(H.PlayerOwner).HUDInfo > 0) || CHSpectator(H.PlayerOwner) != None)
	{
		DrawTime(H, C);

		if (bJumpBoots)
		{
			C.DrawColor = H.HUDColor;
			if ( H.bHideStatus && H.bHideAllWeapons )
			{	// Draw after ammo.
				X = 0.5 * C.ClipX + 256 * H.Scale;
				Y = C.ClipY - 64 * H.Scale;
			}
			else
			{
				X = C.ClipX - 128 * StatScale - 160 * H.Scale;
				Y = 192 * H.Scale;
			}
			C.SetPos(X,Y);
			C.DrawTile(class'IGPlus_Assets'.static.Tex(Texture'PureBoots', "PureBoots"), 148*H.Scale, 64*H.Scale, 0, 0, 128.0, 64.0);
			C.DrawColor = H.WhiteColor;
			H.DrawBigNum(C, BootCharges, X + 14 * H.Scale, Y + 16 * H.Scale, 1);
		}
	}
}

// Demo playback, before the frame is drawn: a paused demo ticks no player, so
// none gets the pose IG+ draws it with, and RestoreDrawnAnims took the last one
// off. Each gets it back for this frame.
static function HoldDrawnAnims(HUD H) {
	local bbPlayer P;

	if (H.Level.Pauser == "" || H.Level.NetMode != NM_Client)
		return;
	foreach H.AllActors(class'bbPlayer', P)
		if (P.Role == ROLE_SimulatedProxy && P.IGPlus_InDemoPlayback())
			P.IGPlus_PB_HoldPose();
}

static function int GetClockTime(HUD H) {
	local int Rem;
	local TournamentGameReplicationInfo TGRI;

	TGRI = TournamentGameReplicationInfo(H.PlayerOwner.GameReplicationInfo);

	if (TGRI != none && (default.bPaused ^^ (H.Level.Pauser != ""))) {
		default.bPaused = !default.bPaused;
		if (default.bPaused) {
			default.GRISecondCountOffset = H.Level.TimeSeconds - TGRI.SecondCount;
		} else {
			TGRI.SecondCount = H.Level.TimeSeconds - default.GRISecondCountOffset;
		}
	}

	if (TGRI != none && TGRI.GameEndedComments == "") {
		// game hasnt ended yet
		Rem = TGRI.RemainingTime;
		if (Rem == 0) {
			if (TGRI.TimeLimit <= 0) {
				// playing with score limit
				default.EndOfGameTime = TGRI.ElapsedTime;
			} else {
				// regular play-time is over
				if (default.bInOvertime == false)
					default.OvertimeOffset = TGRI.ElapsedTime;

				default.bInOvertime = true;
				default.EndOfGameTime = TGRI.ElapsedTime - default.OvertimeOffset;
			}
		} else {
			// playing with time limit
			default.bInOvertime = false;
			default.EndOfGameTime = Rem;
		}
	}

	return default.EndOfGameTime;
}

static function DrawTime(ChallengeHUD H, Canvas C) {
	local int Min, Sec;
	local float FullSize;
	local float X, Y;
	local float XL;
	local int Seconds;
	local float CharX, CharY;
	local float CharXScaled, CharYScaled;

	CharX = 25.0;
	CharY = 64.0;
	CharXScaled = CharX * H.Scale * 1.03;
	CharYScaled = CharY * H.Scale * 1.03;

	C.DrawColor = H.HUDColor;

	Seconds = GetClockTime(H);
	Min = Seconds / 60;
	Sec = Seconds % 60;

	if (Min >= 200)
		XL = 25; // extra full 7-Seg char
	else if (Min >= 100)
		XL = 15; // extra 1 as 7-Seg char
	else
		XL = 0;

	if (H.bHideStatus) {
		if (H.bHideAllWeapons) {
			X = 0.5*C.ClipX - 384*H.Scale - XL*H.Scale;
			Y = C.ClipY - 64*H.Scale;
		} else {
			X = C.ClipX - 160*H.Scale - XL*H.Scale;
			Y = 128*H.Scale;
		}
	} else {
		X = C.ClipX - 128*H.StatusScale*H.Scale - 160*H.Scale - XL*H.Scale;
		Y = 128*H.Scale;
	}

	C.SetPos(X,Y);
	C.DrawTile(class'IGPlus_Assets'.static.Tex(Texture'PureTimeBG', "PureTimeBG"), 148*H.Scale + XL * H.Scale, 64*H.Scale, 0, 0, 128.0, 64.0);
	C.Style = H.Style;
	C.DrawColor = H.WhiteColor;

	X += XL * H.Scale;

	if (H.Level.bHighDetailMode)
		C.Style = ERenderStyle.STY_Translucent;

	FullSize = CharXScaled * 4 + 12 * H.Scale; //At least 4 digits and : (extra size not counted)

	C.SetPos( X + 70 * H.Scale, Y + 14 * H.Scale);
	C.CurX -= (FullSize / 2);
	if (Min >= 100) {
		C.CurX -= XL * H.Scale;
		C.DrawTile(Texture'BotPack.HudElements1', H.Scale*XL, CharYScaled, ((Min/100)%10)*CharX + (CharX - XL), 0, XL, CharY);
		Min = Min%100;
	}
	C.DrawTile(Texture'BotPack.HudElements1', CharXScaled, CharYScaled, (Min/10)*CharX, 0, CharX, CharY);
	C.DrawTile(Texture'BotPack.HudElements1', CharXScaled, CharYScaled, (Min%10)*CharX, 0, CharX, CharY);
	C.CurX -= 7 * H.Scale;
	C.DrawTile(Texture'BotPack.HudElements1', CharXScaled, CharYScaled, 25, 64, CharX, CharY); //DOUBLE DOT HERE
	C.CurX -= 6 * H.Scale;
	C.DrawTile(Texture'BotPack.HudElements1', CharXScaled, CharYScaled, (Sec/10)*CharX, 0, CharX, CharY);
	C.DrawTile(Texture'BotPack.HudElements1', CharXScaled, CharYScaled, (Sec%10)*CharX, 0, CharX, CharY);
}
