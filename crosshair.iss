[Setup]
AppName=Crosshair
AppVersion=1.0
DefaultDirName={pf}\Crosshair
DefaultGroupName=Crosshair
LanguageDetectionMethod=uilanguage

[Languages]
Name: "portuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Files]
Source: "dist\crosshair.exe"; DestDir: "{app}"; Flags: ignoreversion

[Tasks]
Name: "desktopicon"; Description: "Criar atalho na área de trabalho"; GroupDescription: "Atalhos:"; Flags: unchecked

[Icons]
Name: "{group}\Crosshair"; Filename: "{app}\crosshair.exe"; IconFilename: "{app}\crosshair.exe"
Name: "{commondesktop}\Crosshair"; Filename: "{app}\crosshair.exe"; IconFilename: "{app}\crosshair.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\crosshair.exe"; Description: "Executar Crosshair"; Flags: nowait postinstall skipifsilent