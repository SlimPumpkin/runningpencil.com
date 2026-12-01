# Phase 8 확인 기록 (Evidence)

스크립트가 읽는 값은 줄 머리에 `이름=값`으로 적고, 같은 이름이 여러 번 나오면 마지막 값을 쓴다(08-01 공통 규칙 5).

## 08-01 앱 사실

APP_HEAD=285cee495f9e2c92b4e5d5233cff235d78cb17f2

2026-12-01 10:06 KST에 앱 저장소 `main`의 HEAD를 한 번 읽었다. 아래 앱 사실은 모두 이 커밋에서 `git show`와 `git grep`으로만 읽었다. 앱 작업 트리는 읽지 않았고 앱을 실행하지 않았다. 「찾지 못함」은 적은 범위에서 찾은 결과다.

**확인한 것 (데이터 목록·CONTEXT와 같음)**

- `lib/l10n/app_ko.arb` `coursePublish`: 「공개하기」. `publish_course_button.dart`의 버튼 글이다.
- `lib/l10n/app_ko.arb` `coursePublishConfirmBody`: 「공개하면 모두의 목록에 보이고 더 고칠 수 없어요」. `publish_course_button.dart`의 확인 창 글이다.
- `lib/l10n/app_ko.arb` `courseDetailDelete`: 「코스 삭제」. `course_delete_menu_button.dart`의 메뉴 글이다.
- `lib/l10n/app_ko.arb` `courseDetailGone`: 「만든 사람이 지운 코스예요」. 코스 상세(`course_detail_screen.dart`)와 시작 전 화면(`pre_start_screen.dart`) 두 곳에서 쓴다.
- `lib/l10n/app_ko.arb` `settingsAccountSection`: 「내 계정」. 설정 화면의 항목과 내 계정 화면의 제목이다.
- `lib/l10n/app_ko.arb` `settingsWithdrawalLabel`: 「회원탈퇴」. `danger_zone_section.dart`의 메뉴 글이다.
- `lib/l10n/app_ko.arb` `settingsDeleteAllRecords`: 「뱃지와 기록 모두 삭제」. `delete_all_records_setting_row.dart`의 메뉴 글이다.
- `lib/l10n/app_ko.arb` `signupAgeConfirmation`: 「만 14세 이상입니다」. `app_terms_confirmations.dart`의 체크 글이다.
- `lib/l10n/app_ko.arb` `settingsOsmAttribution`: 「© OpenStreetMap contributors」. `app_info_section.dart`에서 쓰고, 같은 파일에 openstreetmap.org/copyright 주소가 있다.
- `lib/l10n/app_ko.arb` `settingsOsmAttributionSubtitle`: 「코스 경로는 OpenStreetMap 데이터로 만들어요 · 탭하면 저작권 안내」. 같은 파일에서 쓴다.
- `firestore.rules` 공개는 한 방향: `courses` update의 첫 갈래는 `private`에서 `public`으로 바꿀 때만 열리고, 바꿀 수 있는 키는 `visibility`·`publishedAt` 둘이다. `public`에서 `private`로 가는 갈래는 없다.
- `firestore.rules` 공개한 뒤 수정 불가: update의 두 갈래가 모두 기존 문서가 `private`일 때만 열린다. 머리 주석도 「공개한 코스는 경로·제목·각도를 고치지 못한다」고 적는다. Admin 쓰기는 규칙을 거치지 않는다.
- `firestore.rules` 만든 사람만 삭제: `courses` delete는 로그인한 `creatorId` 본인만 된다.
- `firestore.rules` 익명 쓰기 막힘: `courses` create·update, `runs` create, `badges` create·update, `fcmTokens` create·update에 `isRegular()`가 있다. `users/{uid}` create·update에는 없다(데이터 목록 구간 A의 익명 계정 행과 같음).
- `firestore.rules` `termsAccepted`: `termsShape`의 키는 `version`·`service`·`privacy`·`marketing`·`acceptedAt` 다섯이다.
- `functions/src/running_pencil/user_data_cleanup.ts` 탈퇴 뒤 공개 코스 유지: `visibility`가 `public`이 아닌 코스만 지운다. 호출부는 셋이다. 탈퇴 정리와 운영자 도구 `account`는 공개하지 않은 코스를 지우고, `records`는 코스를 지우지 않는다. `delete_user_account.ts`와 `account_deletion_steps.ts`에서는 `course`를 찾지 못했다.
- `lib/core/location/location_platform.dart` 위치를 읽는 세 시점: 이 파일의 위치 스트림 설정은 에디터(`editor`)·시작 전(`preStart`)·기록 중(`recording`) 셋을 구분한다(코드가 이름으로 가리는 것은 에디터와 기록 중이고, 시작 전은 주석에 있다). 에디터는 10m 간격이다. 기록 중일 때만 Android 포그라운드 서비스 알림과 iOS 백그라운드 수신을 켠다. 위치 서비스를 끄거나 권한을 거두면 나는 오류를 앱 예외로 바꾼다. 이 파일에는 OS의 마지막 위치를 읽는 함수도 있다. 이 줄의 확인 범위는 이 파일뿐이다. 기기에서 권한을 꺼 보지는 않았다.
- `functions/src/running_pencil/location_use_records/location_use_record.ts`: `LOCATION_USE_RECORD_RETENTION_DAYS`는 184다. 문서를 만드는 함수가 넣는 키는 여덟이고 좌표와 경로가 없다. `LOCATION_USE_PURPOSE`는 `run_completion_and_history`이고 주석은 「완주 판정 · 기록 보관」이다(D-65).
- `functions/src/running_pencil/region/on_course_written.ts`: 삭제 이벤트이면 `shouldSkipBeforeLookup`이 `deleted`를 돌려주고, 로그만 남긴 뒤 Firestore를 바꾸지 않고 끝난다. 주석은 「Admin 쓰기라 rules 를 우회하지만 쓰는 칸은 region 하나뿐이다」이다. `functions/src`에서 찾은 Firestore 문서 트리거는 `onCourseWritten`(`courses`)과 `onRunWritten`(`runs`) 둘이다.
- `pubspec.yaml`: 의존 패키지에서 구매 패키지를 찾지 못했다. `pubspec.lock`의 패키지 이름에서 `purchase`·`billing`·`pay`·`iap`·`subscription`도 찾지 못했다. `lib`·`packages`·`android`·`ios`·`functions/src`에서 결제 SDK 이름(in_app_purchase, purchases_flutter, RevenueCat, StoreKit, BillingClient, Stripe, PortOne 등)도 찾지 못했다.
- 운영자의 공개 코스 삭제 도구(D-60): `functions/src`·`infra`·`tools`에서 `courses` 문서를 지우는 호출을 찾았다. `user_data_cleanup.ts`는 공개하지 않은 코스만 지운다. `infra/firestore/verify_limits.mjs`와 `infra/region/probe_region_deploy.mjs`는 스스로 만든 시험 문서(`_probe_…`)만 지운다. 이용자의 공개 코스를 골라 지우는 도구는 찾지 못했다. `verify_limits.mjs`에는 남은 시험 문서를 Firebase 콘솔에서 지우라는 안내가 있다. 콘솔에서 지워 보지는 않았다.
- 공개 코스를 지우는 절차(D-60): `docs`·`infra`·`tools`에서 「코스」, 「공개」나 `public`, 지운다는 말(「삭제」·「지우」·「지운」·「지울」·`delete`)이 한 줄에 있는 곳과, 「콘솔」과 지운다는 말이 가까이 있는 곳을 찾았다. 이용자의 공개 코스를 골라 지우는 절차는 찾지 못했다. `infra/firestore/README.md`는 앱에서 지울 수 없는 dev 예시 코스(공개로 바꾼 것)를 두고 「지우려면 콘솔에서」라고만 적는다.
- 코스를 지울 때 남의 뱃지와 기록: `lib`에서 뱃지와 기록 문서를 지우는 호출은 `record_deleter.dart`에 있고, 이 파일을 부르는 곳은 `record_delete_dialog.dart` 하나다. `course_repository.dart`의 코스 삭제는 코스 문서 하나만 지운다. 실제로 지워서 확인하지는 않았다.
- 앱 안 신고(N7): `app_ko.arb`에서 「신고」·「차단」을, 문구 파일을 뺀 `lib`과 `functions/src`에서 「신고」와 영어 이름(`reportCourse`, `courseReport`, `moderat`, `blockUser`)을 찾지 못했다. 앱 `.planning/PROJECT.md`는 신고·차단을 범위 밖으로 적는다.

