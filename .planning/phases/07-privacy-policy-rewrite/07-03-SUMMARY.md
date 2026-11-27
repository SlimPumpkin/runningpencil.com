---
phase: 07-privacy-policy-rewrite
plan: 03
subsystem: planning-docs
tags: [data-inventory, privacy-policy, firebase-auth, google-analytics, security-measures]
status: complete

# Dependency graph
requires:
  - phase: 07-privacy-policy-rewrite
    provides: "07-02의 DEC_SHA(결정 목록 U7·P1 정정), 07-01의 공통 규칙과 스크래치 $W/lib.sh의 vals"
provides:
  - "데이터 목록 구간 B: Google·Apple·Facebook 행에 회원번호(Firebase Authentication 연결된 제공자 정보 providerData)와 로그인 줄 근거. 여섯 제공자 모두 회원번호가 있다는 정정 글머리 (INV_A_SHA=f17171eeb4d3)"
  - "구간 C 코스 행·구간 G 공개하지 않은 코스 행: 앱의 공개 범위 값 private·public과 public이 아닌 값(pending·값 없음). 옛 상태 이름 0곳"
  - "구간 A U7 글머리(가입 때 만 14세 이상 필수 체크, 저장하지 않음), prod 전제 절의 「Phase 7 D-11에 따른 추가 전제」(서울 리전), 구간 C 위치정보관리책임자·개인위치정보 제3자 제공과 통보 없음(D-30)"
  - "구간 E Analytics 행: 공식 문서의 자동 수집 이벤트, 기본 매개변수, 사용자 차원, 앱 인스턴스 ID, 나이·성별·관심분야의 D-32 조건. 구간 H Firebase Authentication 처리 항목에 사용자 에이전트와 보존 문장 원문 (INV_B_SHA=dbb932ae352f)"
  - "새 구간 「I. 안전성 확보 조치」 기술적 조치 여덟 행(전송 구간 보호 포함, TLS_SRC=doc) (INV_C_SHA=4dfae0811fc1)"
  - "07-EVIDENCE.md `## 07-03 정정 A`·`정정 B`·`정정 C`·`보충` 구간과 SRC 줄"
  - "데이터 목록 「확인할 것」 표에 새 미확인 세 행(사용자 에이전트 보존, Firestore·Storage App Check 강제, 비밀번호 보관 방식) (INV_FIX_SHA=2d91b42970fc)"
affects: [07-04, 07-05, 07-07, 07-08, 07-09, 07-11]

# Actuals (#2632)
actuals:
  tokens: 5105     # chars/4: 데이터 목록 추가 줄 13753자 + EVIDENCE 추가 줄 6667자(SUMMARY 직전 기준). SUMMARY 제외
  tasks: 3
  commits: 3       # 측정값: git rev-list --count plan_head_before..HEAD (task 커밋 셋). 이 SUMMARY·EVIDENCE 문서 커밋과 STATE·ROADMAP 기록 커밋은 그 뒤
plan_head_before: 748f2c10fb60dfd9f3559226a05425d6f52d3b7e
plan_head_after: 4dfae0811fc1f40b5c8177dadcb49cafc8e385bd

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "데이터 목록 정정은 사실마다 기준 앱 커밋의 경로:행이나 공식 문서 URL·조회일을 EVIDENCE의 `SRC` 줄로 남기고, 확인하지 못한 부분은 「확인하지 않음」·「미확인」으로 행 안에 적는다"
    - "공식 문서의 일반 목록(이벤트·처리 항목)을 옮길 때는 이 앱에 닿는 조건(기능·SDK 유무)을 같은 칸에 나눠 적어, 처리방침이 앱에 없는 항목을 옮겨 쓰지 않게 한다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-03-SUMMARY.md
  modified:
    - .planning/baseline/DATA-INVENTORY.md
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "구간 I 전송 구간 보호 행의 처리방침 표현을 계획 글 「인터넷 구간의 송수신은 HTTPS로 암호화」에서 「앱과 서버(Firebase) 사이, 서버와 외부 API 사이의 송수신은 HTTPS로 암호화」로 좁혔다. Firebase 문서 문장은 Firebase 서비스만 말하고, 앱이 Firebase 밖(네이버 지도 SDK, 로그인 제공자 SDK)과 주고받는 구간은 근거가 없다"
  - "Analytics 나이·성별·관심분야는 문서 문장(iOS는 IDFA 필요, Google 신호를 켜면 더 많은 데이터)대로 적었다. 계획 글의 「광고 ID·Google 신호에 기댐」 가운데 Android 광고 ID 의존은 문서에 문장이 없다. D-32 처리 조건(광고 ID 끔 + Google 신호 꺼짐 확인 뒤 처리방침에서 뺌)은 그대로다"
  - "Firebase Authentication 보존 문장은 사용자 에이전트를 이름으로 대지 않아 보존 기간을 정하지 않았다(NOTE ua-retention unclear, 07-05 요청서가 다룸)"
  - "요구사항 PRIV-01·02·05·09·10은 완료 처리하지 않았다. 데이터 목록만 고친 계획이고 requirements.ready-ids가 다섯 개 모두 blocked(뒤 계획도 선언)"

