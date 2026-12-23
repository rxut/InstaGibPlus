class bbHeadCylinder extends bbHitboxCylinder;

simulated function bool PlaceCylinder() {
	local vector BodyCenter, HeadCenter;
	local float BodyHH, HeadHH;

	// Where and how big the hit checks make the head: HeadRadius,
	// HeadHalfHeight, the adaptive head and crouching.
	if (FindWImpBase() == none)
		return false;
	WImpBase.ReducedHitboxCylinders(PawnRef, BodyCenter, BodyHH, HeadCenter, HeadHH);
	if (HeadHH <= 0.0)
		return false;
	class'IGPlus_HitboxCylinderMesh'.static.Place(self, HeadCenter, WSettings.HeadRadius, HeadHH);
	return true;
}

defaultproperties
{
	bReduced=True
	Texture=Texture'CylinderWhite'
}
