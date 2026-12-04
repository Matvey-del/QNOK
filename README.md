# QNOK Messenger

QNOK is a Telegram MTProto client with a custom dark interface and an independent in-app gift economy called QN.

## What is implemented in this starter build

- Telegram user authorization by phone number, login code, 2FA password and Telegram email-verification prompts.
- Telegram dialogs list and text message history.
- Sending text messages and files (up to 25 MB per file in this starter build) through the logged-in Telegram account.
- Telegram Gifts catalog sync through `payments.getStarGifts`, including caching of supported PNG/JPEG/WebP images, animated TGS stickers and WebM video stickers.
- Internal QN price calculated from the Telegram gift's Stars price and `QN_PER_STAR`.
- QN wallet with a starter balance, transactional debits and a ledger.
- Sending an internal QNOK gift to another Telegram username. A recipient entry is created even if they have not logged into QNOK yet; it will be linked by Telegram user ID when they first sign in.
- Gift collection, sent-gift history and optional Telegram message notification to the recipient.
- Animated gift cards, gift-send details and responsive Telegram-inspired UI.

This is a working initial release, not a feature-complete replacement for Telegram. Calls, group/channel administration, message editing/deletion, reactions, drafts, topics, secret chats, push notifications and full live update synchronization are not implemented yet. Files can be sent, while rich in-chat media previews and streaming are not implemented yet.

## Important: QN is not Telegram Stars

QN is an internal QNOK balance. The Telegram gift catalog is read from MTProto and used as a model/metadata source. Buying or sending a native Telegram Gift through Telegram requires Telegram Stars and Telegram's own payment flow. QN cannot replace Stars.

In this build, a QN purchase creates a QNOK inventory item in the QNOK database and sends a normal Telegram text notification to the recipient. It does **not** create a native Telegram Gift in the recipient's Telegram profile.

## Requirements

- Windows 10/11, macOS or Linux.
- Node.js 20+ (Node.js 22 LTS recommended).
- A Telegram application registered at <https://my.telegram.org/apps>.
- `api_id` and a private `api_hash` for that application. Keep the hash on the server and out of the browser and public repositories.

## Windows quick start

1. Extract the ZIP to a normal folder, for example `C:\QNOK`.
2. Run `install.bat`.
3. The `.env` file is created automatically. The API hash pasted in the chat must be treated as exposed; Telegram says an API hash cannot be revoked. Create a fresh API application using a different developer Telegram phone/account, then replace BOTH `TG_API_ID` and `TG_API_HASH` in `.env`. Telegram currently documents one `api_id` per phone number, so the same developer number may not be able to create a second pair.
4. Save `.env` and run `start.bat`.
5. Open <http://127.0.0.1:5173> in the browser.
6. Sign in with your Telegram phone number. Telegram may deliver the login code inside Telegram rather than by SMS.

To stop the app, press `Ctrl+C` in the terminal.

## Environment settings

```env
TG_API_ID=YOUR_NEW_API_ID
TG_API_HASH=YOUR_NEW_API_HASH
QN_PER_STAR=4
PORT=3001
NODE_ENV=development
SESSION_ENCRYPTION_KEY=generated-by-npm-run-setup
```

- `QN_PER_STAR` controls the internal QN price formula. For example, 4 means a 10-Star catalog gift is priced at 40 QN. This is a QNOK pricing rule, not an exchange rate.
- `SESSION_ENCRYPTION_KEY` is generated automatically by `npm run setup`. Keep it private and back it up. Losing it makes stored Telegram sessions unreadable.

## Production build

```bash
npm install
npm run setup
# edit .env and set TG_API_HASH
npm run build
npm start
```

The production server serves the built UI from `dist` at `http://127.0.0.1:3001`.

## Storage and security

- SQLite database: `.data/qnok.sqlite`.
- Telegram `StringSession` values are encrypted with AES-256-GCM before being stored in SQLite.
- The browser receives an HTTP-only app session cookie. The raw Telegram session is never sent to the frontend.
- Do not upload `.env`, `.data`, Telegram session strings, or database files to GitHub.
- For a public deployment, add HTTPS, a reverse proxy, backups, a persistent volume, stricter account-level rate limits and an explicit privacy policy before inviting users.

## API references

- Telegram MTProto Gift catalog: <https://core.telegram.org/method/payments.getStarGifts>
- Telegram Gifts and the Stars payment flow: <https://core.telegram.org/api/gifts>
- Teleproto client: <https://docs.teleproto.dev/>

## Windows 7 Legacy build

QNOK provides a separate legacy desktop package for **Windows 7 SP1 x64**. It uses Electron 22.3.27 (Chromium 108 / Node.js 16.17.1), the final Electron major line that still runs on Windows 7, and the archived GramJS 2.26.22 MTProto adapter because the current Teleproto package requires Node.js 18+. Electron 23 and newer require Windows 10 or later.

**Important security limitation:** Electron 22 reached end of support in October 2023 and no longer receives security fixes. The Windows 7 package is a compatibility build only. Do not use it for sensitive accounts on an untrusted PC or network. The recommended edition is QNOK Modern on Windows 10/11.

### Build the Windows 7 installer

Build the installer on a separate Windows 10/11 x64 computer with Node.js 20 LTS and npm. The script creates an isolated `.win7-build` copy and does not replace the modern project manifest:

1. Extract the project.
2. Run `build-win7.bat`.
3. The installer will be created in `release\\win7\\QNOK-Legacy-1.1.0-Setup.exe`.
4. Copy that installer to the Windows 7 SP1 x64 computer and install it. Node.js is **not** required on the Windows 7 computer.
5. On first launch, QNOK creates its local data folder and `.env` settings file, then offers to open it. Set `TG_API_ID` and `TG_API_HASH` from a fresh Telegram API application.

The legacy installer is x64-only in this build. Windows 7 32-bit is not included. Native SQLite is rebuilt for Electron 22 during packaging; if that step fails on the build computer, install the Visual Studio C++ Build Tools and Python 3, then rerun `build-win7.bat`. The legacy GramJS adapter is archived and does not receive updates; some newer Telegram sign-in flows (for example email verification) may not be supported in this compatibility build.

### Legacy runtime details

- The desktop app runs its local QNOK API inside Electron; no external browser or Node.js installation is needed on Windows 7.
- Telegram sessions and the SQLite database are stored under the current Windows user's AppData folder, not in Program Files.
- The Windows 7 package uses a separate data folder from the regular browser edition. It uses archived GramJS rather than the current Teleproto package, which requires Node.js 18 or newer.
- This legacy runtime is frozen on an old Chromium/Node line for OS compatibility. Keep Windows 7 fully patched (including SHA-2 and TLS 1.2 updates) and prefer Windows 10/11 whenever possible.
