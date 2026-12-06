---
phase: 10-submission-readiness
plan: 01
subsystem: infra
tags: [bash, curl, gh-api, github-pages, live-check, claude-md]

requires:
  - phase: 09-english-names-on-korean-pages
    provides: 09-verify.sh 공통부·유출 점검·docsrun 꼴, 원격 main ead9cda(지금 라이브)
provides:
  - scripts/check-live.sh — 배포 뒤 라이브 확인 (대장 라이브 행 200·리디렉션 없음, 여섯 경로 제목, 올리지 않는 파일 404, 대장·페이지 대조)
  - 10-verify.sh 공통부와 모드 leaks·livecheck·paths·docs (뒤 계획 넷이 모드를 더한다)
  - 10-EVIDENCE.md 값 PHASE_BASE·MILESTONE_BASE·LIVE_ORIGIN·TOOL_SHA·DOCS_SHA
  - 두 CLAUDE.md 방침 구간과 ROADMAP Ground Rules의 D-15(배포 뒤 라이브 확인)·D-14(심사 중 푸시) 불릿
affects: [10-02, 10-03, 10-04, 10-05, 999.1 호스팅 이전]

actuals:
  tokens: 12168
  tasks: 4
  commits: 6
plan_head_before: 8e0132bf0c3e4531ea09c291985bbf4d1f9b75a4
plan_head_after: 0d6bc38a677bd7bfe74d5f5edcf9acc798a2db64

tech-stack:
  added: []
  patterns:
    - "배포 뒤 확인은 그 커밋의 대장·check-site.sh를 git show로 읽는다 (사본 없음)"
    - "호스팅에 따른 부분은 wait_pages_build 함수 하나"
    - "음성 대조는 시험용 환경 변수로 넣는 한 줄 차이 사본으로 하고, 종료 코드가 정확히 1이어야 잡은 실패로 센다"

key-files:
  created:
    - scripts/check-live.sh
    - .planning/phases/10-submission-readiness/10-verify.sh
    - .planning/phases/10-submission-readiness/10-EVIDENCE.md
  modified:
    - CLAUDE.md
    - .claude/CLAUDE.md
    - README.md
    - .planning/ROADMAP.md
    - .planning/baseline/URLS.md
    - .planning/codebase/ARCHITECTURE.md
    - .planning/codebase/CONVENTIONS.md
    - .planning/codebase/STACK.md
    - .planning/codebase/STRUCTURE.md
    - .planning/codebase/TESTING.md

key-decisions:
  - "check-live.sh는 원격 main만 확인한다. 다른 커밋을 주면 도구 오류(2)로 끝난다"
  - "404 대상은 FORBIDDEN 항목마다 그 커밋의 첫 추적 파일과 _data/company.yml이고, 지금은 11개다"
  - "대장·페이지 대조는 빌드 대기 전에 한 번 하고, 빌드 뒤 재확인 창(기본 120초)은 라이브 문제에만 쓴다"
  - "docs draft의 대상은 HEAD 위에 작업 트리의 열 문서만 덮어쓴 매달린 커밋(mkobj)이다. HEAD archive에 열 문서를 덮어쓴 사본과 같다"

patterns-established:
  - "10-verify.sh 모드는 먼저 leaks(facts·path·deny·shape)를 돌고, 뒤 계획은 모드를 더하기만 한다"
  - "SHAPE 일곱 갈래는 실행할 때 조각을 이어 만든 시험 줄로 갈래마다 확인하고, 단계 문서 열 개에서 오탐이 없는지 본다"

requirements-completed: [SUBMIT-03, SITE-04]

coverage:
  - id: D1
    description: "scripts/check-live.sh가 지금 라이브(원격 main ead9cda)의 대장 라이브 행 10개를 리디렉션 없이 200으로, 여섯 경로 제목을 기대값과 같게, 올리지 않는 파일 11개를 404로 확인한다"
    requirement: "SUBMIT-03"
    verification:
      - kind: e2e
        ref: "bash scripts/check-live.sh"
        status: pass
      - kind: e2e
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh livecheck"
        status: pass
    human_judgment: false
  - id: D2
    description: "음성 대조 다섯(N1 끝 슬래시 없는 URL, N2 틀린 제목, N3 대장에만 있는 경로, N4 200인 금지 경로, N5 대장에서 뺀 페이지)이 모두 종료 코드 1과 원인 글로 실패한다"
    requirement: "SUBMIT-03"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh livecheck"
        status: pass
    human_judgment: false
  - id: D3
    description: "기존 세 경로가 마일스톤 시작 커밋 3530c42와 같은 경로·제목이고 지우거나 옮긴 커밋이 없다는 기록"
    requirement: "SITE-04"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh paths"
        status: pass
    human_judgment: false
  - id: D4
    description: "두 CLAUDE.md 방침 구간·ROADMAP Ground Rules·루트 Deploy·원본 맵·README에 D-15·D-14 규칙과 부르는 법이 같은 글로 있고 생성 구간은 다시 만든 것과 같다"
    requirement: "SUBMIT-03"
    verification:
      - kind: other
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh docs"
        status: pass
    human_judgment: false
  - id: D5
    description: "운영자가 CLAUDE.md만 읽고 배포 뒤 확인 절차와 심사 중 푸시 규칙을 찾아 따를 수 있는지 (글의 읽힘)"
    verification: []
    human_judgment: true
    rationale: "규칙 글이 자리와 글자로 맞는지는 docs가 보지만, 운영자가 이해하고 따를 수 있는 글인지는 사람이 읽어야 한다 (단계 끝 UAT)"

