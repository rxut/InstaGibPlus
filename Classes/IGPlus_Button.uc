class IGPlus_Button extends UWindowSmallButton;


function MouseLeave() {
	super(UWindowDialogControl).MouseLeave();

	if(ToolTipString != "")
		ToolTip("");
}

simulated function MouseEnter() {
	super(UWindowDialogControl).MouseEnter();

	if(ToolTipString != "")
		ToolTip(class'IGPlus_ControlHelp'.static.FirstLine(ToolTipString));

	if (!bDisabled && (OverSound != None))
		GetPlayerOwner().PlaySound( OverSound, SLOT_Interface );
}

function RClick(float X, float Y) {
	class'IGPlus_ControlHelp'.static.ShowAll(self);
}
