// What the Server and the Weapon tab share: the admin login with its saved
// passwords, and the layout of a page that shows its settings to admins only.
class IGPlus_AdminSettingsPage extends IGPlus_SettingsPage
	abstract;

var UWindowLabelControl Lbl_Header;
var localized string HeaderText;

var UWindowLabelControl Lbl_Status;
var localized string StatusAdminText;
var localized string StatusLoginText;
var localized string StatusLoadingText;
var localized string StatusLoginPendingText;

var UWindowLabelControl Lbl_MoreInformation;
var localized string MoreInformationText;

var UWindowLabelControl Lbl_Login;
var localized string LoginText;

var IGPlus_PasswordComboBox Cmb_AdminPassword;
var localized string AdminPasswordText;
var localized string AdminPasswordHelp;
var IGPlus_Button Btn_DeletePassword;
var localized string DeletePasswordButtonText;
var localized string DeletePasswordButtonHelp;
var IGPlus_Button Btn_TogglePasswordVisibility;
var localized string TogglePasswordShowText;
var localized string TogglePasswordShowHelp;
var localized string TogglePasswordHideText;
var localized string TogglePasswordHideHelp;

var IGPlus_Button Btn_AdminAuth;
var localized string LoginButtonText;
var localized string LoginButtonHelp;
var localized string LogoutButtonText;
var localized string LogoutButtonHelp;

var localized string LoginRequiredText;

var bool bLastAdminState;
var PlayerPawn LastOwnerPawn; // whose match the tab's values are from
var bool bPendingAdminLogin;
var float LoginPendingUntilTime;
var float NextRefreshRequestTime;
var string SetCommand; // the mutate command that changes one setting

// What a page adds: how it reaches its own settings, and its controls.
function string GetSettingsName() {
	return "";
}

function bool HasServerAdminAccess() {
	return false;
}

function bool AreSettingsLoaded() {
	return false;
}

function ResetSettingsCache();

// False: our pawn is not an IG+ player or spectator, there is nobody to ask.
function bool SendSettingsRequest() {
	return false;
}

function LoadSettings();
function SaveSettings();
function CreateSettingControls();
function ConfigureSettingControls(Canvas C, float ControlWidth);
function LayoutSettingControls(bool bShowSettings, float WndWidth, out float Top);

function PlayerPawn ResolveOwnerPawn() {
	return GetPlayerOwner();
}

function bbPlayer ResolveOwnerBBPlayer() {
	return bbPlayer(ResolveOwnerPawn());
}

function bbCHSpectator ResolveOwnerBBSpectator() {
	return bbCHSpectator(ResolveOwnerPawn());
}

function float GetNowTimeSeconds() {
	local LevelInfo L;

	L = GetLevel();
	if (L == none)
		return 0;

	return L.TimeSeconds;
}

function RequestSettings(optional bool bForce) {
	local float NowTime;

	NowTime = GetNowTimeSeconds();
	if (bForce == false && NowTime < NextRefreshRequestTime)
		return;

	if (SendSettingsRequest())
		NextRefreshRequestTime = NowTime + 1.0;
}

function SetStatusText(string Text) {
	Lbl_Status.SetText(Text);
}

function UpdateStatusText() {
	if (HasServerAdminAccess() == false) {
		if (bPendingAdminLogin && GetNowTimeSeconds() <= LoginPendingUntilTime)
			SetStatusText(StatusLoginPendingText);
		else
			SetStatusText(StatusLoginText);
	} else if (AreSettingsLoaded() == false)
		SetStatusText(StatusLoadingText);
	else
		SetStatusText(StatusAdminText);
}

function UpdateAuthButton() {
	if (Btn_AdminAuth == none)
		return;

	if (HasServerAdminAccess()) {
		Btn_AdminAuth.SetText(LogoutButtonText);
		Btn_AdminAuth.SetHelpText(LogoutButtonHelp);
		Btn_AdminAuth.ToolTipString = LogoutButtonHelp;
	} else {
		Btn_AdminAuth.SetText(LoginButtonText);
		Btn_AdminAuth.SetHelpText(LoginButtonHelp);
		Btn_AdminAuth.ToolTipString = LoginButtonHelp;
	}
}

