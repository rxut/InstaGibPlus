class WeaponSettings extends Object perobjectconfig;

var config bool bReplaceImpactHammer;
var config bool bReplaceTranslocator;
var config bool bReplaceEnforcer;
var config bool bReplaceBioRifle;
var config bool bReplaceShockRifle;
var config bool bReplaceSuperShockRifle;
var config bool bReplacePulseGun;
var config bool bReplaceRipper;
var config bool bReplaceMinigun;
var config bool bReplaceFlakCannon;
var config bool bReplaceRocketLauncher;
var config bool bReplaceSniperRifle;
var config bool bReplaceWarheadLauncher;

var config bool  bEnableEnhancedSplashBio;
var config bool  bEnableEnhancedSplashShockCombo;
var config bool  bEnableEnhancedSplashShockProjectile;
var config bool  bEnableEnhancedSplashRipperSecondary;
var config bool  bEnableEnhancedSplashFlakSlug;
var config bool  bEnableEnhancedSplashRockets;
var config bool  bEnhancedSplashIgnoreStationaryPawns;
var config float SplashMaxDiffraction;
var config float SplashMinDiffractionDistance;
var config float SplashWraparoundRadiusScale;

var config float HeadHalfHeight;
var config float HeadRadius;

var config float WarheadSelectTime;
var config float WarheadDownTime;

var config float SniperSelectTime;
var config float SniperDownTime;
var config float SniperDamage;
var config float SniperHeadshotDamage;
var config float SniperMomentum;
var config float SniperHeadshotMomentum;
var config float SniperReloadTime;
var config bool  SniperUseReducedHitbox;

var config float EightballSelectTime;
var config float EightballDownTime;
var config float RocketDamage;
var config float RocketSelfDamage;
var config float RocketHurtRadius;
var config float RocketMomentum;
var config float RocketSpreadSpacingDegrees;
var config float RocketSpeed;
var config float GrenadeDamage;
var config float GrenadeHurtRadius;
var config float GrenadeMomentum;
var config bool  RocketCompensatePing;

var config float FlakSelectTime;
var config float FlakPostSelectTime;
var config float FlakDownTime;
var config float FlakChunkDamage;
var config float FlakChunkMomentum;
var config float FlakChunkLifespan;
var config float FlakChunkDropOffStart;
var config float FlakChunkDropOffEnd;
var config float FlakChunkDropOffDamageRatio;
var config bool  FlakChunkRandomSpread;
var config float FlakChunkRandomSpreadSize;
var config float FlakSlugDamage;
var config float FlakSlugHurtRadius;
var config float FlakSlugMomentum;
var config bool  FlakCompensatePing;

var config float RipperSelectTime;
var config float RipperDownTime;
var config float RipperHeadshotDamage;
var config float RipperHeadShotDamageWallMultiplier;
var config float RipperHeadshotMomentum;
var config float RipperPrimaryDamage;
var config float RipperPrimaryDamageWallMultiplier;
var config float RipperPrimaryMomentum;
var config float RipperSecondaryHurtRadius;
var config float RipperSecondaryDamage;
var config float RipperSecondaryMomentum;
var config bool  RipperCompensatePing;

var config float MinigunSelectTime;
var config float MinigunDownTime;
var config float MinigunSpinUpTime;
var config float MinigunUnwindTime;
var config float MinigunBulletInterval;
var config float MinigunAlternateBulletInterval;
var config float MinigunMinDamage;
var config float MinigunMaxDamage;
var config float MinigunAltMinDamage;
var config float MinigunAltMaxDamage;

var config float PulseSelectTime;
var config float PulseDownTime;
var config float PulseSphereDamage;
var config float PulseSphereMomentum;
var config float PulseSphereSpeed;
var config float PulseSphereFireRate;
var config float PulseSphereCollisionRadius;
var config float PulseSphereCollisionHeight;
var config float PulseBoltDPS;
var config float PulseBoltMomentum;
var config float PulseBoltMaxAccumulate;
var config float PulseBoltGrowthDelay;
var config int   PulseBoltMaxSegments;
var config bool  PulseCompensatePing;

