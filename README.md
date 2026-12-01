# Psiphon (portable, no admin)

A working whole-machine bypass for locked-down Windows school laptops. No installer,
no admin password, no network driver. One `.bat` puts Psiphon in `%LOCALAPPDATA%`,
sets a per-user system proxy, creates a desktop shortcut, and launches it.

## DOWNLOAD

1. **Code → Download ZIP**
2. Extract it anywhere.
3. Double-click `setup.bat`.
4. Launch from the new **Psiphon** desktop shortcut.
5. Wait for the green icon. Pick a region from the gear menu if the default is throttled.

If SmartScreen appears: **More info → Run anyway**. The exe is signed by Psiphon Inc.

Nothing is installed system-wide. Everything lands in `%LOCALAPPDATA%\Psiphon`.

---

## Requirements

- Windows 10 1803 or newer (`tar.exe`), Windows 11 fine
- A standard user account — **no admin needed**
- Ability to run `.bat` files

---

## Verify it's the real thing

Before trusting a random repo, check the payload:

- `psiphon3.exe` should be **8–10 MB**
- Right-click → **Properties → Digital Signatures** → must say **Psiphon Inc.**

If the signature tab is missing, the file was tampered with or truncated.

---

## Troubleshooting

**"no psiphon3.exe or psiphon.zip next to this script"**
The exe didn't make it into the extracted folder. Re-download the repo ZIP; don't
drag only `setup.bat` out of it.

**SmartScreen blocks it**
More info → Run anyway. School policy can also whitelist by publisher — Psiphon is signed.

**`.bat` won't run at all**
You're probably in `Downloads`. Move the whole extracted folder to `Documents` or the
Desktop and try again.

**Psiphon connects but sites still blocked**
Give it 20–30 seconds and check the icon is green. If it stays amber, the tunnel is
being throttled — switch mode in settings from **VPN** to **SSH** or **SSH+**, or change
region. SSH+ is the most resistant.

**Connects, but only the browser is unblocked**
Expected. See limitations below.

**Proxy settings stuck after closing Psiphon**
Run `netsh`-free reset by double-clicking `reset-proxy.bat`, or delete the `ProxyServer`
value under `HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings`.

---

## Limitations

- **System proxy only.** Covers browsers and anything using WinINET. Games, launchers,
  Discord voice, and some Electron apps use their own network stack and will sail
  straight past it. There is no fix without a driver.
- **Chromebooks are different.** This is Windows-only. On a Chromebook use the Android
  Play Store build of Psiphon or the Linux container.
- **The free tier is slow.** Fine for reading and search, painful for video.
- **School policy may not care, but teachers might.** Using it isn't cheating; it just
  isn't sanctioned either.

---

## Uninstall

Delete `%LOCALAPPDATA%\Psiphon` and the desktop shortcut. Nothing else is left behind
except two `HKCU` keys, which are inert.

---

Thanks to Unblocked-Steam for the idea. The batch file and most of this repo were made with AI. Fuck ai but for unblocked vpn its ok.. 
