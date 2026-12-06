---
phase: 10-submission-readiness
plan: 02
subsystem: docs
tags: [data-inventory, baseline, dmarc, google-consent-screen, verify-script]

requires:
  - phase: 10-submission-readiness
    provides: 10-01의 10-verify.sh 공통부(leaks·lcone·ev·files·trailer)와 EVIDENCE의 PHASE_BASE
provides:
  - 데이터 목록에 탈퇴 정리 트리거 cleanupUserData의 두 번째 삭제 주체(identity_index·users/{uid})와 앱 699fb87c 기준 세 함수 파일 인용
  - 절차서 작업 6 _dmarc 줄(D-12)과 작업 13 Auth 계정 삭제 규칙 한 줄(D-18)
  - 이름 표·09 D-01 바로잡음·결정 목록 U13·ROADMAP External Gates U13 행의 D-06 결과(Google 동의 화면 이름 러닝펜슬, 브랜드 확인은 지금 신청하지 않음)
  - 10-verify.sh 모드 inventory·baseline, EVIDENCE 값 INVENTORY_SHA·BASELINE_SHA
affects: [10-03, 10-04, 10-05]

actuals:
  tokens: 17244
  tasks: 2
  commits: 4
plan_head_before: eb20ed8a4c3115bdb02c7fbf2f13efe900f42ff1
plan_head_after: 56cae4241c8a8842f372fa930e5845c3d3011827

tech-stack:
  added: []
  patterns:
    - "앱 저장소 인용은 git -C <앱> show <커밋>:<경로>로 꺼낸 글과 대조한다 (같은 글 이동은 바이트 비교, 글이 바뀐 범위는 확인 낱말)"
    - "판정 함수는 파일 경로를 받고, 음성 대조는 한 줄만 바꾼 사본을 같은 함수에 넣어 실패를 센다 (ivjudge·bljudge)"

key-files:
  created:
    - .planning/phases/10-submission-readiness/10-02-SUMMARY.md
  modified:
    - .planning/baseline/DATA-INVENTORY.md
    - .planning/baseline/USER-TASKS.md
    - .planning/baseline/NAMES.md
    - .planning/baseline/DECISIONS.md
    - .planning/ROADMAP.md
    - .planning/phases/09-english-names-on-korean-pages/09-CONTEXT.md
    - .planning/phases/10-submission-readiness/10-verify.sh
    - .planning/phases/10-submission-readiness/10-EVIDENCE.md

key-decisions:
  - "데이터 목록 구간 A에서 탈퇴 정리 트리거를 더한 행은 users/{uid} 문서를 지운다고 적은 여섯 행과 identity_index 행뿐이다. deleteUserAccount가 든 나머지 세 행(Auth 사용자 레코드·Storage 프로필 사진·Email/Password)은 트리거가 지우지 않아 고치지 않았다"
  - "recordsDeletedAt 행(구간 A·G)은 고치지 않았다 (계획 action이 고르지 않는 행, RESEARCH도 선택으로 둠)"
  - "데이터 목록 머리의 기준 앱 커밋은 1bfa4795 그대로이고, 세 함수 파일 인용만 699fb87c 기준으로 옮겼다 (D-23 좁은 갱신)"

patterns-established:
  - "10-verify.sh에 모드를 더할 때는 함수·case 갈래·사용법·머리 주석만 더하고, 앞 계획의 모드와 공통부는 고치지 않는다"

requirements-completed: [SUBMIT-01, SUP-05]

coverage:
  - id: D1
    description: "데이터 목록이 탈퇴 정리 트리거의 identity_index·users/{uid} 삭제를 구간 A 일곱 행·구간 C 불릿·구간 G 두 행에 적고, 세 함수 파일 인용 54곳이 앱 699fb87c에서 실제로 있는 줄이며 옛 인용이 남지 않는다"
    requirement: "SUBMIT-01"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh inventory"
        status: pass
    human_judgment: false
  - id: D2
    description: "절차서 작업 6 _dmarc 줄(D-12)과 작업 13 한 줄(D-18, 단계 17개·4번 줄 그대로)"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh baseline"
        status: pass
    human_judgment: false
  - id: D3
    description: "이름 표·09 D-01 바로잡음·결정 목록 U13·ROADMAP External Gates U13 행에 D-06 결과(Google 동의 화면 이름 러닝펜슬, 브랜드 확인은 지금 신청하지 않음)"
    requirement: "SUBMIT-01"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh baseline"
        status: pass
    human_judgment: false
  - id: D4
    description: "공개 문서·커밋 메시지에 앱 저장소의 작업 이름·내부 번호·주석 글·변경 이유와 사실값이 들어가지 않았다"
    verification:
      - kind: other
        ref: "10-verify.sh leaks (inventory·baseline이 먼저 돎): facts·path·deny·shape 0건"
        status: pass
    human_judgment: true
    rationale: "leaks는 사실값·경로·deny 낱말·값 꼴만 잡는다. 앱 내부 글(작업 이름·변경 이유)을 옮기지 않았는지는 10-05 푸시 승인 전 사람이 전체를 읽어 확인한다"