var config float ShockSelectTime;
var config float ShockDownTime;
var config float ShockBeamDamage;
var config float ShockBeamMomentum;
var config bool  ShockBeamUseReducedHitbox;
var config float ShockProjectileDamage;
var config float ShockProjectileHurtRadius;
var config float ShockProjectileMomentum;
var config bool  ShockProjectileBlockBullets;
var config bool  ShockProjectileBlockFlakChunk;
var config bool  ShockProjectileBlockFlakSlug;
var config bool  ShockProjectileTakeDamage;
var config float ShockProjectileHealth;
var config float ShockComboDamage;
var config float ShockComboMomentum;
var config float ShockComboHurtRadius;
var config int   ShockComboRewindMax;

var config float BioSelectTime;
var config float BioDownTime;
var config float BioDamage;
var config float BioMomentum;
var config bool  BioPrimaryInstantExplosion; 
var config float BioAltDamage;
var config float BioAltMomentum;
var config float BioHurtRadiusBase;
var config float BioHurtRadiusMax;
var config bool  BioCompensatePing;

var config float EnforcerSelectTime;
var config float EnforcerDownTime;
var config float EnforcerDamage;
var config float EnforcerMomentum;
var config float EnforcerReloadTime;
var config float EnforcerReloadTimeAlt;
var config float EnforcerReloadTimeRepeat;
var config bool  EnforcerUseReducedHitbox;

var config bool  EnforcerAllowDouble;
var config float EnforcerDamageDouble;
var config float EnforcerMomentumDouble;
var config float EnforcerShotOffsetDouble;
var config float EnforcerReloadTimeDouble;
var config float EnforcerReloadTimeAltDouble;
var config float EnforcerReloadTimeRepeatDouble;

var config float HammerSelectTime;
var config float HammerDownTime;
var config float HammerDamage;
var config float HammerMomentum;
var config float HammerSelfDamage;
var config float HammerSelfMomentum;
var config float HammerAltDamage;
var config float HammerAltMomentum;
var config float HammerAltSelfDamage;
var config float HammerAltSelfMomentum;

var config float TranslocatorSelectTime;
var config float TranslocatorOutSelectTime;
var config float TranslocatorDownTime;
var config float TranslocatorHealth;
var config bool  TranslocatorCompensatePing;

// Also turns on Sub Tick Compensation (UTPlusDummy.CompStart) and Precise
// Rewind Time (bbPlayer.IGPlus_PRTNote).
var config bool  bEnablePingCompensation;

var config int   PreciseRewindTimeMaxDeviationMs;

var config int   PingCompensationMax;

// NextIG and NextSA only: do shots from a player who just died still count?
// Every other mode reads the server setting bEnableAllWeaponTrades.
var config bool  bEnableTrades;

// Fire Time Order: rifle and sniper shots that reach the server in the same
// tick run in the order they were fired, not in the order their packets
// arrived (bbPlayer.IGPlus_QueueShot). Off here. NextIG, NextSA and NextSDOM start with
// it on (WeaponSettingsNext).
var config bool  bEnableFireTimeOrder;

var config bool  bEnableAnimationAdaptiveHeadHitbox;

var config int   InvisibilityDuration;

var config int   ShieldBeltCharge;

var config int   ArmorCharge;

var config int   ThighPadsCharge;

var config int   HealthPackHealingAmount;

// Names of the settings an admin can change, in the menu or with "mutate IGPlusWeaponSet".
// The list is in the default properties. Add a new setting there too, and raise
// the size here and the count in IGPlus_TestCommandlet.TestSettingKeys. And see TrimConfigTo.
var string SettingKeys[153];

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