**다른 것 (멈추고 물었고, 사용자가 정함)**

- 앱 안 공지: 08-CONTEXT D-10은 「앱 안 공지 기능은 없습니다」라고 적지만, 앱에는 홈 공지 배너가 있다. `home_screen.dart`가 `AnnouncementBar`를 넣고, `app_router.dart`의 홈 경로가 `HomeScreen`을 연다. 배너는 Remote Config 스위치 `announcement_banner_enabled`가 켜져 있고 문구가 있으며 사용자가 그 문구를 닫지 않았을 때만 보이고, 게스트와 가입자 모두에게 보인다. 앱 코드의 기본값은 꺼짐과 빈 문구다. 배너 파일, 홈 화면의 사용, 스위치 키는 `3afb2085`, `92e986c3`, `f2c86631`, `cebfc9f7`, `1f10449c`에도 모두 있다. 콘솔에 이 키가 있는지, 값이 무엇인지는 확인하지 못했다. 근거: `lib/features/home/presentation/home_screen.dart`, `lib/features/home/presentation/_widgets/announcement_bar.dart`, `lib/core/remote_config/feature_flag.dart`, `lib/core/router/app_router.dart`, 앱 `docs/guide.md`의 「본보기 = 홈 공지 배너」.
  - **사용자 답과 과정:** 2026-12-01(KST)에 사용자가 「사이트 공지만 유지 (내 의견)」과 「홈 배너도 약속」 가운데 오케스트레이터의 의견인 앞의 것을 골랐다. 첫 실행자는 고르거나 권하지 않고 멈췄고, 오케스트레이터가 코드와 앱 `docs/guide.md`를 다시 확인해 사실, 확인하지 못한 것(콘솔의 키와 값, 실제 기기 화면), D-59를 물을 때 배너가 선택지에 없었다는 점, 「내 의견」(배너를 약속하면 개정할 때마다 7일이나 30일 전에 켜야 하고 콘솔과 화면을 확인하지 못했으니 사이트 공지만 유지한다. 약속하지 않아도 배너는 쓸 수 있다)을 함께 보였다.