duration: 10min
completed: 2026-12-06
status: complete
---

# Phase 10 Plan 02: 기준 문서 정리 (데이터 목록 D-17, 절차서 D-12·D-18, 이름 D-06) Summary

**데이터 목록에 탈퇴 정리 트리거 `cleanupUserData`가 `identity_index`와 `users/{uid}` 문서도 지운다는 사실을 앱 `699fb87c` 기준 인용으로 좁게 반영하고, 절차서의 DMARC 보류·Auth 삭제 규칙 한 줄과 Google 동의 화면 이름 결정(`러닝펜슬`, 브랜드 확인은 나중에)을 이름 표·09 D-01·U13·ROADMAP에 적었다. 두 대조 모드 `inventory`·`baseline`이 앱 커밋과 기준 문서를 본다.**

## Performance

- **Duration:** 약 10분 (실행 단계 기준. 읽기·준비 포함하면 더 김)
- **Started:** 2026-12-06T03:58:11Z
- **Completed:** 2026-12-06T04:08:20Z
- **Tasks:** 2
- **Files modified:** 8

## Accomplishments

- 데이터 목록: 구간 A의 `users/{uid}` 행 여섯과 `identity_index` 행, 구간 C의 탈퇴 정리 불릿, 구간 G의 두 행에 두 번째 삭제 주체(탈퇴 정리 트리거)와 새 인용 셋(`cleanup_user_data.ts:84-86`·`:191-201`, `operator/account_deletion_steps.ts:145-172`)을 더했다. 이동표 14개대로 세 함수 파일 인용 33곳을 새 줄 첫 값으로 옮겼고, 변경 기록 문단 「탈퇴 정리 트리거 반영 (Phase 10 D-17, 2026-12-06)」을 더했다. 머리의 기준 앱 커밋은 `1bfa4795` 그대로다.
- `inventory` 모드: 이동표 `MOVES`(같은 글 11개는 `1bfa4795`·`699fb87c` 바이트 비교, 글이 바뀐 셋은 확인 낱말), 새 인용 셋의 확인 낱말, 인용 54곳이 파일 안, 옛 인용 0, 고친 자리, 머리·문단, 음성 대조(새 줄 인용 하나를 옛 범위로 되돌린 사본은 실패), `INVENTORY_SHA` 커밋의 꼴.
- 절차서: 작업 6 `_dmarc` 줄을 「지금은 넣지 않습니다 (Phase 10 D-12)」와 `p=none` 검토 조건으로, 작업 13의 4번 바로 아래에 D-18 한 줄(이유 없음, 단계 17개·4번 줄 그대로).
- D-06 A: 이름 표 표시명 규칙 첫 불릿과 영문 서비스명 행, 09-CONTEXT D-01 아래 바로잡음 줄(D-01 줄 보존), 결정 목록 U13 상태 칸과 결정 줄, ROADMAP External Gates U13 행(「없음 (결정됨)」). U9는 10-03 몫이라 그대로.
- `baseline` 모드: 다섯 파일 판정, 음성 대조 둘(작업 13 번호 하나를 바꾼 사본, U13 상태 칸을 되돌린 사본), `BASELINE_SHA` 커밋의 꼴.

## Task Commits

1. **Task 1: 데이터 목록 한 줄기 (tracer)** - `9316d88` (docs: 데이터 목록), `b1e6c63` (docs(10-02): 대조 모드와 기록)
2. **Task 2: 절차서 D-12·D-18, 이름 표·09 D-01·U13의 D-06** - `4b26d15` (docs: 기준 문서 다섯), `56cae42` (docs(10-02): 점검 모드와 기록)

Tracer 게이트: Task 1 커밋 뒤 `inventory`를 다시 돌려 통과(rc 0)를 본 뒤 Task 2로 넘어갔다.

## Files Created/Modified

