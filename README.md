# 러닝 허브

국내 러닝 대회 일정, 내 대회, 완주 기록을 관리하는 개인용 Android 앱입니다.

## 설치

휴대폰에서 아래 링크를 열어 받은 뒤 설치하세요.
처음 설치할 때는 "출처를 알 수 없는 앱 허용"을 켜야 합니다.

**[runhub.apk 받기](https://github.com/gonigorae-lab/runhub/raw/main/runhub.apk)**

## 구성

- `races.json`: 대회 목록입니다. 앱을 켤 때마다 이 파일을 받아오므로, 여기만 고치면 앱을 다시 설치하지 않아도 반영됩니다. 매주 자동으로 갱신됩니다.
- `app/`: Android 앱 소스입니다(WebView + `assets/www/index.html`).
- `build.sh`: APK 빌드 스크립트입니다(Ubuntu 패키지 aapt, dalvik-exchange, zipalign, apksigner 필요). 서명 키는 저장소에 넣지 않습니다.
- `UPDATE_GUIDE.md`: 대회 목록을 갱신하는 규칙입니다.

내 대회와 기록은 휴대폰에만 저장되고, 이 저장소에는 올라가지 않습니다.
