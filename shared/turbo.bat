@echo off
title Tiny10 Turbo Boost & App Installer
echo [1/4] Optimizing CPU, RAM, and RDP Frame Rate...

:: High Performance Power Plan & Disable Hibernation
powercfg -duplicatescheme 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1
powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1
powercfg -h off

:: Disable Animations, Shadows, Transparency & Boost RDP Graphics
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" /v MaxMonitors /t REG_DWORD /d 1 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v fEnableVirtualizedGraphics /t REG_DWORD /d 1 /f >nul

:: Disable Heavy Background Services (Indexing, SysMain, Telemetry)
sc stop "WSearch" >nul 2>&1 && sc config "WSearch" start= disabled >nul 2>&1
sc stop "SysMain" >nul 2>&1 && sc config "SysMain" start= disabled >nul 2>&1
sc stop "DiagTrack" >nul 2>&1 && sc config "DiagTrack" start= disabled >nul 2>&1

echo [2/4] Installing Microsoft Edge, VLC, and 7-Zip...
winget install -e --id Microsoft.Edge --accept-source-agreements --accept-package-agreements
winget install -e --id VideoLAN.VLC --accept-source-agreements --accept-package-agreements
winget install -e --id 7zip.7zip --accept-source-agreements --accept-package-agreements

echo [3/4] Installing Smooth 60FPS Games (OpenTTD, SuperTuxKart, Minetest)...
winget install -e --id OpenTTD.OpenTTD --accept-source-agreements --accept-package-agreements
winget install -e --id SuperTuxKart.SuperTuxKart --accept-source-agreements --accept-package-agreements
winget install -e --id Minetest.Minetest --accept-source-agreements --accept-package-agreements

echo [4/4] Downloading & Launching Official Capri AI (Capri-Setup.exe)...
powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $rel = Invoke-RestMethod -Uri 'https://github.com' -Headers @{'User-Agent'='PowerShell'}; $exe = $rel.assets | Where-Object { $_.name -eq 'Capri-Setup.exe' } | Select-Object -First 1; if ($exe) { Invoke-WebRequest -Uri $exe.browser_download_url -OutFile 'C:\Users\admin\Desktop\Capri-Setup.exe'; Start-Process 'C:\Users\admin\Desktop\Capri-Setup.exe' }"

echo.
echo ALL DONE! Restart Windows once for maximum RDP speed.
pause
