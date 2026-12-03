Hangar 2.0.3
=========

A desktop app for your Star Citizen hangar. Nothing to install: pick the one for your computer.

How to start it
---------------
Mac: drag Hangar.app into your Applications folder, then start it from there or from Launchpad.
If macOS says it can't check Hangar: open System Settings > Privacy & Security, scroll down to
"Hangar" was blocked, click Open Anyway and confirm with your password. Or run this in Terminal:
  xattr -dr com.apple.quarantine /Applications/Hangar.app
(Right-click > Open no longer works for this on macOS 15 and later.) This is needed once, because the app isn't
notarised by Apple.
Windows: double-click Hangar-Windows.exe.
Linux: make the file runnable and start it (chmod +x Hangar-Linux-x64 && ./Hangar-Linux-x64; on an ARM computer
such as a Raspberry Pi, Hangar-Linux-arm64). It needs the usual desktop libraries, which most Linux desktops already
have; on Debian or Ubuntu, if one is missing:
  sudo apt install libwayland-client0 libwayland-cursor0 libwayland-egl1 libx11-xcb1 libxkbcommon-x11-0 libegl1 libxcursor1
The Hangar window opens straight away; no browser is needed. Close the window to quit.

  Hangar.app / Hangar-macOS.zip (macOS 11 or later, Apple Silicon and Intel)
  Hangar-Windows.exe (Windows 10 and 11)
  Hangar-Linux-x64 (Linux, most PCs)
  Hangar-Linux-arm64 (Linux, ARM, e.g. Raspberry Pi)

Mac: unzip Hangar-macOS.zip and drag Hangar to Applications (see above if macOS blocks it the first time).
Windows: double-click Hangar-Windows.exe. If SmartScreen warns about an unknown publisher, choose More info, then
Run anyway.

Where your data lives
---------------------
Hangar keeps its database, pictures and backups in your own app-data folder:
  Mac      ~/Library/Application Support/Hangar
  Windows  %AppData%\Hangar
  Linux    ~/.config/Hangar
Already have Hangar data from the earlier version? On the welcome screen choose "Use an existing Hangar data folder…"
and pick that folder (or the Hangar folder that holds it); or put the program in that Hangar folder, next to its
"data" folder and settings.json, and it uses them as they are. Settings → Data and backups shows the folder in use.

Importing from RSI: Import from RSI opens a Chrome, Edge or Brave window just for RSI; sign in there, then click
Continue. Without one of those browsers, use the bookmark method in the same dialog.

The full user guide is docs/USER-GUIDE.md in the source.

Disclaimer
----------
Hangar is an unofficial, fan-made tool. It is not affiliated with, endorsed or sponsored by Cloud Imperium Games or
Roberts Space Industries. Star Citizen®, Roberts Space Industries® and Cloud Imperium® are trademarks of Cloud Imperium
Rights LLC and Cloud Imperium Rights Ltd. Hangar only reads your own account pages, in your own signed-in browser, and
keeps everything on your computer. It is provided as is, with no warranty of any kind: keep backups, and use it at your
own risk.

Hangar is open source under the MIT License (LICENSE). The libraries it is built with are listed, with their licences,
in THIRD_PARTY_LICENSES.md.

Made entirely by AI ("vibe coded") with Claude Code and Craft Anything.
