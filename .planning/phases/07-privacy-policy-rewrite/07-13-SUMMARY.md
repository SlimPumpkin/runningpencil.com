---
phase: 07-privacy-policy-rewrite
plan: 13
subsystem: docs
tags: [claude-md, codebase-map, generate-claude-md, privacy-policy, versioning, project-md]

requires:
  - phase: 07-privacy-policy-rewrite (07-10)
    provides: "라이브 처리방침 PP_SHA=54e3bc9d12d8 (앵커 17개, 검색 제외·임시 표시 없음, 책임자·연락처 Liquid)"
  - phase: 07-privacy-policy-rewrite (07-12)
    provides: "build 커밋 B1_SHA=28520f62d05e (check-site 6번에 처리방침, 새 9번)"
provides:
  - "원본 맵 커밋 DOCS_MAPS_SHA=af11288d8f7e (CONVENTIONS·ARCHITECTURE·STACK: 점검 아홉, 처리방침 현재 모습, 새 절 「법적 문서 개정과 이전 버전 보관 (Phase 7)」)"
  - "CLAUDE 커밋 DOCS_CLAUDE_SHA=890a39b6cf87 (두 CLAUDE.md 방침 구간 같게, 작업 규칙에 이전 버전 보관·앵커 고정 두 글머리, 루트 본문, .claude/CLAUDE.md 생성 구간 재생성)"
  - "나머지 커밋 DOCS_REST_SHA=09bf80576ee1 (PROJECT Key Decisions 새 행 다섯·기존 세 행 결과, Active 두 줄, 현재 사이트 문단, README 점검 아홉, STRUCTURE 처리방침 줄)"
  - "07-EVIDENCE.md ## 07-13 원본 맵·## 07-13 CLAUDE·## 07-13 나머지 (DOCS7_STALE=OK)"
affects: [07-14 마지막 푸시와 단계 재판정, Phase 8 약관 재작성(같은 보관 꼴·검색 제외 해제·문서 갱신), Phase 9 영문판(/en/…/<시행일>/, 앵커 이름)]

actuals:
  tokens: 8010       # chars/4 측정: git diff 3a53d07afb3e c3e0160의 더해진 줄(STATE.md 제외, SUMMARY·EVIDENCE·deferred-items.md 포함) 32042자
  tasks: 3
  commits: 3         # 측정: git rev-list --count 3a53d07afb3e..HEAD (SUMMARY 작성 때). 이 SUMMARY 문서 커밋과 STATE·ROADMAP 커밋은 뒤에 더해짐
plan_head_before: 3a53d07afb3e7b8463b2bd37211a6c7f60110535
plan_head_after: 09bf80576ee1108a6cd25aded22d069816877cf1

tech-stack:
  added: []
  patterns:
    - "방침 구간은 루트 CLAUDE.md에서 고친 뒤 그 구간을 스크립트로 .claude/CLAUDE.md에 그대로 옮기고, 두 awk 구간을 글자로 비교한다"
    - "생성 구간은 원본 맵 → 생성기 사본 시험(바뀐 블록 이름·방침 구간·블록 밖 글) → 저장소 재생성 → 재생성본과 사본 바이트 비교 순서로만 바꾼다. git archive 트리에서 다시 돌려도 바이트가 같아야 한다"
    - "원본 맵에 새 규칙 절을 더할 때는 목록 항목으로 쓴다 (생성기가 일반 문단을 버림)"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-13-SUMMARY.md
    - .planning/phases/07-privacy-policy-rewrite/deferred-items.md
  modified:
    - .planning/codebase/CONVENTIONS.md
    - .planning/codebase/ARCHITECTURE.md
    - .planning/codebase/STACK.md
    - .planning/codebase/STRUCTURE.md
    - CLAUDE.md
    - .claude/CLAUDE.md
    - .planning/PROJECT.md
    - README.md
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "이전 버전 보관 규칙의 원본은 CONVENTIONS 새 절 「법적 문서 개정과 이전 버전 보관 (Phase 7)」이고, 두 CLAUDE.md 작업 규칙의 두 글머리(보관 꼴, 처리방침 앵커 17개 고정)는 그 절을 원본으로 가리킨다 (나머지 작업 규칙의 원본은 ROADMAP Ground Rules 그대로)"
  - "STRUCTURE.md 디렉터리 배치의 처리방침 줄(noindex 표기)은 이 단계가 거짓으로 만든 문장이라 Task 3 커밋에서 고쳤고, 같은 표의 삭제 안내 줄(Phase 6부터 남은 표기)은 범위 밖이라 deferred-items.md에 적었다"
  - "PROJECT.md를 고친 뒤 생성기 사본이 저장소 .claude/CLAUDE.md와 바이트가 같아(project 블록은 Key Decisions·Context를 싣지 않음) Task 3 커밋에 .claude/CLAUDE.md를 넣지 않았다 (OK regen still same)"

