---
phase: 10-submission-readiness
plan: 03
subsystem: docs
tags: [console-checklist, submission, meta-business-verification, verify-script]

requires:
  - phase: 10-submission-readiness
    provides: 10-01의 10-verify.sh 공통부(leaks·ev·files·trailer)와 URL 대장 라이브 행, 10-02의 데이터 목록·이름 표·결정 목록(U13 닫힘)
provides:
  - 콘솔 제출 체크리스트 `.planning/baseline/CONSOLE-CHECKLIST.md` (콘솔 여덟 곳 대조표, 남은 제출 셋, 켤 때 할 일(Facebook), 넘어온 확인 항목(D-21), 출시 뒤, 카카오·네이버 소개 자료, 스토어 설명 문구 초안, 개인정보 답안 대조, 지금 열린 심사)
  - 결정 목록 U9 결정(지금은 필요 없음, 켤 때 콘솔 권한 라벨로 다시 확인, Phase 10 D-07)과 ROADMAP External Gates U9 행 닫힘
  - 10-verify.sh 모드 checklist [draft], EVIDENCE 값 CONSOLE_READ·CHECKLIST_SHA
affects: [10-04, 10-05]

actuals:
  tokens: 11961
  tasks: 3
  commits: 2
plan_head_before: 401845ff5a72369982a93cf39b2f18cae9c3fd36
plan_head_after: ed80521c29f012c036f3f404934829c4efa301cb

tech-stack:
  added: []
  patterns:
    - "콘솔 값은 읽기 전용으로 읽고 콘솔마다 사용자 확인을 받은 뒤 다음 콘솔로 간다. 공개 문서에는 값 대신 키 이름·종류·화면 라벨 글자만 적는다"
    - "체크리스트 점검은 draft(「읽기 전」 허용)와 full(「읽기 전」 0, U9 닫힘, 체크리스트 커밋 꼴)로 나누고, 음성 대조는 한 곳만 바꾼 사본을 같은 판정에 넣어 원인 코드로 실패를 센다"

key-files:
  created:
    - .planning/baseline/CONSOLE-CHECKLIST.md
    - .planning/phases/10-submission-readiness/10-03-SUMMARY.md
  modified:
    - .planning/baseline/DECISIONS.md
    - .planning/ROADMAP.md
    - .planning/phases/10-submission-readiness/10-verify.sh
    - .planning/phases/10-submission-readiness/10-EVIDENCE.md

key-decisions:
  - "U9(Meta 비즈니스 인증)는 지금은 필요 없음으로 닫았다. 앱은 개발 모드이고 게시하지 않았으며, 켤 때 체크리스트 「켤 때 할 일 (Facebook)」 절을 따라 권한 상태 라벨과 앱의 인증 화면을 다시 본다 (Phase 10 D-07)"
  - "2026-12-06에 읽은 두 권한 라벨은 「테스트 준비 완료」이고 「Verification required」(인증 필요)가 아니므로 「켤 때 할 일」에 「필요(라벨 기준)」를 적지 않았다. 켤 때 인증이 필요 없다고도 적지 않았다"

patterns-established:
  - "콘솔 대조표의 넷째 칸은 「같음」, 「다름 — 고칠 쪽: 콘솔」, 「다름 — 고칠 쪽: 사이트」, 「다름 — 콘솔 제약」, 「해당 없음 — 이유」 다섯 말 가운데 하나로 시작한다"

requirements-completed: [SUBMIT-01, SUBMIT-02]

coverage:
  - id: D1
    description: "콘솔 여덟 곳마다 대조표·담당 이메일 행·게이트 표·상태 줄·읽은 날·로고 행이 있고 「읽기 전」이 없으며, 주소는 URL 대장 라이브 행이나 고정 앵커와 같다"
    requirement: "SUBMIT-01"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh checklist"
        status: pass
    human_judgment: false
  - id: D2
    description: "카카오·네이버 소개 자료(낸 것, 다시 낼 목록)가 공식 문서 출처와 함께 있고 캡처 파일이 없다"
    requirement: "SUBMIT-02"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh checklist"
        status: pass
    human_judgment: false
  - id: D3
    description: "결정 목록 U9 행·결정 줄(Phase 10 D-07 두 곳)과 ROADMAP External Gates U9 행(「없음 (결정됨)」)이 닫혔다"
    requirement: "SUBMIT-01"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh checklist"
        status: pass
    human_judgment: false
  - id: D4
    description: "스토어 설명 문구 초안이 홈페이지 소개 범위 안이고 앱에 없는 기능·과장이 없으며 그대로 콘솔에 넣어도 되는 말투다"
    requirement: "SUBMIT-01"
    verification:
      - kind: other
        ref: "checklist가 길이·6번 낱말·SHAPE만 본다. 범위와 말투는 단계 끝 UAT에서 사용자가 본다"
        status: pending
    human_judgment: true
    rationale: "설명 문구는 초안이고(D-05) 앱의 실제 범위와 말투는 사용자만 판단할 수 있다"

