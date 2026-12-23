class IGPlus_Separator extends UWindowLabelControl;

var string SeparatorChar;
var float TextWidth;
var float SeparatorWidth;
var float SeparatorSpacing;

function BeforePaint(Canvas C, float X, float Y)
{
	local float H;

	super(UWindowDialogControl).BeforePaint(C, X, Y);

	TextSize(C, Text, TextWidth, H);
	WinHeight = H+1;
	TextY = (WinHeight - H) / 2;

	TextSize(C, SeparatorChar, SeparatorWidth, H);
}

function Paint(Canvas C, float X, float Y)
{
	local float W;
	local float PosX;
	local string SeparatorString;

	super.Paint(C, X, Y);

	class'CanvasUtils'.static.SaveCanvas(C);

	C.DrawColor = TextColor;
	C.Font = Root.Fonts[Font];

	W = WinWidth - TextWidth;
	PosX = TextWidth;
	if (Text != "") {
		W -= SeparatorSpacing;
		PosX += SeparatorSpacing;
	}
	SeparatorString = class'StringUtils'.static.RepeatString(W/SeparatorWidth, SeparatorChar);
	ClipText(C, PosX + (W - Len(SeparatorString)*SeparatorWidth), TextY, SeparatorString);

	class'CanvasUtils'.static.RestoreCanvas(C);
}

defaultproperties {
	SeparatorChar="-"
	SeparatorSpacing=5
}