patterns-established:
  - "법적 문서 개정: 현행본을 /<문서 경로>/<시행일>/에 복사 보관, 보관본 noindex와 「이전 버전」 안내, 시행일 = 게시일(front matter updated와 변경 이력 첫 줄 같은 날짜), 변경 전·후 비교 공개, 중대한 변경은 시행 전 또는 동시에 비교 안내. 약관·영문판도 같은 꼴"

requirements-completed: [PRIV-11]

coverage:
  - id: D1
    description: "원본 맵 셋이 처리방침의 현재 모습(점검 아홉, 앵커 17개, 목차 section, Liquid 주석, 검색 제외 없음)과 이전 버전 보관 규칙을 적고, 생성기 사본 시험에서 방침 구간이 그대로다"
    requirement: "PRIV-11"
    verification:
      - kind: other
        ref: "07-13-PLAN.md Task 1 <verify><automated> (DOCS_MAPS_SHA, ## 07-13 원본 맵)"
        status: pass
    human_judgment: false
  - id: D2
    description: "두 CLAUDE.md 방침 구간이 같은 커밋에서 글자까지 같게 고쳐졌고 작업 규칙에 이전 버전 보관 규칙이 있다. .claude/CLAUDE.md 생성 구간은 그 커밋 트리에서 다시 생성한 것과 바이트가 같다 (성공 기준 5)"
    requirement: "PRIV-11"
    verification:
      - kind: other
        ref: "07-13-PLAN.md Task 2 <verify><automated> 두 명령 (DOCS_CLAUDE_SHA, git archive 재생성 cmp)"
        status: pass
    human_judgment: false
  - id: D3
    description: "PROJECT Key Decisions에 Phase 7 결정 다섯 행이 있고, 열 개 문서에 옛 문장·사업자 값·로컬 경로가 0건이다"
    requirement: "PRIV-11"
    verification:
      - kind: other
        ref: "07-13-PLAN.md Task 3 <verify><automated> (DOCS_REST_SHA, DOCS7_STALE=OK, leak·localpaths 줄)"
        status: pass
    human_judgment: false

duration: 9min
completed: 2026-11-30
status: complete
---

# Phase 7 Plan 13: 처리방침 재작성 결과와 이전 버전 보관 규칙 문서화 Summary

**원본 맵 셋·두 `CLAUDE.md`·PROJECT·README에 처리방침 재작성 결과(점검 아홉, 공개 앵커 17개, 검색 제외 해제)와 개정 때 이전 버전을 `/privacy-policy/<시행일>/`에 보관하는 규칙을 적은 문서 커밋 셋 `af11288d8f7e`·`890a39b6cf87`·`09bf80576ee1`. `.claude/CLAUDE.md` 생성 구간은 생성기로만 다시 만들었다.**

## Performance

- **Duration:** 9 min
- **Started:** 2026-11-30T01:50:24Z
- **Completed:** 2026-11-30T01:59:31Z
- **Tasks:** 3
- **Files modified:** 8 (문서 커밋 셋) + 기록 2 (`07-EVIDENCE.md`, `deferred-items.md`)

## Accomplishments

- CONVENTIONS에 새 절 「법적 문서 개정과 이전 버전 보관 (Phase 7)」(보관 경로, 보관본 `noindex`와 「이전 버전」 안내, 시행일 = 게시일, 변경 전·후 비교 공개와 중대한 변경 안내 시점, 약관·영문판도 같은 꼴, 임시 게시본 보관 안 함, 앵커 고정)과 「법적 본문 작성 규칙」 세 글머리(처리방침 앵커 17개, 목차 `section`, Liquid 설명 주석)를 더했다. ARCHITECTURE·STACK은 점검 아홉과 처리방침 현재 모습으로 고쳤다.
- 두 `CLAUDE.md` 방침 표 세 행을 처리방침 Phase 7 결과로 고치고 작업 규칙에 보관 규칙·앵커 고정 두 글머리를 같은 커밋에서 글자까지 같게 넣었다(성공 기준 5). 루트 본문의 Pages 표 처리방침 행, 법적 레이아웃 문단, 「법적 본문 작성 규칙」, 「이메일 수집 폼 없음」, Deploy 점검 나열도 고쳤다.
- PROJECT Key Decisions에 Phase 7 결정 다섯 행(보호책임자 = 대표자, 이전 버전 보관 꼴, 앵커 고정, prod 서울 리전 전제, 국외 이전 국가 모두 열거)을 더하고, Active 두 줄·「현재 사이트」 문단·README 점검 설명을 지금 모습으로 고쳤다.

## Task Commits

1. **Task 1: 원본 맵 셋 + 생성기 사본 시험 (tracer)** - `af11288d8f7e` (docs). Tracer 게이트: verify를 커밋 뒤 다시 돌려 통과한 뒤 Task 2로 넘어감.
2. **Task 2: 두 CLAUDE.md 같은 커밋 + 재생성** - `890a39b6cf87` (docs)
3. **Task 3: PROJECT·README·STRUCTURE + 훑기** - `09bf80576ee1` (docs)