function UpdateTogglePasswordButton() {
	if (Btn_TogglePasswordVisibility == none || Cmb_AdminPassword == none)
		return;

	if (Cmb_AdminPassword.bMaskInput) {
		Btn_TogglePasswordVisibility.SetText(TogglePasswordShowText);
		Btn_TogglePasswordVisibility.SetHelpText(TogglePasswordShowHelp);
		Btn_TogglePasswordVisibility.ToolTipString = TogglePasswordShowHelp;
	} else {
		Btn_TogglePasswordVisibility.SetText(TogglePasswordHideText);
		Btn_TogglePasswordVisibility.SetHelpText(TogglePasswordHideHelp);
		Btn_TogglePasswordVisibility.ToolTipString = TogglePasswordHideHelp;
	}
}

function string BoolToString(bool B) {
	if (B)
		return "True";
	return "False";
}

function SendMutateCommand(string Cmd) {
	local PlayerPawn P;

	P = ResolveOwnerPawn();
	if (P == none)
		return;

	P.Mutate(Cmd);
}

// Only changed values are sent: the server answers each one with a message.
function SaveSettingIfChanged(Object S, string Key, string Value) {
	local string CurrentValue;

	if (S != none) {
		CurrentValue = S.GetPropertyText(Key);
		if (Caps(class'StringUtils'.static.Trim(CurrentValue)) == Caps(class'StringUtils'.static.Trim(Value)))
			return;
	}

	SendMutateCommand(SetCommand$" "$Key$" "$Value);
	if (S != none)
		S.SetPropertyText(Key, Value);
}

function PopulatePasswordHistory() {
	local ClientSettings Settings;
	local int i;
	local string FirstPassword;

	if (Cmb_AdminPassword == none)
		return;

	Settings = FindSettingsObject();
	Cmb_AdminPassword.Clear();
	if (Settings == none)
		return;

	for (i = 0; i < arraycount(Settings.ServerAdminPasswords); i++) {
		if (Settings.ServerAdminPasswords[i] != "") {
			Cmb_AdminPassword.AddItem(Settings.ServerAdminPasswords[i]);
			if (FirstPassword == "")
				FirstPassword = Settings.ServerAdminPasswords[i];
		}
	}

	if (FirstPassword != "")
		Cmb_AdminPassword.SetValue(FirstPassword);
	else
		Cmb_AdminPassword.SetValue("");
}

function SavePasswordHistory(string Password) {
	local ClientSettings Settings;
	local int i;
	local int FoundIndex;

	if (Password == "")
		return;

	Settings = FindSettingsObject();
	if (Settings == none)
		return;

	FoundIndex = -1;
	for (i = 0; i < arraycount(Settings.ServerAdminPasswords); i++) {
		if (Settings.ServerAdminPasswords[i] == Password) {
			FoundIndex = i;
			break;
		}
	}

	if (FoundIndex >= 0) {
		for (i = FoundIndex + 1; i < arraycount(Settings.ServerAdminPasswords); i++)
			Settings.ServerAdminPasswords[i - 1] = Settings.ServerAdminPasswords[i];
	}

	for (i = arraycount(Settings.ServerAdminPasswords) - 1; i > 0; i--)
		Settings.ServerAdminPasswords[i] = Settings.ServerAdminPasswords[i - 1];

	Settings.ServerAdminPasswords[0] = Password;
	Settings.IGPlus_Save();

	PopulatePasswordHistory();
	if (Cmb_AdminPassword != none)
		Cmb_AdminPassword.SetValue(Password);
}

function DeletePasswordFromHistory(string Password) {
	local ClientSettings Settings;
	local int i;
	local int WriteIndex;
	local string CurrentPassword;

	if (Password == "")
		return;

	Settings = FindSettingsObject();
	if (Settings == none)
		return;

	WriteIndex = 0;
	for (i = 0; i < arraycount(Settings.ServerAdminPasswords); i++) {
		CurrentPassword = Settings.ServerAdminPasswords[i];
		if (CurrentPassword != "" && CurrentPassword != Password) {
			Settings.ServerAdminPasswords[WriteIndex] = CurrentPassword;
			WriteIndex++;
		}
	}

	for (i = WriteIndex; i < arraycount(Settings.ServerAdminPasswords); i++)
		Settings.ServerAdminPasswords[i] = "";

	Settings.IGPlus_Save();
	PopulatePasswordHistory();
}

function DeletePasswordFromUI() {
	local string Password;

	if (Cmb_AdminPassword == none)
		return;

	Password = class'StringUtils'.static.Trim(Cmb_AdminPassword.GetValue());
	DeletePasswordFromHistory(Password);
}

