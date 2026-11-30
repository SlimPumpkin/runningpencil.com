---
phase: 07-privacy-policy-rewrite
plan: 14
subsystem: legal-docs
tags: [privacy-policy, deploy, push, live-check, jekyll, playwright, github-pages, phase-gate]

requires:
  - phase: 07-privacy-policy-rewrite (07-11)
    provides: "라이브 DD_SHA=e95432b9c76b (LIVE_DD=OK), 비교 빌드 $W/dd/"
  - phase: 07-privacy-policy-rewrite (07-12)
    provides: "check-site 9번(처리방침 본문 점검) build 커밋 28520f6"
  - phase: 07-privacy-policy-rewrite (07-13)
    provides: "원본 맵·CLAUDE.md 두 사본·README·PROJECT 문서 커밋 (마지막 7fa681e80df4까지)"
provides:
  - "원격 main = P3_SHA=7fa681e80df4 (점검 9번과 Phase 7 문서 12커밋), 라이브 출력 불변 확인 LIVE_P3=OK"
  - "Phase 7 성공 기준 1~6 라이브 재판정 PHASE7_SC=OK"
  - "07-EVIDENCE.md ## 07-14 후보·## 07-14 승인·## 07-14 라이브"
affects: [Phase 7 검증(/gsd-verify-work 7), Phase 8 약관 재작성(첫 푸시에 이 계획의 기록 커밋이 함께 나감), Phase 9 영문판, Phase 10 콘솔 링크]

actuals:
  tokens: 5953       # chars/4: EVIDENCE 더해진 줄 12894자(7fa681e80df4 기준) + 이 SUMMARY 10921자(토큰 값 넣기 전)
  tasks: 3
  commits: 2         # 측정: git rev-list --count 7fa681e80df4..HEAD (SUMMARY 작성 때). 이 SUMMARY 문서 커밋과 STATE·ROADMAP 커밋은 뒤에 더해짐
plan_head_before: 7fa681e80df489c7001d68697041df6bd43ba570
plan_head_after: 3147e5c84cfc58f0042eaad8899e32515e42635c

tech-stack:
  added: []
  patterns:
    - "후보가 이미 main에 있는 커밋이면 후보 SHA를 먼저 고정하고, 뒤에 쌓인 기록 커밋을 빼고 그 전체 해시만 푸시한다 (Phase 6 06-12와 같음)"
    - "사이트 출력이 이전 라이브와 같은 푸시는 바이트 비교로 새 배포를 가를 수 없으므로 pages_wait의 built 줄을 배포 근거로 적는다"
    - "단계 끝 render-if-present 판정은 앞 계획의 변형 기록을 읽는 데서 그치지 않고, 같은 가짜 값 파일로 라이브 SHA를 다시 빌드해 기록과 글자까지 같은지 본다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-14-SUMMARY.md
  modified:
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "후보 7fa681e80df4의 푸시를 사용자가 승인함 (2026-11-30 11:25 KST 무렵, 질문 창에서 「push (권고)」 선택지). 오케스트레이터가 실행자의 Task 2 내용과 자기가 다시 돌린 Task 1 verify(종료 코드 0)를 보였고, 자기 의견이라고 표시한 push 권고(이유: 사이트 출력이 세 확인으로 바이트까지 같아 라이브 위험이 거의 없고, 보류하면 원격 점검 9번과 문서가 로컬과 다름. 조건: 공개 전에 CLAUDE.md 두 사본·README·PROJECT를 더 고치고 싶으면 hold. 확신도 높음)를 덧붙였다. 사용자는 그 권고를 받아들였다. 실행자는 고르거나 권하지 않음. 승인은 그 SHA의 푸시 한 번에 썼다"

patterns-established:
  - "단계 마지막 푸시 뒤 성공 기준 줄(OK SC1~SC6)은 근거 줄(p7-check final 출력, 라이브 #history 날짜, CLAUDE.md 규칙 grep, 변형 줄)이 있을 때만 스크립트가 찍는다. 손으로 쓰지 않는다"

requirements-completed: [PRIV-01, PRIV-03, PRIV-04, PRIV-10, PRIV-11, BIZ-06]

