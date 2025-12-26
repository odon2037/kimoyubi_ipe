; Inno Setup script for Ipe (mingw64 portable build)
#pragma codepage 65001
#define AppName "キモ指マン概念図ソフト"
#define AppVersion "7.3.1"
#define AppPublisher "Otfried Cheong"
#define AppURL "https://ipe.otfried.org/"
#define AppExeName "kimoyubi_ipe.exe"

[Setup]
AppId={{774EE3FF-3636-4568-A45D-AC72855DFD9E}}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}
AppUpdatesURL={#AppURL}
DefaultDirName={pf}\kimoyubi_ipe
DefaultGroupName={#AppName}
OutputDir=installer\output
OutputBaseFilename=IpeSetup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
SetupIconFile=installer\ipe_installer.ico
UninstallDisplayIcon={app}\bin\{#AppExeName}
LicenseFile=doc\gpl.txt

[Files]
Source: "mingw64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\bin\{#AppExeName}"
Name: "{group}\Ipe Presenter"; Filename: "{app}\bin\ipepresenter.exe"
Name: "{group}\Ipe Script"; Filename: "{app}\bin\ipescript.exe"
Name: "{group}\Ipe to Ipe"; Filename: "{app}\bin\ipetoipe.exe"
Name: "{group}\Uninstall {#AppName}"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\bin\{#AppExeName}"; Description: "Run {#AppName}"; Flags: nowait postinstall skipifsilent
