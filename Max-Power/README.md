# Max-Power

Switches Windows to its **highest-performance power settings** for gaming, and back to normal with one choice.

> Must be run as administrator: right-click **Max-Power.cmd → Run as administrator**.
> The menu text is in Norwegian. The options are explained below.

## Menu options

### 1 – MAX POWER

| Step | What it does |
|---|---|
| 1 | Tries to turn on the hidden **Ultimate Performance** power plan. If your PC doesn't support it, it uses **High Performance**. If neither works (common on modern laptops), it keeps your current plan. |
| 2 | Sets the power mode to **Best performance** |
| 3 | Keeps the **processor at 100 %** and turns on **aggressive turbo boost** while plugged in |
| 4 | Turns off **power saving for USB and PCI Express**, which can cause small stutters |
| 5 | Stops the **disk and PC from going to sleep** while plugged in |
| 6 | Saves and applies the settings |

### 2 – Back to normal (Balanced)

Restores the Balanced plan and normal sleep and power-saving values: sleep after 30 minutes and disk off after 20 minutes on charger.

### 3 – Show active power plan

### 0 – Exit

## Good to know

- Most settings apply **only when the charger is plugged in**, so your battery settings are not changed.
- Your PC will **run warmer and use more power** in Max Power mode. Use option 2 when you are done gaming.
- On many modern laptops (including ARM / Snapdragon PCs) Windows only offers one power plan. Step 2 (power mode) still works there.
