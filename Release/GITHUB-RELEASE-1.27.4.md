# AirTranslate 1.27.4

**Reliable Apple Mode captions and easier in-app updates.** If you are on 1.27.2 or 1.27.3, update directly from the bottom-left version button. On 1.27.1 or earlier, [download the DMG](https://github.com/himomohi/AirTranslate/releases/download/v1.27.4/AirTranslate-1.27.4.dmg), quit AirTranslate, and drag the new app into Applications.

## Fixed in Apple Default Mode

- **No more speech permission callback crash:** `SFSpeechRecognizer.requestAuthorization` now runs across a `nonisolated` boundary so background macOS TCC callbacks never violate Swift 6 `@MainActor` isolation.
- **No more startup audio backpressure stops:** Expanded the live speech input queue and reusable buffer pool (`256` / `320`, ~5s burst headroom) so cold-start ScreenCaptureKit bursts no longer abort Apple captions.
- **No false language-pack popups after stopping:** Cross-checking `SpeechTranscriber.installedLocales` prevents already-installed locales from appearing unready after `AssetInventory.release`, keeping **Realtime**, **Quality first**, **Fast Captions**, and auto-detection ready immediately.

## Easier Updates

- **Menu bar shortcut:** Use **AirTranslate > Check for Updates…** anytime to open the update panel and check immediately.
- **Automatic background re-check:** Long-running sessions automatically re-check for updates every 6 hours when you return to the app, without disturbing an in-progress or ready download.
- **Live footer status pills:** The bottom-left version area now displays distinct status pills for **Update available**, **Downloading…**, **Restart ready**, and **Updating…**, and highlights **Download Only** when you have captions on screen to review.

![AirTranslate 1.27.4 Apple Mode and update improvements](https://raw.githubusercontent.com/himomohi/AirTranslate/v1.27.4/docs/assets/airtranslate-1.27.4-before-after.png)

## 한국어 안내

**Apple 기본 모드 번역 안정화 및 더 쉬워진 앱 업데이트** 패치입니다. `1.27.2`~`1.27.3` 사용자는 왼쪽 아래 버전 버튼에서 바로 업데이트할 수 있으며, `1.27.1` 이하에서는 위 DMG를 받아 AirTranslate를 종료한 뒤 응용 프로그램 폴더로 옮겨 실행하세요.

- **Apple 기본 모드 장애 3건 해결**: 음성 인식 권한 백그라운드 콜백 `@MainActor` 크래시(`SIGTRAP`) 차단, 시작 직후 오디오 버스트 `audioInputBackpressure` 중단 해소(`256` 버퍼 / `320` 풀), 세션 종료 후 이미 설치된 언어팩을 미설치로 오인해 `"번역 언어팩"` 창이 반복 표시되던 문제를 `SpeechTranscriber.installedLocales` 교차 확인으로 해결했습니다.
- **더 쉬워진 업데이트**: macOS 메뉴 막대에 **AirTranslate > 업데이트 확인…**을 추가하고, 앱을 오래 켜 둔 경우에도 6시간 주기로 다시 활성화될 때 자동으로 새 버전을 확인합니다. 왼쪽 아래 상태 배지가 **업데이트 가능 · 다운로드 중 · 재시작 준비됨 · 설치 준비 중**을 한눈에 구분해 보여 줍니다.

## Downloads

Requires macOS 26 or later. This open-source build is ad-hoc signed and has not been notarized by Apple. macOS may ask for approval or permissions again after an update. See the [installation guide](https://github.com/himomohi/AirTranslate/blob/master/docs/GETTING-STARTED.md).

- [Latest stable DMG](https://github.com/himomohi/AirTranslate/releases/latest/download/AirTranslate.dmg)
- [AirTranslate 1.27.4 DMG](https://github.com/himomohi/AirTranslate/releases/download/v1.27.4/AirTranslate-1.27.4.dmg)
- [AirTranslate 1.27.4 ZIP](https://github.com/himomohi/AirTranslate/releases/download/v1.27.4/AirTranslate-1.27.4.zip)
- [Version 1.27.4 release](https://github.com/himomohi/AirTranslate/releases/tag/v1.27.4)
- [AirTranslate repository](https://github.com/himomohi/AirTranslate)

Version **1.27.4 / build 1274**.
