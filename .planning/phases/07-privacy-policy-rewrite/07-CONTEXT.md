# Phase 7: 개인정보처리방침 재작성 (Privacy Policy Rewrite) - Context

**Gathered:** 2026-11-27
**Status:** Ready for planning (사이트 커밋은 D-28의 게이트를 기다림. 연구·계획·원고는 먼저 진행)

<domain>
## Phase Boundary

`/privacy-policy/` 한국어 본문을 데이터 목록(`.planning/baseline/DATA-INVENTORY.md`) 기준으로 다시 씁니다. 결과물에서 아래가 성립해야 합니다.

- 처리 항목·목적·보유 기간·파기 절차가 데이터 목록과 항목 단위로 일치하고, 굿즈·배송지·포인트는 없습니다(PRIV-01·02).
- 처리 위탁 표(수탁자와 업무)가 있고 로그인 제공자는 수탁자로 적지 않습니다. 국외 이전은 근거와 다섯 가지 사항을 모두 채웁니다(PRIV-03·04).
- 안전성 확보 조치, 권리 행사 방법, 보호책임자와 연락처, 자동 수집 장치와 거부 방법, 만 14세 미만 정책이 있습니다(PRIV-05~09).
- 로그인 제공자별 수신 항목 표(제공자, 받는 항목, 필수/선택, 용도)가 있습니다(PRIV-10).
- 시행일과 변경 이력이 있고, 개정 때 이전 버전을 고정 URL에 남기는 규칙이 `CLAUDE.md`에 있습니다(PRIV-11).
- 사업자 정보와 보호책임자 연락처는 `_data/company.yml`에서 읽습니다(BIZ-06).

재작성 커밋에서 `noindex`와 「임시 게시본」 끝 안내를 지우고(U14), 포인트·굿즈·배송지·코스북 문장도 지웁니다(U10).

범위 밖은 아래와 같습니다.
- 약관·위치기반서비스 이용약관과 그 링크(Phase 8), 영문판 `/en/privacy-policy/`(Phase 9), 콘솔 등록(Phase 10)
- 앱 저장소 코드 수정. 이 단계의 커밋이 기다리는 일이지만 이 저장소에서 하지 않습니다(D-07).

Requirements: PRIV-01~PRIV-11, BIZ-06.

</domain>

<decisions>
## Implementation Decisions

### 이전에 정해진 것 (다시 논의하지 않음)
- 경로 `/privacy-policy/`와 페이지 제목 「개인정보처리방침 - 러닝펜슬」은 고정입니다. 리디렉션은 걸지 않습니다. `scripts/check-site.sh`의 `EXPECTED_TITLES`가 이를 지킵니다.
- 재작성 커밋에서 front matter의 `noindex: true`와 본문 끝 「임시 게시본」 `<footer>`를 함께 지웁니다(U14). 포인트·굿즈·배송지·코스북 문장도 모두 지웁니다(U10).
- 법적 본문 작성 규칙 D-01~D-12(`.planning/codebase/CONVENTIONS.md` 「법적 본문 작성 규칙」)를 따릅니다. 클래스 없는 허용 요소만 쓰고, 조항마다 `<section>` 하나에 첫 자식은 `<h2>`, 표는 `<figure tabindex="0" aria-label="…">`로 감싸고, 앵커 `id`는 `section`에 둡니다.
- 사실값은 `site.data.company.<키>`로 읽고 `.size > 0`으로 판정합니다. 출력에는 `| escape`를 붙이고 값 바로 뒤에 조사를 붙이지 않습니다. 사업자 값은 `.planning/` 문서와 커밋 메시지에 적지 않습니다(저장소 PUBLIC, Phase 5 D-02).
- Phase 6의 기간과 낱말을 그대로 씁니다.
  - 위치정보 확인자료 「6개월」(Phase 6 D-41), 삭제 요청 처리 「요청을 받은 날부터 10일 안」(D-29), 메일로 받는 일부 삭제의 이름 「뱃지와 기록 모두 삭제」(D-38), 탈퇴 때 지우는 코스 「공개하지 않은 코스」(D-39)
  - 상한 약속 방식(D-33 ②): Analytics 「최대 14개월」(D-24), Crashlytics 90일, Cloud Functions 로그 「최대 30일」, Firebase Authentication 백업 제거 「삭제 뒤 180일 안」, Storage 소프트 삭제 「삭제 뒤 최대 7일」, 해시 `rate_limits` 「7일 안」(D-40)
  - 데이터 목록 「prod 전제 (Phase 6 D-42)」 절이 prod 전제의 유일한 목록입니다. 이 단계가 더하는 전제(D-11)도 그 절에 넣습니다.
- U7(만 14세 미만 가입 차단)은 결정됐고 앱에도 들어가 있습니다. 온보딩 약관 동의 묶음에 「만 14세 이상입니다」 필수 체크 행이 있습니다(앱 `e30e1727`, 기준 커밋 `92e986c3` 안, `lib/features/onboarding/presentation/app_terms_confirmations.dart`). 체크 결과는 저장하지 않습니다(`termsShape` 다섯 키 그대로). 데이터 목록에는 이 사실이 아직 없고, 결정 목록 U7의 「앱 반영 대기」는 낡았습니다. 계획은 두 목록을 먼저 고친 뒤 처리방침에 「가입할 때 만 14세 이상인지 확인한다」를 씁니다(U7 결정의 조건).
- 위치기반서비스 이용약관 링크와 문장은 Phase 8에서 넣습니다(ROADMAP Phase 7 Notes).
- 지원 페이지 FAQ와 삭제 안내의 앱 경로는 「설정 → 내 계정 → 회원탈퇴」입니다. 처리방침도 같은 경로를 씁니다.

