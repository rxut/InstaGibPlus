class NN_Kicker extends Botpack.Kicker;

// Server: the pawn this kicker last kicked, and when (IGPlus_KickedLately).
var Pawn IGPlus_LastKicked;
var float IGPlus_LastKickT;

simulated event Touch(Actor Other) {
	local Actor A;
	local vector D;
	local bbPlayer P;

	if (!Other.IsA(KickedClasses))
		return;

	if ((Level.NetMode == NM_Client) && !IGPlus_SimulateKick(Other))
		return;

	D = Other.Location - Location;
	if (VSize(D * vect(1,1,0)) > Other.CollisionRadius + CollisionRadius)
		return;
	if (Abs(D.Z) > Other.CollisionHeight + CollisionHeight)
		return;

	P = bbPlayer(Other);
	// Server: this kicker kicked us a moment ago, maybe on the client's word
	// a move before we touched it here (bbPlayer.IGPlus_KickTake).
	if (Level.NetMode != NM_Client && IGPlus_KickedLately(Pawn(Other), 0.5))
		return;
	if (P != none && P.bUpdating == false) {
		if (Level.NetMode == NM_Client) {
			P.ClientDebugMessage("Kicker Touched (client)");
			P.IGPlus_KickCount = (P.IGPlus_KickCount + 1) & 3;
		} else {
			P.ClientDebugMessage("Kicker Touched (server)");
		}
	}

	PendingTouch = Other.PendingTouch;
	Other.PendingTouch = self;
	if (Event != '')
		foreach AllActors( class 'Actor', A, Event )
			A.Trigger( Other, Other.Instigator );
}

simulated event PostTouch(Actor Other) {
	local bbPlayer P;
	P = bbPlayer(Other);
	// Client: one launch per kicker in a replay (bbPlayer.IGPlus_ClientReplayMove).
	if (P != none && Level.NetMode == NM_Client) {
		if (P.bUpdating) {
			if (P.IGPlus_ReplayLaunchA == self)
				return;
			P.IGPlus_ReplayLaunchA = self;
		} else {
			P.IGPlus_LiveLaunchA = self;
		}
	}
	if (P != none && P.bUpdating == false)
		P.ClientDebugMessage("Kick");
	if (Level.NetMode != NM_Client && Pawn(Other) != none) {
		IGPlus_LastKicked = Pawn(Other);
		IGPlus_LastKickT = Level.TimeSeconds;
	}

	super.PostTouch(Other);
}

// Server: we kicked P in the last Secs game seconds.
function bool IGPlus_KickedLately(Pawn P, float Secs) {
	return P != none && IGPlus_LastKicked == P && Level.TimeSeconds - IGPlus_LastKickT < Secs * Level.TimeDilation;
}

static function bool IGPlus_SimulateKick( Actor Other)
{
	//Location is updated by server
	if (Other.Role == ROLE_DumbProxy)
		return false;

	//Local Player (Viewport may be detached during DemoPlay!!)
	if ((PlayerPawn(Other) != None) && (Other.Role == ROLE_AutonomousProxy))
		return Other.bCanTeleport;

	//Simulated pawn receive Location updates
	if (Other.bIsPawn)
		return false;

	return Other.Physics != PHYS_None;
}


defaultproperties
{
	RemoteRole=ROLE_None
}
