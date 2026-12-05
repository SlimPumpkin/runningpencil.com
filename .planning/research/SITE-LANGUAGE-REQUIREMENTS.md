# 조사: 제공자·스토어가 웹사이트 페이지를 영어로 요구하는가 (2026-12-05)

공식 문서만 읽었다(로그인·제출 없음). 검색어에 프로젝트·회사 이름을 넣지 않았다. 핵심 인용 셋(Google 데모 영상 토글, Meta 화면 녹화, Apple Support URL·Notes)은 오케스트레이터가 원문을 다시 열어 확인했다.

## 결정 (2026-12-05, 사용자, Claude 권고 확신 중간)

Phase 9를 「영문판 4종」에서 「국문 페이지에 영문 서비스명·영문 법인명 표기」로 줄였다. 영문판 4종(I18N-01~04)은 출시 뒤나 언어 때문에 반려됐을 때로 미루고, v2 요구사항과 ROADMAP 백로그 999.2에 두었다. 반영한 곳(quick 261205-p11): 두 `CLAUDE.md`의 방침 구간(「한국어 + 영어 제공」·「영문 서비스명」 행, 보관 규칙과 앵커 규칙의 영문판 언급)과 루트 `CLAUDE.md`의 Content language, `.planning/PROJECT.md`(Active·Out of Scope·Constraints·Key Decisions), `.planning/ROADMAP.md`(Phase 9·Phase 10·백로그 999.2), `.planning/REQUIREMENTS.md`(NAME-01~03, v2 I18N-01~04), 기준 문서(URL 대장 `/en/` 행, 이름 표, 결정 목록, 사용자 작업 절차서), 원본 맵(`.planning/codebase/CONVENTIONS.md`·`TESTING.md`).

## 결과 요약

| 제공자 | 웹페이지 언어 요구 | 영어가 나오는 곳 (웹페이지 아님) |
|---|---|---|
| Google OAuth 브랜드 확인 | 없음(「easy to understand」만) | 민감·제한 범위 심사의 데모 영상 동의 화면 언어 토글. Sign in with Google은 브랜드 확인만이라 해당 없음 |
| Google Play | 없음 | 심사자용 앱 로그인 정보는 영어 |
| Meta | 없음 | App Review 화면 녹화의 앱 UI 영어 권장(아니면 캡션·툴팁) |
| LINE | 없음(공개 문서) | 이메일 권한 신청의 「申請条件」 원문은 콘솔 안에서만 보임(미확인) |
| Apple | 없음 | Privacy Policy URL·Support URL·Marketing URL은 언어별로 넣을 수 있음(선택). 심사 메모는 any language |
| 카카오 | 없음 | 카카오싱크 간편가입을 쓸 때만 콘솔 약관 제목 칸에 영문 제목(영문 약관 페이지는 없어도 됨) |
| 네이버 | 없음 | 네이버 로그인 플러스를 쓸 때만 콘솔 약관 제목 칸에 영문명 |

## 언어 대신 걸리는 요건

- Google 동의 화면 앱 이름 = 홈페이지에 보이는 이름. "we require that your application name on the OAuth consent screen match that on your verification submission." (support.google.com/cloud/answer/13804963)
- Google: 홈페이지는 소유 확인된 도메인, 처리방침 링크가 동의 화면 링크와 같아야 함, 홈페이지 URL은 "static and cannot redirect" (13807376, 15549049, 13464321).
- Play: "The entity (for example, developer, company) named in the app's Google Play store listing must appear in the privacy policy or the app must be named in the privacy policy." (support.google.com/googleplay/android-developer/answer/10144311). 삭제 페이지는 "reference the app or developer name (that is, as it appears on your store listing in Google Play)" (13327111).
- Play 처리방침 URL과 삭제 URL은 앱마다 하나(9859455, 10787469). Google 동의 화면도 링크 하나. → 두 곳에는 국문 URL이 들어감.