### 개인정보 보호책임자 (PRIV-07, BIZ-06, U3)
- **D-01:** 보호책임자는 **대표자**로 적습니다(사용자 결정).
  - 소상공인이면 지정을 생략할 수 있고, 생략하면 대표자가 보호책임자가 됩니다(결정 목록 U3 원문 조사). 대표자를 지정하면 U3 대조 결과와 상관없이 본문이 같으므로, **U3는 보호책임자 조항의 커밋을 막지 않습니다.** 다만 U3 사실 대조(상시 근로자 수·매출·업종)는 닫지 않습니다. D-27의 내부관리계획 생략 요건이 소상공인 사실을 필요로 하기 때문입니다. 결정 목록 U3는 「보호책임자: 대표자로 결정(D-01). 사실 대조는 D-27 때문에 열림」으로 고칩니다.
  - 소상공인이 아닐 때도 대표자를 보호책임자로 지정할 수 있는지는 연구 단계가 시행령 원문(제32조)으로 확인합니다. 안 된다고 나오면 사용자에게 다시 묻습니다.
  - 선택지에 「1인 사업장」이라고 적었는데, 이것은 사용자가 준 사실이 아니라 Claude가 둔 **전제**입니다. 계획 단계에서 사용자에게 확인받습니다(D-27 확인 목록과 함께). 전제가 틀려도 D-01·D-03은 그대로 성립합니다. D-02의 근거(별도 담당 부서가 없음)만 다시 봅니다.
- **D-02:** 표기는 **성명 + 직책 「대표」**입니다(예: 「개인정보 보호책임자: ○○○ (대표)」). 작성지침이 「성명 또는 담당 부서」를 요구하는데, 별도 개인정보 담당 부서가 없다는 전제(D-01 셋째 줄, 사용자 확인 필요)에서는 성명을 적어야 요건이 분명하기 때문입니다.
- **D-03:** 성명은 **`representative` 키를 다시 씁니다**. 새 키는 만들지 않습니다.
  - 템플릿에 「보호책임자 = 대표자. 다른 사람을 지정하면 새 키를 더한다」 주석을 남깁니다.
  - 값이 이미 있으므로 「보호책임자 값」 게이트는 없어집니다. 사용자는 D-01로 이를 확인했습니다.
  - `representative`가 비면 보호책임자 조항이 통째로 빠지므로, 점검(`scripts/check-site.sh` 보강, Claude 재량)이나 계획 검증에서 출력에 보호책임자 성명이 있는지 확인합니다.
- **D-04:** 보호책임자와 고충처리 연락처는 **`support_email`과 `phone`(값이 있을 때만)**입니다. 전용 주소는 새로 만들지 않습니다(이메일 게이트를 다시 거치지 않음). 고충처리 부서도 같은 연락처로 적습니다. `phone`이 비면 그 줄은 그리지 않습니다(BIZ-06).

### 앱 사실 그대로 vs 앱 먼저 고침 (U5, N1, N4, N5)
- **D-05 (U5):** 이메일 가입은 **지금 앱 그대로 적습니다**. 처리 항목에 이메일·비밀번호(Firebase Authentication이 보관)와 인증·비밀번호 재설정 메일 발송을 넣습니다. 앱 작업을 기다리지 않습니다. 나중에 앱이 이메일 가입을 감추면 그때 처리방침에서 뺍니다. 결정 목록 U5를 「결정됨」으로 고칩니다.
- **D-06 (N1):** Facebook SDK 자동 이벤트는 **앱과 콘솔에서 끕니다.** 처리방침에는 Meta로 가는 자동 이벤트 전송을 적지 않습니다. Meta는 Facebook 로그인 제공자로만 남고(PRIV-03), 수탁인지 제3자 제공인지 가를 일도 없어집니다.
  - Meta 문서(Automatic App Event Logging)에 따르면 대시보드의 「자동 이벤트 로깅」 토글이 앱 설정과 다르면 대시보드 쪽을 따릅니다. 그래서 앱 설정과 Meta 앱 대시보드 토글을 모두 끕니다. 대시보드 토글은 사용자 콘솔 작업입니다.
- **D-07:** 앱 저장소(`~/dv/woody/running_pencil`) 작업 묶음입니다. 사용자가 하거나 앱 쪽 GSD로 진행합니다. 이 저장소의 계획은 이 묶음을 **blocking 사용자 체크포인트**로 둡니다(Phase 6 D-05와 같은 방식).
  1. N1: Android `AndroidManifest.xml`의 `com.facebook.sdk.AutoLogAppEventsEnabled=false`·`com.facebook.sdk.AdvertiserIDCollectionEnabled=false`, iOS `Info.plist`의 `FacebookAutoLogAppEventsEnabled=false`(iOS의 광고 ID 수집 설정은 연구가 확인), Meta 앱 대시보드 토글 끄기
  2. N5: 앱 설정에 분석·오류 보고 끄기 스위치를 더합니다. 끄면 `setAnalyticsCollectionEnabled(false)`·`setCrashlyticsCollectionEnabled(false)`를 부르고, 기본값은 켜짐입니다. 메뉴 이름은 앱에서 정하고 처리방침은 그 이름을 씁니다.
  3. N4: 앱 설정에 「마케팅 정보 수신」 스위치를 더해 `termsAccepted.marketing`을 바꿉니다. 규칙(`termsShape`, version 비감소)이 `marketing`만 바꾸는 쓰기를 허용하는지는 앱 작업에서 확인합니다.
- **D-08 (N4):** 마케팅 수신 동의는 **처리방침에 선택 동의 목적으로 적습니다**(사용자 결정). 내 권고는 「앱에서 동의 항목을 뺌」이었고, 사용자가 다르게 골랐습니다.
  - 처리 항목은 「마케팅 정보 수신 동의 여부」, 목적은 동의한 경우에만 하는 안내 발송, 철회 방법은 D-07 ③의 앱 설정 스위치입니다.
  - 발송 기능은 아직 없습니다. 목적 문장이 「지금 보낸다」로 읽히지 않게 쓰는 방법과, 수신 동의에 따르는 법상 의무(정보통신망법의 수신 거부 방법·정기 확인 등)가 무엇인지는 연구 단계가 원문으로 확인합니다.