**외부 문서 (2026-12-01에 다시 읽음)**

- openstreetmap.org/copyright: OpenStreetMap 데이터는 Open Data Commons Open Database License(ODbL)로 제공되고, 출처를 표시해야 한다.
- firebase.google.com/docs/firestore/security/get-started: 「The server client libraries bypass all Cloud Firestore Security Rules」
- firebase.google.com/docs/firestore/using-console: 콘솔에 문서를 지우는 메뉴가 있다. 「Deleting a document deletes all of the nested data in that document, including any subcollections.」
- NCP Maps 이용약관 v0.4 §7④⑤는 다시 받지 않았다. 08-RESEARCH R-2가 2026-11-30에 확인한 원문을 따른다.

## 08-02 위치약관 원고 승인

LT_APPROVED=9df8a9e6c29ad12f20307886148a24af1e70df2d

2026-12-01 약 18:40 KST에 사용자가 질문 창에서 커밋 `3b7d771`의 `location-terms/index.html`(위 blob)을 게시할 원고로 승인했다. 원고 승인이고 푸시 승인은 아니다. 법률 검토는 받지 않았다. 1~4는 오케스트레이터가 전한 과정이다. 이 기록을 적은 실행자는 커밋과 blob만 확인하고, 앱 커밋은 다시 읽지 않았다.

1. 첫 실행자는 고르거나 권하지 않고 blob `694af09b56ed60cbb5931b870b26a405c9aa9404`에서 멈췄다.
2. 오케스트레이터가 Task 1 verify 세 개를 다시 돌려 모두 통과했다. 원고를 라이브 처리방침과 항목별로 비교하고 로컬 미리보기를 열어 사용자에게 보였다. 390px과 1280px에서 가로로 넘치지 않았다. 앱 커밋 `6ee52396`에서는 다음 셋을 확인했다.
   - 게스트도 온보딩의 동의 화면을 거친다. 위치약관 행은 아직 앱에 없고, 앱의 08-15 계획이 그 화면에 필수 행으로 넣는다.
   - 반환 구간 안내가 켜져 있는 동안에는 코스 이탈 안내가 나오지 않으므로 「다음 지점까지의 거리」가 맞다. `_updateTurnBand`가 `_updateOffCourse`보다 먼저 돈다. 반환 구간 안내는 끝점에 가장 가까웠던 거리보다 20m 더 멀어지면 꺼지므로 거리가 50m 아래에 머물고, 코스 이탈 기준은 60m다.
   - 시작 지점이 정해지면 모든 코스에 시작 표시가 나온다. 고리 코스에는 끝 표시가 없다.
3. 오케스트레이터가 확인한 사실, 확인하지 못한 항목, 「내 의견」이라고 밝힌 권고를 보였다. 권고는 제3조의 두 곳을 고친 뒤 승인하는 것이었다. 한 곳은 저장하는 네 값을 어디에 저장하고 언제 지우는지 적지 않은 문장이고, 다른 곳은 「시작·끝 표시」다(고리 코스에는 끝 표시가 없음). 사용자는 「두 곳만 고치기 (내 의견)」를 골랐다.
4. 오케스트레이터가 그 두 곳만 `3b7d771`(한 줄 변경)에서 고치고 verify 세 개를 다시 돌려 모두 통과했다. 새 blob과 바뀐 글을 보이고, 승인해도 된다는 의견을 「내 의견」이라고 밝혔다. 사용자는 「approve: 승인 (내 의견)」을 골랐다.

## 08-03 첫 푸시 후보

KOPICO=1833-6972 www.kopico.go.kr
PUSH1_BASE=3132b2b60643bc02377f1de487ab1e0323414349
PUSH1_SHA=6d8a5a12c15595e84c156399c88909843fd8e65a

2026-12-01(KST)에 확인했다. 아직 푸시하지 않았고 SHA 승인도 받지 않았다. 후보는 시각 커밋 `6d8a5a1`이고, 이 기록을 적은 커밋은 첫 푸시에 들어가지 않는다.

