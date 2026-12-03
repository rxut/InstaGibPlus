// Client: the debug lines (enableDebugData), as shown in the console, in
// Logs/IGPlusDebug_<date>_<time>.log so a tester can send the whole file.
// Server: a player's lines sent up with Auto Debug Data, in Folder with the
// player's name as Suffix (bbPlayer.IGPlus_ServerDebugUp).
class IGPlus_DebugLogFile extends StatLogFile;

var bool bStarted;
var int Lines;
var string FileName;
var string Folder, Suffix;

event BeginPlay() {
	// empty to override StatLog
}

function string PadTo2Digits(int A) {
	if (A < 10)
		return "0"$A;
	return string(A);
}

// The name holds the time of the first call: Auto Debug Data names the file
// at the match start and opens it after the match.
function SetName() {
	if (FileName == "")
		FileName = "IGPlusDebug_"$Level.Year$PadTo2Digits(Level.Month)$PadTo2Digits(Level.Day)
			$"_"$PadTo2Digits(Level.Hour)$PadTo2Digits(Level.Minute)$PadTo2Digits(Level.Second)$Suffix;
}

function StartLog() {
	if (bStarted)
		return;
	bWorld = false;
	SetName();
	StatLogFile = Folder$FileName$".tmp.log";
	StatLogFinal = Folder$FileName$".log";
	OpenLog();
	FileLog("IG+ debug log, map "$Level.Title$", "$Level.Year$"-"$PadTo2Digits(Level.Month)$"-"$PadTo2Digits(Level.Day)
		$" "$PadTo2Digits(Level.Hour)$":"$PadTo2Digits(Level.Minute)$":"$PadTo2Digits(Level.Second));
	bStarted = true;
}

function StopLog() {
	if (bStarted == false)
		return;
	FlushLog();
	CloseLog();
	bStarted = false;
}

function WriteLine(string S) {
	if (bStarted == false)
		StartLog();
	FileLog(S);
	// Flush every 20 lines, a crash loses at most those
	if (++Lines % 20 == 0)
		FlushLog();
}

event Destroyed() {
	StopLog();
	Super.Destroyed();
}

defaultproperties {
	Folder="../Logs/"
	RemoteRole=ROLE_None
}