- **D-09 (N5):** 자동 수집 장치(PRIV-08)의 거부 방법은 **D-07 ②의 앱 설정 스위치**입니다. 처리방침에는 메뉴 경로로 적습니다.
- **D-10:** 커밋 시점입니다. **D-07 앱 작업이 끝나고 데이터 목록을 재기준한 뒤 한 번에 커밋합니다.** 지금 앱 사실로 먼저 게시하고 나중에 개정하지 않습니다. 기다리는 동안 연구·계획·원고 작성은 진행하고, 라이브에는 지금의 임시 게시본(`noindex`)이 남습니다. 재기준은 데이터 목록 「재확인 규칙」을 따르고, 기준 앱 커밋은 사용자가 고른 앱 작업 커밋으로 올립니다(Phase 6 D-36과 같음).
  - **Reversibility:** costly — 재기준 전에 원고를 확정하면 앱 동작(메뉴 이름, 스위치 범위)이 바뀔 때 처리방침과 데이터 목록을 함께 다시 써야 합니다.

### 처리 위탁과 국외 이전 (PRIV-03, PRIV-04, P1, N6)
- **D-11 (P1·N6):** prod는 **dev와 같은 서울 리전(`asia-northeast3`)**으로 만들고, 메일은 **Firebase Authentication 기본 발송(`emailDelivery` 빈 값, SMTP 수탁자 없음)**을 전제로 씁니다.
  - Firestore·Storage·Cloud Functions·라우터 VM은 「대한민국(서울)」에 저장·처리한다고 적습니다.
  - 데이터 목록 「prod 전제」 절에 「prod를 dev와 같은 리전으로 만든다」를 더합니다. 메일 전제는 Phase 6 D-33 ② 추가 전제에 이미 있습니다. 결정 목록 P1을 이 전제로 닫고, N6도 같이 고칩니다.
  - **Reversibility:** costly — prod를 다른 리전에 만들면 처리방침 저장 위치와 국외 이전 표를 개정해야 하고(PRIV-11의 개정 절차), 콘솔에 등록된 처리방침도 함께 바뀝니다.
- **D-12:** 국외 이전의 국가는 공식 문서에 있는 만큼만 씁니다.
  - Firebase Authentication은 「미국」입니다(데이터 목록 N2).
  - Analytics·Crashlytics·FCM·App Check·Remote Config와 Cloud Logging(`global`)은 「미국 등 Google이 데이터센터를 둔 국가」로 쓰고, Google 데이터센터 위치 공식 페이지를 링크합니다.
  - 이 표현이 제28조의8② 「이전되는 국가」 기재 요건을 채우는지는 연구 단계가 작성지침 사례로 확인합니다. 부족하면 사용자에게 다시 묻습니다.
- **D-13:** Phase 6이 넘긴 세부 항목은 **서버로 가는 것만** 「서비스 이용 중 자동으로 생기는 정보」로 묶어 적습니다.
  - 대상은 Firebase installation ID(FCM·Remote Config), 앱 무결성 확인 토큰(App Check), 접속 IP(Firebase Authentication 로그)입니다. 처리 항목·보유 기간·국외 이전에 넣습니다.
  - 보유 기간은 데이터 목록 값(App Check 토큰 최대 7일·재전송 방지 토큰 최대 30일, installation ID 삭제 API 호출 뒤 180일 안, Auth 로그 IP 몇 주)으로 씁니다.
  - 기기 안에만 저장하고 회사로 보내지 않는 설정(`SharedPreferences`)은 뺍니다. 이것으로 STATE의 Phase 6 열린 항목 「App Check 토큰·기기 안 설정·installation ID를 Phase 7에서 다룰지」와 「Firebase Authentication 로그 IP」를 닫습니다.
- **D-14:** 네이버클라우드는 **확인된 범위만 쓰고 연구가 채웁니다.**
  - 수탁자는 네이버클라우드, 위탁 업무는 「지도 표시, 주소·장소 검색」입니다(코드로 확인됨).
  - 처리 위치, 지도 SDK가 보내는 항목, 보유 기간은 연구 단계가 NCP 공식 문서·약관으로 확인해 데이터 목록 구간 D에 먼저 넣습니다. 국외로 나가면 국외 이전 표에도 더합니다.
  - 확인하지 못한 칸이 남으면 커밋 전에 사용자에게 다시 묻습니다. 「미확인」을 라이브 문서에 쓰지 않습니다.
- **D-15:** 탈퇴 때 제공자 연결을 끊는 요청(데이터 목록 구간 D)의 법적 구분(제3자 제공인지 이용자 요청에 따른 처리인지)과 국외 이전의 거부 방법·효과 문장은 **연구 단계가 원문과 작성지침으로 제안하고, 계획에서 사용자 확인을 받습니다.**
  - 기본 방향: 연결 해제는 이용자가 요청한 처리로 봅니다. 국외 이전을 거부하려면 회원탈퇴를 해야 하고, 거부하면 서비스를 이용할 수 없습니다. 분석·오류 수집은 D-09 스위치로 끌 수 있습니다.

### 시행일·변경 이력·이전 버전 (PRIV-11, 성공 기준 5)
- **D-16:** 개정할 때 이전 버전은 **`/privacy-policy/<시행일>/`**(예: `/privacy-policy/2026-12-01/`)에 보관합니다. 개정 커밋에서 그때의 현행본을 그 시행일 폴더로 복사하고, 현행본은 계속 `/privacy-policy/`에 둡니다. 약관(Phase 8)과 영문판(`/en/privacy-policy/<시행일>/`, Phase 9)도 같은 꼴을 씁니다. 이 규칙을 이 단계 안에서 두 `CLAUDE.md`와 원본 맵에 적습니다.
  - **Reversibility:** one-way — 첫 보관본 URL이 공개되면 고정 URL 약속이 되어, 꼴을 바꾸려면 이미 공개한 보관 URL을 옮겨야 합니다(리디렉션 금지 규칙과 부딪침).
