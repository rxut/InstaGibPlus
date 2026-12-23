class ServerSettings extends Object
	config(InstaGibPlus)
	perobjectconfig;

var config bool NNAnnouncer;

// Enable or disable.
var config bool bUTPureEnabled;	// Possible to enable/disable UTPure without changing ini's
// Advertising
var config byte Advertise;		// Adds a tag to the server name: 1 = in front, 2 = at the end, others = no
var config byte AdvertiseMsg;		// The tag: 0 = [CSHP], 1 = [IG+], others = [PWND]
// CenterView
var config bool bAllowCenterView;	// Allow use of CenterView
var config float CenterViewDelay;	// How long before allowing use of CenterView again
// BehindView
var config bool bAllowBehindView;	// Allow use of BehindView
// Others
var config byte TrackFOV;		// Track the FOV cheats [0 = no, 1 = strict, 2 = loose]
var config bool bAllowMultiWeapon;	// if true allows the multiweapon bug to be used on server.
var config bool bFastTeams;		// Allow quick teams changes
var config bool bUseClickboard;	// Use clickboard in Tournament Mode or not
var config int MinClientRate;		// Minimum allowed client rate.
var config int MaxClientRate;     // Maximum allowed client rate.
var config bool bAdvancedTeamSay;	// Enable or disable Advanced TeamSay.
var config bool bWarmup;		// Enable or disable warmup. (bTournament only)
var config bool bCoaches;		// Enable or disable coaching. (bTournament only)
var config bool bAutoPause;		// Enable or disable autopause. (bTournament only)
var config int PauseTotalTime;	// Total amount of Seconds a team may pause a game.
var config int PauseTime;		// Amount of seconds a team may pause pr pause/timeout.
var config int Timeouts;		// Max amount of times a team may take timeouts. (for Coaches)
var config byte ForceModels;		// 0 = Disallow, 1 = Client Selectable, 2 = Forced
var config byte ImprovedHUD;		// 0 = Disabled, 1 = Boots/Clock, 2 = Enhanced Team Info
var config bool bDelayedPickupSpawn;	// Enable or disable delayed first pickup spawn.
var config bool bUseFastWeaponSwitch;
var config bool bTellSpectators;	// Enable or disable telling spectators of reason for kicks.
var config string PlayerPacks[8];	// Config list of supported player packs
var config int ThrowVelocity;	// How far a player can throw weapons
var config float ThrowPickupDelay;	// Seconds before a thrower can take their weapon back
var config bool  bForceDemo;		// Forces clients to do demos.
var config bool  bAutoDebugData;	// Players run enableDebugData 1 for every match, like bForceDemo for demos.
var config bool  bRestrictTrading;
var config float MaxTradeTimeMargin; // Only relevant when bRestrictTrading is true
var config float TradePingMargin;
var config bool  bEnableAllWeaponTrades; // trades for the deterministic weapons too
var config float KillCamDelay;
var config float KillCamDuration;
var config bool  bJumpingPreservesMomentum;
var config bool  bOldLandingMomentum;
var config bool  bEnableSingleButtonDodge;
var config bool  bUseFlipAnimation;
var config bool  bEnableWallDodging;
var config bool  bDodgePreserveZMomentum;
var config int   MaxMultiDodges;
var config int   BrightskinMode; //0=None,1=Unlit
var config float PlayerScale;
var config bool  bAlwaysRenderFlagCarrier;
var config bool  bAlwaysRenderDroppedFlags;
var config int   MaxHitError;
var config float MaxJitterTime;
var config float WarpFixDelay;
var config float FireTimeout;
var config float DetFireClockMargin;
var config bool  bEnablePredictedSwitching;
var config bool  bEnablePredictedTranslocation;
var config bool  bEnablePredictedSelfKnockback;
var config bool  bEnablePushSafeAim;
var config bool  bEnableDeterministicTranslocator;
var config bool  bEnablePredictedDiscBoost;
var config float MinNetUpdateRate;
var config float MaxNetUpdateRate;
var config bool  bEnableInputReplication;
var config bool  bPlayersAlwaysRelevant;
var config bool  bEnablePingCompensatedSpawn;
var config bool  bEnableWarpFix;
var config bool  bEnableAdaptiveBuffering;
var config bool  bEnableTickInterpolation;
var config int   AdaptiveBufferingMax; // ms
var config bool  bEnableCarcassCollision;
var config bool  ShowTouchedPackage;
var config bool  bEnableHitboxDebugMode;

