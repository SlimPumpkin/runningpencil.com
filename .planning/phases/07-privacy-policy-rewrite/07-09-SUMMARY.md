---
phase: 07-privacy-policy-rewrite
plan: 09
subsystem: legal-docs
tags: [privacy-policy, approval, anchors, render-if-present, jekyll, playwright]

requires:
  - phase: 07-privacy-policy-rewrite (07-08)
    provides: "게이트 표식이 없는 원고 DRAFT4_OBJ=ae585c59ca65 (날짜 표식만 남음), 재기준 데이터 목록 REBASE7_SHA=e5ffd52789c1 (보정 REBASE7B_SHA=d446e30ec7bb)"
provides:
  - "승인 후보 APPROVE_CAND=ced8ce9d1b67 (원고 blob = DRAFT4_OBJ blob), check-site 통과, PASS pp draft, 시험 날짜 사본 PASS pp final, 두 엔진 × 두 폭 PASS privacy (앵커 68줄)"
  - "대조표 두 방향: 조항 16개, 데이터 목록 구간 A~I 데이터 행 93 = 짝 83 + 뺌 10, 짝도 이유도 없는 행 0"
  - "가짜 값 변형 빌드 여섯으로 BIZ-06 확인 (전화 줄 2곳 나타남·사라짐, 책임자 줄 render-if-present, 이스케이프 esc=1 raw=0, 실제 값 누출 0)"
  - "사용자 승인: DRAFT_APPROVED=d35e064c144addfc2bd0449f2e4550d0a812996b, APPROVED_OBJ=ced8ce9d1b67, ANCHORS_APPROVED 17개, refs/p7-scratch/approved"
affects: [07-10 후보·시행일·푸시, 07-13 점검, Phase 9 영문판 앵커, Phase 10 콘솔 링크]

actuals:
  tokens: 5500       # chars/4: EVIDENCE 추가 글(약 11,300자) + 이 SUMMARY (대략). 스크래치 대조표·미리보기는 저장소 밖이라 넣지 않음
  tasks: 3
  commits: 2         # 측정: git rev-list --count 918d2b40e413..HEAD (SUMMARY 작성 때). 이 SUMMARY 문서 커밋과 STATE·ROADMAP 커밋은 뒤에 더해짐
plan_head_before: 918d2b40e4132f8d148ea0ed72c85733a7656361
plan_head_after: 86bb3ca6e3267f3661d6e270c757f6525f87eb47

tech-stack:
  added: []
  patterns:
    - "원고 승인은 blob 40자리(DRAFT_APPROVED)로 남기고, 그 blob을 담은 main 밖 커밋 객체를 refs/p7-scratch/approved에 붙여 gc를 막는다"
    - "승인 checkpoint에서 오케스트레이터의 의견은 질문 밖 「내 의견 (Claude의 의견)」 구획에 두고, 기록에는 사용자가 입력한 글자만 사용자 답으로 적는다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-09-SUMMARY.md
  modified:
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "처리방침 원고 글·표와 공개 앵커 17개를 사용자가 approve함 (2026-11-30). 오케스트레이터가 미리보기·대조표 두 방향·앵커·판정 단서·캡처 경로·볼 곳 메모를 한 메시지로 보였고, 질문 밖에 의견(approve 쪽, 확신 중간)을 따로 붙였다. 사용자는 approve라고만 입력함. 실행자는 고르거나 권하지 않음"
  - "둘러보기(익명) 계정 보유 기간 공백(#retention·#transfer·#rights)은 승인 전에 사용자에게 보였고 열린 항목으로 넘김 (prod 생성 때 / Phase 10 확인). 승인이 이 공백을 닫지 않음"

patterns-established:
  - "07-10 후보 비교 기준: 승인 blob과의 차이는 날짜 표식 세 곳(front matter updated, 시행 문장, 연혁 줄)과 재조회로 바뀐 줄·조회일만 허용"

requirements-completed: [PRIV-01, PRIV-06, PRIV-07, PRIV-10, BIZ-06]

