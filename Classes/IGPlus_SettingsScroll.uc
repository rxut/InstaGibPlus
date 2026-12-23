class IGPlus_SettingsScroll extends UWindowScrollingDialogClient;

// The tabs, as indices of the arrays below.
const TAB_Client = 0;
const TAB_Server = 1;
const TAB_Weapon = 2;

var UWindowSmallButton Btn_Close;
var UWindowSmallButton Btn_Save;
var UWindowSmallButton Btn_Tabs[3];
var localized string SaveButtonText;
var localized string SaveButtonToolTip;
var localized string ClientTabText;
var localized string ClientTabToolTip;
var localized string ServerTabText;
var localized string ServerTabToolTip;
var localized string WeaponTabText;
var localized string WeaponTabToolTip;

var IGPlus_SettingsPage Pages[3];
var class<IGPlus_SettingsPage> PageClasses[3]; // the client page is ClientClass
var int ActiveTab;

var float FixedPaddingX;
var float FixedPaddingY;
var float TabButtonGap;

function SetActiveTab(int NewTab) {
	local int i;

	if (NewTab == ActiveTab && ClientArea != none)
		return;

	for (i = 0; i < arraycount(Pages); i++) {
		if (Pages[i] == none)
			Pages[i] = IGPlus_SettingsPage(CreateWindow(PageClasses[i], 0, 0, WinWidth, WinHeight, OwnerWindow));
		if (Pages[i].bWindowVisible)
			Pages[i].HideWindow();
	}

	ActiveTab = NewTab;
	Pages[ActiveTab].ShowWindow();
	ClientArea = Pages[ActiveTab];

	// The open tab has no button.
	if (Btn_Tabs[ActiveTab].bWindowVisible)
		Btn_Tabs[ActiveTab].HideWindow();
	for (i = 0; i < arraycount(Btn_Tabs); i++)
		if (i != ActiveTab && Btn_Tabs[i].bWindowVisible == false)
			Btn_Tabs[i].ShowWindow();

	Load();
}

function UWindowSmallButton AddButton(string T, string Tip, float X) {
	local UWindowSmallButton Btn;

	Btn = UWindowSmallButton(FixedArea.CreateControl(class'UWindowSmallButton', X, FixedPaddingY, 32, 16));
	Btn.SetText(T);
	Btn.ToolTipString = Tip;
	Btn.Register(self);
	return Btn;
}

function Created() {
	super.Created();

	Btn_Tabs[TAB_Client] = AddButton(ClientTabText, ClientTabToolTip, FixedPaddingX);
	Btn_Tabs[TAB_Server] = AddButton(ServerTabText, ServerTabToolTip, FixedPaddingX);
	Btn_Tabs[TAB_Weapon] = AddButton(WeaponTabText, WeaponTabToolTip, FixedPaddingX);
	Btn_Save = AddButton(SaveButtonText, SaveButtonToolTip, FixedArea.WinWidth-FixedPaddingX-72);
	Btn_Close = UWindowSmallButton(FixedArea.CreateControl(
		class'UWindowSmallCloseButton',
		FixedArea.WinWidth-FixedPaddingX-32,
		FixedPaddingY,
		32,
		16
	));

	FixedArea.WinHeight = 2*FixedPaddingY + 16;

	Pages[TAB_Client] = IGPlus_SettingsPage(ClientArea);

	ActiveTab = TAB_Weapon;
	SetActiveTab(TAB_Client);
}

function Notify(UWindowDialogControl C, byte E)
{
	local int i;

	Super.Notify(C, E);

	if (E != DE_Click)
		return;

	for (i = 0; i < arraycount(Btn_Tabs); i++)
		if (C == Btn_Tabs[i]) {
			SetActiveTab(i);
			return;
		}

	if (C == Btn_Save) {
		Save();
		if (ActiveTab == TAB_Client)
			Load();
	}
}

function LayoutTabButton(UWindowSmallButton Btn, Canvas C, out float Left) {
	if (Btn == none || Btn.bWindowVisible == false)
		return;

	Btn.AutoWidth(C);
	Btn.WinLeft = Left;
	Btn.WinTop = FixedPaddingY;
	Left += Btn.WinWidth + TabButtonGap;
}

function BeforePaint(Canvas C, float X, float Y) {
	local float TabLeft;

	super.BeforePaint(C, X, Y);

	TabLeft = FixedPaddingX;
	LayoutTabButton(Btn_Tabs[TAB_Server], C, TabLeft);
	LayoutTabButton(Btn_Tabs[TAB_Weapon], C, TabLeft);
	LayoutTabButton(Btn_Tabs[TAB_Client], C, TabLeft);

	Btn_Close.AutoWidth(C);
	Btn_Close.WinLeft = FixedArea.WinWidth-FixedPaddingX-Btn_Close.WinWidth;

	Btn_Save.AutoWidth(C);
	Btn_Save.WinLeft = FixedArea.WinWidth-FixedPaddingX-Btn_Close.WinWidth-5-Btn_Save.WinWidth;
}

function Load() {
	Pages[ActiveTab].Load();
}

function Save() {
	Pages[ActiveTab].Save();
}

defaultproperties
{
	ClientClass=class'IGPlus_SettingsContent'
	FixedAreaClass=class'UWindowDialogClientWindow'
	PageClasses(1)=class'IGPlus_ServerSettingsContent'
	PageClasses(2)=class'IGPlus_WeaponSettingsContent'

	SaveButtonText="Save"
	SaveButtonToolTip="Saves the current settings to InstaGibPlus.ini"
	ClientTabText="Client"
	ClientTabToolTip="Open client settings"
	ServerTabText="Server"
	ServerTabToolTip="Open server settings"
	WeaponTabText="Weapon"
	WeaponTabToolTip="Open weapon settings"

	FixedPaddingX=20
	FixedPaddingY=5
	TabButtonGap=4
}
