# Play Store 업데이트 절차

1. `pubspec.yaml`의 `version: 이름+코드`를 확인한다. **코드(+ 뒤 숫자)는 Play Console에
   올렸던 가장 큰 값보다 커야 한다.**
2. 기존에 쓰던 업로드 키로 서명한다. `android/key.properties`가 있어야 한다
   (`storeFile`, `storePassword`, `keyAlias`, `keyPassword`). 이 파일이 없으면 debug 키로
   서명되고 Play Console이 업로드를 거부한다. 키와 이 파일은 커밋하지 않는다.
3. 빌드한다.
   ```bash
   flutter pub get
   flutter build appbundle --release
   ```
   결과물: `build/app/outputs/bundle/release/app-release.aab`
4. Play Console의 **내부 테스트** 트랙에 먼저 올려, 실기기와 실제 로봇으로 확인한다.
   - 연결, 최근 주소, 잘못된 주소 안내
   - LaserScan / Imu / 카메라 화면과 Hz (`ros2 topic hz`와 비교)
   - Wi-Fi를 껐다 켰을 때 재연결
   - 조이스틱 (**바퀴를 띄운 상태에서**): 손을 뗄 때, STOP, 홈 버튼, 화면 나가기에서 정지
   - STL / URDF 파일 열기
5. 스토어 등록정보를 갱신한다. 새 스크린샷은 `assets/screenshots/phone-v1.1.0/`에 있다.
   개인정보처리방침은 `PRIVACY.md`와 같은 내용이어야 한다.
6. 문제가 없으면 프로덕션 트랙으로 승격한다.