function AdminLoginFromUI() {
	local string Password;
	local PlayerPawn P;

	P = ResolveOwnerPawn();
	if (P == none)
		return;

	Password = class'StringUtils'.static.Trim(Cmb_AdminPassword.GetValue());
	if (Password == "") {
		SetStatusText(LoginRequiredText);
		return;
	}

	SavePasswordHistory(Password);
	P.AdminLogin(Password);
	bLoadSucceeded = false;
	bPendingAdminLogin = true;
	LoginPendingUntilTime = GetNowTimeSeconds() + 6.0;
	ResetSettingsCache();
	RequestSettings(true);
}

function AdminLogoutFromUI() {
	local PlayerPawn P;

	P = ResolveOwnerPawn();
	if (P == none)
		return;

	P.AdminLogout();
	bLoadSucceeded = false;
	bPendingAdminLogin = false;
	ResetSettingsCache();
	RequestSettings(true);
}

function IGPlus_PasswordComboBox CreatePasswordComboBox(
	string T,
	optional string HT,
	optional bool bCanEdit
) {
	local IGPlus_PasswordComboBox Cmb;

	Cmb = IGPlus_PasswordComboBox(CreateControl(class'IGPlus_PasswordComboBox', PaddingX, ControlOffset, 200, 1));
	Cmb.SetText(T);
	Cmb.SetHelpText(HT);
	Cmb.SetFont(F_Normal);
	Cmb.Align = TA_Left;
	Cmb.SetEditable(bCanEdit);

	ControlOffset += LineSpacing;

	return Cmb;
}

function LayoutControl(UWindowDialogControl C, bool bVisible, float Width, out float Y) {
	local float Height;

	if (C == none)
		return;

	if (bVisible) {
		if (C.bWindowVisible == false)
			C.ShowWindow();
		C.WinLeft = PaddingX;
		C.WinTop = Y;
		Height = FMax(C.WinHeight, 1);
		C.SetSize(Width, Height);
		Y += LineSpacing;
		return;
	}

	if (C.bWindowVisible)
		C.HideWindow();
}

function LayoutPasswordControls(Canvas C, bool bVisible, float Width, out float Y) {
	local float Height;
	local float Gap;
	local float DeleteButtonWidth;
	local float ToggleButtonWidth;
	local float ComboWidth;

	if (Cmb_AdminPassword == none || Btn_DeletePassword == none || Btn_TogglePasswordVisibility == none)
		return;

	if (bVisible) {
		if (Cmb_AdminPassword.bWindowVisible == false)
			Cmb_AdminPassword.ShowWindow();
		if (Btn_TogglePasswordVisibility.bWindowVisible == false)
			Btn_TogglePasswordVisibility.ShowWindow();
		if (Btn_DeletePassword.bWindowVisible == false)
			Btn_DeletePassword.ShowWindow();

		Gap = 4;
		DeleteButtonWidth = 20;
		ToggleButtonWidth = 40;
		ComboWidth = FMax(Width - DeleteButtonWidth - ToggleButtonWidth - 2*Gap, 40);
		ConfigurePasswordCombo(C, ComboWidth);

		Cmb_AdminPassword.WinLeft = PaddingX;
		Cmb_AdminPassword.WinTop = Y;
		Height = FMax(Cmb_AdminPassword.WinHeight, 1);
		Cmb_AdminPassword.SetSize(ComboWidth, Height);

		Btn_TogglePasswordVisibility.WinLeft = PaddingX + ComboWidth + Gap;
		Btn_TogglePasswordVisibility.WinTop = Y;
		Height = FMax(Btn_TogglePasswordVisibility.WinHeight, 1);
		Btn_TogglePasswordVisibility.SetSize(ToggleButtonWidth, Height);

		Btn_DeletePassword.WinLeft = PaddingX + ComboWidth + ToggleButtonWidth + 2*Gap;
		Btn_DeletePassword.WinTop = Y;
		Height = FMax(Btn_DeletePassword.WinHeight, 1);
		Btn_DeletePassword.SetSize(DeleteButtonWidth, Height);

		Y += LineSpacing;
		return;
	}

	if (Cmb_AdminPassword.bWindowVisible)
		Cmb_AdminPassword.HideWindow();
	if (Btn_TogglePasswordVisibility.bWindowVisible)
		Btn_TogglePasswordVisibility.HideWindow();
	if (Btn_DeletePassword.bWindowVisible)
		Btn_DeletePassword.HideWindow();
}