- **D-17:** 보관본은 **`noindex`이고, 맨 위에 「이전 버전」 안내 문단**을 둡니다(「이 문서는 ○○부터 ○○까지 적용된 이전 버전입니다」와 현행 처리방침 링크). U14(`noindex` 해제)는 현행 문서에만 적용합니다. `robots.txt`로는 막지 않습니다.
- **D-18:** 지금의 임시 게시본(2026-10-31)은 **보관하지 않습니다**. 첫 시행본부터 시작하고, 변경 이력은 「○○ 제정·시행」 한 줄로 시작합니다. 앱이 출시 전이라 이 문서를 적용받은 이용자가 없고, 남기면 포인트·굿즈·배송지 문장이 공개 URL에 다시 생겨 U10과 부딪칩니다. 원본은 git 이력에 남습니다.
- **D-19:** 시행일은 **게시(푸시)하는 날**입니다. 날짜는 커밋 직전에 정하고, 변경 이력 첫 줄과 front matter `updated`에 같은 날짜를 씁니다. 출시 뒤 개정에서 사전 공지 기간(관행상 7일 전 등)을 어떻게 둘지는 연구 단계가 법령·작성지침 원문으로 확인해 D-16 규칙과 함께 `CLAUDE.md`에 적습니다.

### 문서 구성 (PRIV 전반)
- **D-20:** 조항 순서는 **작성지침 표준 목차 순서**입니다. 순서는 연구 단계가 원문에서 가져옵니다. 앱에만 있는 내용(제공자별 수신 항목 표, 위치정보)은 관련 조항 안이나 바로 뒤에 둡니다.
- **D-21:** 맨 위에는 **소개 문단과 조항 목차 링크**를 둡니다. 요약 표(「한눈에 보기」)와 라벨링 아이콘은 쓰지 않습니다. 본문과 내용이 두 벌이 되고, 라벨링은 허용 요소(법적 본문 작성 규칙 D-04)에 없는 `img`가 필요하기 때문입니다.
  - 지금 규칙상 `section` 밖 최상위에 둘 수 있는 것은 소개 `<p>` 하나뿐입니다. 목차(`ul`/`li`/`a`)를 어디에 어떤 모양으로 둘지는 Claude 재량입니다(아래).
- **D-22:** **모든 조항에 영어 앵커**를 답니다. 예시는 `#items`·`#purpose`·`#retention`·`#destruction`·`#processors`·`#transfer`·`#rights`·`#security`·`#auto-collection`·`#children`·`#location`·`#providers`·`#officer`·`#history`입니다. 이름은 계획 단계가 확정하고, 공개한 뒤에는 바꾸지 않습니다(Phase 5 D-13). Phase 9 영문판과 Phase 10 콘솔도 같은 이름을 씁니다.
  - **Reversibility:** one-way — 콘솔(Phase 10)과 영문판(Phase 9)이 이 앵커를 등록·참조하므로, 바꾸면 공개된 링크가 깨집니다.
- **D-23:** 조항 제목에는 **「1. …」 번호를 붙입니다**(지금 처리방침과 같음). 본문 안에서 다른 조항을 가리킬 때는 번호 대신 앵커 링크를 써서, 번호가 바뀌어도 링크가 깨지지 않게 합니다.

### 위치정보 (PRIV-01, PRIV-02, PRIV-06)
- **D-24:** 처리방침의 위치정보 내용은 **개인정보 관점의 사실만** 씁니다.
  - 기록 중 GPS 궤적(화면이 꺼져도 기록 중이면 수집), 저장 위치, 보유 기간(탈퇴나 본인 삭제까지, 확인자료 6개월)을 적습니다.
  - 동의를 철회하거나 기록을 지우면 파기한다는 점을 적습니다.
  - 코스를 그리거나 기록을 시작하기 전 화면에서는 지도에 내 위치를 보여 주려고 읽기만 하고 저장하지 않는다는 점도 적습니다(데이터 목록 「위치를 읽는 세 시점」, 지원 페이지 FAQ와 같은 사실). 기기 안 원시 로그(`active_run.jsonl`, 저장 직후 삭제)를 쓸지는 연구 재량입니다.
  - 위치정보법상 권리(일시 중지, 확인자료 열람 등)와 사업자 고지는 Phase 8 위치약관이 맡습니다.
- **D-25:** 철회·삭제 절차는 **짧게 쓰고 삭제 안내로 링크합니다.** 처리방침에는 경로 이름(앱 「회원탈퇴」, 「뱃지와 기록 모두 삭제」, 지원 이메일)과 처리 기한(10일, 위치 기록은 지체 없이)만 쓰고, 자세한 절차는 `/data-deletion/#request`·`/data-deletion/#location`으로 링크합니다. 두 문서의 삭제 방법 문장이 어긋나지 않게 하려는 것입니다(ROADMAP Depends on: Phase 6).

### 안전성 확보 조치 (PRIV-05)
- **D-26:** 기술적 조치는 **데이터 목록에 새 구간(예: 「I. 안전성 확보 조치」)을 먼저 넣고** 처리방침은 그 구간의 사실만 씁니다.
  - 연구 단계가 앱 코드·설정에서 근거 경로와 함께 확인합니다. 후보는 전송 구간 암호화, 본인만 읽는 Firestore·Storage 보안 규칙, App Check, 서버 함수만 쓰는 컬렉션, IP·이메일 해시, 운영자 권한(claim)과 dry-run 도구입니다.
  - 물리적 조치를 어떻게 적을지(자체 시설 없음, 클라우드 사업자 시설)도 연구가 제안합니다.
