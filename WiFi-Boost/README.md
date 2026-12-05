# WiFi-Boost

Fixes slow, laggy or broken internet with standard Windows network commands.

> Must be run as administrator: right-click **WiFi-Boost.cmd → Run as administrator**.
> The menu text is in Norwegian. The options are explained below.

## Menu options

### 1 – Full WiFi boost (recommended)

Runs a ping test, the quick fix, the fast DNS, the network reset and a final ping test, so you can compare before and after. **Restart the PC afterwards.**

### 2 – Quick fix (no restart needed)

- Clears the **DNS cache** (`ipconfig /flushdns`)
- Gets a **new IP address** (`ipconfig /release` + `/renew`). The internet disappears for a few seconds.

### 3 – Switch to fast DNS

Sets **Cloudflare 1.1.1.1** and **Google 8.8.8.8** as DNS on your active network adapters. This often makes websites start loading faster.

### 4 – Set DNS back to automatic

Undoes option 3 and uses the DNS from your router or internet provider again.

### 5 – Speed / ping test

Pings 1.1.1.1 and google.com five times and shows the average ping and packet loss.

### 0 – Exit

## What the network reset does (part of option 1)

- Resets **Winsock** and **TCP/IP** to Windows defaults. This fixes many "connected but no internet" problems.
- Sets TCP **auto-tuning** to normal.

## Good to know

- After a network reset, a VPN or a manually set (static) IP address may need to be set up again.
- If you use a work or school network with its own DNS, use option 4 to go back to automatic DNS.
- The ping test looks for both Norwegian and English Windows text, so it works on both languages.
