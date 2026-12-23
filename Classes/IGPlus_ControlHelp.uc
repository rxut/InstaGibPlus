// The help of the settings menu's controls: its first line shows at the bottom
// of the window while the mouse is on the control, a right click shows all of it.
class IGPlus_ControlHelp extends UWindowBase
	abstract;

static final function string FirstLine(string S) {
	local int Cut;

	Cut = InStr(S, "\\n");
	if (Cut >= 0)
		S = Left(S, Cut);
	Cut = InStr(S, Chr(13));
	if (Cut >= 0)
		S = Left(S, Cut);
	Cut = InStr(S, Chr(10));
	if (Cut >= 0)
		S = Left(S, Cut);
	return S;
}

static final function ShowAll(UWindowDialogControl C) {
	local UWindowMessageBox W;

	if (C.HelpText == "")
		return;
	W = C.MessageBox(C.Text, C.HelpText, MB_OK, MR_OK);
	W.bLeaveOnscreen = true;
}