- **D-27:** 관리적 조치는 **실제로 하는 것만 씁니다.**
  - 계획 단계가 짧은 확인 목록(내부관리계획을 두었는지, 운영자 Google 계정 2단계 인증, Firebase·GCP 콘솔 접근자 범위 등)을 사용자에게 내고, 사용자가 「한다」고 답한 것만 데이터 목록에 넣고 씁니다.
  - 내부관리계획 생략 대상(1만 명 미만 정보주체를 처리하는 소상공인 등)에 해당하는지는 연구 단계가 「개인정보의 안전성 확보조치 기준」 고시(2025-10-31 시행) 원문으로 확인합니다.
  - 답이 오기 전에는 커밋하지 않습니다.

### 커밋 전 게이트 (요약)
- **D-28:** 이 단계의 사이트 커밋을 막는 것은 아래와 같습니다. 계획은 각각 blocking 체크포인트로 두고, 계획자나 실행자가 대신 고르지 않습니다.
  1. D-07 앱 작업 묶음과 D-10 데이터 목록 재기준
  2. 제공자 콘솔의 동의항목 필수/선택 값(PRIV-10 표의 그 열, 데이터 목록 구간 B에서 여섯 행 모두 「미확인」, `.planning/baseline/USER-TASKS.md` 작업 12의 2번). 자리표시는 쓰지 않습니다. 콘솔이 아직 비즈앱 전이라 값이 바뀔 수 있는 제공자를 어떻게 적을지는 연구가 제안합니다.
  3. D-14 네이버클라우드 확인 결과(못 채우면 사용자에게 다시 물음)
  4. D-27 관리적 조치 확인 목록에 대한 사용자 답. U3 사실 대조(소상공인 해당 여부)와 D-01의 「1인 사업장」 전제 확인도 함께 받습니다.
  5. D-15 법적 구분과 처리 근거 표기(아래 연구 항목 3)에 대한 사용자 확인
  6. D-19 시행일 날짜(커밋 직전)
  - 게이트가 아닌 것: 보호책임자 값(D-03으로 없어짐), 보호책임자 조항에 대한 U3(D-01. 사실 대조 자체는 D-27의 내부관리계획 판단에 쓰이므로 ④에 포함), U5(D-05), U7(결정됨, 목록만 고침), P1·N6(D-11), Analytics 보관 설정(Phase 6 D-24의 「최대 14개월」을 이어받음. 「360 속성 아님·BigQuery 내보내기 꺼짐」 전제는 데이터 목록 「확인할 것」에 이미 있음)

### 이 단계 안에서 고칠 문서 (Ground Rule)
- **D-29:** 방침이나 구조가 바뀌므로 이 단계 안에서 아래 문서를 고칩니다. 사이트 커밋과 문서 커밋은 나눕니다.
  - **데이터 목록:** U7 14세 확인 사실, D-07 재기준(기준 앱 커밋), D-11 prod 전제 한 줄, D-14 네이버클라우드 확인 결과, D-26·D-27 안전성 확보 조치 구간. 구간 B에 Google·Apple·Facebook 회원번호가 없는 문제(Phase 6 06-07 인계)는 연구가 앱 코드로 확인하고 B를 먼저 고칩니다(PRIV-10이 같은 표를 씀).
  - **결정 목록:** U3(D-01, 사실 대조는 열림), U5(D-05), U7(앱 반영됨), P1·N6(D-11), N1(D-06), N4(D-08), N5(D-09)
  - **`.planning/ROADMAP.md`:** 결정 목록 머리에 따르면 「막는 단계」의 정본은 ROADMAP External Gates 표이고, 둘이 다르면 ROADMAP을 따릅니다. 그래서 ROADMAP을 먼저 고쳐야 계획자가 낡은 게이트를 따르지 않습니다. 계획의 첫 문서 작업으로 넣습니다.
    - §Phase 7 「External gates」 줄: 「보호책임자 값·U3·U5·U7」을 D-28 목록으로 바꿉니다(앱 작업 묶음 D-07과 재기준, 콘솔 필수/선택 값, 네이버클라우드 확인, 관리적 조치 답, 법적 구분 확인, 시행일).
    - §External Gates 표: U3 행은 「보호책임자는 대표자로 결정. 사실 대조는 내부관리계획 판단에 쓰임」, U5 행은 「결정됨(앱 그대로 적음)」, U7 행은 「앱 반영됨(`e30e1727`)」으로 고칩니다. 「Phase 7 앱 작업 묶음 (D-07 ①②③)」 행을 더하고(사용자(앱), Phase 7 커밋), P1은 prod 전제로 닫혔다고 적습니다(결정 목록 「한눈에 보기」 아래 주석에 따르면 P1은 이 표에 행이 없음).
  - **두 `CLAUDE.md`(방침 표와 Pages 표):** 처리방침의 `noindex`·임시 표시 해제, 포인트·굿즈 제거, 지원 이메일 반영, D-16·D-17·D-19 보관·시행 규칙. `.claude/CLAUDE.md`의 GSD 생성 구간은 원본(`.planning/codebase/CONVENTIONS.md` 등)을 고친 뒤 다시 만듭니다.
  - **`.planning/PROJECT.md` Key Decisions**

### Claude's Discretion
- 조항 제목과 문장 표현, 범주 이름, `description` 문구. 사실은 재기준한 데이터 목록 범위 안에서만 씁니다.
- 목차(D-21)를 어떤 마크업으로 둘지. 예: 최상위 `ul` 허용을 규칙에 더하기, 또는 번호 없는 목차용 `section`. 규칙을 바꾸면 `_includes/css/legal.css`(규칙과 머리 주석), `.planning/codebase/CONVENTIONS.md`, `CLAUDE.md`를 같은 단계에서 함께 고칩니다. `legal.css` 출력을 바꿀 때 Phase 6이 미룬 「소개 문단」 머리 주석 줄도 함께 더합니다. 이 변경은 법적 레이아웃 네 페이지의 출력을 바꾸므로 내용 커밋과 분리합니다.
- 앵커 이름(D-22 예시 범위 안)과 조항 안 표의 열 구성. 처리 위탁 표와 국외 이전 표를 하나로 합칠지 나눌지도 재량입니다.
- 제공자별 수신 항목 표(PRIV-10)를 어느 조항 안에 둘지.
- 「서비스에서의 삭제」와 「백업·외부 서비스 기록에서의 제거」를 나눠 쓰는 기간 표현(Phase 6과 같게).
- `scripts/check-site.sh` 보강. 예: 6번(출시 범위 밖 기능 이름)을 처리방침 출력에도 적용, 처리방침에 `noindex`·임시 표시 없음, 보호책임자·mailto 있음. Phase 4·6처럼 별도 build 커밋으로, 재작성 커밋의 라이브 확인 뒤에 넣습니다.
- 화면 확인 방식. 이전 단계처럼 Playwright(Chromium·WebKit, 375px·넓은 폭, 스크래치 경로, pnpm)를 씁니다. 표가 처음 대량으로 들어가므로 IN-01(`th` nowrap이 `tbody` 행 머리에도 걸림, `03-REVIEW.md`)을 다시 봅니다.