coverage:
  - id: D1
    description: "승인 후보 APPROVE_CAND를 check-site, p7-check.sh draft(게이트 0·날짜 2), 시험 날짜 사본 final, 두 엔진 × 두 폭 화면까지 통과시킴"
    requirement: PRIV-10
    verification:
      - kind: other
        ref: "07-09-PLAN.md Task 1 <automated> verify (exit 0, SUMMARY 작성 때 다시 돌림)"
        status: pass
      - kind: automated_ui
        ref: "$W/pw/p7-privacy.mjs http://127.0.0.1:4703 → PASS privacy, 캡처 $W/cap/approve/ 4장"
        status: pass
    human_judgment: true
    rationale: "final 모드 D-31은 날짜 표기 환경 변수를 줄 때만 통과함. 도구와 원고의 표기 차이를 07-10에서 맞추기 전까지 사람이 이 단서를 알고 봐야 함"
  - id: D2
    description: "대조표 두 방향 (조항 16, 데이터 목록 행 93 = 짝 83 + 뺌 10, unpaired 0)"
    requirement: PRIV-01
    verification:
      - kind: other
        ref: "07-09-PLAN.md Task 1 <automated> verify (OK trace inventory-rows=93 paired=83 excluded=10 unpaired=0)"
        status: pass
    human_judgment: true
    rationale: "뺀 이유와 일부만 맞는 짝 5개가 타당한지는 문장 판단이 필요함. 사용자가 승인 때 깨끗하지 않은 줄을 모두 봤음"
  - id: D3
    description: "가짜 값 변형 빌드 여섯으로 render-if-present·전화 줄·이스케이프 확인, 실제 값 빌드 officer=1 locofficer=1 mailto=3 phone=0, 변형 출력에 실제 값 0"
    requirement: BIZ-06
    verification:
      - kind: other
        ref: "07-09-PLAN.md Task 2 <automated> verify (exit 0, SUMMARY 작성 때 다시 돌림)"
        status: pass
    human_judgment: false
  - id: D4
    description: "원고 글·표·공개 앵커 17개 사용자 승인 (DRAFT_APPROVED = DRAFT_BLOB, APPROVED_OBJ, refs/p7-scratch/approved)"
    requirement: PRIV-06
    verification:
      - kind: other
        ref: "07-09-PLAN.md Task 3 <automated> verify (exit 0)"
        status: pass
    human_judgment: true
    rationale: "승인은 사람의 결정이고, 처리 근거·법적 구분·#location은 법률 검토 전 초안임"

duration: 52min
completed: 2026-11-30
status: complete
---

# Phase 7 Plan 09: 처리방침 원고 판정·BIZ-06 변형 빌드·사용자 승인 Summary

**07-08 원고를 그대로 승인 후보 `ced8ce9d1b67`로 판정했다. check-site, `PASS pp draft`, 시험 날짜 사본 `PASS pp final`, 두 엔진 × 두 폭 `PASS privacy`를 통과했다. 대조표는 데이터 목록 행 93개를 모두 짝 83개와 뺌 10개로 덮는다. 가짜 값 변형 여섯으로 전화 줄·책임자 줄 render-if-present와 이스케이프를 증명했다(BIZ-06). 사용자는 원고 글·표와 공개 앵커 17개를 `approve`했다(`DRAFT_APPROVED=d35e064c…`, `refs/p7-scratch/approved`).**

## Performance

- **Duration:** 52 min (앞 실행이 Task 3 checkpoint에서 멈춘 뒤 사용자 답을 기다린 시간 포함)
- **Started:** 2026-11-29T21:58:30Z
- **Completed:** 2026-11-29T22:50Z (2026-11-30 07:50 KST)
- **Tasks:** 3/3
- **Files modified:** 1 (+ SUMMARY 1). 사이트 파일은 고치지 않음. 원고·대조표·미리보기·캡처는 저장소 밖 스크래치 `$W/`

## Accomplishments