- **분쟁조정위원회(`KOPICO`):** `https://kopico.go.kr/main/main.do`가 200이고 바닥글에 「전화번호 1833-6972」가 있다. `https://www.kopico.go.kr`은 302로 `https://kopico.go.kr/`에 가고, 그 페이지의 스크립트가 `/main/main.do`를 연다. `https://www.kopico.go.kr/main/main.do`도 같은 페이지로 간다. 브라우저로 열지 않고 curl로 받은 응답과 스크립트만 보았다. 위치약관의 번호와 주소가 같아 고치지 않았다.
- **시행일:** 위치약관의 세 날짜가 모두 푸시하려는 날인 2026년 12월 1일이라 고치지 않았다. 후보의 위치약관은 `LT_APPROVED`와 같은 blob이다.
- **출력 비교:** `PUSH1_BASE`와 `PUSH1_SHA`를 production과 `--safe`로 빌드해 모든 파일을 비교했다. 기존 HTML 일곱 개(보관본 둘 포함)는 똑같이 CSS 규칙 두 줄과 푸터 링크(강조 하나를 바꾸고 링크 하나를 더함)만 다르다. 새 파일은 `location-terms/index.html` 하나이고 나머지 파일은 같다.
- **화면:** Playwright 1.59.1 사본의 Chromium과 WebKit, 375px과 1280px에서 여섯 페이지와 처리방침 보관본 둘을 보았다. 조합 32개가 모두 통과했다. 화면 스크립트와 캡처는 저장소 밖에 있고 커밋하지 않았다.
  - 다섯 링크의 순서와 글이 D-11과 같다. 처리방침과 위치약관 링크만 `rgb(242, 177, 52)`와 굵기 800이다. 나머지 세 링크는 `PUSH1_BASE` 빌드에서 잰 `rgb(250, 250, 247)`과 굵기 600 그대로다.
  - 실제 키 입력(Chromium은 Tab, WebKit은 Option+Tab)으로 푸터의 링크 여섯 개(이메일 포함)에 모두 갔다. 모두 `:focus-visible`이고 테두리는 `rgb(242, 177, 52)`, 실선 3px, 간격 3px이다. 예전 테두리는 `rgb(30, 90, 168)`이었다. 바탕과의 대비는 2.08:1에서 7.49:1이 됐다.
  - 기존 페이지에서 푸터 밖의 포커스 순서와 테두리는 `PUSH1_BASE` 빌드와 같다. 위치약관의 푸터 밖 테두리도 `rgb(30, 90, 168)`이다.
  - 가로로 넘친 요소가 없다. 링크 글이 중간에서 나뉘지 않는다. 375px에서는 세 줄(개인정보처리방침·이용약관 / 위치기반서비스 이용약관·데이터 삭제 안내 / 고객 지원), 1280px에서는 한 줄이다.
  - 이메일 링크의 포커스 테두리는 앞 글자 「이메일」의 끝에 조금 닿는다. 예전 빌드에서도 상자의 크기와 간격이 같았고, 이번에 바뀐 것은 색뿐이다.
  - 첫 실행에서 랜딩 네 조합이 실패했다. 화면 스크립트가 푸터 밖 테두리의 간격을 모두 3px로 본 탓이다. 앱 화면 띠(`.rp-shots`)의 간격은 원래 -3px이고 예전 빌드와 같다. 스크립트의 그 조건만 고쳤고 사이트 파일은 고치지 않았다. 다시 돌려 모두 통과했다.

## 08-03 첫 푸시 승인

PUSH1_APPROVED=6d8a5a12c15595e84c156399c88909843fd8e65a

2026-12-01 약 19:37 KST에 사용자가 질문 창에서 위 전체 SHA를 `main`에 푸시해도 된다고 승인했다. 이 승인은 이 SHA를 2026-12-01(KST)에 `origin`의 `main`으로 한 번 푸시하는 데만 쓴다. 다른 커밋, 다른 ref, 다른 날의 푸시는 승인하지 않았다. 이 기록을 적은 커밋도 이번 푸시에 들어가지 않는다. 법률 검토는 받지 않았다. 아래 과정은 오케스트레이터가 전했고, 이 기록을 적은 실행자는 커밋, 원격 `main`, 날짜만 확인했다.

