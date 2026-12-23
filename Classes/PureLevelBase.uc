// Our view of the engine's level object (bbPlayer.PureLevel). The order and
// the types of these variables must stay as they are.

class PureLevelBase extends Object;

struct xxURL
{
	var string zzProtocol;
	var string zzHost;
	var int zzPort;
	var string zzMap;
	var array<string> zzOp;
	var string zzPortal;
	var bool zzbvalid;
};

var private native const int zzNetNotify;		// Internal

var const Array<Object> zzActors;

var const Object zzLevel;

var const Object zzNetDriver;
var const Object zzEngine;
var const xxURL zzURL;
var const Object zzDemoRecDriver;

defaultproperties
{
}
