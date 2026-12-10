; Inno Setup script - built by the GitHub workflow
#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{8F1B6C2E-5A47-4D0B-9E31-0A8B0C0D0E01}
AppName=FreeShit VPN
AppVersion={#AppVersion}
AppPublisher=Clubapp8
DefaultDirName={autopf}\FreeShitVPN
DefaultGroupName=FreeShit VPN
DisableProgramGroupPage=yes
OutputDir=installer
OutputBaseFilename=FreeShitVPN-Setup
SetupIconFile=assets\icon.ico
UninstallDisplayIcon={app}\FreeShitVPN.exe
Compression=lzma2
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64
ArchitecturesAllowed=x64
WizardStyle=modern
PrivilegesRequired=admin

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"

[Files]
Source: "dist\FreeShitVPN\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\FreeShit VPN"; Filename: "{app}\FreeShitVPN.exe"
Name: "{autodesktop}\FreeShit VPN"; Filename: "{app}\FreeShitVPN.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\FreeShitVPN.exe"; Description: "Launch FreeShit VPN"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "schtasks"; Parameters: "/Delete /TN FreeShitVPN /F"; Flags: runhidden; RunOnceId: "DelTask"
Filename: "taskkill"; Parameters: "/F /IM aether.exe"; Flags: runhidden; RunOnceId: "KillAether"
Filename: "taskkill"; Parameters: "/F /IM sing-box.exe"; Flags: runhidden; RunOnceId: "KillSingbox"
Filename: "taskkill"; Parameters: "/F /IM FreeShitVPN.exe"; Flags: runhidden; RunOnceId: "KillApp"
