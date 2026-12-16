@echo off

set "ARGS=--exact --silent --accept-package-agreements --accept-source-agreements"

@REM  ============================ Winget ============================
@REM  https://winstall.app/
winget install %ARGS% --id 7zip.7zip
winget install %ARGS% --id Flow-Launcher.Flow-Launcher
winget install %ARGS% --id Git.Git
winget install %ARGS% --id Google.Chrome
winget install %ARGS% --id Microsoft.VisualStudioCode
winget install %ARGS% --id Nickvision.Parabolic
winget install %ARGS% --name "NVIDIA App" --source msstore
winget install %ARGS% --id mpv.net
winget install %ARGS% --name "MusicBee" --source msstore
winget install %ARGS% --id qBittorrent.qBittorrent
winget install %ARGS% --id TorProject.TorBrowser
winget install %ARGS% --id Valve.Steam
winget install %ARGS% --id xanderfrangos.twinkletray
winget install %ARGS% --id ZhornSoftware.Caffeine
@REM  winget install %ARGS% --id MediaArea.MediaInfo.GUI
@REM  winget install %ARGS% --id RazerInc.RazerInstaller.Synapse4
@REM  winget install %ARGS% --id TheDocumentFoundation.LibreOffice
pause