coverage:
  - id: D1
    description: "마지막 푸시 후보 7fa681e80df4 판정: 범위 17파일·사이트 출력 파일 0, 후보 빌드가 라이브 빌드와 diff -r 빈 출력, 후보 커밋의 check-site(아홉 가지) 통과, 값 누출·로컬 경로 0, 실제 pre-push 훅 경로 통과"
    requirement: BIZ-06
    verification:
      - kind: other
        ref: "07-14-PLAN.md Task 1 <automated> verify (이 실행에서 다시 돌려 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "후보 SHA의 푸시 승인 (P3_APPROVED = P3_CAND = 7fa681e80df4)"
    requirement: BIZ-06
    verification:
      - kind: other
        ref: "07-14-PLAN.md Task 2 <automated> verify (exit 0)"
        status: pass
    human_judgment: true
    rationale: "승인은 사람의 결정임"
  - id: D3
    description: "승인받은 전체 해시 하나만 한 번 푸시(훅 통과), 원격 main = 후보, 배포 built, 라이브 다섯 문서 200·같은 제목·라이브 빌드와 같은 바이트, 두 엔진 × 두 폭 처리방침 앵커 68줄 PASS privacy·삭제 안내 앵커 32줄 PASS deletion (LIVE_P3=OK)"
    requirement: PRIV-10
    verification:
      - kind: other
        ref: "07-14-PLAN.md Task 3 <automated> verify (exit 0)"
        status: pass
      - kind: automated_ui
        ref: "$W/pw/p7-privacy.mjs https://runningpencil.com ?cb=7fa681e80df4 → PASS privacy; $W/pw/p6-deletion.mjs 같은 꼴 → PASS deletion"
        status: pass
    human_judgment: false
  - id: D4
    description: "Phase 7 성공 기준 1~6 라이브 재판정: p7-check final(라이브 사본 + 라이브 SHA 원본) PASS pp final, OK SC1~SC6, 라이브 SHA로 다시 빌드한 render-if-present 변형 여섯 줄이 07-09 기록과 같음 (PHASE7_SC=OK)"
    requirement: PRIV-11
    verification:
      - kind: other
        ref: "$W/p7-check.sh $W/live3/privacy-policy/index.html <git show 7fa681e80df4:privacy-policy/index.html> final → PASS pp final"
        status: pass
      - kind: other
        ref: "variant v3-{full,nophone,noemail,norep,empty,escape} 7fa681e80df4 → 07-09 변형 여섯 줄과 같음"
        status: pass
    human_judgment: false
  - id: D5
    description: "실기기 iOS Safari·VoiceOver로 라이브 처리방침의 처리 위탁·국외 이전·제공자별 수신 항목 표를 읽고, Tab으로 각 figure에 닿고, 넓은 표의 가로 스크롤 그림자를 확인"
    requirement: PRIV-10
    verification: []
    human_judgment: true
    rationale: "실기기 화면 낭독기 확인은 Playwright로 대신할 수 없음 (Phase 3에서 넘어온 UAT, CONTEXT). 단계 끝 /gsd-verify-work 7에서 사람이 함"

duration: 6min
completed: 2026-11-30
status: complete
---

# Phase 7 Plan 14: 마지막 푸시(점검 9번과 문서)와 Phase 7 성공 기준 라이브 재판정 Summary

**사용자가 SHA째 승인한 후보 `7fa681e80df4`(07-11 문서 커밋 셋, 07-12 check-site 9번 build 커밋과 문서 커밋 둘, 07-13 문서 커밋 여섯)를 그 전체 해시 하나로 한 번 푸시했다. 그 뒤에 쌓인 기록 커밋 둘은 푸시하지 않았다. 배포는 built로 끝났고, 라이브 다섯 문서는 200, 같은 제목이며 07-11 라이브 빌드와 바이트까지 같다. 처리방침 앵커 17개와 삭제 안내 앵커 8개가 두 엔진 × 두 폭에서 열렸다(`LIVE_P3=OK`). 라이브 처리방침으로 Phase 7 성공 기준 1~6을 다시 판정해 모두 OK다(`PHASE7_SC=OK`). 실기기 VoiceOver 확인은 단계 끝 사람 확인으로 남겼다.**

