---
phase: 07-privacy-policy-rewrite
plan: 02
subsystem: planning-docs
tags: [roadmap, external-gates, decisions, user-tasks, privacy-policy]
status: complete

# Dependency graph
requires:
  - phase: 07-privacy-policy-rewrite
    provides: "07-01의 TOOLS_BASE=OK, 07-EVIDENCE.md 머리 규칙과 공통 규칙(「모든 task에 적용하는 규칙」), 스크래치 $W/lib.sh의 vals"
provides:
  - "ROADMAP §Phase 7 External gates 줄이 D-28의 게이트 열 가지(①~⑩)와 D-07(①~⑤)을 적음. 보호책임자 값·U3(보호책임자)·U5·U7은 더 이상 막지 않음 (ROADMAP_SHA=8f86a5dbfbbe, ROADMAP 한 파일)"
  - "ROADMAP External Gates 표: U3·U5·U7 행 새 글, 새 행 넷(Phase 7 앱 작업 묶음 D-07 ①~⑤, Phase 7 콘솔 값 D-28 ②⑧⑨, 네이버클라우드 처리 사실 D-28 ③⑦, 관리적 조치·처리 근거·법적 구분 D-28 ④⑤), 「이미 결정된 항목」에 P1(D-11)"
  - "결정 목록 U3·U5·U7·P1 상태·막는 단계와 절 끝 결정 줄, N1·N4·N5·N6 성격 (DEC_SHA=20061a12ad2d)"
  - "절차서 작업 12: 3번 Meta 대시보드 「자동 이벤트 로깅」 토글, 6번 Analytics 데이터 공유·데이터 처리 약관, 7번 Google 신호, 8번 Google 계약 법인. 확인·넘길 것 항목 수 여덟 (07-05가 콘솔 값을 받을 때 씀)"
  - "07-EVIDENCE.md `## 07-02 ROADMAP`·`## 07-02 결정 목록` 구간"
affects: [07-03, 07-05, 07-06, 07-07, 07-08, 07-10, 07-13]

# Actuals (#2632)
actuals:
  tokens: 1611     # chars/4: ROADMAP·DECISIONS·USER-TASKS 추가 줄 5545자(1386) + EVIDENCE 추가 줄 900자(225). SUMMARY 제외
  tasks: 2
  commits: 2       # 측정값: git rev-list --count plan_head_before..HEAD (task 커밋 둘). 이 SUMMARY·EVIDENCE 문서 커밋과 STATE·ROADMAP 기록 커밋은 그 뒤
plan_head_before: cb1df190a19dc0d99ecb03475022b5cc4950b124
plan_head_after: 20061a12ad2d2f3515fdbde5a0bfb61164e2d887

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "게이트가 바뀌는 단계는 「막는 단계」의 정본인 ROADMAP External Gates를 먼저, ROADMAP 한 파일만 담은 문서 커밋으로 고친 뒤 결정 목록을 그에 맞춘다 (D-29)"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-02-SUMMARY.md
  modified:
    - .planning/ROADMAP.md
    - .planning/baseline/DECISIONS.md
    - .planning/baseline/USER-TASKS.md
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "ROADMAP 게이트는 CONTEXT D-29의 옛 괄호(게이트 여섯, D-07 ①②③)가 아니라 D-28 열 가지와 D-07 ①~⑤로 적었다 (계획의 결정 범위)"
  - "결정 목록의 U5·U7·P1 「막는 단계」 칸도 ROADMAP 새 칸에 맞췄다(U5·P1 「없음 (결정됨)」, U7 「Phase 8 (Phase 7은 막지 않음)」). 계획은 U3 칸만 주었지만 결정 목록 머리 규칙상 ROADMAP과 다르면 결정 목록을 고친다"
  - "요구사항 PRIV-03·PRIV-07·PRIV-09는 완료 처리하지 않았다. 문서만 고친 계획이고 requirements.ready-ids가 세 개 모두 blocked(뒤 계획도 선언)"

patterns-established:
  - "07-05의 콘솔 값 요청은 절차서 작업 12의 1~8번을 쓴다. 6~8번 화면 이름은 콘솔 표시를 따른다"

requirements-completed: []

