<p align="center">
  <img src="Spectacle/Resources/Images.xcassets/Spectacle.appiconset/Spectacle%20128%402x.png" width="128" alt="Spectacle icon">
</p>

<h1 align="center">Spectacle for Apple Silicon</h1>

<p align="center">
  Move and resize Mac windows with keyboard shortcuts.<br>
  <a href="https://github.com/daje0601/spectacle/releases/latest"><b>Download</b></a> · <a href="README.ko.md">한국어</a>
</p>

Spectacle's last official release (1.2, 2016) is Intel-only, and Apple is ending full Rosetta 2 support [after macOS 27](https://developer.apple.com/news/?id=w5ngl9k2). This is an unofficial fork of [eczarny/spectacle](https://github.com/eczarny/spectacle) that runs natively on Apple Silicon, with the same shortcuts and the same window behavior.

Requires macOS 13 or later. Works on Apple Silicon and Intel Macs.

## Install

1. Quit the old Spectacle if it is running.
2. Download the zip from the [latest release](https://github.com/daje0601/spectacle/releases/latest), unzip it, and move `Spectacle.app` to your Applications folder.
3. Open Spectacle. macOS blocks the first launch because the app is not notarized by Apple. Go to **System Settings → Privacy & Security** and click **Open Anyway**.
4. Turn on Spectacle in **System Settings → Privacy & Security → Accessibility**. It needs this permission to move windows.

Shortcuts you customized in Spectacle 1.2 carry over automatically.

## Shortcuts

| Action | Shortcut |
|---|---|
| Left / right half | ⌥⌘← / ⌥⌘→ |
| Top / bottom half | ⌥⌘↑ / ⌥⌘↓ |
| Upper left / upper right | ⌃⌘← / ⌃⌘→ |
| Lower left / lower right | ⌃⇧⌘← / ⌃⇧⌘→ |
| Center | ⌥⌘C |
| Fullscreen | ⌥⌘F |
| Previous / next third | ⌃⌥← / ⌃⌥→ |
| Previous / next display | ⌃⌥⌘← / ⌃⌥⌘→ |
| Make smaller / larger | ⌃⌥⇧← / ⌃⌥⇧→ |
| Undo / redo | ⌥⌘Z / ⌥⇧⌘Z |

Press a half or corner shortcut again to cycle the window through ½, ⅔ and ⅓ of the screen. You can change any shortcut in Preferences.

## Troubleshooting

- **Shortcuts stopped working after an update:** remove Spectacle from the Accessibility list with the **–** button, then add it again. macOS treats each new build as a different app.
- **A window doesn't fit the exact size:** some apps set a minimum window size, and Spectacle respects it.
- **Terminal windows jitter or leave a small gap:** terminals resize in whole rows and columns, so Spectacle shrinks the window until it fits.

Found something else? [Open an issue](https://github.com/daje0601/spectacle/issues).

## What changed since 1.2

- Runs natively on Apple Silicon.
- The Accessibility prompt and "Launch at login" were updated for current macOS.
- The built-in updater is gone. New versions appear on the [Releases](https://github.com/daje0601/spectacle/releases) page.
- The app has a new bundle ID, `io.github.daje0601.Spectacle`.

The window logic is the same: 19 of the 20 files that calculate window positions are identical to 1.2, and the other contains [a centering fix](https://github.com/eczarny/spectacle/commit/7c6c1c6f4797c8cfa65406968e336fc87d2b65d7) that the original project merged after 1.2. The old and new apps were also compared with [rea](https://github.com/morluto/rea) and Hopper.

## Verify your download

GitHub Actions builds every release from the tagged source. To check that your zip is that build:

```sh
gh attestation verify Spectacle-1.3.zip --repo daje0601/spectacle
```

## Build from source

Requires Xcode.

```sh
git clone https://github.com/daje0601/spectacle.git
cd spectacle
xcodebuild -project Spectacle.xcodeproj -target Spectacle -configuration Release \
  SYMROOT="$PWD/build" ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_IDENTITY=- build
open build/Release
```

## License

[MIT](LICENSE.md). Spectacle was created by [Eric Czarny](https://github.com/eczarny) and contributors, who are not affiliated with this fork.
