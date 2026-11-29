---
phase: 07-privacy-policy-rewrite
plan: 08
subsystem: legal-docs
tags: [privacy-policy, data-inventory, firebase-analytics, crashlytics, facebook-sdk, idfa, jekyll]

requires:
  - phase: 07-privacy-policy-rewrite (07-07)
    provides: "앱 작업 보고 APP_WORK_HEAD=f2c86631410f, META_TOGGLE=off, MKT_NOTICE=added, D32_ANSWER=not-needed, 원고 DRAFT3_OBJ(표식 1만 남음)"
provides:
  - "D-07 ①~⑤가 앱 커밋 f2c86631의 코드에서 확인됨 (②는 사용자 결정 accept-sdk)"
  - "데이터 목록이 앱 커밋 f2c86631로 재기준됨 (REBASE7_SHA=e5ffd52789c1), 결정 목록 N1·N4·N5 앱 반영됨"
  - "처리방침이 쓸 메뉴 경로 APP_MENU_ANALYTICS·APP_MENU_MARKETING (ARB 글자 그대로)"
  - "AGE_GENDER=excluded"
  - "게이트 표식이 없는 원고 DRAFT4_OBJ=ae585c59ca65 (날짜 표식만 남음), PASS pp draft, PASS privacy"
affects: [07-09 원고 승인, 07-10 후보·푸시, Phase 8 약관, Phase 9 영문판]

actuals:
  tokens: 15000      # chars/4: 재기준 커밋 추가 줄 + EVIDENCE 추가 줄 + 원고 고친 줄 + 이 SUMMARY (대략)
  tasks: 3
  commits: 1         # 측정: git rev-list --count 0d7a29c19215..HEAD (SUMMARY 작성 때)
plan_head_before: 0d7a29c19215399ff9d67e659106e658596c31bc
plan_head_after: e5ffd52789c160e4cbdb9909cb461247fef52397

tech-stack:
  added: []
  patterns:
    - "재기준 행 번호는 옛 커밋의 인용 줄 묶음과 내용이 똑같은 줄 묶음을 새 커밋에서 찾아 바꾼다 (같은 줄이 둘이면 앞뒤 글로 고름)"
    - "메뉴 경로는 앱 ARB 값을 프로그램으로 이어 만들어 기록·원고에 넣는다 (가운뎃점·공백 글자 그대로)"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-08-SUMMARY.md
  modified:
    - .planning/baseline/DATA-INVENTORY.md
    - .planning/baseline/DECISIONS.md
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "앱 작업 ②의 「다음 실행에도 유지」는 앱이 다시 부르는 것이 아니라 SDK 유지로 충족한다 (사용자 결정 accept-sdk, 2026-11-30, 오케스트레이터가 의견이라고 밝힌 조건부 권고를 들은 뒤 사용자가 고름)"
  - "Crashlytics 끄기는 다음 실행부터 적용된다는 공식 문서 사실을 데이터 목록과 원고에 적고, 오류 보고가 즉시 멈춘다고 쓰지 않는다 (accept-sdk 권고의 조건)"
  - "AGE_GENDER=excluded: ④ OK와 마지막 G5_SIGNALS=off로 정해짐 (실행자가 고르지 않음)"

patterns-established:
  - "사용자 결정으로 충족한 앱 항목은 OK 줄 아래 *_BASIS 표식과 근거 문단을 두고, 앞 실행의 실패 판정은 줄 머리 FAIL 없이 글로 남긴다"

requirements-completed: [PRIV-01, PRIV-08]

coverage:
  - id: D1
    description: "D-07 ①~⑤ 앱 사실을 APP_WORK_HEAD 코드에서 확인 (iOS D-37 세 사실 포함), 메뉴 경로·AGE_GENDER 기록"
    requirement: PRIV-08
    verification:
      - kind: other
        ref: "07-08-PLAN.md Task 1 <automated> verify (exit 0)"
        status: pass
    human_judgment: true
    rationale: "② 충족은 코드 사실이 아니라 사용자 결정 accept-sdk와 SDK 공식 문서에 기댐. 검증자가 그 근거 기록을 사람 눈으로 봐야 함"
  - id: D2
    description: "데이터 목록 재기준 커밋 REBASE7_SHA (기준 앱 커밋, 앱 작업 행, D-37 문장, N1·N4·N5 앱 반영됨)"
    requirement: PRIV-01
    verification:
      - kind: other
        ref: "07-08-PLAN.md Task 2 <automated> verify (exit 0)"
        status: pass
    human_judgment: true
    rationale: "재기준 문장(Crashlytics 다음 실행 적용, Facebook 끔 표현)이 사실과 맞는지는 문장 판단이 필요함"
  - id: D3
    description: "게이트 표식 0인 원고 DRAFT4_OBJ, PASS pp draft, 두 엔진 × 두 폭 PASS privacy, 앵커 68줄"
    requirement: PRIV-08
    verification:
      - kind: other
        ref: "07-08-PLAN.md Task 3 <automated> verify (exit 0)"
        status: pass
      - kind: automated_ui
        ref: "$W/pw/p7-privacy.mjs http://127.0.0.1:4703 → PASS privacy, 캡처 $W/cap/draft4/"
        status: pass
    human_judgment: true
    rationale: "원고 문장(거부 방법에 더한 Crashlytics 시점 문장, 마케팅 철회 줄의 둘러보기 이용자 읽힘)은 07-09 원고 승인에서 사람이 봄"