coverage:
  - id: D1
    description: "ROADMAP §Phase 7 External gates 줄을 D-28 열 가지로 바꾸고 External Gates 표의 U3·U5·U7 행, 새 행 넷, P1 문장을 더한 ROADMAP 단독 문서 커밋"
    verification:
      - kind: other
        ref: "07-02-PLAN.md Task 1 <verify> (bash 임시 파일로 실행, Task 2 뒤 다시 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "결정 목록 U3·U5·U7·P1·N1·N4·N5·N6과 절차서 작업 12를 Phase 7 결정에 맞춘 두 파일 문서 커밋"
    verification:
      - kind: other
        ref: "07-02-PLAN.md Task 2 <verify> (bash 임시 파일로 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "작업 12 6~8번의 콘솔 메뉴 경로(Analytics 관리 > 계정 설정·데이터 수집, Firebase 개인정보 보호 화면, Cloud 결제 계정)가 실제 콘솔 표시와 맞는지"
    verification: []
    human_judgment: true
    rationale: "콘솔 화면은 사용자 계정으로만 보인다. 절차서에 「콘솔 표시를 따른다」고 적었고 07-05에서 사용자가 실제 화면으로 확인한다"

duration: 약 6분
completed: 2026-11-27
---

# Phase 7 Plan 02: ROADMAP 외부 게이트와 결정 목록·절차서 작업 12 정정 Summary

**ROADMAP §Phase 7 게이트를 D-28 열 가지(①~⑩)로 바꾼 ROADMAP 단독 문서 커밋과, 결정 목록 U3·U5·U7·P1·N1·N4·N5·N6 및 절차서 작업 12(Analytics 데이터 공유·데이터 처리 약관, Google 신호, Google 계약 법인, Meta 토글)를 Phase 7 결정에 맞춘 문서 커밋**

## Performance

- **Duration:** 약 6분
- **Started:** 2026-11-27T14:50:47Z
- **Completed:** 2026-11-27T14:55:05Z (Task 2 커밋 시각. 기록 커밋들은 그 뒤)
- **Tasks:** 2
- **Files modified:** 4 (+ SUMMARY 1)

## Accomplishments
- ROADMAP §Phase 7 「External gates」 줄이 D-28 ①~⑩을 적고, 옛 문장(「보호책임자 값이 들어온 뒤」, U3·U5·U7이 막음)이 사라졌다. 이 커밋은 ROADMAP 한 파일만 담고 07-01 기록 커밋 다음, 게이트를 다루는 Phase 7 첫 문서 커밋이다 (D-29)
- External Gates 표: U3(대표자로 결정, 사실 대조는 D-27 때문에 D-28 ④로), U5(결정됨, 없음), U7(앱 반영됨, Phase 8) 행을 고치고 Phase 7 앱 작업 묶음·콘솔 값·네이버클라우드 처리 사실·관리적 조치 확인 행 넷을 더했다. P1은 「이미 결정된 항목」으로 닫혔다
- 결정 목록 여덟 행과 U3·U5·U7·P1 절 끝 결정 줄(U3에는 시행령 제32조②2호 가목 근거), 절차서 작업 12의 3번 교체와 6~8번 추가

## Task Commits

1. **Task 1: ROADMAP External gates·External Gates 표 (tracer)** - `8f86a5dbfbbe` (docs). Tracer 게이트: 대화형·end-of-phase·automated만이라 verify를 다시 돌려 통과(rc=0) 뒤 Task 2로 진행
2. **Task 2: 결정 목록·절차서 작업 12** - `20061a12ad2d` (docs)

**Plan metadata:** `da032f3` SUMMARY·EVIDENCE 문서 커밋, `b3133fe` STATE·ROADMAP 기록 커밋, 그 뒤 보충 커밋 하나(누출 점검 기록, STATE Blockers 줄 정정. 07-01의 `cb1df19`와 같은 방식)

## Files Created/Modified
- `.planning/ROADMAP.md` - §Phase 7 External gates 줄, External Gates 표(U3·U5·U7 행, 새 행 넷), 「이미 결정된 항목」의 P1
- `.planning/baseline/DECISIONS.md` - 한눈에 보기 U3·U5·U7·P1 상태·막는 단계, P1 주석, U3·U5·U7·P1 절 끝 결정 줄, N1·N4·N5·N6 성격
- `.planning/baseline/USER-TASKS.md` - 작업 12의 3번, 6~8번, 콘솔 표시 줄, 항목 수 여덟
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - `## 07-02 ROADMAP`(ROADMAP_SHA, check-site 통과, OK site-clean 07-02-t1), `## 07-02 결정 목록`(DEC_SHA, check-site 통과, OK site-clean 07-02-t2)