- `.planning/baseline/DATA-INVENTORY.md` - 탈퇴 정리 트리거의 두 번째 삭제 주체, 699fb87c 기준 인용, 변경 기록 문단
- `.planning/baseline/USER-TASKS.md` - 작업 6 `_dmarc` 줄, 작업 13 한 줄
- `.planning/baseline/NAMES.md` - 표시명 규칙 Google 동의 화면 문장, 영문 서비스명 행
- `.planning/baseline/DECISIONS.md` - U13 상태 칸과 결정 줄
- `.planning/ROADMAP.md` - External Gates U13 행 (Task 2 커밋은 이 행 하나만 바꿈)
- `.planning/phases/09-english-names-on-korean-pages/09-CONTEXT.md` - D-01 아래 바로잡음 줄
- `.planning/phases/10-submission-readiness/10-verify.sh` - 모드 `inventory`, `baseline`
- `.planning/phases/10-submission-readiness/10-EVIDENCE.md` - `## 10-02 기준 문서` 절, `INVENTORY_SHA`, `BASELINE_SHA`

## Decisions Made

- 구간 A에서 트리거를 더한 행은 `users/{uid}` 문서를 지운다고 적은 여섯 행과 `identity_index` 행뿐이다(아래 편차 1).
- `recordsDeletedAt` 행(구간 A·G)은 고치지 않았다. 계획 action이 고르는 행이 아니고 RESEARCH도 선택으로 두었다.
- 구간 G 두 행은 근거 칸뿐 아니라 처리 칸에도 두 번째 삭제 주체를 적었다(must_haves 1이 「삭제 방식·근거 칸」을 말함).

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] `inventory`의 구간 A 행 고르기를 좁힘**
- **Found during:** Task 1
- **Issue:** action 4는 「구간 A에서 `deleteUserAccount`가 든 행에 모두 `cleanupUserData`」를 요구한다. 글자 그대로면 Firebase Auth 사용자 레코드, Storage 프로필 사진, Email/Password 계정 행도 들어가는데, 앱 `699fb87c`에서 트리거는 Auth 계정을 지우지 않고(트리거가 도는 원인) Storage도 지우지 않는다. 점검을 맞추려고 그 세 행에 쓰면 틀린 사실이 된다.
- **Fix:** action 1과 must_haves 1의 대상(행 머리가 `` | `users/{uid}. ``이고 `deleteUserAccount`가 `users/{uid}` 문서를 지운다고 적은 행, 그리고 `` | `identity_index/ `` 행, 모두 일곱)만 본다. 또 구간 A에서 `cleanupUserData`가 든 행이 정확히 그 일곱인지 보아 다른 행에 잘못 더하는 것도 막는다.
- **Files modified:** `.planning/phases/10-submission-readiness/10-verify.sh`
- **Verification:** `inventory` 통과, 음성 대조 실패 확인
- **Commit:** `b1e6c63`

---

**Total deviations:** 1 auto-fixed (Rule 1 1건). **Impact:** 점검이 계획의 사실 기준(action 1·must_haves)과 맞게 됐고, 데이터 목록에 틀린 사실이 들어가지 않았다.

## Issues Encountered

- 없음. 앱 저장소의 `functions/`는 커밋마다 확인했을 때 `699fb87c`와 앱 HEAD 사이에 바뀌지 않았다. 앱 저장소는 `git show`·`cat-file`·`diff --quiet`로만 읽었다.

## Edge Coverage 가정 (spec-less fallback, flagged)

- SUBMIT-01의 probe 두 항목은 10-03이 닫는다. SUP-05는 `unclassified`·`unresolved`로 10-04가 flagged assumption으로 적는다. 이 계획은 대신 인용이 앱 커밋에서 실제 글인지(양성)와 옛 인용이 남지 않는지(음성)를 `inventory`로 보았다.

## Known Stubs

없음.

## User Setup Required

없음.

## Next Phase Readiness

- 10-03 콘솔 체크리스트가 데이터 목록(스토어 개인정보 답안 대조 근거)·이름 표·결정 목록(U13 닫힘, U9는 10-03이 닫음)·절차서를 사이트 정본으로 쓸 수 있다.
- 10-05의 `final`이 `inventory`·`baseline`을 다시 돌린다. 앱이 새 확정 커밋을 알리면 데이터 목록 전체 재기준을 따로 한다.
- 푸시하지 않았다.

## Self-Check: PASSED

- 파일 8개 존재 확인, 커밋 `9316d88`·`b1e6c63`·`4b26d15`·`56cae42`가 HEAD의 조상.
- `inventory`·`baseline` RESULT pass, Task 1·2 acceptance_criteria grep 모두 기대값, 커밋마다 바로 앞 `bash scripts/check-site.sh` 종료 코드 0.