## 주요 인용과 출처 (접속 2026-12-05)

### Google
- 홈페이지: "Your home page submission must be easy to access, easy to understand, and relevant to the app you have submitted for verification." (support.google.com/cloud/answer/13807376)
- 처리방침: "Your privacy policy must be easy to access, easy to understand, and relevant to the app…" (13806988)
- 데모 영상: "ensure the language setting on the bottom-left corner of the consent screen is toggled to "English"" (13464321, 13804565) — Sensitive and Restricted Scope Requirements 항목
- "Sign in with Google does not request sensitive and restricted scopes … you must submit your application for brand verification." (developers.google.com/identity/verification/authentication-policy-compliance, Last updated 2026-11-18)
- Play: "Your sign-in details must be provided in English." (support.google.com/googleplay/android-developer/answer/15748846)
- Play 처리방침: "available on an active, publicly accessible and non-geofenced URL (no PDFs) and is non-editable" (10144311)
- [비공식] discuss.google.dev 스레드 386125: 한국어 사이트가 이름 통일·og:site_name·소개 페이지 등록 뒤 2026-08-01 승인됐다는 글(승인 뒤 언어는 불명)

### Meta
- 화면 녹화: "If possible, please set the app UI language to English before recording the screen recording." / "If your app is not available in English … please provide captions and tool-tips" (developers.facebook.com/docs/app-review/submission-guide/screen-recordings)
- Platform Terms 4.a·4.b(Last updated February 3, 2026): 처리방침 URL은 "active, publicly available, easily accessible (including by our crawlers), and non-geoblocked", 언어 언급 없음
- Basic Settings의 Privacy Policy URL·Terms of Service URL·User Data Deletion URL: 언어 언급 없음
- Facebook Login 개요: `public_profile`, `email`은 App Review 없이 요청 가능. Consumer 앱은 Live mode에서 Advanced Access 필요 → 실제 대시보드 앱 유형에서 확인할 것

### LINE
- Getting started with LINE Login: 처리방침 URL은 "Required if your provider is a certified provider.", 이용약관 URL은 선택. 언어 언급 없음
- 이메일 권한: "Agree to the terms and upload a screenshot of the screen that explains that you're collecting the user's email address and what you're using it for." (developers.line.biz/en/docs/line-login/integrate-line-login/)
- LINE User Data Policy(2023-10-01), Developers Agreement: 언어 요구 없음

### Apple
- App Store Review Guidelines(Last Updated October 16, 2026): 웹페이지 언어 문장 없음(2.4.5(ix)는 Mac 앱 번들 조건)
- "You can localize the privacy policy URLs and text in all of the languages your app is available in." (developer.apple.com/help/app-store-connect/manage-app-information/manage-app-privacy/)
- Support URL: "This property is required and can be localized." Notes: "You can write notes in any language." (…/reference/app-information/platform-version-information/)

### 카카오·네이버
- 카카오 동의항목 심사: "개인정보 처리방침에는 수집 목적, 수집 항목, 수집 조건(필수/선택)을 명시해야 합니다." / 카카오싱크 간편가입 약관 제목: "한국어, 영어 모두 입력 필요" (developers.kakao.com/docs/ko/kakaologin/prerequisite)
- 네이버 사전 검수 가이드: 언어 언급 없음, 처리방침 요구 문장도 없음 (developers.naver.com/docs/login/verify/verify.md). 로그인 플러스 약관 제목(영문명) (devguide.md 5.2.1.3)

## 남은 불확실성

- 문서에 없다는 것 ≠ 실제 심사자(특히 Meta·LINE)가 한국어 페이지를 받아들임
- LINE 이메일 권한 신청 조건 원문, Meta 앱 유형·App Review 필요 여부는 콘솔 화면에서만 확인 가능
- 콘솔에 영문 이름을 쓰면 국문 페이지에 같은 영문 글자가 보여야 함(Google·Play) → 새 Phase 9의 일
