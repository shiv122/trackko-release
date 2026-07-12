# Trackko

Desktop time tracking with activity insights and screenshots for your team.

This repository hosts the official release builds and the Homebrew cask. The application source is private — only the compiled installers are published here.

## Download

| Platform | File |
| --- | --- |
| macOS (Apple Silicon) | `Trackko_<version>_aarch64.dmg` |
| macOS (Intel) | `Trackko_<version>_x64.dmg` |
| Windows | `Trackko_<version>_x64-setup.exe` |
| Linux | `Trackko_<version>_amd64.AppImage` / `.deb` |

Get the latest from the [Releases](../../releases/latest) page.

## Install

### macOS — Homebrew

```sh
brew tap shiv122/trackko https://github.com/shiv122/trackko-release
brew install --cask trackko
```

Upgrade later: `brew upgrade --cask trackko`. Homebrew picks the right build for Apple Silicon or Intel automatically.

### macOS — manual

1. Open the `.dmg` and drag Trackko into Applications.
2. These builds aren't notarized yet, so on first launch **right-click the app → Open** (or run `xattr -c /Applications/Trackko.app`).
3. Grant **Screen Recording** under System Settings → Privacy & Security, then relaunch.

### Windows

Run the `*-setup.exe` installer.

### Linux

```sh
chmod +x Trackko_*_amd64.AppImage && ./Trackko_*_amd64.AppImage
# or, Debian/Ubuntu:
sudo dpkg -i Trackko_*_amd64.deb
```

## Verify

macOS builds are pinned by SHA-256 in [`Casks/trackko.rb`](Casks/trackko.rb). Check a file with:

```sh
shasum -a 256 Trackko_<version>_aarch64.dmg
```