## Performance

- **Duration:** 6 min (이어받는 실행만 셈. 앞 실행의 Task 1과 Task 2 checkpoint, 사용자 답을 기다린 시간은 넣지 않음)
- **Started:** 2026-11-30T02:26Z (2026-11-30 11:26 KST, 이어받는 실행)
- **Completed:** 2026-11-30T02:32Z (2026-11-30 11:32 KST)
- **Tasks:** 3/3
- **Files modified:** 1 (`07-EVIDENCE.md`) + SUMMARY 1. 사이트 파일은 바꾸지 않았다

## Accomplishments

- **Task 1 (tracer, 앞 실행):** 후보를 고정하고 끝까지 판정했다.
  - `P3_PREV=e95432b9c76b`(= `DD_SHA` = 그때의 `origin/main`), `P3_CAND=7fa681e80df4`이다.
  - 범위는 17파일이고 사이트 출력 파일은 0이다(`OK p3 scope files=17 site=0`).
  - `build p3` 결과가 `$W/dd/site`와 `diff -r` 빈 출력이다(`OK p3 output same as live`).
  - 후보 커밋의 check-site 사본이 통과했다(9번 포함).
  - 값 누출 0, 로컬 경로 0이고, 실제 pre-push 훅 경로를 통과했다(`OK hook p3 pass`).
  - 기록 커밋은 `2c281d4`다. 후보 SHA를 고정한 뒤 만든 커밋이라 푸시에 들어가지 않았다.
- **Task 2 (checkpoint:decision, blocking-human):** 사용자가 push를 골랐다.
  - 오케스트레이터가 자기 의견이라고 표시한 push 권고를 붙였고, 사용자는 「push (권고)」 선택지를 골랐다. 실행자는 고르거나 권하지 않았다.
  - 이어받는 실행이 상태를 다시 확인했다(HEAD, 후보가 HEAD의 조상, fetch 뒤 `origin/main` = `P3_PREV`).
  - `P3_APPROVED=7fa681e80df4`과 답이 나온 과정을 `## 07-14 승인`에 적었다. Task 2 verify는 exit 0이다. 기록 커밋은 `3147e5c`이고 06-12 선례를 따랐다. 이 커밋도 푸시에 들어가지 않았다.
- **Task 3:** 푸시하고, 라이브를 확인하고, 성공 기준을 다시 판정했다.
  - 한 bash 파일 안에서 승인 표식 대조, fetch, `origin/main` 전체 해시 = `P3_PREV` 확인을 거친 뒤 `git push origin "${FULL}:refs/heads/main"`로 한 번만 푸시했다(11:28 KST). 훅 check-site가 통과했다. 범위는 `e95432b..7fa681e`이고, `git ls-remote`로 원격 main이 후보 전체 해시인 것을 확인했다.
  - `pages_wait <전체 해시>`: `OK 빌드 7fa681e80df4 built 2026-11-30T02:28:53Z`.
  - `live live3 7fa681e80df4 dd`: 다섯 줄 모두 `200 … bytes=same`이다.
  - 처리방침 Playwright: 두 엔진 × 두 폭 모두 `ids=17 toc=16 figures=5/5 overflow=0`, 앵커 68줄, `PASS privacy`. 삭제 안내 Playwright: 앵커 32줄, `PASS deletion`.
  - `p7-check.sh` final(라이브 사본 + 라이브 SHA 원본, `DC_COUNTRIES`·`DC_CHECKED`는 07-10의 마지막 값): `PASS pp final`.
  - `OK SC1`~`OK SC6`이 나왔다. SC5는 라이브 `#history` 날짜(2026년 11월 30일)가 `updated`와 같고, 두 CLAUDE.md 사본에 `/privacy-policy/<시행일>/` 규칙이 있음을 근거로 했다. SC6은 원본 값 0·`refs=19`, 그리고 라이브 SHA로 다시 빌드한 변형 여섯 줄이 07-09 기록과 같음을 근거로 했다.
  - `LIVE_P3=OK`, `PHASE7_SC=OK`, `OK site-clean 07-14-t3 3147e5c84cfc`. Task 3 verify는 exit 0이다(Task 1·2 verify도 다시 돌려 exit 0).

