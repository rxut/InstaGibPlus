class IGPlus_HSlider extends UWindowHSliderControl;


function float CheckValue(float Test) {
	local float TempF;
	local float NewValue;

	NewValue = Test;

	if(Step != 0)
	{
		TempF = NewValue / Step;
		if (TempF >= 0)
			NewValue = Int(TempF + 0.5) * Step;
		else
			NewValue = Int(TempF - 0.5) * Step;
	}

	if(NewValue < MinValue) NewValue = MinValue;
	if(NewValue > MaxValue) NewValue = MaxValue;

	return NewValue;
}

function MouseLeave() {
	Super.MouseLeave();
	if(HelpText != "") ToolTip("");
}

function MouseEnter() {
	Super.MouseEnter();

	if(HelpText != "")
		ToolTip(class'IGPlus_ControlHelp'.static.FirstLine(HelpText));
}

function RClick(float X, float Y) {
	class'IGPlus_ControlHelp'.static.ShowAll(self);
}
