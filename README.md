# flutter_supabase

A new Flutter project.

### subabase 로그인 테스트

 로그인 및 회원가입 구현 (AuthPage)-

이메일/비밀번호 기반의 회원가입과 로그인 처리 로직입니다. (테스트 편의를 위해 Supabase 대시보드 > Authentication > Providers > Email에서 Confirm email 옵션을 끄면 이메일 인증 없이 즉시 로그인됩니다.)
 
### Supabase와 Flutter 웹(Chrome) 연동 시 발생하는 CORS 오류는 주로 로컬 개발 환경의 포트 번호 변경 또는 Supabase Storage(이미지 불러오기) 설정 때문에 발생

Flutter 웹은 실행할 때마다 localhost:54321처럼 랜덤 포트를 사용하므로 Supabase 인증 서버가 이를 차단할 수 있습니다.
- 해결 방법: Supabase 대시보드 > Authentication > URL Configuration으로 이동합니다.
- Redirect URLs에 http://localhost:**를 추가하여 모든 로컬 포트를 허용합니다.
- Site URL도 로컬 개발 중이라면 http://localhost:3000 등으로 맞추거나, 배포된 도메인이 있다면 해당 주소를 입력합니다.

예)

- flutter run -d chrome --web-port=3000



## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
