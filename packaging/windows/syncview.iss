; Inno Setup script for the Windows installer (syncview-windows-x64-setup.exe).
; The release workflow runs:  iscc /DAppVersion=<Cargo.toml version> /DSourceDir=<repo> syncview.iss
; Installs for the current user by default (no administrator needed; the setup offers
; "all users" when run as administrator): the program, a Start menu entry, an optional
; desktop icon, and an uninstaller listed in Settings -> Apps.

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\.."
#endif

[Setup]
AppId={{6E0C5B7A-3F2D-4B8E-9A61-5D2C8F4E7B19}
AppName=syncview
AppVersion={#AppVersion}
AppVerName=syncview {#AppVersion}
AppPublisher=Matthew Perkins
AppPublisherURL=https://github.com/matthewperkins/syncview-rs
AppSupportURL=https://github.com/matthewperkins/syncview-rs/issues
DefaultDirName={autopf}\syncview
DefaultGroupName=syncview
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
LicenseFile={#SourceDir}\LICENSE
SetupIconFile={#SourceDir}\assets\icon.ico
UninstallDisplayIcon={app}\syncview.exe
UninstallDisplayName=syncview {#AppVersion}
OutputDir={#SourceDir}
OutputBaseFilename=syncview-windows-x64-setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
; a running syncview is closed (and reopened) when updating
CloseApplications=yes

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\target\release\syncview.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\LICENSE"; DestDir: "{app}"; DestName: "LICENSE.txt"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\syncview"; Filename: "{app}\syncview.exe"
Name: "{autoprograms}\syncview demo"; Filename: "{app}\syncview.exe"; Parameters: "--demo"; Comment: "Open syncview's demo recording"
Name: "{autodesktop}\syncview"; Filename: "{app}\syncview.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\syncview.exe"; Description: "{cm:LaunchProgram,syncview}"; Flags: nowait postinstall skipifsilent
