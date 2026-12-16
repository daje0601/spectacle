Spectacle {{VERSION}}, rebuilt as a Universal app (Apple Silicon + Intel) for macOS 13 Ventura and later.

This is an unofficial fork of [eczarny/spectacle](https://github.com/eczarny/spectacle). The [README](https://github.com/daje0601/spectacle#readme) explains what changed and why.

### Install

1. Quit the old Spectacle if it is running.
2. Download `Spectacle-{{VERSION}}.zip` below, unzip it, and move `Spectacle.app` to `/Applications`.
3. **First launch:** this build is ad-hoc signed and not notarized, so macOS blocks it the first time. Open **System Settings → Privacy & Security**, click **Open Anyway**, and confirm.
4. Allow Spectacle under **System Settings → Privacy & Security → Accessibility**. If you are updating from an earlier build, remove Spectacle from that list with "–" and add it again.

Your shortcuts in `~/Library/Application Support/Spectacle/Shortcuts.json` carry over unchanged.

### Verify the download (optional)

This zip was built from the tagged source by GitHub Actions, and it has a signed build provenance attestation.

```sh
shasum -a 256 Spectacle-{{VERSION}}.zip    # compare with Spectacle-{{VERSION}}.zip.sha256
gh attestation verify Spectacle-{{VERSION}}.zip --repo daje0601/spectacle
```

### 한국어

1. 아래 `Spectacle-{{VERSION}}.zip`을 받아 압축을 풀고, 응용 프로그램 폴더로 옮기세요.
2. 처음 실행할 때 막히면 **시스템 설정 → 개인정보 보호 및 보안**에서 **그래도 열기**를 누르세요.
3. **손쉬운 사용** 권한을 허용하세요. 업데이트한 경우에는 목록에서 Spectacle을 지웠다가 다시 추가해야 해요.