patterns-established:
  - "07-04 처리방침 원고는 구간 I의 「처리방침에 쓰는 표현」 칸 글을 그대로 쓰고, 관리적·물리적 행은 07-07이 더한 뒤에만 쓴다"
  - "PRIV-10 표와 07-11 삭제 안내 보정은 구간 B 표(여섯 제공자 모두 회원번호)를 원본으로 쓴다"

requirements-completed: []

coverage:
  - id: D1
    description: "구간 B 회원번호, 코스 공개 범위 낱말, U7 14세 확인, D-11 prod 리전 전제, 위치정보관리책임자·제3자 제공 없음을 기준 앱 커밋 근거와 함께 넣은 데이터 목록 단독 문서 커밋"
    requirement: "PRIV-10"
    verification:
      - kind: other
        ref: "07-03-PLAN.md Task 1 <verify> (bash 임시 파일로 실행, tracer 확인으로 한 번 더, Task 3 뒤 다시 실행, 모두 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "구간 E Analytics 자동 수집 항목(공식 문서 두 편)과 구간 H Firebase Authentication 사용자 에이전트·보존 원문을 넣은 데이터 목록 단독 문서 커밋"
    requirement: "PRIV-01"
    verification:
      - kind: other
        ref: "07-03-PLAN.md Task 2 <verify> (bash 임시 파일로 실행, Task 3 뒤 다시 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "새 구간 「I. 안전성 확보 조치」 기술적 조치 여덟 행(해시 행은 「변환한 값」 표현만)을 넣은 데이터 목록 단독 문서 커밋"
    requirement: "PRIV-05"
    verification:
      - kind: other
        ref: "07-03-PLAN.md Task 3 <verify> (bash 임시 파일로 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D4
    description: "구간 I 「처리방침에 쓰는 표현」 칸과 Analytics 항목 목록이 처리방침 원고에 옮기기에 알맞은 수위·범위인지(전송 구간 표현을 좁힌 것, 조건부 이벤트를 나눈 것 포함)"
    verification: []
    human_judgment: true
    rationale: "표현 수위와 법적 문구의 적절성은 grep으로 판정할 수 없다. 07-09 원고 승인에서 사용자가 본문과 함께 본다"

duration: 약 6분 (기록 시작 기준. 시작 전 읽기·문서 조회 제외)
completed: 2026-11-28
---

# Phase 7 Plan 03: 데이터 목록 게이트 전 정정 Summary

**기준 앱 커밋 `92e986c3`과 공식 문서(Firebase Admin UserInfo, GA4 자동 수집 이벤트·사용자 차원, Privacy and Security in Firebase)로 데이터 목록에 구간 B 회원번호, 코스 공개 범위 값, U7 14세 확인, D-11 서울 리전 전제, 위치정보관리책임자, Analytics 자동 수집 항목, Firebase Authentication 사용자 에이전트, 새 구간 「I. 안전성 확보 조치」(기술적 여덟 행)를 넣은 데이터 목록 단독 문서 커밋 셋**

## Performance

- **Duration:** 약 6분 (기록 시작 2026-11-27T15:14:30Z 기준. 그 전의 계획·문서·앱 코드 읽기 제외)
- **Started:** 2026-11-27T15:14:30Z
- **Completed:** 2026-11-27T15:22Z 무렵 (KST 2026-11-28)
- **Tasks:** 3
- **Files modified:** 2 (+ 이 SUMMARY)

