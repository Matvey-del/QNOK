QNOK LEGACY — WINDOWS 7 SP1 x64

BUILD:
  Build on Windows 10/11 x64 with Node.js 20 LTS:
  1. Extract QNOK project.
  2. Run build-win7.bat.
  3. Installer: release\win7\QNOK-Legacy-1.1.0-Setup.exe

INSTALL:
  Copy the installer to Windows 7 SP1 x64 and run it.
  Node.js is not required on the Windows 7 PC.
  On first launch, configure TG_API_ID and TG_API_HASH in the .env file
  opened by QNOK. Use a fresh Telegram API application.

IMPORTANT:
  This compatibility build uses Electron 22.3.27 and archived GramJS 2.26.22.
  Current Teleproto requires Node.js 18+, so it cannot run inside the legacy
  Electron 22 runtime. The GramJS compatibility adapter is no longer maintained. Electron 22 is end-of-life and receives no
  security updates. Use QNOK Modern on Windows 10/11 for sensitive accounts.
  This package targets 64-bit Windows 7 SP1 only, not 32-bit Windows 7.

BUILD VIA GITHUB ACTIONS (no local Node.js required):
  1. Create a GitHub repository and upload the contents of this folder.
  2. Open the repository's Actions tab and enable Actions if prompted.
  3. Select "Build QNOK Legacy (Windows 7)" in the left panel.
  4. Click "Run workflow" -> "Run workflow".
  5. Wait for the green check, open the completed workflow run.
  6. Download the artifact "QNOK-Legacy-Windows7-x64" at the bottom.
  7. Extract it; the .exe inside is the installer for Windows 7 SP1 x64.

  Optional tag build: create and push a tag named win7-v1.1.0.
  The workflow uploads the installer as an Actions artifact; it does not
  automatically publish a public GitHub Release.