1. 첫 실행자는 고르거나 권하지 않고 Task 2에서 멈췄다.
2. 오케스트레이터가 19:36 KST에 `08-push.sh gate 1`과 Task 1의 두 번째 verify를 다시 돌려 둘 다 통과했다. 후보의 위치약관이 `LT_APPROVED`와 같은 blob인 것과, `84e6ec6` 뒤에 바뀐 것이 `08-push.sh`와 계획한 푸터·CSS 줄뿐인 것을 확인했다. WebKit 375px과 Chromium 1280px의 화면 모음을 보고, 이 화면들과 로컬 미리보기를 사용자에게 열어 주었다.
3. 오케스트레이터가 한 메시지와 질문 창에서 다음을 보였다.
   - 전체 SHA, 기준 SHA, 시행일
   - 푸터 화면과 포커스 화면
   - 커밋 17개(종류별로 나눔)
   - 게이트 결과와 확인하지 못한 항목(법률 검토를 받지 않음. 실제 기기, 설치된 Safari, 화면 낭독기로 확인하지 않음)
   - 푸시하면 바로 배포되고, 그 뒤에는 경로와 앵커를 바꾸지 않는다는 점
   - 사실과 나눠 적은 권고 「내 의견」: 푸시한다. 확신은 높음이고 법적 판단은 아니라고 밝혔다.
4. 사용자는 「push: 이 SHA를 푸시 (내 의견)」를 골랐다.

## 08-03 첫 푸시와 라이브 확인

2026-12-01(KST)에 확인했다. 푸시한 것은 `6d8a5a12c15595e84c156399c88909843fd8e65a` 하나다. 그 뒤의 문서 커밋은 푸시하지 않았다.

- **푸시 전:** HEAD, 깨끗한 작업 트리, `PUSH1_SHA`, 원격 `main`(`PUSH1_BASE`), 날짜, `core.hooksPath`(`.githooks`)를 확인했다. 푸시할 ref를 바꾸는 git 설정과 태그는 없었다. 19:41 KST에 `08-push.sh gate 1`을 다시 통과했다.
- **푸시:** 19:41:30 KST에 `08-push.sh push 1`을 한 번 실행했고 종료 코드는 0이다. 스크립트 안의 게이트가 통과한 뒤 `check-site: 통과` 줄이 한 번 더 나왔다. git 실행 기록(`GIT_TRACE`)에도 `.githooks/pre-push`가 있어 훅이 돈 것을 확인했다. 원격 `main`은 `3132b2b`에서 승인한 SHA로 fast-forward됐고, 원격에 다른 ref는 생기지 않았다. 강제 푸시와 `--no-verify`는 쓰지 않았다.
- **Pages:** API에서 승인한 SHA의 빌드 시작 시각은 19:41:39, 마지막으로 바뀐 시각은 19:42:14 KST다. 푸시가 끝나고 40초 뒤 조회에서 `built`였고, 오류 메시지는 없었다.
- **`live 1`:** 19:42:23 KST의 첫 실행이 통과했다(종료 코드 0). 여섯 페이지의 200·제목·빌드와의 일치, `robots.txt` 404를 확인했다.
- **추가 확인 (읽기만 함, 19:42:51 KST부터):**
  - `https://runningpencil.com/location-terms/`는 캐시를 피하는 쿼리 없이 200이다(`last-modified`는 19:42:14 KST).
  - 라이브 위치약관의 `section` id 16개는 D-62와 순서까지 같고, 목차 링크 15개도 나머지 앵커와 순서가 같다. `name="robots"`와 임시 표시는 없다.
  - 여섯 페이지 모두 쿼리 없이 200이고 제목과 내용이 승인한 커밋의 빌드와 같다. 푸터 링크 다섯 개의 순서와 글이 D-11과 같고, 강조는 처리방침과 위치약관 둘뿐이다. 다섯 링크 대상도 모두 200이다. 검색 제외와 임시 표시는 여섯 페이지 가운데 이용약관에만 있다(08-05에서 지움).
  - 처리방침 보관본 `/privacy-policy/2026-11-30/`과 `/privacy-policy/2026-12-01/`은 200이고 `noindex`가 있으며 빌드와 같다(쿼리가 있을 때와 없을 때 모두).
  - `http://runningpencil.com/location-terms/`는 301로 `https://runningpencil.com/location-terms/`에 간다. 끝 슬래시가 없는 `https://runningpencil.com/location-terms`도 301로 같은 주소에 가고, 따라가면 200이고 빌드와 같다. 아무것도 바꾸지 않았다.
  - `/.planning/STATE.md`, `/CLAUDE.md`, `/scripts/check-site.sh`, `/_data/company.yml`은 404다.
  - 라이브 처리방침과 위치약관의 분쟁조정위원회 줄이 같고 `KOPICO`와도 같다. 08.1 항목으로 남길 것이 없다.
- **푸시한 뒤의 게이트:** 원격 `main`이 `PUSH1_BASE`에서 바뀌었으므로 `gate 1`은 이제 실패하는 것이 맞다. 첫 푸시의 게이트는 위의 푸시 전 결과로 본다.
- **사람 확인 (아직 안 함):** Task 3의 사람 확인은 단계 끝 UAT에서 사용자가 한다. 라이브 여섯 페이지에서 푸터를 보고 Tab으로 링크를 하나씩 옮긴다. 위치약관 목차에서 권리 조항을 열어 철회, 일시 중지, 열람·고지·정정 요구 방법을 찾는다.

## 08-04 URL 대장과 전달 준비

