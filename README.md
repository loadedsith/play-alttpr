[![Play ALttPR for Apple silicon Macs. One drop starts RetroArch and Hutch’s tracker.](docs/share.png)](https://loadedsith.github.io/play-alttpr/)

# Play ALttPR

Play **A Link to the Past Randomizer** on an Apple silicon Mac. Drop a patched game file onto **Play ALttPR** to start RetroArch and Hutch’s tracker together.

## Install

1. [Download the ZIP](https://github.com/loadedsith/play-alttpr/archive/refs/heads/main.zip) to your Downloads folder and unzip it.
2. Open Terminal and run this command.

   ```sh
   /bin/zsh ~/Downloads/play-alttpr-main/install.command
   ```

3. In Finder, press **Shift-Command-G** and enter `~/Applications/ALttPR`. Drag **Play ALttPR** to the Dock for quick access.

The installer builds the launcher on your Mac. It downloads [RetroArch 1.22.2 Metal](https://www.retroarch.com/), [bsnes-mercury Balanced](https://buildbot.libretro.com/nightly/apple/osx/arm64/latest/), and [Hutch’s tracker 1.1.22.1 with SNI](https://github.com/hutchch/ALTTPR-Tracker/releases/tag/v1.1.22.1). It verifies each download with SHA-256. You don’t need an administrator password. The ZIP includes no game files or third-party binaries.

## Play a seed

**Use a trusted network.** SNI listens only on your Mac. RetroArch accepts commands on UDP port 55355 on all network interfaces. Quit RetroArch and Hutch’s tracker when you finish.

1. **Generate a seed.** Skip this step if you have a patched file and its seed link. Open **Play ALttPR** and choose **Generate Seed**. On the [randomizer site](https://alttpr.com/en/randomizer), select your own [Japanese v1.0 ROM](https://alttpr.com/en/start) (CRC32 `3322EFFC`). Save the patched file and copy the seed link.
2. **Start the game.** Quit RetroArch and Hutch’s tracker if either is open. Drag the patched `.sfc` or `.smc` file onto **Play ALttPR**, or open the app and choose **Play Seed**.
3. **Set up tracking.** Paste the link into **Seed Link** in Hutch’s tracker. Click **Read**, then **Launch Both**. Wait for the item tracker and map to show **Connected**.

Before a race, check whether the rules allow auto-tracking.

## Troubleshooting

- **The folder already exists.** The installer won’t overwrite `~/Applications/ALttPR`. To reinstall, quit both apps and move that folder to a backup location. Keep it until you’ve checked your saves and settings.
- **A checksum doesn’t match.** Libretro can replace the nightly core at the same address. Download the latest ZIP and try again. If verification still fails, [report the error](https://github.com/loadedsith/play-alttpr/issues).

## Uninstall

Quit both apps and move `~/Applications/ALttPR` to the Trash. RetroArch stores saves separately in `~/Documents/RetroArch/saves` by default.

## Test the launcher

Run `./test.command` from the source folder. It compiles the launcher and checks file handling, background tracking options, and overwrite protection without starting a game.
