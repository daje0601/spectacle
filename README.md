# Spectacle for Apple Silicon

An **unofficial**, community-maintained build of [Spectacle](https://github.com/eczarny/spectacle) by Eric Czarny, rebuilt as a Universal app (Apple Silicon + Intel) for current versions of macOS.

> This fork is not affiliated with or endorsed by the original author. Spectacle is MIT-licensed, and this fork keeps the same license.

## Why this fork exists

- Spectacle's last release (1.2, December 2016) is Intel-only. On Apple Silicon Macs it runs only through Rosetta 2.
- Starting with macOS Tahoe 26.4, macOS warns that Intel-only apps like this will stop working. Apple has announced that macOS 27 is the last release with full Rosetta 2 support ([Apple Developer News](https://developer.apple.com/news/?id=w5ngl9k2)).
- The original project is archived and no longer maintained. Its author invited people to "feel free to make Spectacle your own."
- Alternatives such as Rectangle exist, but some of us simply want Spectacle: the same window behaviour and the same keyboard shortcuts we have used for years. This fork keeps Spectacle as it was and changes only what is needed for it to keep running.

## What changed, and what didn't

**Unchanged**

- All window-positioning logic. 19 of the 20 JavaScript calculation files are byte-for-byte identical to 1.2. The remaining one includes [a fix](https://github.com/eczarny/spectacle/commit/7c6c1c6f4797c8cfa65406968e336fc87d2b65d7) for a 1–2 px gap when centering ([#700](https://github.com/eczarny/spectacle/issues/700)), contributed by Worriorbg and merged into the original project after 1.2.
- Keyboard shortcuts. Your existing `~/Library/Application Support/Spectacle/Shortcuts.json` is used as-is.

**Changed**

- Universal binary (arm64 + x86_64). Requires macOS 13 Ventura or later.
- Removed the Sparkle auto-updater, because the original update feed is no longer maintained. New versions are published on this repository's [Releases](https://github.com/daje0601/spectacle/releases) page.
- "Launch at login" now uses `SMAppService`; the old `LSSharedFileList` API was removed from macOS.
- Accessibility permission: Spectacle now shows the system prompt and opens System Settings directly. The old dialog relied on an AppleScript that targeted the System Preferences app, which no longer exists.
- Deprecated AppKit APIs replaced. Release builds enable the Hardened Runtime and strip debug symbols.
- New bundle identifier `io.github.daje0601.Spectacle`, so this build is not confused with the original.

These changes were checked by decompiling both the original 1.2 binary and the new build ([rea](https://github.com/morluto/rea) + Hopper) and comparing them. Both have the same 26 classes and the same window-moving logic. Of the 326 methods in 1.2, 325 remain; the one removed only located the old Security preference pane.

## Install

1. Download `Spectacle-<version>.zip` from [Releases](https://github.com/daje0601/spectacle/releases), unzip it, and move `Spectacle.app` to `/Applications`.
2. Quit the old Spectacle if it is running.
3. **First launch:** this build is ad-hoc signed and not notarized by Apple, so macOS blocks it the first time. Open **System Settings → Privacy & Security**, scroll down, click **Open Anyway** next to the message about Spectacle, and confirm.
4. When asked, allow Spectacle in **System Settings → Privacy & Security → Accessibility**. Spectacle needs this permission to move and resize other apps' windows.

> **After updating to a new version**, re-enable the Accessibility permission: remove Spectacle from the list with the "–" button and add it again. macOS treats each new unsigned build as a different app.

### Verify your download (optional)

Release zips are built from the tagged source by [GitHub Actions](.github/workflows/release.yml), not on a personal machine. Each release includes a SHA-256 checksum and a signed [build provenance attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations).

```sh
shasum -a 256 Spectacle-<version>.zip    # compare with the .sha256 file on the release page
gh attestation verify Spectacle-<version>.zip --repo daje0601/spectacle
```

## Build from source

```sh
git clone https://github.com/daje0601/spectacle.git
cd spectacle
xcodebuild -project Spectacle.xcodeproj -target Spectacle -configuration Release \
  SYMROOT="$PWD/build" ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO CODE_SIGN_IDENTITY=- build
open build/Release
```

Requires Xcode; tested with Xcode 27.2. The `SpectacleSpecs` test target still depends on Carthage and is not built by the command above.

## License and credits

Spectacle was created by [Eric Czarny](https://github.com/eczarny) and contributors, and is distributed under the MIT License (see [LICENSE](LICENSE)). The changes in this fork are released under the same license. All credit for Spectacle itself goes to the original authors.

## 한국어 안내

- **무엇인가요?** 개발이 끝난 창 정리 앱 Spectacle을 Apple Silicon(M 시리즈) Mac에서도 Rosetta 없이 돌아가도록 다시 빌드한 비공식 버전이에요.
- **왜 만들었나요?** Spectacle 1.2는 Intel 전용이라 Rosetta 2로만 실행돼요. macOS 26.4부터는 곧 작동하지 않을 앱이라는 경고가 뜨고, Apple은 Rosetta 2를 macOS 27까지만 정식 지원한다고 발표했어요. 익숙한 단축키와 동작을 그대로 쓰려고 만들었어요.
- **설치:**
  1. [Releases](https://github.com/daje0601/spectacle/releases)에서 zip을 받아 압축을 풀고, `Spectacle.app`을 응용 프로그램 폴더로 옮기세요.
  2. 처음 실행할 때 막히면 **시스템 설정 → 개인정보 보호 및 보안**에서 **그래도 열기**를 누르세요.
  3. **손쉬운 사용** 권한을 허용하면 바로 쓸 수 있어요.
- **업데이트한 뒤에는** 손쉬운 사용 목록에서 Spectacle을 지웠다가 다시 추가해 주세요.
- **배포 파일:** 개인 컴퓨터가 아니라 GitHub Actions가 소스에서 직접 빌드해요. 내려받은 파일이 그 빌드 결과인지는 위의 "Verify your download" 명령으로 확인할 수 있어요.
- **라이선스:** 원본과 같은 MIT 라이선스예요.

---

# Original README (eczarny/spectacle)

Easily organize windows without using a mouse.

## Important Note

**This project is not being actively maintained.** Unfortunately, after almost a decade of on-and-off development I can no longer dedicate the time needed to be a responsible maintainer of this project. Spectacle will remain available for download but please use at your own risk. The source code will continue to be free and open to anyone, so feel free to make Spectacle your own.

Thanks to all the folks that have made Spectacle the first app they install a new Mac!

_Spectacle users have recommended [Rectangle](https://github.com/rxhanson/Rectangle) as an open source alternative._

## System requirements

Spectacle [0.8.6][1] is the last version to support Mac OS X 10.7; future releases will only support 10.9 or greater. Folks wishing to stay on 10.7 should download [0.8.6][1]. Those looking for a version of Spectacle that supports 10.6 can still download [0.7][2].

## Keyboard Shortcuts

Spectacle makes use of several [keyboard shortcuts][3] that trigger specific _window actions_. A window action is nothing more than a command that tells Spectacle how to change the size and/or position of a particular window.

A keyboard shortcut consists of one or more modifier keys paired with a character key. The common modifier keys Spectacle takes advantage of are:

| Symbol    | Key         |
|:---------:|:-----------:|
|  &#8984;  | Command Key |
|  &#8963;  | Control Key |
|  &#8997;  | Option Key  |
|  &#8679;  | Shift Key   |

The default keyboard shortcuts can be changed at any time. Use new key combinations to trigger window actions, or clear particular keyboard shortcuts to disable window actions entirely.

### Basic window actions

To move a window to the center of the screen use the &#8997;&#8984;C keyboard shortcut. Centered windows will __not__ have their size altered. Maximize a window using the &#8997;&#8984;F shortcut.

Windows can be moved to a number of predefined regions of the screen:

- _Move to the left half_ &#8212; &#8997;&#8984;&#8592;
- _Move to the right half_ &#8212; &#8997;&#8984;&#8594;
- _Move to the top half_ &#8212; &#8997;&#8984;&#8593;
- _Move to the bottom half_ &#8212; &#8997;&#8984;&#8595;
<br /><br />
- _Move to the upper left_ &#8212; &#8963;&#8984;&#8592;
- _Move to the lower left_ &#8212; &#8963;&#8679;&#8984;&#8592;
- _Move to the upper right_ &#8212; &#8963;&#8984;&#8594;
- _Move to the lower right_ &#8212; &#8963;&#8679;&#8984;&#8594;

Windows may also be resized between thirds using any of the shortcuts above. For example, to have a window resized between 1/3 and 2/3 of the left region of the screen simply activate the *left half* &#8997;&#8984;&#8592; keyboard shortcut more than once. Each time the shortcut is activated Spectacle will move the window between 1/3, 2/3, and back to 1/2 of the left side of the screen. This feature also applies to the upper left, lower left, upper right, and lower right shortcuts.

Spectacle can also move windows between horizontal and vertical thirds of the screen. The &#8963;&#8997;&#8594; keyboard shortcut will move a window to the next third of the screen, starting with the horizontal third region on the left of the screen. &#8963;&#8997;&#8592; will move a window to the previous third of the screen.

Resizing a window is just as easy. To make a window a bit larger use the &#8963;&#8997;&#8679;&#8594; keyboard shortcut; &#8963;&#8997;&#8679;&#8592; can be used to make a window smaller. Spectacle will always attempt to maintain contact between the edges of a window and the edges of the screen when resizing.

### Multiple displays

The &#8963;&#8997;&#8984;&#8594; keyboard shortcut will move a window to the next available display. &#8963;&#8997;&#8984;&#8592; can be used to move a window to the previous display.

### Window action history

Spectacle remembers where every window was prior to executing a window action. To undo a window action use the &#8997;&#8984;Z keyboard shortcut. Use the &#8997;&#8679;&#8984;Z shortcut to redo the window action once again.

## Common Issues

### Spectacle is requesting access to use accessibility features

Apple's [OS X Accessibility Protocol][4] makes Spectacle possible. This protocol allows assistive applications to _drive the user interface of another application running in OS X_. In order to do its job Spectacle must be granted access to use these accessibility features. Instructions to do so will be displayed if Spectacle determines it does not have sufficient privileges.

### Spectacle does not resize a particular window as expected

OS X allows applications to place constraints on the size of its windows. This allows application developers to design their user interfaces without needing to worry about supporting every possible window dimension. In these cases Spectacle will not be able to resize those windows to fit into the exact dimensions intended by the shortcut used.

As an example suppose a display has a 2880x1800 resolution and a window is being resized to fit the left half of the display. If the window has specified a minimum allowable width of 1600 pixels Spectacle will not be able to resize the window to fit the expected 1440 pixels. The constraints placed on windows will always be respected despite leading to potentially unexpected results; in this example Spectacle will resize the window's width to 1600 pixels.

### Spectacle behaves strangely with Terminal windows

Terminal (and other terminal emulation applications like iTerm 2) place constraints on how windows are resized so entire rows and columns are always visible. This behavior works great since it guarantees no rows or columns are truncated. Unfortunately it does mean that Spectacle needs to do some extra work to make these windows fit.

To work around the limitations imposed on Terminal windows Spectacle will first try to resize a window to match the desired dimensions. If a window cannot be resized to fit Spectacle will immediately try to make the window a little smaller. This process is repeated until the window can be made to fit with its constraints still in place. The result is a window that is centered within the desired dimensions at the cost of a slightly jittery experience.

### Spectacle does not work with all applications

Most applications built with the Cocoa frameworks can be readily manipulated via the _OS X Accessibility Protocol_; allowing Spectacle to interact with nearly every window it encounters. Unfortunately this is not always the case. Spectacle will be unable to manipulate the windows of applications that build their user interfaces in unexpected ways.

## Building and running

Spectacle uses [Carthage][5]. Before building Spectacle in Xcode run:

    $ carthage bootstrap --platform Mac

Once Carthage builds Spectacle's dependencies open the Xcode project:

    $ open Spectacle.xcodeproj

After Xcode finishes loading the workspace press &#8984;R to run Spectacle.

# License

Copyright (c) 2017 Eric Czarny.

Spectacle should be accompanied by a LICENSE file containing the license relevant to this distribution.

[1]: https://s3.amazonaws.com/spectacle/downloads/Spectacle+0.8.6.zip
[2]: https://s3.amazonaws.com/spectacle/downloads/Spectacle+0.7.zip
[3]: http://support.apple.com/kb/ht1343
[4]: https://developer.apple.com/library/mac/documentation/Accessibility/Conceptual/AccessibilityMacOSX/OSXAXmodel.html
[5]: https://github.com/Carthage/Carthage