## Task Commits

1. **Task 1: 마지막 푸시 후보 판정 (tracer)** - `2c281d4` (docs, 판정 기록. 앞 실행)
2. **Task 2: 마지막 푸시 SHA 승인 (checkpoint:decision, blocking-human)** - `3147e5c` (docs, 승인 기록)
3. **Task 3: 승인한 SHA 푸시·라이브 확인·성공 기준 재판정** - 푸시한 커밋은 기존 `7fa681e`다(새 사이트 커밋 없음). 라이브 기록은 아래 계획 메타 커밋에 들어간다

**Plan metadata:** 이 SUMMARY와 `07-EVIDENCE.md`의 문서 커밋, 이어서 STATE·ROADMAP·REQUIREMENTS 커밋. 이 계획의 기록 커밋 다섯(SUMMARY 고침 커밋 포함)은 이번에 푸시하지 않았다. 다음 단계의 첫 승인 푸시에 함께 나간다.

## Files Created/Modified

- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md`: `## 07-14 후보`(앞 실행), `## 07-14 승인`, `## 07-14 라이브`(성공 기준 재판정 포함)
- `.planning/phases/07-privacy-policy-rewrite/07-14-SUMMARY.md`: 이 문서
- (저장소 밖) `$W/live3/`(라이브 사본), `$W/cap/live3/`(캡처 네 장, 실제 값이 보여 저장소에 넣지 않음), `$W/v3-*/`(라이브 SHA 변형 빌드 여섯), 로그 `$W/t-07-14-{push,pages,live,pw-privacy,pw-deletion,ppfinal,var-*}.log`

## Decisions Made

- **푸시 승인 (사용자, 2026-11-30 11:25 KST 무렵):** 사용자는 질문 창에서 「push (권고)」를 골랐다.
  - 권고는 오케스트레이터가 자기 의견이라고 표시해 낸 것이다(확신도 높음, hold 조건 함께 제시). 실행자는 고르거나 권하지 않았다.
  - 승인은 이 SHA의 푸시 한 번에 썼다. 이 계획에서 두 번째 푸시는 없다.

## Deviations from Plan

### 계획보다 더 확인한 것

**1. [Rule 2 - 판정 보강] SC6 변형을 라이브 SHA로 다시 빌드**
- **Found during:** Task 3 (성공 기준 재판정)
- **Issue:** 계획의 SC6 근거는 07-09 변형 여섯 줄이다. 그 변형은 승인 원고 후보(ced8ce9d1b67)로 빌드했고, 그 뒤 07-10에서 처리방침이 네 줄 바뀌었다. 그래서 기록만으로는 라이브 원본의 render-if-present를 증명하지 못한다.
- **Fix:** 같은 가짜 값 파일 여섯으로 `variant v3-<이름> <P3_SHA 전체>`를 빌드하고 07-09와 같은 식으로 셌다. 여섯 줄이 07-09 기록과 글자까지 같을 때만 `OK SC6`을 찍었다. 변형 출력에 실제 사업자 값은 없다.
- **Files modified:** 없음 (스크래치 `$W/v3-*`만)
- **Verification:** `variants 07-09=6 rerun-same=yes`
- **Committed in:** 계획 메타 문서 커밋(EVIDENCE 줄)

**2. [Rule 1 - 판정 스크립트] SC6 비교 대상 줄 거르기 수정**
- **Found during:** Task 3
- **Issue:** 처음 쓴 판정 스크립트가 07-09 구간의 `OK variant no-real-values` 줄까지 변형 줄로 세어(7줄) SC6을 FAIL로 찍었다. 사이트 문제가 아니라 내 스크립트의 거르기 식 문제였다.
- **Fix:** 변형 이름 여섯(`full|nophone|noemail|norep|empty|escape`)만 고르도록 고쳐 다시 돌렸다. EVIDENCE에는 고친 뒤의 줄만 적었다.
- **Files modified:** 없음 (스크래치 판정 스크립트)
- **Verification:** 다시 돌린 결과 `OK SC6 data-refs + variants`