### 사용자 확인 (UAT) 항목
- Phase 3에서 넘어온 실기기 확인: 실제 처리 위탁·국외 이전 표가 들어온 뒤, 실기기 iOS Safari와 VoiceOver 음성으로 표 읽기·Tab 도달·스크롤 그림자를 사용자가 확인합니다(STATE Blockers 「Phase 3에서 넘어온 것」). Playwright로 대신하지 않습니다.
- 커밋 세부 단위. 내용 변경 커밋에 구조·시각 변경을 섞지 않습니다.

### 연구 단계가 확인할 것

결정을 바꾸지 않고, 결정을 문장으로 옮길 때 필요한 사실입니다. 앱 코드는 `~/dv/woody/running_pencil` 기준이고, D-07 뒤 재기준한 HEAD로 봅니다.

**법령·지침 원문 (ROADMAP Research flag)**
1. 개인정보위 「개인정보 처리방침 작성지침」의 최신판을 확인합니다. 로드맵은 「2026.4 개정」이라고 적었지만 이번 논의의 검색에서는 2025.4판이 최신으로 나왔습니다. 표준 목차 순서(D-20), 필수·권장 구분, 소상공인 예시, 국외 이전 기재 예시(D-12), 보호책임자 기재 꼴(D-02)을 가져옵니다.
2. 개인정보 보호법 **2026-09-08 일부개정(시행 2027-03-09)**이 처리방침 기재 사항(제30조, 시행령 제31조)이나 국외 이전(제28조의8)을 바꾸는지 확인합니다.
3. 처리 근거 표기: 항목마다 동의(제15조①1호)인지 계약 이행(제15조①4호 등)인지 작성지침이 어떻게 쓰라고 하는지 확인하고, 이 앱의 항목별 근거를 제안합니다. 계획에서 사용자 확인을 받습니다(D-28 ⑤).
4. 열람 처리 기한(시행령 제41조)과 정정·삭제·처리정지 기한을 원문으로 확인합니다. 삭제 10일(Phase 6 D-29)과 맞춥니다.
5. 시행령 제32조: 소상공인이 아닐 때 대표자를 보호책임자로 지정할 수 있는지 확인합니다(D-01).
6. 국외 이전: 제28조의8①의 근거 가운데 「계약 이행을 위한 처리위탁·보관」의 공개 요건, 다섯 가지 사항의 기재 꼴, 거부 방법·효과 문장(D-15)
7. 마케팅 수신 동의에 따르는 의무(정보통신망법 제50조 등)와 발송 기능이 없을 때의 목적 문장(D-08)
8. 「개인정보의 안전성 확보조치 기준」 고시(2025-10-31 시행) 원문: 내부관리계획 생략 요건, 처리방침에 적을 조치의 꼴(D-26·D-27)
9. 처리방침 변경 때 사전 공지에 관한 법령·지침 기준(D-19)

**공식 문서**
10. Meta 자동 이벤트·광고 ID 끄기 설정의 iOS 쪽 키와 대시보드 토글(D-07 ①)
11. Google 데이터센터 위치 공식 페이지 URL과 Firebase 서비스별 처리 위치(D-12)
12. NCP(지도 SDK, Geocoding·Reverse Geocoding, NAVER API HUB 지역검색)의 처리 위치·전송 항목·보유 기간(D-14)
13. Google 계정 이용자 데이터 정책: Google user data 사용 공개 요건(성공 기준 3. PRIV-10 표가 맞춰야 할 문장)

**앱 코드**
14. 데이터 목록 재확인 규칙에 따라 `git diff 92e986c3..HEAD`를 근거 경로 전체로 다시 봅니다. 앱의 새 폴더 `tools/course-editor/`(데스크톱 웹 코스 에디터)는 운영자 Mac의 localhost에서만 돌고 이용자 데이터를 처리하지 않는 것으로 보였습니다(논의 중 README 확인). 처리방침 범위 밖인지 다시 확인합니다.
15. 구간 B의 Google·Apple·Facebook 회원번호(`linkedProviders`·`identity_index`에는 있음)와 Google 로그인의 기본 범위(PRIV-10)
16. 14세 확인 행이 모든 가입 경로(소셜 여섯 곳, 이메일)에서 보이는지
17. D-26 기술적 조치의 근거 경로
18. 「검수 대기」 낱말(Phase 6 06-07 인계): 앱에 실제로 있는 상태인지 확인하고, 처리방침에서 쓸지 정합니다(D-39는 앞으로 생길 상태라고 적음)

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### 단계 범위와 요구사항
- `.planning/ROADMAP.md` §Phase 7 — Goal, 성공 기준 1~6, Depends on(Phase 5·6), External gates(U3·U5·U7), Research flag(작성지침·국외 이전·열람 기한), Notes(U14, 위치약관 링크는 Phase 8)
- `.planning/ROADMAP.md` §Ground Rules, §External Gates — 커밋 규칙, 게이트 정본
- `.planning/REQUIREMENTS.md` — PRIV-01~PRIV-11, BIZ-06 원문. Out of Scope(자리표시 금지, `robots.txt` 차단 금지)

