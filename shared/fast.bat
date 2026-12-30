@echo off
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
powercfg /setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
sc stop "WSearch" & sc config "WSearch" start= disabled
sc stop "SysMain" & sc config "SysMain" start= disabled
winget install -e --id VB-Audio.Voicemeeter --accept-source-agreements --accept-package-agreements
taskkill /f /im explorer.exe & start explorer.exe
pause