2026-12-01(KST)에 확인했다. 앱 저장소와 앱 세션에서는 아무것도 읽거나 바꾸지 않았다.

- **라이브:** 19:49 KST에 `08-push.sh live 1`이 승인한 SHA로 통과했다(종료 코드 0). 이어서 쿼리 없이 요청한 `https://runningpencil.com/location-terms/`도 200이다.
- **URL 대장:** `/location-terms/` 행의 현재 상태만 바꿨다.
- **분쟁조정위원회:** 로컬 처리방침과 라이브 처리방침의 전화번호와 누리집이 `KOPICO`와 같다. 그래서 ROADMAP을 고치지 않았다.

## 앱 세션에 전할 내용

2026-12-01(KST)에 준비했다. 아래 글 전체를 앱 세션에 전해 달라는 요청에 사용자가 같은 날 「전달함」이라고 답했다(아래 「08-04 앱 전달 확인」).

```text
[사이트 → 앱] 위치기반서비스 이용약관(위치약관)을 게시했습니다 (2026-12-01)

게시가 끝났다고 앱 작업까지 끝난 것은 아닙니다. 사이트에서 끝난 일, 앱에서 할 일, 아직 남은 사이트 일을 나눠 적었습니다. 괄호 안의 번호는 사이트 문서의 번호입니다.

■ 사이트에서 끝난 일

1. 위치약관을 게시했습니다. 주소는 아래와 같습니다.
   https://runningpencil.com/location-terms/
   2026-12-01 19:42 KST에 이 주소가 HTTP 200인 것을 확인했고, 19:49 KST에도 다시 확인했습니다. 앱 08-15가 기다리던 주소와 게시 확인입니다. 앱은 이 주소를 쓰고, 바꿔야 하면 먼저 사이트와 맞춰 주세요. (D-12)

2. 위치기반서비스사업 신고는 2026-12-01에 수리되었습니다. 위치약관 게시와는 별개입니다. (ACPT-02)

■ 앱에서 정하거나 할 일

3. 동의 화면과 저장: 위치약관에는 앱이 언제, 어느 화면에서 동의를 받는지 적지 않았습니다. 그래서 앱 08-15의 화면이 바뀌어도 약관을 고칠 필요가 없습니다. 동의 결과를 저장할지는 앱에서 정해 주세요. 저장하기로 하면 사이트에 알려 주세요. 사이트의 데이터 목록(앱이 처리하는 데이터를 정리한 문서)을 다시 맞춥니다. (D-03)

4. 확인자료 열람·고지 기록: 확인자료(위치정보 이용·제공사실 확인자료)의 열람·고지는 지원 이메일로 요청받고 운영자가 답장합니다. 열람·고지한 사실을 어디에, 어떤 항목으로, 얼마 동안(최소 6개월) 기록할지는 앱 todo 2026-11-26-location-records-view-and-notice의 2번에서 정해 주세요. (D-02)

5. 일시 중지: 지금은 기기의 위치 권한을 끄거나 기록을 시작하지 않으면 경로 수집이 멈춘다고 안내합니다. 위치정보법의 기술적 수단으로 앱 기능이 필요한지 검토해 주세요. (D-54)

6. 운영자가 지운 코스의 문구: 운영자가 지운 공개 코스에도 앱은 「만든 사람이 지운 코스예요」라고 표시합니다. 문구를 고칠지 앱에서 정해 주세요. (D-60, F6)

7. 위치 관련 동작을 바꾸기 전에: 위치약관에 적은 위치 관련 동작을 바꾸려면, 바꾸기 전에 먼저 사이트에 알려 주세요. 먼저 공지하고 약관을 개정해야 할 수 있습니다. 약관을 바꿀 때는 시행 7일 전(이용자에게 불리한 변경은 30일 전)부터 웹사이트에 공지한다고 약관에 적었습니다. 제3조에는 기록 중 안내도 적혀 있습니다. 지도 표시, 진행률·거리·시간·페이스, 코스 이탈과 반환 구간 안내, 위치 정확도가 낮거나 위치가 들어오지 않을 때의 안내, 기기에서 계산하는 값, 서버에 저장하는 값입니다. (D-10, D-65)

■ 아직 남은 사이트 일 (지인에게 앱을 배포하기 전에 끝내야 함)

8. 이용약관: https://runningpencil.com/terms/ 에는 사이트의 둘째 푸시(새로 쓴 이용약관을 게시하는 푸시) 전까지 예전 이용약관이 있습니다. 둘째 푸시는 아직 하지 않았습니다. 지인에게 앱을 배포하기 전에 끝내야 합니다. (D-12)

9. 처리방침: 기록 중 안내는 위치약관에 먼저 넣었고, 처리방침에는 사이트 Phase 08.1(처리방침 개정)에서 넣습니다. 08.1이 라이브에 올라가기 전에는 지인을 초대하지 않습니다. 새 요청이 아니라 2026-12-01에 이미 전한 조건입니다. (D-65)
```

