class bbBaseCylinderReduced extends bbHitboxCylinder;

simulated function bool PlaceCylinder() {
	local vector BodyCenter, HeadCenter;
	local float BodyHH, HeadHH;

	// Where and how big the hit checks make the body (crouching too).
	if (FindWImpBase() == none)
		return false;
	WImpBase.ReducedHitboxCylinders(PawnRef, BodyCenter, BodyHH, HeadCenter, HeadHH);
	class'IGPlus_HitboxCylinderMesh'.static.Place(self, BodyCenter, PawnRef.CollisionRadius, BodyHH);
	return true;
}

defaultproperties
{
	bReduced=True
	Texture=Texture'CylinderRed'
}