function ConfigurePasswordCombo(Canvas C, float ControlWidth) {
	local float LabelWidth;
	local float LabelHeight;
	local float MaxWidth;

	if (Cmb_AdminPassword == none)
		return;

	Cmb_AdminPassword.TextSize(C, Cmb_AdminPassword.Text, LabelWidth, LabelHeight);

	// Keep the editable area as wide as possible while preserving label visibility.
	MaxWidth = FMax(ControlWidth - LabelWidth - 8, 40);
	Cmb_AdminPassword.EditBoxMinWidth = FMin(70, MaxWidth);
	Cmb_AdminPassword.EditBoxMaxWidth = MaxWidth;
	Cmb_AdminPassword.EditBoxWidth = FClamp(
		ControlWidth * Cmb_AdminPassword.EditBoxWidthFraction,
		Cmb_AdminPassword.EditBoxMinWidth,
		Cmb_AdminPassword.EditBoxMaxWidth
	);
}

function float GetLabeledInputMaxWidth(UWindowDialogControl Control, Canvas C, float ControlWidth, optional float MinWidth) {
	local float LabelWidth;
	local float LabelHeight;

	if (Control == none)
		return 0;

	if (MinWidth <= 0)
		MinWidth = 40;

	Control.TextSize(C, Control.Text, LabelWidth, LabelHeight);
	return FMax(ControlWidth - LabelWidth - 8, MinWidth);
}

function ConfigureFixedWidthEdit(IGPlus_EditControl Edit, Canvas C, float ControlWidth, float PreferredWidth) {
	local float MaxWidth;

	if (Edit == none)
		return;

	MaxWidth = GetLabeledInputMaxWidth(Edit, C, ControlWidth, 40);
	PreferredWidth = FClamp(PreferredWidth, 40, MaxWidth);
	Edit.EditBoxMinWidth = PreferredWidth;
	Edit.EditBoxMaxWidth = PreferredWidth;
	Edit.EditBoxWidth = PreferredWidth;
}

function Created() {
	super.Created();

	ControlOffset = PaddingY;

	Lbl_Header = CreateLabel(HeaderText);
	Lbl_Header.Align = TA_Center;
	Lbl_Header.SetFont(F_Bold);

	Lbl_Status = CreateLabel("");
	Lbl_Status.Align = TA_Center;

	Lbl_MoreInformation = CreateLabel(MoreInformationText);
	Lbl_MoreInformation.Align = TA_Center;
	Lbl_MoreInformation.SetFont(F_Bold);

	Lbl_Login = CreateSeparator(LoginText);
	Cmb_AdminPassword = CreatePasswordComboBox(AdminPasswordText, AdminPasswordHelp, true);
	Cmb_AdminPassword.SetMaxLength(64);
	Cmb_AdminPassword.SetNumericOnly(false);
	Cmb_AdminPassword.EditBoxWidthFraction = 0.85;
	Cmb_AdminPassword.EditBoxMinWidth = 70;
	Cmb_AdminPassword.EditBoxMaxWidth = 65535;
	Btn_TogglePasswordVisibility = CreateButton(TogglePasswordShowText, TogglePasswordShowHelp);
	ControlOffset -= LineSpacing;
	Btn_DeletePassword = CreateButton(DeletePasswordButtonText, DeletePasswordButtonHelp);
	ControlOffset -= LineSpacing;
	Btn_AdminAuth = CreateButton(LoginButtonText, LoginButtonHelp);

	CreateSettingControls();

	ControlOffset += PaddingY - 4;

	Load();
}

