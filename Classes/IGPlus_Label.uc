class IGPlus_Label extends UWindowLabelControl;


function MouseLeave()
{
	Super.MouseLeave();
	if(HelpText != "") ToolTip("");
}

function MouseEnter()
{
	Super.MouseEnter();
	if(HelpText != "") ToolTip(HelpText);
}

function RClick(float X, float Y) {
	class'IGPlus_ControlHelp'.static.ShowAll(self);
}