### 사실의 정본
- `.planning/baseline/DATA-INVENTORY.md` — 구간 A(계정·이메일·익명), B(제공자별 수신 항목, PRIV-10 원본), C(위치·기록·코스·뱃지, 「위치를 읽는 세 시점」), D(외부 요청: 경로 스냅, 장소 검색, 네이버 지도 SDK, 연결 끊기, Cloud Functions 로그), E(FCM·Analytics·Crashlytics·App Check·Remote Config·기기 안 설정·Facebook SDK), F(`rate_limits`·`mail`), G(탈퇴 때 지워지는 것과 남는 것), H(리전·보존 기간), 「prod 전제 (Phase 6 D-42)」, 「확인할 것」, 「재확인 규칙」. 법적 본문은 이 목록의 사실만 씁니다.
- `.planning/baseline/DECISIONS.md` — U3·U5·U7·P1과 「조사에서 새로 나온 항목」 N1~N6. 이 단계가 고칩니다(D-29).
- `.planning/baseline/NAMES.md` — 서비스명, 운영사 표기, 지원 이메일의 정본. 값은 사이트 파일에만 둡니다.
- `.planning/baseline/URLS.md` — `/privacy-policy/` 행: Google OAuth 동의 화면에 이 문자열을 그대로 등록합니다. `/en/privacy-policy/` 행(Phase 9)
- `.planning/baseline/USER-TASKS.md` §작업 12 — 콘솔 동의항목 필수/선택, Analytics 보관 설정 확인 절차(D-28 ②)
- 앱 저장소(읽기만): `lib/features/onboarding/presentation/app_terms_confirmations.dart`(14세 확인 행), `lib/l10n/app_ko.arb`(`signupAgeConfirmation`, `termsMarketing`), `firestore.rules`(`termsShape`), `lib/core/router/auth_guard.dart`(Analytics·Crashlytics uid), `android/app/src/main/AndroidManifest.xml`·`ios/Runner/Info.plist`(Facebook SDK 설정), `docs/kit-fork.md`(prod 설정 목록), `docs/location-use-records.md`(확인자료)

### 이전 단계 결정
- `.planning/phases/06-data-deletion-rewrite/06-CONTEXT.md` — D-24(Analytics 최대 14개월), D-29(10일), D-33 ②(상한 약속 방식), D-38(「뱃지와 기록 모두 삭제」), D-39(「공개하지 않은 코스」), D-40(해시 7일 안), D-41(확인자료 6개월), D-42(prod 전제), Deferred(처리방침의 철회·파기 조항은 `#location`과 맞춤)
- `.planning/phases/06-data-deletion-rewrite/06-EVIDENCE.md` — 앱 사실 보고와 06-06·06-07·06-13이 넘긴 항목
- `.planning/phases/06-data-deletion-rewrite/06-REVIEW-DISPOSITION.md` — 점검 8번 등 open 항목(점검 보강 때 참고)
- `.planning/phases/05-business-info-support-contact/05-CONTEXT.md` — D-02(값을 `.planning/`에 쓰지 않음), D-13(앵커를 `section`에, 이름 고정), D-15(앱 화면에 보이는 정보만)
- `.planning/phases/03-tailwind-cdn-removal/03-CONTEXT.md`, `.planning/phases/03-tailwind-cdn-removal/03-REVIEW.md` — 표 감싸개·`nowrap` 머리 행의 유래, IN-01
- `.planning/PROJECT.md` §Constraints(Legal drafts), §Key Decisions

### 본문 규칙
- `.planning/codebase/CONVENTIONS.md` §「법적 본문 작성 규칙」(D-01~D-12), §「사실값 슬롯 (_data/company.yml)」 — 허용 요소, 표 감싸개, `.size > 0`·`| escape`·조사 규칙. 목차 마크업을 바꾸면 이 절도 고칩니다.
- `_includes/css/legal.css` 머리 주석 — 허용 요소 목록(출력에 인라인됨)

### 외부 문서 (연구 단계가 원문 확인)
- 개인정보보호위원회 「개인정보 처리방침 작성지침」: https://pipc.go.kr (자료 → 지침자료), 개인정보 포털 https://www.privacy.go.kr
- 개인정보 보호법·시행령(제15조, 제28조의8, 제30조, 제31조, 시행령 제31조·제32조·제41조), 개정 이력: https://www.law.go.kr/lsRvsDocListP.do?lsId=011357
- 「개인정보의 안전성 확보조치 기준」 고시(2025-10-31 시행): 국가법령정보센터
- 위치정보의 보호 및 이용 등에 관한 법률(확인자료, 철회 파기): 국가법령정보센터
- Firebase 개인정보·처리 위치·보존: https://firebase.google.com/support/privacy
- Meta Automatic App Event Logging: https://developers.facebook.com/docs/app-events/automatic-event-collection-detail , GDPR 가이드: https://developers.facebook.com/docs/app-events/gdpr-compliance
- Google 데이터센터 위치(연구가 공식 URL 확정), Google API Services User Data Policy(연구가 공식 URL 확정)
- 네이버클라우드 지도·검색 서비스 약관과 문서(연구가 공식 URL 확정)

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `data-deletion/index.html`: 같은 `legal` 레이아웃에서 `section id` 앵커, 맨 앞 소개 `<p>`, `figure` 표(「남는 데이터」), `support_email` 조건 감싸기와 `mailto:`를 쓰는 바로 그 패턴입니다. 처리방침의 철회·삭제 링크 대상(`#request`·`#location`)도 여기 있습니다.
- `support/index.html`: `{%- if site.data.company.support_email.size > 0 %}` 감싸기와 `| escape` 출력 패턴입니다.
- `_layouts/legal.html`: front matter `heading`, `updated`(값이 있을 때만 「최종 업데이트: …」, 30행), `noindex`(값이 있을 때만, 10행)를 처리합니다. `noindex` 해제는 front matter만 지우면 됩니다. 보관본(D-17)은 `noindex: true`를 다시 씁니다.
- `_includes/css/legal.css`: `.rp-doc` 아래 허용 요소 규칙과 넘칠 때 그림자가 생기는 표 감싸개가 있습니다. 목차 마크업(D-21)을 위해 규칙을 더할지만 정하면 됩니다.
- `_data/company.yml`: 키 `trade_name`·`representative`·`biz_reg_no`·`address`·`support_email`·`phone`·`store_developer_name`. `phone`은 빈 값입니다. 보호책임자는 `representative`를 씁니다(D-03).
- `_includes/footer.html`: 모든 페이지 푸터에 사업자 줄과 이메일 행이 이미 있습니다. 본문의 보호책임자·문의처는 이것과 별개로 BIZ-06을 채웁니다.