function BeforePaint(Canvas C, float X, float Y) {
	local float WndWidth;
	local float Top;
	local bool bAdmin;
	local bool bShowSettings;
	local string SectionName;

	super.BeforePaint(C, X, Y);

	// A new match gives us a new player, and this window outlives the match.
	// What the tab holds is from the last one: load it again, or it shows the
	// old match's values and Save would write them into this match's section.
	if (ResolveOwnerPawn() != LastOwnerPawn) {
		LastOwnerPawn = ResolveOwnerPawn();
		bLastAdminState = false;
		bLoadSucceeded = false;
		bPendingAdminLogin = false;
		NextRefreshRequestTime = 0; // the level clock started over
	}

	// Which ini section this match's settings come from.
	SectionName = GetSettingsName();
	if (SectionName != "")
		Lbl_Header.SetText(HeaderText@"-"@SectionName);
	else
		Lbl_Header.SetText(HeaderText);

	if (bPendingAdminLogin && GetNowTimeSeconds() > LoginPendingUntilTime)
		bPendingAdminLogin = false;

	if (bPendingAdminLogin || AreSettingsLoaded() == false)
		RequestSettings();

	bAdmin = HasServerAdminAccess();
	if (bAdmin)
		bPendingAdminLogin = false;
	if (bLastAdminState != bAdmin) {
		bLastAdminState = bAdmin;
		bLoadSucceeded = false;
	}

	if (bAdmin && AreSettingsLoaded() && bLoadSucceeded == false)
		LoadSettings();

	UpdateStatusText();
	UpdateAuthButton();
	UpdateTogglePasswordButton();
	if (Btn_DeletePassword != none && Cmb_AdminPassword != none)
		Btn_DeletePassword.bDisabled = (class'StringUtils'.static.Trim(Cmb_AdminPassword.GetValue()) == "");

	WndWidth = WinWidth - 2*PaddingX;
	ConfigureSettingControls(C, WndWidth);
	Top = PaddingY;
	bShowSettings = bAdmin && AreSettingsLoaded();

	LayoutControl(Lbl_Header, true, WndWidth, Top);
	LayoutControl(Lbl_Status, true, WndWidth, Top);
	LayoutControl(Lbl_MoreInformation, bAdmin, WndWidth, Top);
	LayoutControl(Btn_AdminAuth, true, WndWidth, Top);

	LayoutControl(Lbl_Login, !bAdmin, WndWidth, Top);
	LayoutPasswordControls(C, !bAdmin, WndWidth, Top);

	LayoutSettingControls(bShowSettings, WndWidth, Top);

	DesiredHeight = Top + PaddingY;
}

function Notify(UWindowDialogControl C, byte E) {
	super.Notify(C, E);

	if (E == DE_Click && C == Btn_AdminAuth) {
		if (HasServerAdminAccess())
			AdminLogoutFromUI();
		else
			AdminLoginFromUI();
	} else if (E == DE_Click && C == Btn_DeletePassword) {
		DeletePasswordFromUI();
	} else if (E == DE_Click && C == Btn_TogglePasswordVisibility) {
		if (Cmb_AdminPassword != none) {
			Cmb_AdminPassword.ToggleMaskInput();
			UpdateTogglePasswordButton();
		}
	}
}

function Load() {
	bLastAdminState = HasServerAdminAccess();
	bLoadSucceeded = false;
	bPendingAdminLogin = false;
	ResetSettingsCache();
	RequestSettings(true);
	PopulatePasswordHistory();
	UpdateStatusText();
	UpdateAuthButton();
}

function Save() {
	if (HasServerAdminAccess() == false) {
		bPendingAdminLogin = false;
		SetStatusText(StatusLoginText);
		return;
	}

	if (AreSettingsLoaded() == false) {
		ResetSettingsCache();
		RequestSettings(true);
		return;
	}

	SaveSettings();
	bPendingAdminLogin = false;
	SetStatusText(StatusAdminText);
}

function SaveConfigs() {
	local ClientSettings Settings;
	local UWindowWindow Dialog;

	super.SaveConfigs();

	Settings = FindSettingsObject();
	if (Settings == none)
		return;

	Dialog = GetParent(class'UWindowFramedWindow');
	if (Dialog == none)
		return;

	Settings.MenuX = Dialog.WinLeft;
	Settings.MenuY = Dialog.WinTop;
	Settings.MenuWidth = Dialog.WinWidth;
	Settings.MenuHeight = Dialog.WinHeight;
	Settings.IGPlus_Save();
}

defaultproperties
{
	StatusAdminText="Admin access granted. Edit settings and click Save."
	StatusLoginText="Admin access required. Enter password and click Login."
	StatusLoginPendingText="Login requested..."
	MoreInformationText="Right-click on settings to get more information"
	LoginText="Admin Login"
	AdminPasswordText="Password"
	AdminPasswordHelp="Enter password"
	DeletePasswordButtonText="X"
	DeletePasswordButtonHelp="Delete this password from saved history"
	TogglePasswordShowText="Show"
	TogglePasswordShowHelp="Reveal the saved passwords (use only when not streaming)"
	TogglePasswordHideText="Hide"
	TogglePasswordHideHelp="Mask the saved passwords"
	LoginButtonText="Login"
	LoginButtonHelp="Log in as admin"
	LogoutButtonText="Logout"
	LogoutButtonHelp="Log out of admin account"
	LoginRequiredText="Please enter admin password first."

	PaddingY=12
	LineSpacing=22
	SeparatorSpacing=30
}