// NextIG (Mode 1) and NextSA (Mode 2) keep only the settings they use in
// their ini section: the rewind and hitbox ones, and their own weapon's (the
// same ones the menu's Weapon tab shows, IGPlus_WeaponSettingsContent).
// SaveConfig always writes every setting, so the others are taken out again
// after it. A setting that is not in the ini keeps its default.
// A new setting has to be added here, or it stays in those sections.
function TrimConfigTo(int Mode) {
	if (Mode != 1 && Mode != 2 && Mode != 3) {
		// Not read outside the Next modes.
		ClearConfig("bEnableTrades");
		return;
	}
	// NextSDOM keeps the rest of its section.
	if (Mode == 3)
		return;
	ClearConfig("bReplaceImpactHammer");
	ClearConfig("bReplaceTranslocator");
	ClearConfig("bReplaceEnforcer");
	ClearConfig("bReplaceBioRifle");
	ClearConfig("bReplaceShockRifle");
	ClearConfig("bReplaceSuperShockRifle");
	ClearConfig("bReplacePulseGun");
	ClearConfig("bReplaceRipper");
	ClearConfig("bReplaceMinigun");
	ClearConfig("bReplaceFlakCannon");
	ClearConfig("bReplaceRocketLauncher");
	ClearConfig("bReplaceSniperRifle");
	ClearConfig("bReplaceWarheadLauncher");
	ClearConfig("bEnableEnhancedSplashBio");
	ClearConfig("bEnableEnhancedSplashShockCombo");
	ClearConfig("bEnableEnhancedSplashShockProjectile");
	ClearConfig("bEnableEnhancedSplashRipperSecondary");
	ClearConfig("bEnableEnhancedSplashFlakSlug");
	ClearConfig("bEnableEnhancedSplashRockets");
	ClearConfig("bEnhancedSplashIgnoreStationaryPawns");
	ClearConfig("SplashMaxDiffraction");
	ClearConfig("SplashMinDiffractionDistance");
	ClearConfig("SplashWraparoundRadiusScale");
	ClearConfig("WarheadSelectTime");
	ClearConfig("WarheadDownTime");
	// The Next rifles come up as the NewNet rifles do, with no setting.
	ClearConfig("SniperSelectTime");
	ClearConfig("SniperDownTime");
	if (Mode != 2) ClearConfig("SniperDamage");
	if (Mode != 2) ClearConfig("SniperHeadshotDamage");
	if (Mode != 2) ClearConfig("SniperMomentum");
	if (Mode != 2) ClearConfig("SniperHeadshotMomentum");
	if (Mode != 2) ClearConfig("SniperReloadTime");
	if (Mode != 2) ClearConfig("SniperUseReducedHitbox");
	ClearConfig("EightballSelectTime");
	ClearConfig("EightballDownTime");
	ClearConfig("RocketDamage");
	ClearConfig("RocketSelfDamage");
	ClearConfig("RocketHurtRadius");
	ClearConfig("RocketMomentum");
	ClearConfig("RocketSpreadSpacingDegrees");
	ClearConfig("RocketSpeed");
	ClearConfig("GrenadeDamage");
	ClearConfig("GrenadeHurtRadius");
	ClearConfig("GrenadeMomentum");
	ClearConfig("RocketCompensatePing");
	ClearConfig("FlakSelectTime");
	ClearConfig("FlakPostSelectTime");
	ClearConfig("FlakDownTime");
	ClearConfig("FlakChunkDamage");
	ClearConfig("FlakChunkMomentum");
	ClearConfig("FlakChunkLifespan");
	ClearConfig("FlakChunkDropOffStart");
	ClearConfig("FlakChunkDropOffEnd");
	ClearConfig("FlakChunkDropOffDamageRatio");
	ClearConfig("FlakChunkRandomSpread");
	ClearConfig("FlakChunkRandomSpreadSize");
	ClearConfig("FlakSlugDamage");
	ClearConfig("FlakSlugHurtRadius");
	ClearConfig("FlakSlugMomentum");
	ClearConfig("FlakCompensatePing");
	ClearConfig("RipperSelectTime");
	ClearConfig("RipperDownTime");
	ClearConfig("RipperHeadshotDamage");
	ClearConfig("RipperHeadShotDamageWallMultiplier");
	ClearConfig("RipperHeadshotMomentum");
	ClearConfig("RipperPrimaryDamage");
	ClearConfig("RipperPrimaryDamageWallMultiplier");
	ClearConfig("RipperPrimaryMomentum");
	ClearConfig("RipperSecondaryHurtRadius");
	ClearConfig("RipperSecondaryDamage");
	ClearConfig("RipperSecondaryMomentum");
	ClearConfig("RipperCompensatePing");
	ClearConfig("MinigunSelectTime");
	ClearConfig("MinigunDownTime");
	ClearConfig("MinigunSpinUpTime");
	ClearConfig("MinigunUnwindTime");
	ClearConfig("MinigunBulletInterval");
	ClearConfig("MinigunAlternateBulletInterval");
	ClearConfig("MinigunMinDamage");
	ClearConfig("MinigunMaxDamage");
	ClearConfig("MinigunAltMinDamage");
	ClearConfig("MinigunAltMaxDamage");
	ClearConfig("PulseSelectTime");
	ClearConfig("PulseDownTime");
	ClearConfig("PulseSphereDamage");
	ClearConfig("PulseSphereMomentum");
	ClearConfig("PulseSphereSpeed");
	ClearConfig("PulseSphereFireRate");
	ClearConfig("PulseSphereCollisionRadius");
	ClearConfig("PulseSphereCollisionHeight");
	ClearConfig("PulseBoltDPS");
	ClearConfig("PulseBoltMomentum");
	ClearConfig("PulseBoltMaxAccumulate");
	ClearConfig("PulseBoltGrowthDelay");
	ClearConfig("PulseBoltMaxSegments");
	ClearConfig("PulseCompensatePing");
	ClearConfig("ShockSelectTime");
	ClearConfig("ShockDownTime");
	ClearConfig("ShockBeamDamage");
	ClearConfig("ShockBeamMomentum");
	if (Mode != 1) ClearConfig("ShockBeamUseReducedHitbox");
	ClearConfig("ShockProjectileDamage");
	ClearConfig("ShockProjectileHurtRadius");
	ClearConfig("ShockProjectileMomentum");
	ClearConfig("ShockProjectileBlockBullets");
	ClearConfig("ShockProjectileBlockFlakChunk");
	ClearConfig("ShockProjectileBlockFlakSlug");
	ClearConfig("ShockProjectileTakeDamage");
	ClearConfig("ShockProjectileHealth");
	ClearConfig("ShockComboDamage");
	ClearConfig("ShockComboMomentum");
	ClearConfig("ShockComboHurtRadius");
	ClearConfig("ShockComboRewindMax");
	ClearConfig("BioSelectTime");
	ClearConfig("BioDownTime");
	ClearConfig("BioDamage");
	ClearConfig("BioMomentum");
	ClearConfig("BioPrimaryInstantExplosion");
	ClearConfig("BioAltDamage");
	ClearConfig("BioAltMomentum");
	ClearConfig("BioHurtRadiusBase");
	ClearConfig("BioHurtRadiusMax");
	ClearConfig("BioCompensatePing");
	ClearConfig("EnforcerSelectTime");
	ClearConfig("EnforcerDownTime");
	ClearConfig("EnforcerDamage");
	ClearConfig("EnforcerMomentum");
	ClearConfig("EnforcerReloadTime");
	ClearConfig("EnforcerReloadTimeAlt");
	ClearConfig("EnforcerReloadTimeRepeat");
	ClearConfig("EnforcerUseReducedHitbox");
	ClearConfig("EnforcerAllowDouble");
	ClearConfig("EnforcerDamageDouble");
	ClearConfig("EnforcerMomentumDouble");
	ClearConfig("EnforcerShotOffsetDouble");
	ClearConfig("EnforcerReloadTimeDouble");
	ClearConfig("EnforcerReloadTimeAltDouble");
	ClearConfig("EnforcerReloadTimeRepeatDouble");
	ClearConfig("HammerSelectTime");
	ClearConfig("HammerDownTime");
	ClearConfig("HammerDamage");
	ClearConfig("HammerMomentum");
	ClearConfig("HammerSelfDamage");
	ClearConfig("HammerSelfMomentum");
	ClearConfig("HammerAltDamage");
	ClearConfig("HammerAltMomentum");
	ClearConfig("HammerAltSelfDamage");
	ClearConfig("HammerAltSelfMomentum");
	ClearConfig("TranslocatorSelectTime");
	ClearConfig("TranslocatorOutSelectTime");
	ClearConfig("TranslocatorDownTime");
	ClearConfig("TranslocatorHealth");
	ClearConfig("TranslocatorCompensatePing");
	ClearConfig("InvisibilityDuration");
	ClearConfig("ShieldBeltCharge");
	ClearConfig("ArmorCharge");
	ClearConfig("ThighPadsCharge");
	ClearConfig("HealthPackHealingAmount");
}

