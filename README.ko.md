<p align="center">
  <img src="Spectacle/Resources/Images.xcassets/Spectacle.appiconset/Spectacle%20128%402x.png" width="128" alt="Spectacle 아이콘">
</p>

<h1 align="center">Spectacle for Apple Silicon</h1>

<p align="center">
  단축키로 Mac 창을 옮기고 크기를 바꾸는 앱<br>
  <a href="https://github.com/daje0601/spectacle/releases/latest"><b>다운로드</b></a> · <a href="README.md">English</a>
</p>

Spectacle의 마지막 공식 버전(1.2, 2016년)은 Intel 전용이고, Apple은 Rosetta 2를 [macOS 27까지만](https://developer.apple.com/news/?id=w5ngl9k2) 정식 지원해요. 이 저장소는 [eczarny/spectacle](https://github.com/eczarny/spectacle)을 Apple Silicon에서 바로 실행되도록 고친 비공식 버전이에요. 단축키와 창이 움직이는 방식은 원본과 같아요.

macOS 13 이상에서 쓸 수 있고, Apple Silicon과 Intel Mac을 모두 지원해요.

## 설치

1. 기존 Spectacle이 실행 중이면 종료하세요.
2. [최신 버전](https://github.com/daje0601/spectacle/releases/latest)의 zip을 받아 압축을 풀고, `Spectacle.app`을 응용 프로그램 폴더로 옮기세요.
3. Spectacle을 여세요. Apple 공증을 받지 않은 앱이라 처음에는 macOS가 실행을 막아요. **시스템 설정 → 개인정보 보호 및 보안**에서 **그래도 열기**를 누르세요.
4. **시스템 설정 → 개인정보 보호 및 보안 → 손쉬운 사용**에서 Spectacle을 켜세요. 창을 움직이려면 이 권한이 필요해요.

Spectacle 1.2에서 바꿔 둔 단축키는 자동으로 이어져요.

## 단축키

| 동작 | 단축키 |
|---|---|
| 왼쪽 / 오른쪽 절반 | ⌥⌘← / ⌥⌘→ |
| 위쪽 / 아래쪽 절반 | ⌥⌘↑ / ⌥⌘↓ |
| 왼쪽 위 / 오른쪽 위 | ⌃⌘← / ⌃⌘→ |
| 왼쪽 아래 / 오른쪽 아래 | ⌃⇧⌘← / ⌃⇧⌘→ |
| 가운데 | ⌥⌘C |
| 전체 화면 | ⌥⌘F |
| 이전 / 다음 3분의 1 | ⌃⌥← / ⌃⌥→ |
| 이전 / 다음 모니터 | ⌃⌥⌘← / ⌃⌥⌘→ |
| 작게 / 크게 | ⌃⌥⇧← / ⌃⌥⇧→ |
| 실행 취소 / 다시 실행 | ⌥⌘Z / ⌥⇧⌘Z |

절반이나 모서리 단축키를 반복해서 누르면 창 크기가 화면의 ½, ⅔, ⅓로 차례로 바뀌어요. 단축키는 Preferences에서 바꿀 수 있어요.

## 문제 해결

- **업데이트한 뒤 단축키가 안 돼요:** 손쉬운 사용 목록에서 **–** 버튼으로 Spectacle을 지우고 다시 추가하세요. macOS는 새로 빌드된 앱을 다른 앱으로 봐요.
- **창 크기가 딱 맞지 않아요:** 최소 창 크기가 정해진 앱은 그보다 작게 줄일 수 없어요.
- **터미널 창이 떨리거나 틈이 조금 남아요:** 터미널은 글자 줄과 칸 단위로만 크기가 바뀌어서, Spectacle이 맞을 때까지 창을 조금씩 줄여요.

다른 문제가 있으면 [이슈](https://github.com/daje0601/spectacle/issues)로 알려주세요.

## 1.2와 달라진 점

- Apple Silicon에서 바로 실행돼요.
- 손쉬운 사용 권한 요청과 로그인 시 자동 실행을 지금 macOS에 맞게 고쳤어요.
- 자동 업데이트 기능을 뺐어요. 새 버전은 [Releases](https://github.com/daje0601/spectacle/releases)에 올라와요.
- 번들 ID가 `io.github.daje0601.Spectacle`로 바뀌었어요.

창을 움직이는 로직은 같아요. 창 위치를 계산하는 파일 20개 중 19개가 1.2와 똑같고, 나머지 하나에는 원본 프로젝트가 1.2 이후에 반영한 [가운데 정렬 수정](https://github.com/eczarny/spectacle/commit/7c6c1c6f4797c8cfa65406968e336fc87d2b65d7)이 들어 있어요. [rea](https://github.com/morluto/rea)와 Hopper로 두 앱의 내부도 비교했어요.

## 다운로드한 파일 확인

모든 배포 파일은 GitHub Actions가 태그된 소스로 빌드해요. 받은 zip이 그 파일인지 확인하려면 이렇게 하세요.

```sh
gh attestation verify Spectacle-1.3.zip --repo daje0601/spectacle
```

## 직접 빌드하기

Xcode가 필요해요.

```sh
git clone https://github.com/daje0601/spectacle.git
cd spectacle
xcodebuild -project Spectacle.xcodeproj -target Spectacle -configuration Release \
  SYMROOT="$PWD/build" ARCHS="arm64 x86_64" ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_IDENTITY=- build
open build/Release
```

## 라이선스

[MIT](LICENSE.md). Spectacle은 [Eric Czarny](https://github.com/eczarny)와 기여자들이 만들었고, 원작자는 이 포크와 관련이 없어요.