duration: 56min
completed: 2026-11-30
status: complete
---

# Phase 7 Plan 08: 앱 작업 확인·데이터 목록 재기준·원고 마지막 표식 Summary

**앱 커밋 `f2c86631`에서 D-07 ①~⑤를 확인했다(②는 사용자 결정 `accept-sdk`로 SDK 유지 근거). 데이터 목록을 그 커밋으로 재기준했다(인용 41곳 중 34곳 행 번호 고침, N1·N4·N5 앱 반영됨). 처리방침 원고의 마지막 게이트 표식을 ARB 글자 메뉴 경로 「설정 → 개인정보 → 분석 · 오류 정보 보내기」·「설정 → 개인정보 → 마케팅 정보 수신」으로 채웠다(`PASS pp draft`, `PASS privacy`).**

## Performance

- **Duration:** 56 min (오케스트레이터 `state.begin-phase` 2026-11-29T20:49:41Z부터. 앞 실행이 Task 1을 읽기 전용으로 돌리고 결정 checkpoint에서 멈춘 시간 포함)
- **Started:** 2026-11-29T20:49:41Z
- **Completed:** 2026-11-29T21:45Z (2026-11-30 06:45 KST)
- **Tasks:** 3/3
- **Files modified:** 3 (+ SUMMARY 1). 사이트 파일은 고치지 않음 (원고는 저장소 밖 스크래치)

## Accomplishments

- **Task 1 (tracer):** `APP_WORK_HEAD`의 코드만 읽어 다섯 항목 모두 `OK app item …`이다. ① Facebook 네 키 false와 Meta 토글 끔(사용자 보고). ② 스위치·기본 켜짐·끄기 호출을 확인했다. 실행할 때 다시 부르지 않는 것은 사용자 결정 `accept-sdk`로 받았다. ③ `termsAccepted.marketing`만 바꾸고 규칙이 허용한다. ④ Android 광고 ID 끔, iOS `unreadable`(최소 15.6, `NSUserTracking` 0, ATT 0). ⑤ 「상세 보기」가 사이트 처리방침을 연다. 메뉴 경로 둘을 ARB 글자 그대로 기록했고 `AGE_GENDER=excluded`, `APP_FACTS=OK`이다. tracer 게이트(interactive, end-of-phase, automated only)는 verify를 다시 돌려 통과한 뒤 확장으로 넘어갔다.
- **Task 2:** 데이터 목록을 `f2c86631`로 재기준했다(`REBASE7_SHA=e5ffd52789c1`, 두 파일만).
  - 구간 E: Facebook 끔(D-06), Analytics·Crashlytics 끄기 메뉴(D-09), Analytics 광고 ID 끔과 D-37 문장, Crashlytics는 다음 실행부터 꺼짐(공식 문서), 연령·성별·관심분야 수집하지 않음.
  - 구간 A: 마케팅 수신 메뉴(D-08, 정식 회원만), 「상세 보기」(D-33).
  - 머리 기준 앱 커밋과 재기준 글, 새 근거 경로 여섯, 「확인할 것」 두 행.
  - 07-07에서 넘어온 사용자 말 「Kit rc.17 merge는 새 수집 없음」은 코드에서 확인했다(`handleAppLoginEvent` 본문 비어 있음).
- **Task 3:** 원고 표식 1 네 자리를 채웠다(D-32 자리 지움, 거부 방법, 마케팅 철회, 국외 이전 거부 문단). 시험 객체 `DRAFT4_OBJ=ae585c59ca65`(`refs/p7-scratch/07-08-draft4`)로 check-site 통과, `PASS pp draft`, 게이트 0·날짜 2, 두 엔진 × 두 폭 OK, 앵커 68줄, `PASS privacy`.

## Task Commits

1. **Task 1: 앱 작업 ①~⑤ 사실·메뉴 이름·D-32 판정** — 커밋 없음 (계획대로 기록은 `07-EVIDENCE.md`에 두고 계획 끝 문서 커밋에 넣음)
2. **Task 2: 데이터 목록 재기준과 결정 목록 N1·N4·N5** — `e5ffd52789c1` (docs)
3. **Task 3: 원고 표식 1 채우기와 판정** — 커밋 없음 (원고는 스크래치, 기록은 계획 끝 문서 커밋)