duration: 약 15분 (Task 3 실행 기준. Task 1·2는 앞 실행자와 오케스트레이터)
completed: 2026-12-06
status: complete
---

# Phase 10 Plan 03: 콘솔 제출 체크리스트와 U9 결정 Summary

**콘솔 여덟 곳에 지금 등록된 값을 읽기 전용으로 읽어(사용자 확인 8/8) 사이트 정본과 나란히 둔 체크리스트를 만들고, 남은 제출 셋·켤 때 할 일(Facebook)·카카오·네이버 소개 자료·설명 문구 초안·개인정보 답안 대조를 담았다. Meta 비즈니스 인증(U9)은 콘솔 권한 라벨 「테스트 준비 완료」를 근거로 「지금은 필요 없음, 켤 때 다시 확인」으로 닫았고, `checklist` 모드가 이 모두를 점검한다.**

## Performance

- **Duration:** Task 3 약 15분. Task 1은 앞 실행자, Task 2(콘솔 읽기)는 오케스트레이터가 사용자와 함께 했다
- **Task 3 Started:** 2026-12-06T06:13:15Z
- **Completed:** 2026-12-06
- **Tasks:** 3
- **Files modified:** 5 (+ 이 SUMMARY)

## Accomplishments

- 체크리스트: 콘솔 여덟 곳(카카오·네이버·Google·Apple·Facebook·LINE·App Store Connect·Google Play Console)의 `| 필드 | 지금 등록된 값 | 사이트 정본 | 같음/다름 |` 대조표, 담당 이메일 행(종류만), 필수 사실값·이메일 게이트 표, 상태 줄, 읽은 날. 「남은 제출」(App Store 심사 제출, Google Play 프로덕션, Google 브랜드 확인 — 선택, 나중에), 「켤 때 할 일 (Facebook)」, 「넘어온 확인 항목 (D-21)」, 「출시 뒤」, 「카카오·네이버 소개 자료」, 「스토어 설명 문구 초안」, 「개인정보 답안 대조」, 「지금 열린 심사」(없음으로 시작).
- U9: 결정 목록 표 행을 「결정됨 (2026-12-06, 지금은 필요 없음 — 개발 모드로 게시하지 않음. 켤 때 콘솔 권한 라벨로 다시 확인, Phase 10 D-07)」로 닫고 `### U9`에 결정 줄을 더했다. ROADMAP External Gates의 U9 행을 U13 행과 같은 꼴로 닫았다(이 커밋에서 ROADMAP은 이 행 하나만 바뀜).
- `checklist [draft]` 모드: 절 열 개, 콘솔 절마다 대조표·로고 행, 칸 말, 대장 주소·고정 앵커, 남은 제출과 두 스토어 그래픽 목록, 설명 초안 길이·6번 낱말·SHAPE, U9 상태(결정 목록·ROADMAP), 체크리스트 커밋의 파일·제목·trailer, 음성 대조 여덟.

## Task Commits

1. **Task 1: 체크리스트 틀과 `checklist [draft]` 모드** - 계획대로 커밋하지 않고 Task 3 커밋에 담음
2. **Task 2: 콘솔 여덟 곳 읽기 (checkpoint, 오케스트레이터)** - 계획대로 커밋하지 않고 Task 3 커밋에 담음
3. **Task 3: U9를 닫고 `checklist`를 통과시켜 커밋** - `760688a` (docs: 체크리스트·결정 목록·ROADMAP 세 파일, `CHECKLIST_SHA`), `ed80521` (docs(10-03): 점검 모드와 콘솔 읽기 기록)

커밋마다 바로 앞에 `bash scripts/check-site.sh` 종료 코드 0을 보았다. 커밋 1 직전과 커밋 2 직전·직후에 `checklist`가 통과했다.

## Files Created/Modified

- `.planning/baseline/CONSOLE-CHECKLIST.md` - 새 파일. 콘솔 제출 체크리스트
- `.planning/baseline/DECISIONS.md` - U9 상태 칸과 결정 줄
- `.planning/ROADMAP.md` - External Gates U9 행
- `.planning/phases/10-submission-readiness/10-verify.sh` - 모드 `checklist [draft]`
- `.planning/phases/10-submission-readiness/10-EVIDENCE.md` - `## 10-03 콘솔 읽기` 절, `CONSOLE_READ`, `CHECKLIST_SHA`

## Decisions Made

- U9 결정 줄에는 읽은 화면 라벨을 EVIDENCE 글자 그대로 옮겼다: 두 권한 「테스트 준비 완료」, 앱 인증 화면 「인증되지 않음」과 그 설명 문장, 보안 센터 「특정 Meta 제품에 액세스하려면 단체를 인증해야 합니다.」·「인증 가능」, 「모드: 개발 중」·「게시되지 않음」.
- 라벨이 「Verification required」가 아니므로 「켤 때 할 일 (Facebook)」에 「필요(라벨 기준)」를 적지 않았다. 대신 켤 때 라벨과 인증 화면으로 다시 정한다고만 적었다. 「켤 때 할 일」 3단계는 오케스트레이터가 이미 고친 글을 그대로 두었다.
- Action 2 재확인: D-21 표와 Play 대조표의 「사이트 `phone`이 빈 값(고칠 쪽: 사이트)」은 지금 `_data/company.yml`의 `phone`이 빈 값인 것과 맞아 고치지 않았다(값은 찍지 않고 길이만 봄).