## 08-04 앱 전달 확인

APP_HANDOFF=2026-12-01

2026-12-01 약 19:57 KST에 사용자가 대화에서 「전달함, 취득경로 아직」이라고 답했다. 아래 과정은 오케스트레이터가 전했다. 이 기록을 적은 실행자는 Task 1 커밋과 전할 글이 그대로인 것, 원격 `main`이 `PUSH1_SHA`인 것을 확인했다.

1. 첫 실행자는 전할 글을 준비한 뒤 Task 2에서 멈췄다. 오케스트레이터가 Task 1의 verify 두 개를 다시 돌려 둘 다 통과했다.
2. 오케스트레이터가 위 글 전체를 앱 세션에 전해 달라고 했다. 사용자의 답은 「전달함」이다.
3. 오케스트레이터가 확인자료의 취득경로(Android/iOS)에 관한 답장도 앱에 보냈는지 따로 물었다. 사용자의 답은 「취득경로 아직」이고, 이 답장은 아직 보내지 않았다. 위 글에 들어 있지 않은 별도 답장이라 08-05를 막지 않는다. 앱이 코드를 확정하기 전에 받아야 한다(앱 08-20의 시작 조건).

사용자가 전한 앱 세션의 질문이나 다른 답은 없다. 앱 세션이 글을 읽었는지, 받아들였는지, 작업을 시작했는지는 확인하지 않았다. 앱 저장소와 앱 세션에서는 아무것도 읽거나 바꾸지 않았다.

## 08-05 앱 사실 재확인

APP_HEAD=6ee52396ba4666362a490c4ce183375fd8a51450

2026-12-01(KST) 이용약관을 쓰기 전에 확인했다. 앱은 이 커밋에서 `git show`, `git grep`, `git diff`로 읽기만 했다. 작업 트리를 읽거나 앱을 실행하지 않았고, 실제 기기와 콘솔에서도 해 보지 않았다.

- **08-01의 앱 커밋(`285cee49`)과 비교:** `lib`·`packages`·`functions`·`ios`·`android`·`tools`·`firestore.rules`·`storage.rules`·`pubspec.yaml`·`pubspec.lock`에서 바뀐 파일은 길찾기 코드 두 개(`directions_uri.dart`, `course_directions_button.dart`)뿐이다. 카카오맵에 출발지를 넘기지 않게 바꾼 것이고 구간 D에 이미 있다. `docs`와 `infra`에서 바뀐 글에는 공개 코스를 지우는 절차가 없다.
- **앱 `main`:** 확인하는 동안 앱 `main`이 `f279dd16269213b88e1d73b113e138e5d24e5106`으로 바뀌었다. `APP_HEAD` 뒤의 커밋 넷은 `.planning`과 `infra/release/README.md`만 바꾼 문서 커밋이다. 앱 사실은 모두 `APP_HEAD`에서 읽었다.
- **구간 J (이용약관이 쓰는 행):** 사실이 바뀌지 않았다.
  - 메뉴와 문구 「공개하기」, 「코스 삭제」, 「내 계정」, 「회원탈퇴」, 「만 14세 이상입니다」, 「© OpenStreetMap contributors」가 그대로이고 쓰는 화면도 같다.
  - 규칙은 공개한 코스를 되돌리거나 고치는 쓰기를 막고, 만든 사람만 지울 수 있게 한다. 익명 사용자는 코스·기록·뱃지를 쓸 수 없다.
  - 탈퇴 정리는 기록, 뱃지, 공개하지 않은 코스를 지우고 공개한 코스를 남긴다. 앱에서 코스를 지우면 코스 문서 하나만 지우고, 서버의 코스 트리거는 삭제 이벤트에서 아무것도 바꾸지 않는다.
  - 구매 패키지와 결제 SDK, 앱 안의 신고 기능은 같은 낱말로 다시 찾았고 없었다. 홈 공지 배너의 기본값은 꺼짐과 빈 문구다.
  - 콘솔에서 공개 코스를 지우는 일은 여전히 시험하지 않았다(D-60). 네이버 지도 SDK가 무엇을 보내는지도 확인하지 못했다(구간 D). NCP Maps 약관은 다시 받지 않았다.
- **코스 경로:** 앱 에디터는 길에 맞춘 구간만 코스에 넣는다. 길을 찾지 못하면 점을 넣지 않는다.
- **둘러보기:** 앱 화면의 이름은 「게스트로 이용 중」이다. 「둘러보기」는 사이트 문서가 쓰는 말이고 앱 메뉴 이름이 아니다. 코스 그리기와 「달리기/걷기」 버튼은 로그인 화면을 먼저 보여 준다.
- **만 14세 확인:** 첫 화면의 약관 동의 묶음에 있고 둘러보기를 시작할 때도 확인한다. 같은 기기에서 이미 확인했다면 가입할 때 다시 묻지 않는다(구간 A).
- **뱃지를 받는 조건:** 뱃지는 공개 코스를 처음 완주했을 때 쓴다(`run_save_decision.dart`의 `decideRunSave`). 같은 코스를 다시 완주하면 기록만 저장한다. 비공개 코스를 완주하면 기록만 저장하고, 나중에 그 코스를 공개할 때 조건이 맞으면 뱃지를 쓴다(`retro_badge_service.dart`). 구간 C의 뱃지 행은 「코스를 완주했을 때 앱이 기록」이라고만 적는다. 이용약관에는 뱃지를 받는 조건을 적지 않고, 이 차이는 원고를 승인받을 때 보인다.