duration: 18min
completed: 2026-12-06
status: complete
---

# Phase 10 Plan 01: 배포 뒤 라이브 확인 스크립트와 운영 규칙 Summary

**URL 대장의 라이브 행 10개·여섯 경로 제목·올리지 않는 파일 11개를 원격 main 빌드 뒤에 확인하는 `scripts/check-live.sh`, 음성 대조 다섯과 마일스톤 시작 커밋 대비 경로 대조, 두 `CLAUDE.md`·Ground Rules의 D-15·D-14 규칙**

## Performance

- **Duration:** 약 18분
- **Started:** 2026-12-06T03:18:26Z
- **Completed:** 2026-12-06T03:36:42Z
- **Tasks:** 4
- **Files modified:** 13

## Accomplishments

- `scripts/check-live.sh`(실행 비트, bash 3.2): 원격 main만 받는다. 그 커밋의 `.planning/baseline/URLS.md`와 `scripts/check-site.sh`(`EXPECTED_TITLES`·`FORBIDDEN`)를 `git show`로 읽는다. `wait_pages_build`(유일한 `gh api` 호출, 420초·30초 간격, 시간 초과는 3)로 빌드를 기다린 뒤 라이브 행을 리디렉션 없이 받아 `200 `만 통과로 본다. 여섯 경로 제목, 올리지 않는 파일 404, 대장·페이지 대조를 본다. 빌드 뒤 재확인 창은 120초다. 지금 라이브에서 `check-live: 통과 (커밋 ead9cdaa98f5, URL 10개, 404 11개)`를 냈다.
- `10-verify.sh`: 09의 공통부를 옮겼다. 유출 점검 종류는 넷이다(facts·path·deny·shape). 고정 예외 3줄은 세 파일의 `list_connected_browsers` 줄이고, 그 값이 원격 main의 `_data` 밖 추적 파일에 있는지도 본다. `SHAPE` 일곱 갈래마다 시험 줄로 확인하고, 단계 문서 열 개에서 오탐이 없는지 본다. 모드는 `leaks`·`livecheck`(양성과 음성 N1~N5)·`paths`·`docs`다.
- 마일스톤 시작 커밋 `3530c42`와 비교한 경로 대조를 기록했다. 세 파일은 세 커밋(마일스톤 시작·HEAD·원격 main)에 모두 있고, 그때 원본의 제목이 지금 기대 제목과 같다. 지우거나 옮긴 커밋은 0개이고 permalink는 없으며 CNAME은 같다. 음성 대조 둘은 커밋을 하나씩 냈다.
- D-15(배포 뒤 `scripts/check-live.sh <푸시한 커밋>`)·D-14(심사 중 출력 변경 푸시 금지, 출력이 그대로인 푸시는 빌드 비교 뒤) 불릿을 넣었다. 두 `CLAUDE.md` 방침 구간에서는 다섯 URL 불릿 바로 뒤 3·4번째이고, ROADMAP Ground Rules에도 같은 글로 넣었다. 루트 「Deploy」에는 부르는 법·종료 코드·빌드 비교(`git archive` + production 빌드 + `diff -r`)를 적었다. 원본 맵 다섯, README, URL 대장 머리, 999.1 Notes도 고쳤다. `.claude/CLAUDE.md` 생성 구간은 `generate-claude-md`로 다시 만들었다.

## Task Commits

1. **Task 1: 라이브 확인 한 줄기** — `848463b` (build: 배포 뒤 라이브 확인 스크립트 추가), `97c3a5b` (docs(10-01): 단계 점검 스크립트와 라이브 확인 기록)
2. **Task 2: 404·대장 대조·음성 넷·경로 대조** — `d742c3e` (build: 라이브 확인에 올리지 않는 파일 404와 대장·페이지 대조를 더함, `TOOL_SHA`), `1018d0f` (docs(10-01): 라이브 확인 음성 대조와 마일스톤 경로 대조 기록)
3. **Task 3: 규칙 원고** — 커밋 없음 (계획대로 Task 4가 `docs draft` 통과 뒤 한 커밋으로 올림)
4. **Task 4: 문서 점검과 열 문서 커밋** — `9b10d7c` (docs: 배포 뒤 라이브 확인과 심사 중 푸시 규칙 (D-14, D-15), `DOCS_SHA`), `0d6bc38` (docs(10-01): 문서 점검 모드와 기록)