**Plan metadata:** SUMMARY·EVIDENCE 문서 커밋, 이어서 STATE·ROADMAP 커밋 (07-07과 같은 순서)

## Files Created/Modified

- `.planning/baseline/DATA-INVENTORY.md`: 기준 앱 커밋 `f2c86631`, 재기준 (Phase 7, D-10) 글, 구간 A·E 앱 작업 행, 행 번호 34곳, 근거 경로 여섯, 「확인할 것」 두 행
- `.planning/baseline/DECISIONS.md`: N1·N4·N5 「앱 반영됨 (앱 `f2c86631`)」
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md`: `## 07-08 앱 사실`, `## 07-08 재기준`, `## 07-08 원고`
- (저장소 밖) `$W/draft/privacy-policy.html`: 표식 1 채움. 고치기 전 원고는 `$W/draft-pre-07-08.html`

## Decisions Made

- **② 충족 근거 (사용자 결정 `accept-sdk`, 2026-11-30):** 앞 실행이 요청서 ②의 「그 값으로 다시 부른다」가 코드에 없다는 것을 보고 판정 실패로 멈췄다(결정 checkpoint, gate blocking-human). 오케스트레이터가 사실과 선택지(`app-fix`·`accept-sdk`·`hold`)를 보이고, 자기 의견이라고 밝힌 권고 「accept-sdk, 조건부」를 따로 붙였다. 사용자가 그것을 듣고 `accept-sdk`를 골랐다. 실행자는 고르지 않았다. 기록에서 ② OK 줄의 `persists`는 SDK 유지(공식 문서: Analytics Android·Apple 참조, Crashlytics Apple·Android 참조, FlutterFire 참조)에 근거한다. 코드 사실(기본 켜짐 `?? true`, 호출은 `change()` 안에만, 실행할 때 다시 부르지 않음, 기본값을 바꾸는 키 없음)은 그대로 적었다.
- **권고의 조건:** Crashlytics는 끈 실행 동안 켜진 채이고 다음 실행부터 꺼진다(Apple·Android 참조). 데이터 목록과 원고에 이대로 적고, 즉시 멈춘다고 쓰지 않았다. 앱 스위치 표시값과 SDK 안 유지 값이 따로 저장된다는 확신 낮은 점은 기록에만 두고 처리방침에는 쓰지 않았다.
- **`AGE_GENDER=excluded`:** ④가 OK이고 마지막 `G5_SIGNALS=off`다. 07-07 `D32_ANSWER=not-needed`와 맞는다.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - 사실 정확성] 원고 「거부 방법」에 Crashlytics 적용 시점 문장 추가**
- **Found during:** Task 3
- **Issue:** 계획의 꼴은 「앱 <APP_MENU_ANALYTICS>에서 끌 수 있다」까지다. 하지만 사용자가 받아들인 `accept-sdk` 권고의 조건은 오류 보고가 즉시 멈춘다고 읽히지 않게 사실대로 적는 것이다.
- **Fix:** 표식 1 자리 안에 「오류 보고(Firebase Crashlytics)는 끈 뒤 앱을 다음에 실행할 때부터 멈춥니다.」를 더했다. 근거는 데이터 목록 구간 E Crashlytics 행(`REBASE7_SHA`)과 공식 문서다. 그 밖의 문장은 바꾸지 않았다.
- **Files modified:** `$W/draft/privacy-policy.html` (저장소 밖), 기록 `07-EVIDENCE.md` `## 07-08 원고`
- **Verification:** `PASS pp draft`, `PASS privacy`, Task 3 verify exit 0
- **Committed in:** 원고는 커밋하지 않음(사이트 커밋은 07-10·07-11). 기록은 계획 끝 문서 커밋

**2. [Rule 2 - 사실 정확성] 데이터 목록에 계획이 짚지 않은 앱 작업 사실 더함**
- **Found during:** Task 2
- **Issue:** 재기준하면 `AW`의 사실 그대로여야 한다. 앱 작업이 기기 안 SharedPreferences 키(분석 스위치 값)를 더했다. 끄면 미전송 오류 보고를 지우고, 마케팅 스위치는 정식 회원에게만 보인다. 계획 action 2는 이것들을 짚지 않았다.
- **Fix:** 구간 E 「기기 안 설정」 행에 스위치 값(서버로 보내지 않음, D-13상 처리 항목 아님)을 더했다. Crashlytics 행에 미전송 보고 삭제를, 구간 A에 「정식 회원에게만 보임」을 더했다. 구간 I 끝의 행 번호 기준 문장도 새 기준으로 고쳤다(인용 파일은 바뀌지 않음).
- **Files modified:** `.planning/baseline/DATA-INVENTORY.md`
- **Verification:** 새 인용 행의 내용을 `AW`에서 확인함. Task 2 verify exit 0
- **Committed in:** `e5ffd52789c1`

