# Play ALttPR

Drag a randomized A Link to the Past seed onto **Play ALttPR** to start RetroArch and Hutch’s tracker together. Open the app without a file to generate a seed or choose one from Downloads.

## Install on Apple silicon

[Download the launcher ZIP](https://github.com/loadedsith/play-alttpr/archive/refs/heads/main.zip), unzip it, then run this in Terminal if you used the default Downloads folder.

```sh
/bin/zsh ~/Downloads/play-alttpr-main/install.command
```

The installer uses macOS tools and needs no administrator password. It builds the launcher locally and downloads [RetroArch 1.22.2 Metal](https://www.retroarch.com/), [Hutch’s tracker 1.1.22.1 with SNI](https://github.com/hutchch/ALTTPR-Tracker/releases/tag/v1.1.22.1) and [bsnes-mercury Balanced](https://buildbot.libretro.com/nightly/apple/osx/arm64/latest/). It checks SHA-256 hashes before installation. This project includes no games or third-party binaries.

Open **Finder → Go → Go to Folder**, enter `~/Applications/ALttPR`, then drag **Play ALttPR** to your Dock.

## Play

1. Choose **Generate Seed** to open [ALttPR](https://alttpr.com/en/randomizer). Supply your own [Japanese v1.0 ROM](https://alttpr.com/en/start) there. Save the patched file and copy the seed link.
2. Quit any open RetroArch and Hutch instances. Drop the patched `.sfc` or `.smc` onto **Play ALttPR**. Allow a few seconds for the tracker to connect.
3. Paste the link into Hutch’s **Seed Link** field and click **Read**. Open the item tracker and map. Check event rules before using auto-tracking in a race.

Use a trusted network. The launcher directs SNI to localhost. RetroArch listens for commands on UDP port 55355 on all interfaces. Quit both apps after playing.

## Troubleshooting

- **Folder already exists.** The installer leaves existing files alone. To reinstall, quit both apps and move the old ALttPR folder aside first. Keep it until you verify your saves and settings.
- **Checksum mismatch.** Libretro publishes the core at a rolling nightly URL. Check for an updated installer or report the error in [Issues](https://github.com/loadedsith/play-alttpr/issues).
- **Remove the launcher and bundled tools.** Move `~/Applications/ALttPR` to the Trash. RetroArch keeps saves separately under `~/Documents/RetroArch/saves` by default.

Run `./test.command` from the source folder to check launcher compilation, file handling and overwrite protection without starting a game.