**Plan metadata:** 이 SUMMARY와 `07-EVIDENCE.md`·`deferred-items.md`의 문서 커밋, 그 뒤 STATE·ROADMAP·REQUIREMENTS 커밋

## Files Created/Modified

- `.planning/codebase/CONVENTIONS.md` - 점검 아홉, meta 줄, 검색 제외·지원 이메일 글머리, 법적 본문 규칙 세 글머리, 보관 규칙 새 절
- `.planning/codebase/ARCHITECTURE.md` - 푸시 전 점검 9번, 컴포넌트 표 처리방침 행, Entry Points 처리방침·약관 분리
- `.planning/codebase/STACK.md` - meta 줄, check-site 아홉 가지
- `.planning/codebase/STRUCTURE.md` - 디렉터리 배치 처리방침 줄(앵커 17개, noindex 없음)
- `CLAUDE.md` - 방침 구간·작업 규칙·루트 본문
- `.claude/CLAUDE.md` - 방침 구간(루트와 같음), 생성 구간 stack·conventions·architecture 재생성
- `.planning/PROJECT.md` - Active 두 줄, 현재 사이트 문단, Key Decisions 새 행 다섯·기존 세 행, 마지막 갱신 줄
- `README.md` - 푸시 전 점검 아홉 가지
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - `## 07-13 원본 맵`·`## 07-13 CLAUDE`·`## 07-13 나머지`
- `.planning/phases/07-privacy-policy-rewrite/deferred-items.md` - STRUCTURE 삭제 안내 줄 표기(범위 밖)

## Decisions Made

- 보관 규칙과 앵커 고정 규칙의 원본은 CONVENTIONS 새 절로 두고, 두 CLAUDE.md 작업 규칙 목록 아래 문장이 그 절을 가리키게 했다(계획 지시 그대로).
- Task 3 뒤 생성기 사본이 그대로라(project 블록은 Key Decisions·Context를 싣지 않음) `.claude/CLAUDE.md`를 다시 커밋하지 않았다.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] STRUCTURE.md 디렉터리 배치의 처리방침 줄이 `noindex`라고 적고 있었다**
- **Found during:** Task 3 (훑기)
- **Issue:** Phase 7 재작성으로 처리방침의 검색 제외가 없어졌는데 STRUCTURE 디렉터리 배치 주석이 아직 `noindex`라고 적었다. 계획의 옛 문장 셋에 들지 않아 verify는 보지 않는 줄이다.
- **Fix:** 「(front matter + 카드 본문, 앵커 17개, noindex 없음)」으로 고쳤다. 같은 표의 삭제 안내 줄(Phase 6부터 남은 표기)은 이 단계가 만든 문제가 아니라 고치지 않고 `deferred-items.md`에 적었다.
- **Files modified:** `.planning/codebase/STRUCTURE.md` (Task 3 허용 파일)
- **Verification:** Task 3 verify가 커밋 파일 허용 목록 안이라 통과. 생성기 사본은 그대로(STRUCTURE는 생성 구간의 원본이 아님)
- **Committed in:** `09bf80576ee1` (Task 3 커밋)

---

**Total deviations:** 1 auto-fixed (1 bug)
**Impact on plan:** 문서 정확성만 고친 것이고 사이트 출력·생성 구간에는 영향이 없다.

## Issues Encountered

None.

## Known Stubs

None. 이 계획은 문서만 고쳤고 사이트 파일을 바꾸지 않았다(세 커밋의 파일 목록에 사이트 파일 없음).

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- 07-14가 이 세 문서 커밋과 07-12 build 커밋(B1)을 한 번에 푸시하고 단계를 다시 판정한다. 푸시는 하지 않았다.
- 보관본 폴더는 첫 개정 때 생기고, 변경 전·후 비교의 모양(표·문단)도 그때 정한다(계획 가정). 작성지침 2026.4 §24와 D-18의 차이는 비차단 위험으로만 남는다.
- Phase 8(약관)은 같은 보관 꼴과 검색 제외 해제를 쓰고, 그 단계 문서 갱신에서 방침 표의 「약관에는 아직」 상태와 deferred-items.md의 STRUCTURE 삭제 안내 줄을 함께 고친다.

## Self-Check: PASSED

- 파일: 수정 8개와 `07-EVIDENCE.md`가 있고, `07-13-SUMMARY.md`·`deferred-items.md`가 있다.
- 커밋: `af11288d8f7e`, `890a39b6cf87`, `09bf80576ee1`이 HEAD의 조상이다.
- verify: Task 1, Task 2 두 명령, Task 3를 SUMMARY 작성 직전에 다시 돌려 모두 exit 0. 세 커밋의 파일은 문서뿐이다. `07-EVIDENCE.md`·`deferred-items.md`에 로컬 경로 모양과 홈 경로 문자열 0건.

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-30*