---

**3. [Rule 1 - 낡은 사실] 완료 뒤 검토에서 데이터 목록 문장 넷 보정**
- **Found during:** 완료 뒤 검토 (SUMMARY 커밋 뒤)
- **Issue:** 재기준은 행 번호를 내용 대조로 옮겼다. 하지만 바뀐 근거 파일을 가리키는 행 둘레의 문장이 앱 작업 ③·⑤ 뒤에도 참인지는 보지 않았다.
  - 구간 A 마케팅 글머리가 「N4로 넘깁니다」로 남아 있었다.
  - 만 14세 글머리의 「저장하는 곳 하나」에 마케팅 스위치가 빠져 있었다.
  - 구간 D 임시 문구가 아직 보이는 것처럼 읽혔다.
  - Facebook 행 네 칸이 확인하지 않은 「해당 없음」이었다.
- **Fix:** 데이터 목록만 바꾼 문서 커밋 `REBASE7B_SHA=d446e30ec7bb`로 고쳤다. `REBASE7_SHA`는 그대로 두었다. 기록은 EVIDENCE `## 07-08 보정 (재기준 뒤)`에 있다.
- **Files modified:** `.planning/baseline/DATA-INVENTORY.md`
- **Verification:** 값 누출 0, check-site 통과, Task 1~3 verify 다시 돌려 모두 exit 0
- **Committed in:** `d446e30ec7bb`

---

**Total deviations:** 3 auto-fixed (Rule 2 두 건, Rule 1 한 건, 모두 사실 정확성)
**Impact on plan:** 표식 자리와 재기준 범위 안이다. 처리방침에 새 처리 항목을 더하지 않았다. 계획 끝 커밋 수는 계획 측정(1)보다 늘었다. 재기준 `e5ffd52789c1`, 문서 `d6c40ae`, STATE·ROADMAP `6edce82`, 보정 `d446e30ec7bb`, 보정 기록 커밋이다.

## Issues Encountered

- **앱 HEAD drift가 커졌다:** 체크포인트 전 실행이 잰 앱 HEAD `933be1b8b716`(11줄, 앱 문서만)이 `8a37edc653c3`으로 나아갔다. `AW..HEAD`는 44개 파일이고, 근거 경로 셋이 바뀌었다(`docs/kit-fork.md`, `infra/router/deploy.sh`, `lib/l10n/app_ko.arb`). 근거는 `AW`뿐이라 막지 않는다(Phase 6 D-36). 다만 ARB가 바뀌었으므로 메뉴 이름이 앱 HEAD에서도 같은지는 확인하지 않았다. 게시 전에 앱 메뉴 이름이 바뀌면 재기준이 다시 필요하다.
- `lib.sh`의 함수 줄 수는 15다. 계약 함수 열넷과 도움 함수 `_yvals` 하나로, 계약과 맞는다.

## Known Stubs

- 원고의 날짜 표식 `@@DATE@@` 3곳(front matter `updated`, 시행 문장, 연혁 줄). 계획된 자리이고 07-10이 시행일(D-19)로 채운다. 원고는 스크래치에만 있고 사이트에 나가지 않는다.

## User Setup Required

None. 사용자 결정 `accept-sdk`는 이 실행 전에 받았다.

## Next Phase Readiness

- 07-09(원고 승인)로 갈 준비가 됐다. 게이트 ①(D-07 앱 작업과 D-10 재기준)이 닫혔다.
- 07-09에서 사람이 볼 것:
  - 거부 방법에 더한 Crashlytics 시점 문장.
  - 마케팅 철회 줄이 둘러보기 이용자에게 어떻게 읽히는지(스위치는 정식 회원만).
  - 07-07이 넘긴 두 항목(`#location` 파기 줄, 「검색과 경로 맞춤 요청」 행 처리 근거).
- 07-10 참고: `p7-check.sh` `final` 모드의 `PRIV-08`은 `APP_MENU_ANALYTICS` 글자를 찾는다. 원고 `auto-collection`에 그 글자가 있다(`OK draft4 menu analytics`).

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-30*

## Self-Check: PASSED

- FOUND: `07-08-SUMMARY.md`, `DATA-INVENTORY.md`, `DECISIONS.md`
- FOUND: `e5ffd52789c1`(재기준), `d6c40ae`(문서 커밋), `DRAFT4_OBJ=ae585c59ca65`(`refs/p7-scratch/07-08-draft4`)
- Task 1~3 verify 다시 돌림: 모두 exit 0
- 보정 뒤 다시 확인: FOUND `d446e30ec7bb`(`REBASE7B_SHA`), Task 1~3 verify 모두 exit 0