**외부 문서 (2026-12-01에 읽음)**

- `https://www.openstreetmap.org/copyright`: 200이고, OpenStreetMap 데이터는 Open Data Commons Open Database License(ODbL)로 제공된다고 적혀 있다.
- law.go.kr의 현행 약관의 규제에 관한 법률(2024. 8. 7. 시행) 제6조·제7조·제10조·제12조·제14조, 저작권법(2026. 10. 29. 시행) 제2조(복제·전송)·제10조·제16조·제18조·제19조, 민사소송법(2026. 10. 2. 시행) 제2조·제3조·제5조·제8조·제29조를 읽었다. 본문에는 조문 번호를 적지 않는다.

## 08-05 이용약관 원고 승인

TERMS_APPROVED=b6f922e8f089f0a8d3991cec9ba685841022764e

2026-12-01 약 20:33 KST에 사용자가 질문 창에서 커밋 `5720366`의 `terms/index.html`(위 blob)을 게시할 원고로 승인했다. 원고 승인이고 푸시 승인은 아니다. 법률 검토는 받지 않았다. 1~5는 오케스트레이터가 전한 과정이다. 이 기록을 적은 실행자는 커밋과 blob만 확인하고, 앱 커밋과 라이브 페이지는 다시 읽지 않았다.

1. 첫 실행자는 고르거나 권하지 않고 blob `583dd2e8ce25f1ca16043e5ae4ca04c70d993c53`에서 Task 2를 멈췄다.
2. 오케스트레이터가 Task 1 verify 두 개를 다시 돌려 모두 통과했고 페이지 전체를 읽었다. 로컬 미리보기를 390px과 1280px에서 보고(가로로 넘치지 않음) 사용자에게 열어 주었다. 앱 `main`은 `f279dd16`으로 바뀌어 있었다. 앱 코드 경로는 `6ee52396`과 다르지 않은 것을 확인했고, `6ee52396`에서 다음 둘을 확인했다. 둘 다 데이터 목록과 맞다(구간 C, 그리고 뱃지와 기록이 남는다는 구간 J의 행).
   - 만든 사람이 앱에서 코스를 지우면 앱은 코스 문서 하나만 지운다. 서버의 코스 트리거는 삭제 이벤트에 `deleted`를 돌려준다.
   - 다른 사람의 뱃지에는 코스 제목과 모양의 사본(`title`·`polyline`·`badgeTemplateId`·`badgeRotationDegrees`)이, 기록에는 `courseTitle`이 남는다.
3. 오케스트레이터가 `#map-data`의 고지(D-53)를 라이브 위치약관(20:22 KST에 읽음)의 지도, 제3자 제공, 통보 문장과 나란히 보였다. 지도 서비스 이용 정보에 위치가 들어가는지 확인하지 못해 두 문서가 어긋나 보일 수 있고, 처리방침에 네이버㈜를 어떻게 적을지는 08.1에서 정한다고 알렸다. 조항마다의 근거, 예전 이용약관에서 뺀 것(부정하게 받은 뱃지를 회수하는 조항 포함), 새로 넣은 의무 둘, 정하지 않은 것, 확인하지 못한 것(법률 검토를 받지 않음 포함)도 보였다.
4. 사실과 나눠 적은 권고 「내 의견」은 아래 네 곳을 고친 뒤 승인하는 것이었다. 사용자는 「네 곳 고치기 (내 의견)」를 골랐다.
   - `#courses`: 코스를 지운 뒤 무엇이 남는지 적는다.
   - `#reports`: 「앱 안에는 신고 기능이 없습니다.」를 뺀다.
   - `#service-changes`: 이용에 영향을 주는 중요한 변경과 중단만 미리 알린다고 적는다.
   - `#disclaimer`: 무료에 관한 글을 뺀다. 회사의 고의나 과실로 생긴 책임은 면하지 않는다는 문장은 그대로 둔다.
5. 오케스트레이터가 그 네 곳만 `5720366`(네 줄 변경)에서 고치고 verify 두 개를 다시 돌려 모두 통과했다. 새 blob과 바뀐 글을 보이고, 승인해도 된다는 의견을 「내 의견」이라고 밝혔다. 사용자는 「approve: 승인 (내 의견)」을 골랐다.
