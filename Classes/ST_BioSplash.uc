class ST_BioSplash extends ST_UT_BioGel;

auto state Flying
{
	function ProcessTouch (Actor Other, vector HitLocation) 
	{ 
		if ( Other.IsA('ST_UT_BioGel') && (LifeSpan > Default.LifeSpan - 0.2) )
			return;
		if ( Pawn(Other)!=Instigator || bOnGround) 
			Global.Timer(); 
	}
}

state OnSurface
{
	function BeginState()
	{
		super(UT_BioGel).BeginState();
	}

}

defaultproperties
{
    speed=300.000000
}