- **Task 1 (tracer):** 07-08 원고(`DRAFT4_OBJ` blob과 같음)로 HEAD 위 시험 객체 `APPROVE_CAND=ced8ce9d1b67`을 만들었다(`refs/p7-scratch/07-09-cand`).
  - 판정: check-site 통과, 기준과 다른 사이트 파일은 `privacy-policy/index.html` 하나, `PASS pp draft`(게이트 0·날짜 2).
  - 날짜 표식을 실행일로 채운 사본(객체 `bb5e649bc39c`)은 `PASS pp final`이다. D-31은 날짜 표기 환경 변수를 줘야 통과했다(아래 deviation).
  - 화면: 두 엔진 × 두 폭에서 앵커 68줄, `PASS privacy`, 캡처 4장.
  - 대조표 `$W/draft/trace.md`(원본 `$W/approve/trace.md`): 조항 16개의 문장마다 근거를 짝지었다. 데이터 목록 구간 A~I의 데이터 행 93개는 짝 83개, 뺌 10개다.
  - Task 1·2 verify는 각 커밋 뒤 오케스트레이터가 다시 돌려 exit 0이었고, 이 실행이 SUMMARY 작성 때 한 번 더 돌려 exit 0이었다. 앞 실행이 tracer 게이트를 어떻게 처리했는지는 기록에 없다.
- **Task 2:** 누가 봐도 가짜인 값으로 `$W/yml/` 여섯 파일을 만들어 변형을 빌드했다.
  - `full`: 전화 줄 2, `mailto` 3.
  - `nophone`: 전화 줄 0.
  - `noemail`: `mailto` 0.
  - `norep`: 두 책임자 줄과 그 아래 이메일·전화 줄이 함께 빠진다. 남는 `mailto` 1은 `#rights`의 것이다.
  - `empty`: 소개 문단까지 빠진다.
  - `escape`: `esc=1 raw=0`.
  - 실제 값 빌드는 `officer=1 locofficer=1 mailto=3 phone=0`이다. 변형 출력에서 실제 값을 찾은 결과는 0건이다(`OK variant no-real-values`).
  - 미리보기 `$W/draft/preview.txt`(183줄)를 준비했다.
- **Task 3 (checkpoint:decision, blocking-human):** 오케스트레이터가 한 메시지로 보였다: 가린 미리보기 전문, 대조표 두 방향과 깨끗하지 않은 줄 전부, 앵커 17개와 「공개 뒤 바꾸지 않음」, 판정 단서, 캡처 경로, 볼 곳 메모(둘러보기 공백 포함). 사용자가 `approve`라고 입력했다. 승인 표식 셋, 스크래치 ref, `OK site-clean 07-09-t3 86bb3ca6e326`을 `## 07-09 승인`에 적었다. Task 3 verify는 exit 0이다.

## Task Commits

1. **Task 1: 승인 후보 판정과 대조표** — `991a84a` (docs)
2. **Task 2: 가짜 값 변형 빌드 여섯 (BIZ-06)** — `86bb3ca` (docs)
3. **Task 3: 원고·앵커 승인** — 이 SUMMARY와 같은 문서 커밋 (`## 07-09 승인`)

**Plan metadata:** SUMMARY·EVIDENCE 문서 커밋, 이어서 STATE·ROADMAP 커밋 (07-08과 같은 순서)

## Files Created/Modified

- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md`: `## 07-09 후보`, `## 07-09 변형`, `## 07-09 승인`
- (저장소 밖) `$W/approve/`: 원고·시험 날짜 사본·대조표·미리보기 원본. `$W/yml/`, `$W/v-*/`, `$W/cap/approve/`
- (ref, 푸시 안 함) `refs/p7-scratch/07-09-cand`, `refs/p7-scratch/approved` → `ced8ce9d1b67`

## Decisions Made

- **원고 승인 (사용자, 2026-11-30):** 사용자 답은 `approve` 한 낱말이다.
  - 오케스트레이터는 질문 밖에 「내 의견 (Claude의 의견)」이라고 밝힌 구획을 따로 두었다. 처리 근거·법적 구분·`#location`에는 의견을 내지 않았고, approve 쪽으로 기울었다(확신 중간). 둘러보기 공백을 알고 받아들인 것으로 기록하자고 권했고, hold가 나은 조건도 함께 적었다.
  - 기록에는 사용자 말을 `approve`만 적었다. 권고 문구를 사용자 말로 옮기지 않았다.
  - 실행자는 고르거나 권하지 않았다.