## Deviations from Plan

### 실행 중 편차

**1. [Task 1 - 실행자] 점검을 계획보다 더 둠**
- Task 1 실행자가 `checklist`에 계획 목록 밖의 확인(예: 음성 대조 가2·사·바, 「지금 등록된 값」 주소 꼴 판정)을 더했다. 모두 계획의 truths(대장 주소 그대로, 로고 행 여덟 절, 「읽기 전」 0)를 지키는 쪽이고 앞 계획의 모드·공통부는 고치지 않았다.

**2. [Task 2 - 오케스트레이터] 읽은 뒤 체크리스트의 정적 절을 사실에 맞춤**
- 콘솔을 읽은 뒤 오케스트레이터가 「남은 제출」 머리(사이트 쪽 「다름」을 심사 제출 전에 올리는 순서, D-14), App Store 1단계, Play 1·3단계, 「켤 때 할 일 (Facebook)」 1~4단계, D-21 판매자 상태 불릿, 초안 설명 줄을 읽은 사실에 맞췄다. 판정이 갈린 칸의 사용자 결정과 답이 나온 과정은 EVIDENCE `## 10-03 콘솔 읽기`에 있다.

**3. [공개 범위] 사실 하나는 비공개 메모에만 둠**
- 사용자 결정으로 콘솔에서 읽은 사실 하나를 공개 체크리스트에 적지 않고 비공개 메모에만 두었다.

---

**Total deviations:** 3 (실행 방식 2, 공개 범위 1). **Impact:** 체크리스트가 읽은 사실과 맞고, 점검이 계획보다 넓게 본다. 빠진 사실 하나는 사용자가 정한 공개 범위다.

## Issues Encountered

- 커밋 1을 만들 때 스테이징 확인을 정렬한 이름 문자열로 비교했더니 로캘 정렬 순서 차이로 거짓 불일치가 나서 멈췄다. 스테이징된 파일이 정확히 세 개인지 다시 보고 커밋했다(파일은 처음부터 맞았음).

## Edge Coverage 가정 (spec-less fallback, flagged)

- SUBMIT-02: edge-probe 결과 `unclassified`·`unresolved`, probe가 정한 edge는 없다. 이 계획은 대신 「낸 것」을 종류만 적기, 공식 문서 출처, 캡처 파일을 만들지 않기를 truths로 두었다. SUBMIT-01의 두 probe 항목(idempotency·concurrency)은 must_haves의 셋째(explicit)·넷째(backstop) 사실로 닫았다.

## Known Stubs

없음.

## Pending Human Check (오케스트레이터에게)

- `.planning/baseline/CONSOLE-CHECKLIST.md`의 「스토어 설명 문구 초안」 절을 사용자가 읽는다. Play 짧은 설명·App Store 부제·프로모션 텍스트·키워드·전체 설명이 홈페이지 소개 범위(코스 그리기, 따라 걷고 달리기, 코스 모양 뱃지, 그린 코스 공개) 안이고, 앱에 없는 기능이나 과장이 없으며, 그대로 콘솔에 넣어도 되는 말투인지 본다 (D-05, `human_verify_mode=end-of-phase`이므로 단계 끝 UAT).

## User Setup Required

- 체크리스트의 「다름 — 고칠 쪽: 콘솔」 항목은 각 제출 때 사용자가 콘솔에서 고친다. 「다름 — 고칠 쪽: 사이트」(Play 공개 전화에 맞춘 `phone`)는 이 계획 밖의 따로 된 커밋이고 D-14를 따른다.

## Next Phase Readiness

- 10-04가 Apple Email Sources 등록 때 체크리스트 Apple 대조표의 「다름 — 고칠 쪽: 콘솔」을 쓴다.
- 10-05의 최종 점검이 `checklist`를 다시 돌린다. `CHECKLIST_SHA` 뒤에 체크리스트를 고치면 `checklist`가 실패한다.
- 푸시하지 않았다.

## Self-Check: PASSED

- 파일 6개 존재, 커밋 `760688a`·`ed80521`이 HEAD의 조상.
- `bash .planning/phases/10-submission-readiness/10-verify.sh checklist` → `RESULT pass checklist 760688ab0670`.
- `grep -c 'Phase 10 D-07' .planning/baseline/DECISIONS.md` = 2, `grep -c '^| U9 |.*| 열림 |$'` = 0, ROADMAP `^| U9 .*| Phase 10 |$` = 0, 체크리스트 「읽기 전」 = 0, `CHECKLIST_SHA` 커밋은 세 파일만 바꿈.