여섯 커밋 모두 trailer가 한 줄이다. 아무것도 푸시하지 않았다(원격 main은 그대로 `ead9cda`).

## Files Created/Modified

- `scripts/check-live.sh` — 배포 뒤 라이브 확인 (새 파일, 100755)
- `.planning/phases/10-submission-readiness/10-verify.sh` — 단계 점검 공통부와 모드 넷
- `.planning/phases/10-submission-readiness/10-EVIDENCE.md` — `PHASE_BASE`·`MILESTONE_BASE`·`LIVE_ORIGIN`·`TOOL_SHA`·`DOCS_SHA`와 확인 기록
- `CLAUDE.md`, `.claude/CLAUDE.md` — 방침 구간 불릿 둘과 끝 문단의 `CONSOLE-CHECKLIST.md`, 루트 「Deploy」 문단, 생성 구간 재생성
- `.planning/ROADMAP.md` — Ground Rules 불릿 둘(두 번째 불릿 끝의 미래형 문장 지움), 999.1 Notes 불릿
- `README.md`, `.planning/baseline/URLS.md`, `.planning/codebase/{STACK,ARCHITECTURE,CONVENTIONS,STRUCTURE,TESTING}.md` — 배포 뒤 라이브 확인 이름과 하는 일

## Decisions Made

- 위 frontmatter `key-decisions` 넷. 모두 계획 안에서 구현을 고른 것이고 새 사용자 결정은 없다.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] `docs` 모드의 기준 파일 폴더 만들기**
- **Found during:** Task 4 (`docs draft` 첫 실행)
- **Issue:** `${dcx%/*}`가 슬래시 없는 `CLAUDE.md`에서 그대로 `CLAUDE.md`를 돌려줘, 그 이름의 폴더를 만든 뒤 `git show` 출력이 막혔다(도구 오류 2)
- **Fix:** `dirname`으로 폴더를 만든다
- **Files modified:** `.planning/phases/10-submission-readiness/10-verify.sh`
- **Verification:** `docs draft`·`docs commit` 통과. 음성 확인으로 ROADMAP의 D-14 불릿과 `.claude/CLAUDE.md` 방침 구간을 일부러 바꾸면 두 건이 실패하는 것을 본 뒤 되돌렸다
- **Committed in:** `0d6bc38`

**2. [작은 구현 선택] TESTING.md 「이 스크립트」 두 곳을 이름으로 바꿈**
- **Found during:** Task 3
- **Issue:** Runner 첫 불릿을 둘로 나누자 이어지는 pre-push·린터 불릿의 「이 스크립트」가 어느 스크립트인지 모호해졌다
- **Fix:** 두 곳을 `scripts/check-site.sh`로 바꾸고, Config 줄에 「`scripts/check-live.sh`도 여기서 읽는다」를 더했다
- **Committed in:** `9b10d7c`

---

**Total deviations:** 2 (버그 1, 문서 명확화 1)
**Impact on plan:** 범위 밖 변경 없음. 사이트 원본·`.githooks/pre-push`·`scripts/check-site.sh`는 바꾸지 않았다(`docs`가 확인).

## Issues Encountered

- `generate-claude-md`가 원본 맵에서 새로 더한 목록 줄 뒤에 빈 줄을 하나씩 더 그린다(stack·conventions·architecture 구간에 세 곳). 생성 구간은 손으로 고치지 않는다는 규칙대로 그대로 두었고, `docs`의 재생성 비교는 같다고 판정했다.
- 계획 Task 3 verify 명령과 다른 bash 명령은 안전 훅에 막히지 않았다(`rm`이 든 `bash -c` 명령은 쓰지 않았다).

## Known Stubs

없음. D-14 불릿과 방침 구간 끝 문단이 가리키는 `.planning/baseline/CONSOLE-CHECKLIST.md`는 계획대로 10-03이 만든다(`docs`는 파일이 있는지 보지 않는다).

## User Setup Required

없음.

## Next Phase Readiness

- 10-02~05는 `10-verify.sh`에 모드를 더하기만 한다. `ev`가 읽는 EVIDENCE 이름은 공통 규칙 6의 목록이다.
- 10-05의 푸시 승인에서 고정 예외 3줄(10-CONTEXT·10-RESEARCH·10-VALIDATION의 `list_connected_browsers` 줄)을 함께 보인다.
- 푸시 뒤에는 `scripts/check-live.sh <푸시한 커밋>`으로 같은 확인을 다시 한다(10-05).

---
*Phase: 10-submission-readiness*
*Completed: 2026-12-06*

## Self-Check: PASSED

- 만든 파일 넷(`scripts/check-live.sh`, `10-verify.sh`, `10-EVIDENCE.md`, 이 요약)이 있고, 여섯 커밋(`848463b` `97c3a5b` `d742c3e` `1018d0f` `9b10d7c` `0d6bc38`)이 HEAD의 조상이다.
- `10-verify.sh` `livecheck`·`paths`·`docs`·`leaks`가 모두 `RESULT pass`, `scripts/check-site.sh`가 커밋마다 통과했다.