- **승인 범위:** 원고 글·표와 앵커 17개다. 푸시 승인은 아니다. 07-10이 후보 SHA로 따로 묻는다. 처리 근거·법적 구분·위치정보 조항은 법률 검토 전 초안이다.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] 시험 날짜 사본에서 날짜 표식을 두 곳이 아니라 세 곳 바꿈**
- **Found during:** Task 1
- **Issue:** 계획 글은 「날짜 표식 두 곳」이다. 그러나 final 모드는 원본·출력 파일의 날짜 표식도 0이어야 한다. PRIV-11은 머리의 `rp-legal-updated` 날짜와 연혁 날짜를 맞춰 본다. 원본에는 front matter `updated`까지 세 곳이 있다.
- **Fix:** 세 곳을 모두 같은 시험 날짜(실행일 KST)로 바꾼 `$W/draft/final-test.html`로 `build ftest`를 했다. 실제 시행일은 07-10이 정한다(D-19).
- **Files modified:** 스크래치 `$W/approve/final-test.html`, 기록 `## 07-09 후보`
- **Verification:** `PASS pp final`, Task 1 verify exit 0
- **Committed in:** `991a84a` (기록)

**2. [Rule 3 - Blocking] D-31 조회일 점검을 도구가 허용하는 환경 변수로 통과**
- **Found during:** Task 1
- **Issue:** 환경 변수 없이 돌린 첫 final 실행에서 `D-31`만 실패했다(`missing=DC_CHECKED`). 도구는 `transfer`에서 `DC_CHECKED` 값 글자(`2026-11-28`)를 그대로 찾는데, 원고는 「2026년 11월 28일 조회」로 쓴다. 07-04가 적어 둔 표기 차이다.
- **Fix:** 도구 머리 주석이 정한 대로 같은 이름의 환경 변수를 원고 표기 꼴로 주었다(`DC_CHECKED=2026년 11월 28일`, 같은 날짜). 도구와 원고는 고치지 않았고, EVIDENCE에 새 `DC_CHECKED` 표식을 더하지 않았다.
- **Files modified:** 없음 (실행 환경만)
- **Verification:** 둘째 실행 `OK pp D-31`, `PASS pp final`
- **Committed in:** `991a84a` (기록). **07-10에서 표기 차이를 맞춰야 한다**(원고 표기나 도구 비교 꼴)

**3. [절차] plan head 기록 파일을 계획보다 늦게 씀**
- **Found during:** Task 1 커밋 뒤
- **Issue:** 실행자 규칙은 첫 커밋 전에 `.git/gsd-plan-head-before-07-09`를 쓰라고 한다. 앞 실행은 첫 커밋 뒤에 썼다.
- **Fix:** 값은 첫 커밋 전 HEAD `918d2b40e4132f8d148ea0ed72c85733a7656361`로 적었다. `commits:` 측정 기준이 맞는지 `git rev-list --count`로 확인했다(SUMMARY 작성 때 2).
- **Files modified:** `.git/` 안 기록 파일 (추적 안 함)
- **Verification:** `git merge-base --is-ancestor 918d2b4 HEAD`, 두 커밋 FOUND
- **Committed in:** 해당 없음

**4. [절차, 오케스트레이터] 실행 문맥 파일을 프롬프트에 싣지 않고 필수 읽기 목록으로 줌**
- 실행자 문맥 파일(execute-plan, summary 템플릿, checkpoints, worktree-path-safety, executor-examples)을 오케스트레이터가 인라인하지 않고 처음에 읽을 목록으로 주었다. 이 실행은 다섯 파일을 모두 읽은 뒤 시작했다.

---

