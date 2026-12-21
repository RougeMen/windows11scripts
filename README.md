# Windows 11 Scripts

Scripts for setting up, cleaning and locking down a Windows 11 PC.

> **Read a script before you run it.** These change system settings, services and installed apps. Make a restore point first.

## What's here

| Script | What it does |
| --- | --- |
| [`privacy/AthenaLock.bat`](privacy/AthenaLock.bat) | Sets policies that turn off Cortana, Copilot, Recall, telemetry and activity history, checks tracking-related registry keys for changes, then updates apps with winget. |
| [`privacy/AthenaLock-beta2.bat`](privacy/AthenaLock-beta2.bat) | Test version. Adds Widgets, Game Bar, Firefox, Edge, NVIDIA and Steam settings, installs Chocolatey and game runtimes, and updates all apps. |
| [`privacy/GDID-block.bat`](privacy/GDID-block.bat) | Turns off the Connected Devices Platform service, clears its local data, and removes broken network entries left by older versions. It does not block any network traffic. |
| [`cleanup/Windows-Deep-Cleaner.ps1`](cleanup/Windows-Deep-Cleaner.ps1) | Clears temp files and the DNS cache, and empties the Recycle Bin. |
| [`package-managers/install-package-managers-full.ps1`](package-managers/install-package-managers-full.ps1) | Installs Chocolatey, Scoop, Git, vcpkg, MSYS2, Miniconda, uv, pipx, Node.js, pnpm and Bun. |
| [`package-managers/install-package-managers.ps1`](package-managers/install-package-managers.ps1) | Shorter version of the same installer. |

## Good to know

- **AthenaLock-beta2** adds a scheduled task named `TelemetryMonitorAutomation` that runs it again at every sign-in. It also resets Winsock, which needs a restart to finish. To remove the task: `schtasks /delete /tn "TelemetryMonitorAutomation" /f`
- **Windows-Deep-Cleaner** empties the Recycle Bin without asking.
- **The package manager installers** delete an existing `C:\vcpkg` folder the first time they run.

## How to run

**`.bat` files:** right-click the file and pick **Run as administrator**.

**`.ps1` files:** open PowerShell as administrator in the script's folder, then run:

```powershell
powershell -ExecutionPolicy Bypass -File .\Windows-Deep-Cleaner.ps1
```