## Decisions Made
- ROADMAP 글은 계획이 준 문장을 그대로 썼다. CONTEXT D-29의 「게이트 여섯」·「D-07 ①②③」은 연구 뒤 결정 전에 쓰인 것이라 따르지 않았다
- 요구사항 PRIV-03·PRIV-07·PRIV-09는 완료 처리하지 않았다(ready-ids 모두 blocked, 문서만 고친 계획)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] 결정 목록 U5·U7·P1의 「막는 단계」 칸을 ROADMAP 새 칸에 맞춤**
- **Found during:** Task 2
- **Issue:** 계획은 「막는 단계」 칸을 U3에만 주었다. U5·U7·P1 칸이 「Phase 7」로 남으면 방금 고친 ROADMAP(U5 「없음 (결정됨)」, U7 「Phase 8 (Phase 7은 막지 않음)」, P1 「이미 결정된 항목」)과 어긋나고, 결정 목록 머리 규칙(정본은 ROADMAP, 다르면 결정 목록을 고침)과 이 task의 done(「Phase 7 게이트·결정과 어긋나지 않는다」)을 어긴다
- **Fix:** U5 「없음 (결정됨)」, U7 「Phase 8 (Phase 7은 막지 않음)」, P1 「없음 (결정됨)」으로 고치고 P1 주석 줄에 「이미 결정된 항목」으로 옮겨졌다는 한 문장을 더했다. 절 끝 결정 줄에도 막지 않는다는 사실을 적었다
- **Files modified:** `.planning/baseline/DECISIONS.md`
- **Verification:** Task 2 verify exit 0 (verify는 이 칸을 보지 않음). EVIDENCE `## 07-02 결정 목록`에 기록
- **Committed in:** `20061a12ad2d` (Task 2 커밋)

---

**Total deviations:** 1 auto-fixed (1 bug: 정본과 어긋나는 칸)
**Impact on plan:** 같은 파일 같은 표 안의 칸 셋. 범위는 늘지 않았다.

## Issues Encountered
- STATE.md Blockers의 「사용자·법률 결정」 두 줄이 U5 → Phase 7, U7 → Phase 7·8로 남아 고친 ROADMAP과 어긋났다. 보충 커밋에서 U3(사실 대조만 D-28 ④), U5(결정됨), U7(Phase 8)로 고치고 Phase 7 게이트 정본이 ROADMAP D-28 ①~⑩이라는 줄을 더했다(`state validate` valid)
- 작업 12의 3번 「앱 설정과 대시보드 가운데 하나라도 끄면 꺼집니다」는 CONTEXT D-06(「대시보드 쪽을 따릅니다」)과 표현이 다르지만 07-RESEARCH 항목 10이 Meta 문서로 「둘 중 하나라도 끄면 꺼짐」이 더 정확하다고 적고 둘 다 끄는 D-06 결론은 그대로라 불일치가 아니다
- ROADMAP §Phase 7 「Depends on」 줄에 「Phase 5 (이메일 게이트·보호책임자 값)」이 남아 있다. 계획 범위 밖이고 verify도 보지 않아 고치지 않았다. 07-13(원본 맵·문서 커밋) 때 함께 보면 된다

## 값 누출 점검
- `vals filled=3 emitted=3`, `leak .planning=0 messages=0` (EVIDENCE `## 07-02 결정 목록`). (a)·(b)는 07-02 커밋 넷 뒤 HEAD에서 bash로 다시 돌렸고, (c) staged diff 점검은 SUMMARY 문서 커밋·STATE 기록 커밋·보충 커밋 직전마다 0건이었다. 사업자 값은 이 계획의 어느 글에도 적지 않았다

## User Setup Required
None - 이 계획은 사용자 작업을 만들지 않았다. 작업 12의 새 항목 6~8은 07-05에서 사용자에게 요청한다.

## Next Phase Readiness
- 07-03(게이트 전 데이터 목록 정정)이 바로 이어질 수 있다. 결정 목록이 P1을 「데이터 목록 「prod 전제」 절」로 가리키므로 07-03이 그 절에 prod 리전 전제 줄을 더해야 가리킴이 맞는다
- 사이트 파일은 바뀌지 않았고 푸시하지 않았다

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-27*

## Self-Check: PASSED

- 파일: 07-02-SUMMARY.md, 07-EVIDENCE.md 구간 둘 있음
- 커밋: 8f86a5dbfbbe, 20061a12ad2d 모두 HEAD의 조상
- Task 1·2 verify를 SUMMARY 작성 뒤 다시 돌려 둘 다 exit 0