**Total deviations:** 4 (Rule 3 두 건은 판정 도구와 원고 표기의 차이, 절차 두 건)
**Impact on plan:** 원고 글은 바뀌지 않았다(승인 blob = 07-08 `DRAFT4_OBJ` blob). 1번·2번은 07-10의 후보 비교와 final 판정에 영향을 준다. 아래 Next Phase Readiness에 적었다.

## Issues Encountered

- 앞 실행은 Task 3 checkpoint에서 멈췄고, 이 실행이 사용자 답 `approve`로 이어받았다. `build draft`는 `$W/draft/`를 비우므로 다시 돌리지 않았다. 원본은 `$W/approve/`에 있다.

## Known Stubs

- 원고의 날짜 표식 `@@DATE@@` 3곳(front matter `updated`, 시행 문장, 연혁 줄). 계획된 자리이고 07-10이 시행일(D-19)로 채운다. 원고는 스크래치에만 있고 사이트에 나가지 않는다.

## Open Items (07-10과 그 뒤로 넘김)

- **둘러보기(익명) 계정 보유 기간:** `#retention`·`#transfer`(회원탈퇴로 거부)·`#rights`(회원탈퇴 줄)에 걸린다. 승인 전에 사용자에게 보였다. prod 프로젝트가 아직 없어 자동 정리 설정을 확인할 수 없다. prod 생성 때 / Phase 10에서 확인한다.
- Firebase Auth 사용자 에이전트 보존 기간.
- 경로 계산 서버 접속 기록 보존 기간.
- `dev_tools_test_event`가 출시 빌드에 노출되는지.
- 마케팅 발송 기능을 확인하지 않음. 마케팅 문장이 여기에 기댄다.
- D-31 날짜 표기 차이(도구 `2026-11-28` 꼴 대 원고 「2026년 11월 28일」 꼴).
- 앱 `lib/l10n/app_ko.arb`가 바뀌면 메뉴 경로 재기준.

## User Setup Required

None. 승인 답은 이 실행 전에 받았다.

## Next Phase Readiness

- 07-10(시행일·후보·푸시)으로 갈 준비가 됐다. 승인 blob `DRAFT_APPROVED=d35e064c144addfc2bd0449f2e4550d0a812996b`, 객체 `refs/p7-scratch/approved`.
- **07-10이 알아야 할 것:**
  - 승인 blob과 후보 blob의 차이는 날짜 표식 **세 곳**이다. 계획 글은 「두 곳」이지만 원본에는 front matter `updated`가 하나 더 있다. 여기에 재조회로 바뀐 줄과 조회일만 더해질 수 있다. blob 비교를 「두 곳」으로 세면 맞지 않는다.
  - final 모드 D-31은 지금 표기 그대로면 실패한다. 게시 직전 재조회 때 원고 표기와 도구 비교 꼴을 맞춘다.
  - 국외 이전 국가 목록(D-31)과 구제기관 연락처(D-34)를 게시 직전에 다시 조회한다.

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-30*

## Self-Check: PASSED

- FOUND: `07-09-SUMMARY.md`, `07-EVIDENCE.md`의 `## 07-09 후보`·`## 07-09 변형`·`## 07-09 승인`
- FOUND: `991a84a`(Task 1 기록), `86bb3ca`(Task 2 기록), `66ae86e`(승인 기록·SUMMARY 문서 커밋)
- FOUND: `refs/p7-scratch/approved` = `refs/p7-scratch/07-09-cand` = `ced8ce9d1b67`, 그 `privacy-policy/index.html` blob = `DRAFT_APPROVED`
- Task 1~3 verify 다시 돌림: 모두 exit 0 (`$W/draft/`는 다시 빌드하지 않음)
- 계획 동안 사이트 파일을 고친 커밋 없음: `git diff --name-only 918d2b4 HEAD -- . ':(exclude).planning'` 빈 출력
- 요구 사항 PRIV-01·PRIV-06·PRIV-07·PRIV-10·BIZ-06은 뒤 계획도 선언하므로 `requirements.ready-ids`가 모두 blocked였고, 완료로 표시하지 않음
