# PC-PERFORMANCE

One double-click to free up your PC for gaming. Works with **any game or program**.

## What it does

1. **Closes background apps that use RAM and CPU:**
   Microsoft Edge, animated wallpapers (Wallpaper Engine, Lively), OneDrive, WhatsApp, Phone Link, Microsoft Teams, Spotify and LDPlayer.
2. **Counts down from 8.** During the countdown, click on your game window.
3. **Gives the window in front HIGH CPU priority**, so Windows puts your game first.
4. If the game is World of Tanks Blitz, it also closes Wargaming Game Center, which the game does not need once it is running.
5. Shows how much RAM is free.

Nothing is deleted or uninstalled. Closed apps can be opened again as normal, and the priority resets when the game closes.

## How to use

1. Start your game.
2. Double-click **PC-PERFORMANCE.bat**. No admin rights needed.
3. When the countdown starts, click on your game window.
4. Done. The window closes by itself after a few seconds.

If Windows shows *"Windows protected your PC"*, click **More info → Run anyway**.

## Customize

Right-click **PC-PERFORMANCE.bat → Edit** (or open it in Notepad) and find the `$appsToClose` list:

- To **keep an app open**, put `#` at the start of its line.
- To **also close Discord or another app**, remove the `#` in front of it, or add its process name in quotes.

You can find an app's process name in Task Manager → **Details** tab, without the `.exe`.

## Good to know

- This is one file that contains both a small batch launcher and a PowerShell script, so you don't need any other file.
- It won't fix a slow processor or graphics card. It just makes sure nothing else steals power from your game.