## Accomplishments

- 구간 B: Google·Apple·Facebook 행에 「회원번호(제공자 고유 ID, Firebase Authentication `providerData`)」와 세 제공자의 Firebase 자격 증명 로그인·익명 연결 줄을 근거로 더했다. 표 아래 정정 글머리로 여섯 제공자 모두 회원번호가 있다고 적었다(PRIV-10 표와 07-11 삭제 안내 보정의 원본).
- 구간 C·G: 공개하지 않은 코스의 괄호를 앱의 공개 범위 값(`private`·`public`)과 탈퇴 정리가 지우는 「`public`이 아닌 값」(`pending`·값 없음)으로 바꾸고 `course_visibility.dart`·`firestore_limits.dart`·`firestore.rules` 주석을 근거로 더했다. 옛 상태 이름은 0곳이다.
- 구간 A: 가입 때 만 14세 이상 필수 체크(저장하지 않음), 모든 가입 경로가 이 화면을 거친다는 라우터 근거, 익명 승격 경계를 한 글머리로 적었다.
- prod 전제 절: 「Phase 7 D-11에 따른 추가 전제」(prod·stg 서울 리전)를 06-06 맺음 문단 뒤에 더했다. 번호 다섯은 그대로다.
- 구간 C: 위치정보관리책임자(대표자, 키 이름만)와 개인위치정보 제3자 제공·통보 없음(D-30)을 적고, 네이버 지도 SDK 전송 항목이 미확인이라는 단서를 붙였다.
- 구간 E: Analytics 행의 미확인 문장을 지우고 문서의 앱 자동 수집 이벤트(`first_open`, `session_start` 등), 기본 매개변수, 사용자 차원(IP로 추정한 지역 포함), 앱 인스턴스 ID를 적었다. 광고·인앱 결제·Dynamic Links·In-App Messaging 조건 이벤트는 따로 묶고 그 SDK가 `pubspec.yaml` 직접 의존성에 없다고 적었다.
- 구간 H: 「Firebase Authentication 처리 항목과 보존」 행에 사용자 에이전트와 보존 문장 영어 원문을 넣었다.
- 새 구간 I: 본인만 접근, 서버 전용 컬렉션 차단, App Check(callable 22곳 모두), 운영자 권한, IP·이메일 해시(「변환한 값」), 라우터 접속 기록 가림, 비밀번호 보관, 전송 구간 보호(공식 문서) 여덟 행.

## Task Commits

1. **Task 1: 구간 B 회원번호·코스 공개 범위·U7·D-11 전제·위치정보관리책임자** - `f17171eeb4d3` (docs)
2. **Task 2: Analytics 자동 수집 항목·Authentication 사용자 에이전트** - `dbb932ae352f` (docs)
3. **Task 3: 구간 I 안전성 확보 조치(기술적)** - `4dfae0811fc1` (docs)

**Plan metadata:** `0c753a7fea98` (SUMMARY·EVIDENCE 문서 커밋), `cfb38c9` (STATE·ROADMAP 기록)

**보충:** `2d91b42970fc` (데이터 목록 보충: D-11 리전 문장, U7 줄 범위, 「미확인」 세 칸과 「확인할 것」 세 행), 이어지는 `docs(07-03)` 보충 커밋 (EVIDENCE `## 07-03 보충`, 이 SUMMARY)

세 커밋은 차례로 이어지고(`INV_A_SHA` → `INV_B_SHA` → `INV_C_SHA`) 모두 `.planning/baseline/DATA-INVENTORY.md` 한 파일만 담는다. 커밋 전마다 작업 트리 `scripts/check-site.sh` 통과, staged diff 값 누출 0건, 커밋 뒤 `OK site-clean 07-03-t<n>`을 기록했다.

## Tracer 확인

Task 1은 `type="tracer"`다. `human_verify_mode`가 end-of-phase이고 verify가 자동 판정뿐이라, Task 1 verify를 bash로 다시 돌려 exit 0을 확인한 뒤 checkpoint 없이 Task 2로 넘어갔다(07-01·07-02와 같은 처리).