### Established Patterns
- 법적 본문은 HTML 원본이고 클래스 없는 허용 요소만 씁니다. Markdown으로 바꾸지 않습니다.
- `{%-`는 `if`/`endif`에만 씁니다. include 태그는 0열에 혼자 둡니다.
- 순서는 사이트 커밋 → 승인 → 푸시 → 라이브 확인 → 문서 커밋입니다(Phase 4·5·6). 푸시는 SHA마다 사용자 승인을 받습니다.
- 앱 작업을 기다리는 단계는 blocking 사용자 체크포인트로 두고, 끝나면 데이터 목록을 재기준한 뒤 원고를 확정합니다(Phase 6 06-03·06-04).
- `scripts/check-site.sh`: `EXPECTED_TITLES`에 `privacy-policy/index.html|개인정보처리방침 - 러닝펜슬`이 있습니다. 6번(출시 범위 밖 기능 이름)은 지금 랜딩과 삭제 안내 출력만 봅니다. 8번은 삭제 안내 본문 점검입니다.

### Integration Points
- `privacy-policy/index.html`: 지금 본문은 여섯 조항(수집 항목, 이용 목적, 위치정보, 보유 기간, 제3자 제공·위탁, 사용자 권리)입니다. 포인트·코스북·굿즈·배송지 문장, `noindex: true`, `updated: "2026년 10월 31일"`, 「임시 게시본」 `<footer>`가 있습니다. 전부 바뀝니다.
- 보관본 폴더 `privacy-policy/<시행일>/index.html`(D-16)은 첫 개정 때 생깁니다. 이번 단계에서는 규칙만 정하고 폴더는 만들지 않습니다(D-18).
- 이후 단계: Phase 8 약관·위치약관이 처리방침과 위치약관 링크를 서로 겁니다. Phase 9 `/en/privacy-policy/`가 같은 앵커(D-22)를 씁니다. Phase 10은 이 URL을 Google OAuth 동의 화면(문자열 그대로)과 스토어·제공자 콘솔에 등록합니다.

</code_context>

<specifics>
## Specific Ideas

- 맨 위 모양(사용자 선택):
  ```
  PRIVACY POLICY
  개인정보처리방침
  최종 업데이트: 2026년 ○○월 ○○일

  {운영 회사}(이하 "회사")은 러닝펜슬 앱 … 개인정보를 어떻게 처리하는지 안내합니다.

  목차
    1. 처리하는 개인정보 항목   → #items
    2. 처리 목적                → #purpose
    …
  ```
  (조항 이름과 순서는 연구가 작성지침에서 가져옴. 예시일 뿐입니다)
- 보호책임자 줄 모양: 「개인정보 보호책임자: {{ representative }} (대표) · 연락처: {{ support_email }}」, `phone`이 있으면 같은 줄에 전화
- 보관본 맨 위 안내 모양: 「이 문서는 2026년 ○월 ○일부터 2027년 ○월 ○일까지 적용된 이전 버전입니다. 현행 개인정보처리방침 →」

</specifics>

<deferred>
## Deferred Ideas

- **앱 작업 묶음 D-07** (앱 저장소): Facebook 자동 이벤트·광고 ID 끄기, 분석·오류 보고 스위치, 마케팅 수신 스위치. 이 단계 커밋의 전제입니다.
- **마케팅 발송 기능** (앱 저장소, 나중): 발송을 시작할 때 처리방침 목적 문장과 수신 동의 관련 의무를 다시 봅니다(D-08).
- **이메일 가입 감추기** (앱 저장소, 선택): 감추면 처리방침에서 이메일·비밀번호 항목을 빼는 개정이 필요합니다(D-05). 결정 목록 U5의 네이버 검수 메모를 함께 봅니다.
- **위치정보관리책임자와 개인위치정보 수집 동의** (Phase 8): 위치약관이 다룹니다. Google 위치약관 예시는 위치정보관리책임자 연락처를 적고, 데이터 목록상 앱의 약관 동의 기록에는 위치정보 동의 키가 없습니다(`termsShape` 다섯 키). Phase 8 계획 전에 연구가 위치정보법(제18조 등) 원문으로 봅니다.
- **라벨링 아이콘과 「한눈에 보기」 요약** (나중): 허용 요소에 `img`가 필요합니다. 이번에는 목차 링크로 대신합니다(D-21).
- **변경 전·후 비교표** (첫 개정 때): 이전 버전 보관(D-16)과 함께 비교표를 낼지는 첫 개정 때 정합니다.
- **앱 탈퇴 대화상자 문구** (앱 저장소, Phase 6에서 넘어옴): 「이 계정과 모든 데이터는 영구 삭제됩니다」를 실제 동작(공개 코스는 남음)에 맞게 고칩니다.
- **영문판 `/en/privacy-policy/`**: Phase 9. 같은 앵커와 같은 보관 꼴을 씁니다.
- **콘솔 등록**: Google OAuth 동의 화면·스토어·제공자 콘솔의 처리방침 URL 등록은 Phase 10입니다.

</deferred>

---

*Phase: 07-privacy-policy-rewrite*
*Context gathered: 2026-11-27*
