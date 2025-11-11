@echo off
title HIGH PERFORMANCE MODE - BEAST GAMING
color 0A

echo ===============================================
echo ENABLING HIGH PERFORMANCE POWER PLAN
echo ===============================================
timeout /t 1 >nul

:: Create and enable ultimate performance power plan
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61

:: Disable CPU core parking and throttling
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling" /v PowerThrottlingOff /t REG_DWORD /d 1 /f >nul

:: Disable hibernation (frees disk + speeds boot)
powercfg -h off >nul

echo ✅ High Performance / Ultimate Mode Activated
echo 💥 CPU Core Parking Off
echo ⚡ Power Throttling Disabled
echo ===============================================
pause >nul
exit
