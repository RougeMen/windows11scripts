@echo off
:: ==============================================================================
:: 1. AUTOMATIC ADMIN ELEVATION
:: ==============================================================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrative privileges...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

:: ==============================================================================
:: 2. COMPRESSED ERROR-PROOF GDID RUNTIME CONTAINER
:: ==============================================================================
echo Wiping local GDID state and removing old broken network entries...

powershell -NoProfile -ExecutionPolicy Bypass -Command "Stop-Service -Name 'CDPSvc' -Force -ErrorAction SilentlyContinue; Set-Service -Name 'CDPSvc' -StartupType Disabled -ErrorAction SilentlyContinue; Remove-Item -Path 'HKCU:\SOFTWARE\Microsoft\IdentityCRL\ExtendedProperties' -Recurse -Force -ErrorAction SilentlyContinue; Remove-Item -Path \"$env:LOCALAPPDATA\ConnectedDevicesPlatform\" -Recurse -Force -ErrorAction SilentlyContinue; Remove-NetFirewallRule -DisplayName 'Block-GDID-DeviceAdd' -ErrorAction SilentlyContinue; Remove-NetFirewallRule -DisplayName 'Block-GDID-Discovery' -ErrorAction SilentlyContinue; $HostsPath = \"$env:windir\System32\drivers\etc\hosts\"; $BadLines = @('127.0.0.1 ://live.com', '127.0.0.1 ://windows.com'); if (Test-Path $HostsPath) { $Lines = @(Get-Content -Path $HostsPath); $Keep = @($Lines | Where-Object { $BadLines -notcontains $_.Trim() }); if ($Keep.Count -ne $Lines.Count) { Set-Content -Path $HostsPath -Value $Keep -Force } }"

echo.
echo GDID state wiped, service disabled, and old broken network entries removed.
timeout /t 5