## Files Created/Modified

- `.planning/baseline/DATA-INVENTORY.md` - 구간 A·B·C·E·G·H, prod 전제 절, 새 구간 I, 「근거로 삼은 경로」 세 줄(`app_terms_confirmations.dart`, `course_visibility.dart`, `firestore_limits.dart`)
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - `## 07-03 정정 A`·`B`·`C`·`보충` 구간, 표식 `INV_FIX_SHA`, 표식 `INV_A_SHA`·`INV_B_SHA`·`INV_C_SHA`·`TLS_SRC=doc`, SRC 줄, 판정 줄, `NOTE ua-retention unclear`

## Decisions Made

- 전송 구간 보호 행은 공식 문서 문장(「Firebase services encrypt data in transit using HTTPS」)이 있어 넣었고(`TLS_SRC=doc`), 서버 함수의 바깥 호출은 코드의 `https://` 주소와 머리 주석으로 따로 근거를 댔다. 처리방침 표현은 근거가 닿는 범위로 좁혔다.
- App Check 행은 callable 함수만 사실로 적고 Firestore·Storage 강제 여부는 콘솔 설정이라 「확인하지 않음」으로 적었다.
- 위치정보관리책임자는 앱 코드 사실이 아니라 사용자 결정(D-30)이라 EVIDENCE에 결정 근거로 적고 값 없이 키 이름만 썼다.
- 요구사항 다섯은 완료 처리하지 않았다(ready-ids 모두 blocked).

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] 구간 B 정정 글머리 날짜**
- **Found during:** Task 1
- **Issue:** 계획 글은 「Phase 7 정정 (2026-11-27)」인데 실제 작업일은 2026-11-28(KST)이다.
- **Fix:** 글머리 날짜를 2026-11-28로 적었다.
- **Files modified:** `.planning/baseline/DATA-INVENTORY.md`
- **Committed in:** `f17171eeb4d3`

**2. [Rule 2 - Missing Critical] 제3자 제공 글머리의 미확인 단서**
- **Found during:** Task 1
- **Issue:** 「개인위치정보를 제3자에게 제공하지 않는다」는 D-30 결정이고, 앱 코드로 본 것은 서버 저장과 경로 스냅 범위뿐이다. 네이버 지도 SDK가 보내는 항목은 구간 D에서 미확인이다.
- **Fix:** 글머리 끝에 「네이버 지도 SDK가 보내는 항목은 따로 미확인(구간 D, U8)」을 붙였다. 「Firestore의 `runs/{runId}.path`에만 저장」으로 저장 위치를 구체적으로 적었다(계획 글 「회사 서버에만」).
- **Committed in:** `f17171eeb4d3`

**3. [Rule 2 - Missing Critical] Analytics 조건부 이벤트 구분과 나이·성별·관심분야 문장**
- **Found during:** Task 2
- **Issue:** 문서의 자동 수집 이벤트 표에는 광고·인앱 결제·Dynamic Links·In-App Messaging을 써야 생기는 이벤트가 섞여 있고, 나이·성별·관심분야의 Android 광고 ID 의존은 문서에 문장이 없다.
- **Fix:** 조건부 이벤트를 따로 묶고 그 SDK가 `pubspec.yaml` 직접 의존성에 없다고 적었다. 세 차원은 문서 문장대로 적고 D-32 처리 조건은 계획 글 그대로 두었다. 차이를 EVIDENCE `정정 B`에 적었다.
- **Committed in:** `dbb932ae352f`

**4. [Rule 2 - Missing Critical] 구간 H 행 범위**
- **Found during:** Task 2
- **Issue:** 기존 「Firebase Authentication 보존」 행에는 처리 항목 칸이 없고, 문서의 처리 항목 표에는 이 앱과 무관한 전화번호가 있다.
- **Fix:** 행 이름을 「Firebase Authentication 처리 항목과 보존」으로 넓혀 사용자 에이전트·IP와 용도를 적고 전화번호는 옮기지 않았다. 다른 문서가 옛 행 이름을 가리키지 않음을 grep으로 확인했다.
- **Committed in:** `dbb932ae352f`