enum EJitterBoundingMode {
	JB_None,
	JB_CarrierOnly,
	JB_All
};

var config EJitterBoundingMode JitterBoundingMode;

enum EHitFeedbackMode {
	HFM_Disabled,
	HFM_VisibleOnly,
	HFM_Always
};

var config EHitFeedbackMode HitFeedbackMode;

enum EShowDamageNumberMode {
	DMG_Disabled,
	DMG_SpecOnly,
	DMG_AlwaysHUD,
	DMG_AlwaysHUDConsole
};

var config EShowDamageNumberMode ShowDamageNumberMode;

//Add the maplist where kickers will work using normal network
var config array<string> ExcludeMapsForKickers;

struct ForceSettingsEntry{
	var string Key;
	var string Value;
	var int Mode;
};
var config array<ForceSettingsEntry> ForcedSettings;

// Names of the settings an admin can change, in the menu or with "mutate IGPlusServerSet".
// The list is in the default properties. Add a new setting there too, and raise
// the size here and the count in IGPlus_TestCommandlet.TestSettingKeys.
var string SettingKeys[58];

// Predicted switching is built on the ServerMove path.
function bool PredictedSwitchingActive() {
	return bEnablePredictedSwitching && !bEnableInputReplication;
}

// Both also need ping compensation for their weapon (checked at use).
function bool PredictedTranslocationActive() {
	return bEnablePredictedTranslocation && !bEnableInputReplication;
}

function bool PredictedSelfKnockbackActive() {
	return bEnablePredictedSelfKnockback && !bEnableInputReplication;
}

function bool PushSafeAimActive() {
	return bEnablePushSafeAim && !bEnableInputReplication;
}

function bool DeterministicTranslocatorActive() {
	return bEnableDeterministicTranslocator && !bEnableInputReplication;
}

// Tick Interpolation uses the ServerMove path and has its own drawing.
function bool TickInterpolationActive() {
	return bEnableTickInterpolation && !bEnableInputReplication;
}

// Adaptive Buffering is built on the ServerMove path.
function bool AdaptiveBufferingActive() {
	return bEnableAdaptiveBuffering && !bEnableInputReplication;
}

// "" after the last one.
static final function string SettingKey(int i) {
	if (i < arraycount(default.SettingKeys))
		return default.SettingKeys[i];
	return "";
}

// The name as we write it, however it was typed. "" if there is no such setting.
static final function string NormalizeKey(string Key) {
	local int i;

	for (i = 0; i < arraycount(default.SettingKeys); i++)
		if (Key ~= default.SettingKeys[i])
			return default.SettingKeys[i];
	return "";
}

function DumpSetting(PlayerPawn P, string S) {
	P.ClientMessage(S$"="$GetPropertyText(S));
}

function DumpServerSettings(PlayerPawn P) {
	local int i;

	P.ClientMessage("SettingsObject="$self);
	for (i = 0; i < arraycount(SettingKeys); i++)
		DumpSetting(P, SettingKeys[i]);
	DumpSetting(P, "DetFireClockMargin"); // not for the menu
}

