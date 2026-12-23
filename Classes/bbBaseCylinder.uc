class bbBaseCylinder extends bbHitboxCylinder;

simulated function bool PlaceCylinder() {
	// The full hitbox is the collision cylinder.
	class'IGPlus_HitboxCylinderMesh'.static.Place(self, PawnRef.Location, PawnRef.CollisionRadius, PawnRef.CollisionHeight);
	return true;
}

defaultproperties
{
	Texture=Texture'CylinderRed'
}