defaultproperties
{
	bReplaceImpactHammer=True
	bReplaceTranslocator=True
	bReplaceEnforcer=True
	bReplaceBioRifle=True
	bReplaceShockRifle=True
	bReplaceSuperShockRifle=True
	bReplacePulseGun=True
	bReplaceRipper=True
	bReplaceMinigun=True
	bReplaceFlakCannon=True
	bReplaceRocketLauncher=True
	bReplaceSniperRifle=True
	bReplaceWarheadLauncher=True

	bEnableEnhancedSplashBio=False
	bEnableEnhancedSplashShockCombo=False
	bEnableEnhancedSplashShockProjectile=False
	bEnableEnhancedSplashRipperSecondary=False
	bEnableEnhancedSplashFlakSlug=False
	bEnableEnhancedSplashRockets=True
	SplashMaxDiffraction=0.5
	SplashMinDiffractionDistance=50.0
	SplashWraparoundRadiusScale=1.0

	HeadHalfHeight=7.5
	HeadRadius=11.0

	WarheadSelectTime=0.5
	WarheadDownTime=0.233333

	SniperSelectTime=0.607143
	SniperDownTime=0.233333
	SniperDamage=45
	SniperHeadshotDamage=100
	SniperMomentum=1.0
	SniperHeadshotMomentum=1.0
	SniperReloadTime=0.6666666666
	SniperUseReducedHitbox=False


	EightballSelectTime=0.606061
	EightballDownTime=0.366667
	RocketDamage=75
	RocketSelfDamage=75
	RocketHurtRadius=220
	RocketMomentum=1.0
	RocketSpreadSpacingDegrees=3.6
	RocketSpeed=900.0
	GrenadeDamage=80
	GrenadeHurtRadius=200
	GrenadeMomentum=1.0
	RocketCompensatePing=True

	FlakSelectTime=0.625
	FlakPostSelectTime=0.384615
	FlakDownTime=0.333333
	FlakChunkDamage=16
	FlakChunkMomentum=1.0
	FlakChunkLifespan=2.9
	FlakChunkDropOffStart=0.0
	FlakChunkDropOffEnd=0.0
	FlakChunkDropOffDamageRatio=1.0
	FlakChunkRandomSpread=True
	FlakChunkRandomSpreadSize=2000
	FlakSlugDamage=70
	FlakSlugHurtRadius=150
	FlakSlugMomentum=1.0
	FlakCompensatePing=True

	RipperSelectTime=0.75
	RipperDownTime=0.2
	RipperHeadshotDamage=105
	RipperHeadShotDamageWallMultiplier=1.0
	RipperHeadshotMomentum=1.0
	RipperPrimaryDamage=30
	RipperPrimaryDamageWallMultiplier=1.0
	RipperPrimaryMomentum=1.0
	RipperSecondaryHurtRadius=180
	RipperSecondaryDamage=34
	RipperSecondaryMomentum=1.0
	RipperCompensatePing=True

	MinigunSelectTime=0.555556
	MinigunDownTime=0.333333
	MinigunSpinUpTime=0.130
	MinigunUnwindTime=0.866666
	MinigunBulletInterval=0.080
	MinigunAlternateBulletInterval=0.050
	MinigunMinDamage=5
	MinigunMaxDamage=7
	MinigunAltMinDamage=5
	MinigunAltMaxDamage=7

	PulseSelectTime=0.444444
	PulseDownTime=0.26
	PulseSphereDamage=20
	PulseSphereMomentum=1.0
	PulseSphereFireRate=0.18
	PulseSphereSpeed=1450.0
	PulseSphereCollisionRadius=6.0
	PulseSphereCollisionHeight=6.0
	PulseBoltDPS=72
	PulseBoltMomentum=1.0
	PulseBoltMaxAccumulate=0.08
	PulseBoltGrowthDelay=0.05
	PulseBoltMaxSegments=10
	PulseCompensatePing=True

	ShockSelectTime=0.5
	ShockDownTime=0.259259
	ShockBeamDamage=40
	ShockBeamMomentum=1.0
	ShockBeamUseReducedHitbox=False
	ShockProjectileDamage=55
	ShockProjectileHurtRadius=70
	ShockProjectileMomentum=1.0
	ShockProjectileBlockBullets=True
	ShockProjectileBlockFlakChunk=True
	ShockProjectileBlockFlakSlug=True
	ShockProjectileTakeDamage=False
	ShockProjectileHealth=30
	ShockComboDamage=165
	ShockComboHurtRadius=250
	ShockComboRewindMax=250
	ShockComboMomentum=1.0

	BioSelectTime=0.488889
	BioDownTime=0.333333
	BioDamage=20
	BioMomentum=1.0
	BioPrimaryInstantExplosion=False
	BioAltDamage=75
	BioAltMomentum=1.0
	BioHurtRadiusBase=75
	BioHurtRadiusMax=250
	BioCompensatePing=True

	EnforcerSelectTime=0.777778
	EnforcerDownTime=0.266667
	EnforcerDamage=17
	EnforcerMomentum=1.0
	EnforcerReloadTime=0.27
	EnforcerReloadTimeAlt=0.26
	EnforcerReloadTimeRepeat=0.266667
	EnforcerUseReducedHitbox=False

	EnforcerAllowDouble=True
	EnforcerDamageDouble=17
	EnforcerMomentumDouble=1.0
	EnforcerShotOffsetDouble=0.2
	EnforcerReloadTimeDouble=0.27
	EnforcerReloadTimeAltDouble=0.26
	EnforcerReloadTimeRepeatDouble=0.266667

	HammerSelectTime=0.566667
	HammerDownTime=0.166667
	HammerDamage=60
	HammerMomentum=1.0
	HammerSelfDamage=36
	HammerSelfMomentum=1.0
	HammerAltDamage=20
	HammerAltMomentum=1.0
	HammerAltSelfDamage=24
	HammerAltSelfMomentum=1.0

	TranslocatorSelectTime=0.363636
	TranslocatorOutSelectTime=0.27
	TranslocatorDownTime=0.212121
	TranslocatorHealth=65.0
	TranslocatorCompensatePing=False

	InvisibilityDuration=45

	ShieldBeltCharge=150

	ArmorCharge=100

	ThighPadsCharge=50

	HealthPackHealingAmount=20

	bEnablePingCompensation=True

	bEnableTrades=False
	bEnableFireTimeOrder=False
	PreciseRewindTimeMaxDeviationMs=60
	
	PingCompensationMax=250

	bEnableAnimationAdaptiveHeadHitbox=False

	SettingKeys(0)="bEnableEnhancedSplashBio"
	SettingKeys(1)="bEnableEnhancedSplashShockCombo"
	SettingKeys(2)="bEnableEnhancedSplashShockProjectile"
	SettingKeys(3)="bEnableEnhancedSplashRipperSecondary"
	SettingKeys(4)="bEnableEnhancedSplashFlakSlug"
	SettingKeys(5)="bEnableEnhancedSplashRockets"
	SettingKeys(6)="bEnhancedSplashIgnoreStationaryPawns"
	SettingKeys(7)="SplashMaxDiffraction"
	SettingKeys(8)="SplashMinDiffractionDistance"
	SettingKeys(9)="SplashWraparoundRadiusScale"
	SettingKeys(10)="HeadHalfHeight"
	SettingKeys(11)="HeadRadius"
	SettingKeys(12)="bEnablePingCompensation"
	SettingKeys(13)="bEnableTrades"
	SettingKeys(14)="bEnableFireTimeOrder"
	SettingKeys(15)="PreciseRewindTimeMaxDeviationMs"
	SettingKeys(16)="PingCompensationMax"
	SettingKeys(17)="bEnableAnimationAdaptiveHeadHitbox"
	SettingKeys(18)="InvisibilityDuration"
	SettingKeys(19)="ShieldBeltCharge"
	SettingKeys(20)="ArmorCharge"
	SettingKeys(21)="ThighPadsCharge"
	SettingKeys(22)="HealthPackHealingAmount"
	SettingKeys(23)="WarheadSelectTime"
	SettingKeys(24)="WarheadDownTime"
	SettingKeys(25)="SniperSelectTime"
	SettingKeys(26)="SniperDownTime"
	SettingKeys(27)="SniperDamage"
	SettingKeys(28)="SniperHeadshotDamage"
	SettingKeys(29)="SniperMomentum"
	SettingKeys(30)="SniperHeadshotMomentum"
	SettingKeys(31)="SniperReloadTime"
	SettingKeys(32)="SniperUseReducedHitbox"
	SettingKeys(33)="EightballSelectTime"
	SettingKeys(34)="EightballDownTime"
	SettingKeys(35)="RocketDamage"
	SettingKeys(36)="RocketSelfDamage"
	SettingKeys(37)="RocketHurtRadius"
	SettingKeys(38)="RocketMomentum"
	SettingKeys(39)="RocketSpreadSpacingDegrees"
	SettingKeys(40)="RocketSpeed"
	SettingKeys(41)="GrenadeDamage"
	SettingKeys(42)="GrenadeHurtRadius"
	SettingKeys(43)="GrenadeMomentum"
	SettingKeys(44)="RocketCompensatePing"
	SettingKeys(45)="FlakSelectTime"
	SettingKeys(46)="FlakPostSelectTime"
	SettingKeys(47)="FlakDownTime"
	SettingKeys(48)="FlakChunkDamage"
	SettingKeys(49)="FlakChunkMomentum"
	SettingKeys(50)="FlakChunkLifespan"
	SettingKeys(51)="FlakChunkDropOffStart"
	SettingKeys(52)="FlakChunkDropOffEnd"
	SettingKeys(53)="FlakChunkDropOffDamageRatio"
	SettingKeys(54)="FlakChunkRandomSpread"
	SettingKeys(55)="FlakChunkRandomSpreadSize"
	SettingKeys(56)="FlakSlugDamage"
	SettingKeys(57)="FlakSlugHurtRadius"
	SettingKeys(58)="FlakSlugMomentum"
	SettingKeys(59)="FlakCompensatePing"
	SettingKeys(60)="RipperSelectTime"
	SettingKeys(61)="RipperDownTime"
	SettingKeys(62)="RipperHeadshotDamage"
	SettingKeys(63)="RipperHeadShotDamageWallMultiplier"
	SettingKeys(64)="RipperHeadshotMomentum"
	SettingKeys(65)="RipperPrimaryDamage"
	SettingKeys(66)="RipperPrimaryDamageWallMultiplier"
	SettingKeys(67)="RipperPrimaryMomentum"
	SettingKeys(68)="RipperSecondaryHurtRadius"
	SettingKeys(69)="RipperSecondaryDamage"
	SettingKeys(70)="RipperSecondaryMomentum"
	SettingKeys(71)="RipperCompensatePing"
	SettingKeys(72)="MinigunSelectTime"
	SettingKeys(73)="MinigunDownTime"
	SettingKeys(74)="MinigunSpinUpTime"
	SettingKeys(75)="MinigunUnwindTime"
	SettingKeys(76)="MinigunBulletInterval"
	SettingKeys(77)="MinigunAlternateBulletInterval"
	SettingKeys(78)="MinigunMinDamage"
	SettingKeys(79)="MinigunMaxDamage"
	SettingKeys(80)="MinigunAltMinDamage"
	SettingKeys(81)="MinigunAltMaxDamage"
	SettingKeys(82)="PulseSelectTime"
	SettingKeys(83)="PulseDownTime"
	SettingKeys(84)="PulseSphereDamage"
	SettingKeys(85)="PulseSphereMomentum"
	SettingKeys(86)="PulseSphereSpeed"
	SettingKeys(87)="PulseSphereFireRate"
	SettingKeys(88)="PulseSphereCollisionRadius"
	SettingKeys(89)="PulseSphereCollisionHeight"
	SettingKeys(90)="PulseBoltDPS"
	SettingKeys(91)="PulseBoltMomentum"
	SettingKeys(92)="PulseBoltMaxAccumulate"
	SettingKeys(93)="PulseBoltGrowthDelay"
	SettingKeys(94)="PulseBoltMaxSegments"
	SettingKeys(95)="PulseCompensatePing"
	SettingKeys(96)="ShockSelectTime"
	SettingKeys(97)="ShockDownTime"
	SettingKeys(98)="ShockBeamDamage"
	SettingKeys(99)="ShockBeamMomentum"
	SettingKeys(100)="ShockBeamUseReducedHitbox"
	SettingKeys(101)="ShockProjectileDamage"
	SettingKeys(102)="ShockProjectileHurtRadius"
	SettingKeys(103)="ShockProjectileMomentum"
	SettingKeys(104)="ShockProjectileBlockBullets"
	SettingKeys(105)="ShockProjectileBlockFlakChunk"
	SettingKeys(106)="ShockProjectileBlockFlakSlug"
	SettingKeys(107)="ShockProjectileTakeDamage"
	SettingKeys(108)="ShockProjectileHealth"
	SettingKeys(109)="ShockComboDamage"
	SettingKeys(110)="ShockComboMomentum"
	SettingKeys(111)="ShockComboHurtRadius"
	SettingKeys(112)="ShockComboRewindMax"
	SettingKeys(113)="BioSelectTime"
	SettingKeys(114)="BioDownTime"
	SettingKeys(115)="BioDamage"
	SettingKeys(116)="BioMomentum"
	SettingKeys(117)="BioPrimaryInstantExplosion"
	SettingKeys(118)="BioAltDamage"
	SettingKeys(119)="BioAltMomentum"
	SettingKeys(120)="BioHurtRadiusBase"
	SettingKeys(121)="BioHurtRadiusMax"
	SettingKeys(122)="BioCompensatePing"
	SettingKeys(123)="EnforcerSelectTime"
	SettingKeys(124)="EnforcerDownTime"
	SettingKeys(125)="EnforcerDamage"
	SettingKeys(126)="EnforcerMomentum"
	SettingKeys(127)="EnforcerReloadTime"
	SettingKeys(128)="EnforcerReloadTimeAlt"
	SettingKeys(129)="EnforcerReloadTimeRepeat"
	SettingKeys(130)="EnforcerUseReducedHitbox"
	SettingKeys(131)="EnforcerAllowDouble"
	SettingKeys(132)="EnforcerDamageDouble"
	SettingKeys(133)="EnforcerMomentumDouble"
	SettingKeys(134)="EnforcerShotOffsetDouble"
	SettingKeys(135)="EnforcerReloadTimeDouble"
	SettingKeys(136)="EnforcerReloadTimeAltDouble"
	SettingKeys(137)="EnforcerReloadTimeRepeatDouble"
	SettingKeys(138)="HammerSelectTime"
	SettingKeys(139)="HammerDownTime"
	SettingKeys(140)="HammerDamage"
	SettingKeys(141)="HammerMomentum"
	SettingKeys(142)="HammerSelfDamage"
	SettingKeys(143)="HammerSelfMomentum"
	SettingKeys(144)="HammerAltDamage"
	SettingKeys(145)="HammerAltMomentum"
	SettingKeys(146)="HammerAltSelfDamage"
	SettingKeys(147)="HammerAltSelfMomentum"
	SettingKeys(148)="TranslocatorSelectTime"
	SettingKeys(149)="TranslocatorOutSelectTime"
	SettingKeys(150)="TranslocatorDownTime"
	SettingKeys(151)="TranslocatorHealth"
	SettingKeys(152)="TranslocatorCompensatePing"
}
