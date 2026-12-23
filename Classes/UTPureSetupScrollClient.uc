class UTPureSetupScrollClient extends UTPlayerSetupScrollClient;

function Created()
{
	ClientClass = class'UTPureSetupClient';
	FixedAreaClass = None;

	Super(UWindowScrollingDialogClient).Created();
}

defaultproperties
{
}