defaultproperties
{
	bUTPureEnabled=True
	Advertise=1
	AdvertiseMsg=1
	CenterViewDelay=1.000000
	bAllowBehindView=False
	TrackFOV=0
	bAutoPause=True
	PauseTotalTime=300
    PauseTime=60
	bFastTeams=True
	bUseClickboard=True
	MinClientRate=10000
	MaxClientRate=25000
	bAdvancedTeamSay=True
	bWarmup=True
	ForceModels=1
	ImprovedHUD=1
	bDelayedPickupSpawn=False
	bUseFastWeaponSwitch=False
	ThrowVelocity=750
	ThrowPickupDelay=1.5
	NNAnnouncer=True
	MaxHitError=10000
	MaxJitterTime=0.1
	WarpFixDelay=0.25
	FireTimeout=0.1
	DetFireClockMargin=0.5
	bEnablePredictedSwitching=True
	bEnablePredictedTranslocation=True
	bEnablePredictedSelfKnockback=True
	bEnablePushSafeAim=True
	bEnableDeterministicTranslocator=True
	bEnablePredictedDiscBoost=True
	MinNetUpdateRate=60.0
	MaxNetUpdateRate=200.0
	ShowTouchedPackage=False
	bRestrictTrading=True
	MaxTradeTimeMargin=0.1
	TradePingMargin=0.5
	bEnableAllWeaponTrades=False
	KillCamDelay=0.0
	KillCamDuration=2.0
	bJumpingPreservesMomentum=False
	bOldLandingMomentum=True
	bEnableSingleButtonDodge=True
	bUseFlipAnimation=True
	bEnableWallDodging=False
	bDodgePreserveZMomentum=False
	MaxMultiDodges=1
	BrightskinMode=1
	PlayerScale=1.0
	bEnableInputReplication=False
	bAlwaysRenderFlagCarrier=False
	bAlwaysRenderDroppedFlags=False
	bPlayersAlwaysRelevant=True
	bEnablePingCompensatedSpawn=True
	JitterBoundingMode=JB_None
	bEnableWarpFix=False
	bEnableAdaptiveBuffering=False
	bEnableTickInterpolation=False
	AdaptiveBufferingMax=40
	bEnableCarcassCollision=True
	HitFeedbackMode=HFM_Always
	ShowDamageNumberMode=DMG_Disabled
	bEnableHitboxDebugMode=False

	SettingKeys(0)="bAutoPause"
	SettingKeys(1)="PauseTotalTime"
	SettingKeys(2)="PauseTime"
	SettingKeys(3)="bForceDemo"
	SettingKeys(4)="bAutoDebugData"
	SettingKeys(5)="bRestrictTrading"
	SettingKeys(6)="MaxTradeTimeMargin"
	SettingKeys(7)="TradePingMargin"
	SettingKeys(8)="bEnableAllWeaponTrades"
	SettingKeys(9)="KillCamDelay"
	SettingKeys(10)="KillCamDuration"
	SettingKeys(11)="bWarmup"
	SettingKeys(12)="bCoaches"
	SettingKeys(13)="Timeouts"
	SettingKeys(14)="bFastTeams"
	SettingKeys(15)="bUseClickboard"
	SettingKeys(16)="bAdvancedTeamSay"
	SettingKeys(17)="bAllowMultiWeapon"
	SettingKeys(18)="bDelayedPickupSpawn"
	SettingKeys(19)="bUseFastWeaponSwitch"
	SettingKeys(20)="bTellSpectators"
	SettingKeys(21)="bJumpingPreservesMomentum"
	SettingKeys(22)="bOldLandingMomentum"
	SettingKeys(23)="bEnableSingleButtonDodge"
	SettingKeys(24)="bUseFlipAnimation"
	SettingKeys(25)="bEnableWallDodging"
	SettingKeys(26)="bDodgePreserveZMomentum"
	SettingKeys(27)="MaxMultiDodges"
	SettingKeys(28)="BrightskinMode"
	SettingKeys(29)="PlayerScale"
	SettingKeys(30)="bAlwaysRenderFlagCarrier"
	SettingKeys(31)="bAlwaysRenderDroppedFlags"
	SettingKeys(32)="MaxHitError"
	SettingKeys(33)="MaxJitterTime"
	SettingKeys(34)="WarpFixDelay"
	SettingKeys(35)="FireTimeout"
	SettingKeys(36)="bEnablePredictedSwitching"
	SettingKeys(37)="bEnablePredictedTranslocation"
	SettingKeys(38)="bEnablePredictedSelfKnockback"
	SettingKeys(39)="bEnablePushSafeAim"
	SettingKeys(40)="bEnableDeterministicTranslocator"
	SettingKeys(41)="bEnablePredictedDiscBoost"
	SettingKeys(42)="MinNetUpdateRate"
	SettingKeys(43)="MaxNetUpdateRate"
	SettingKeys(44)="bEnableInputReplication"
	SettingKeys(45)="bPlayersAlwaysRelevant"
	SettingKeys(46)="bEnablePingCompensatedSpawn"
	SettingKeys(47)="JitterBoundingMode"
	SettingKeys(48)="bEnableWarpFix"
	SettingKeys(49)="bEnableAdaptiveBuffering"
	SettingKeys(50)="bEnableTickInterpolation"
	SettingKeys(51)="AdaptiveBufferingMax"
	SettingKeys(52)="MinClientRate"
	SettingKeys(53)="MaxClientRate"
	SettingKeys(54)="ShowTouchedPackage"
	SettingKeys(55)="HitFeedbackMode"
	SettingKeys(56)="ShowDamageNumberMode"
	SettingKeys(57)="bEnableHitboxDebugMode"
}