**5. [Rule 2 - Missing Critical] 전송 구간 보호 표현 범위**
- **Found during:** Task 3
- **Issue:** 계획 표현 「인터넷 구간의 송수신은 HTTPS로 암호화」는 근거(Firebase 서비스, 서버 함수의 바깥 호출)보다 넓다.
- **Fix:** 「앱과 서버(Firebase) 사이, 서버와 외부 API 사이의 송수신은 HTTPS로 암호화」로 좁히고 사실 칸에 넣지 않은 구간을 적었다.
- **Committed in:** `4dfae0811fc1`

**6. [Rule 1 - Bug] 완료 뒤 검토에서 찾은 D-11 글머리 오류와 미확인 표기 (보충 커밋)**
- **Found during:** SUMMARY 커밋 뒤 검토
- **Issue:** D-11 글머리 마지막 문장 「Firestore·Storage·라우터 VM 리전은 … 코드에 없다」가 읽지 않은 파일에 대한 단정이었고, 기준 커밋 `infra/router/deploy.sh:43`이 dev 라우터 zone을 적고 있어 틀렸다. U7 근거의 미러 호출 줄 범위가 한 줄 짧았다(596-600 → 601). 새로 생긴 모르는 칸 셋(사용자 에이전트 보존, Firestore·Storage App Check 강제, 비밀번호 보관 방식)이 「읽는 법」의 「미확인」 표기를 따르지 않았다. `정정 C`의 callable 수 판정 줄은 경로 필터로 빠진 파일을 손으로 더해 적은 줄이었다.
- **Fix:** 데이터 목록 한 파일 보충 커밋으로 문장을 코드에 맞추고, 줄 범위를 고치고, 세 칸을 「미확인」으로 적고 「확인할 것」 표에 세 행을 더했다. callable 수는 필터 없이 다시 돌려 찍힌 줄(22/22)을 EVIDENCE `## 07-03 보충`에 적었다. 이력 수정 없이 새 커밋으로 고쳤다.
- **Files modified:** `.planning/baseline/DATA-INVENTORY.md`, `07-EVIDENCE.md`, 이 SUMMARY
- **Committed in:** `2d91b42970fc` (데이터 목록), 이어지는 `docs(07-03)` 보충 커밋 (EVIDENCE·SUMMARY)

---

**Total deviations:** 6 auto-fixed (Rule 1 둘, Rule 2 넷).
**Impact on plan:** 모두 「확인하지 않은 사실을 적지 않는다」 금지 조항을 지키려는 정정이다. 범위를 넓히지 않았고 관리적·물리적 조치는 적지 않았다.

## Issues Encountered

- `git grep`에 `\b`와 `**` 경로 지정을 함께 쓴 첫 callable 집계가 0건으로 나와, 식을 단순하게 바꿔 다시 셌다(21곳 + 파일 이름에 test가 든 `send_test_push.ts` 1곳 = 22곳, 모두 `enforceAppCheck: true`).
- 셸 시각은 UTC 2026-11-27이지만 로컬(KST) 날짜는 2026-11-28이라 조회일은 2026-11-28로 적었다.

## User Setup Required

None - 외부 서비스 설정 없음.

## Next Phase Readiness

- 07-04 처리방침 원고가 쓸 데이터 목록 사실(구간 B 회원번호, Analytics 자동 수집 항목, 사용자 에이전트, 구간 I 기술적 조치, U7, 위치정보관리책임자)이 근거와 함께 있다.
- 열린 것: 사용자 에이전트 보존 기간(`NOTE ua-retention unclear`, 「확인할 것」 표, 07-05), 관리적·물리적 조치(07-06 ④ → 07-07), Google 로그인 기본 범위(미확인 그대로), 앱 작업 뒤 재기준(07-08).

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-28*

## Self-Check: PASSED

- 파일: `.planning/baseline/DATA-INVENTORY.md`, `07-EVIDENCE.md`, 이 SUMMARY 있음
- 커밋: `f17171eeb4d3`, `dbb932ae352f`, `4dfae0811fc1`, `0c753a7fea98`, `cfb38c9`, `2d91b42970fc` 모두 HEAD의 조상
- Task 1~3 verify exit 0 (보충 커밋 뒤에도 다시 확인), 데이터 목록 머리의 기준 앱 커밋 `92e986c3` 그대로