---

**Total deviations:** 2건 (1 판정 보강, 1 판정 스크립트 수정)
**Impact on plan:** 사이트·푸시 범위에는 영향이 없다. 성공 기준 6의 근거가 라이브 원본까지 닿게 했다.

## Issues Encountered

- 없음. 라이브 확인에 FAIL 줄이 없어 되돌리기 절차를 쓰지 않았다. 이 푸시 범위에는 사이트 출력을 바꾼 커밋이 없어, 되돌릴 커밋 목록도 처음부터 비어 있었다.

## Known Stubs

없음. 이 계획은 사이트 파일을 바꾸지 않았다. 라이브 처리방침의 자리표시 낱말은 0이다(`placeholder=0`).

## Threat Flags

없음. 새 네트워크 끝점, 인증 경로, 스키마가 없다. 사이트 출력이 바뀌지 않은 문서·점검 푸시다.

## 열린 항목 (단계 끝 사람 확인과 정리)

- **실기기 UAT (열림):** 실기기 iOS Safari와 VoiceOver 음성으로 라이브 `/privacy-policy/`의 처리 위탁·국외 이전·제공자별 수신 항목 표를 확인한다. 표를 읽고, Tab으로 각 `figure`에 닿고, 넓은 표를 가로로 밀 때 그림자가 보여야 한다. Playwright 결과는 이 확인을 대신하지 않는다. `/gsd-verify-work 7`에서 적는다.
- **`REMEDY_*=manual`:** 없었다. 07-04의 구제기관 세 곳은 `found`였고 07-10 재조회는 `REMEDY_RECHECK=same`이다. 다만 kopico·KISA는 기본 자동 요청을 막는다(07-10 라이브 외부 링크 줄, 브라우저 머리로는 200).
- **앱 HEAD drift:** 앱 사실 판정 기준 커밋은 f2c86631410f(07-08)이다. 지금 앱 HEAD는 a4ba2eb37650이고 그 후손이다. 그 사이 97파일이 바뀌었고, 그 가운데 데이터 목록 「근거로 삼은 경로」가 3개(`lib/l10n/app_ko.arb`, `docs/kit-fork.md`, `infra/router/deploy.sh`)다. 파일 이름만 쟀고 내용은 보지 않았다. 앱 쪽에서 메뉴 이름이나 처리 사실이 바뀌었으면 데이터 목록 재기준과 처리방침 개정이 필요하다(개정은 `/privacy-policy/<시행일>/` 보관 규칙을 따름).
- **스크래치 정리 (사용자):** 단계 검증 뒤 사용자가 `<저장소 폴더 이름>-p7-scratch`(`$W`)와 `refs/p7-scratch/*` 12개를 지운다. 그전에는 어떤 계획도 지우지 않는다.
- **로컬 기록 커밋:** 이 계획의 `2c281d4`, `3147e5c`와 계획 메타 커밋 셋(SUMMARY 고침 포함)은 로컬 `main`에만 있다. 다음 단계의 첫 승인 푸시에 함께 나간다.

## User Setup Required

없음.

## Next Phase Readiness

- Phase 7의 모든 사이트 커밋과 문서가 라이브(원격 `main` = 7fa681e80df4)에 있고, 성공 기준 1~6이 라이브 근거로 OK다. `/gsd-verify-work 7`(실기기 UAT 포함)이 다음이다.
- Phase 8(약관 재작성)은 이 단계의 이전 버전 보관 규칙(`/terms/<시행일>/`)과 `noindex`·임시 표시 삭제(U14)를 따른다. 앱이 `/location-terms/`를 링크하므로 그 경로는 앱 지인 배포 전에 라이브여야 한다.

## Self-Check: PASSED

- FOUND: `07-14-SUMMARY.md`, `07-EVIDENCE.md`
- FOUND: `2c281d4`, `3147e5c`(HEAD의 조상), `7fa681e`(`origin/main`과 원격 `refs/heads/main` = 전체 해시)
- Task 1·2·3 `<automated>` verify exit 0
