---
phase: 09-english-names-on-korean-pages
plan: 04
subsystem: push-and-live
tags: [push, live-check, english-name, verify-script, release]
status: complete

requires:
  - "09-01: 두 줄 워드마크(STYLE_SHA), 09-verify.sh 공통부와 유출 점검(leaks)"
  - "09-02: check-site 15번(BUILD_SHA), legal_name_en과 푸터 상호 뒤 괄호(FEAT_SHA)"
  - "09-03: 문서 동기화 docs: 커밋(DOCS_SHA)과 docs 모드"
provides:
  - "09-verify.sh 모드 final [sha]·live [sha]와 함수 name02·n2body·n2lines·n2esc·livecheck·lvfetch"
  - "EVIDENCE 값 PUSH_BASE·PUSH_SHA·PUSH_APPROVED·LIVE"
  - "승인한 PUSH_SHA ead9cda를 main에 한 번 푸시(ac87a93..ead9cda, 2026-12-05 23:47:09 KST)"
  - "라이브 확인: 열 경로 200·sha 빌드와 바이트 동일, 여섯 제목 그대로, / 헤더 RunningPencil, 열 경로 푸터 legal_name_en"
affects: [09-verification, 10-console-checklist]

actuals:
  tokens: 4662
  tasks: 2
  commits: 2
plan_head_before: db20436a67a2473d4ea070ec3944dc744752e09d
plan_head_after: b8ca6c4efca5a44057fa01eb2392f54d3f090c9f

tech-stack:
  added: []
  patterns:
    - "푸시 전 final은 원격 main을 B(PUSH_BASE) 또는 sha 둘 중 하나로만 받아, 푸시 뒤에 다시 돌려도 같은 판정이 나온다"
    - "라이브 판정(livecheck)을 푸시 전에 sha 빌드에서 먼저 돌려, 푸시 뒤 live는 바이트 비교와 같은 판정의 반복만 남긴다"
    - "본문 guard(name02)는 음성 대조(삭제 안내 사본의 소개 문장을 바꾼 것)와 함께 둔다"

key-files:
  created:
    - .planning/phases/09-english-names-on-korean-pages/09-04-SUMMARY.md
  modified:
    - .planning/phases/09-english-names-on-korean-pages/09-verify.sh
    - .planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md

key-decisions:
  - "사용자가 커밋 25개와 공개될 글을 보고 PUSH_SHA ead9cda 푸시를 승인했다(「push (권고)」). 2026-12-05 23:47:09 KST에 한 번 푸시했고 live가 23:47:58 KST에 통과했다"
  - "라이브 확인 기록 커밋 b8ca6c4는 푸시하지 않고 로컬에 둔다"
  - "NAME-01·NAME-02·NAME-03을 라이브 확인 뒤 완료로 표시한다"

patterns-established:
  - "푸시 승인은 전체 SHA 하나에만 쓰고, 승인 기록 뒤 final을 다시 통과시킨 다음 \"<sha>:refs/heads/main\" 하나만 푸시한다"

requirements-completed: [NAME-01, NAME-02, NAME-03]

coverage:
  - id: D1
    description: "라이브 / 헤더 홈 링크의 화면 글자에 RunningPencil이 있다 (NAME-01)"
    requirement: NAME-01
    verification:
      - kind: e2e
        ref: "bash .planning/phases/09-english-names-on-korean-pages/09-verify.sh live"
        status: pass
    human_judgment: false
  - id: D2
    description: "처리방침 본문의 「러닝펜슬 앱(이하 \"서비스\")」 소개 문장과 삭제 안내 본문의 「러닝펜슬(개발자 <store_developer_name>) 앱의」 소개 문장이 그대로 있다 (NAME-02)"
    requirement: NAME-02
    verification:
      - kind: automated_ui
        ref: "bash .planning/phases/09-english-names-on-korean-pages/09-verify.sh final (name02와 음성 대조)"
        status: pass
      - kind: e2e
        ref: "bash .planning/phases/09-english-names-on-korean-pages/09-verify.sh live (열 경로가 sha 빌드와 바이트 동일)"
        status: pass
    human_judgment: true
    rationale: "Play 등록정보의 기본 언어가 한국어이고 제목이 「러닝펜슬」이라는 전제(D-02)는 콘솔 값이라 스크립트가 보지 않는다"
  - id: D3
    description: "영문 법인명을 _data/company.yml의 legal_name_en 한 곳에서 읽어 열 경로 푸터 사업자 줄의 상호 뒤 괄호에 그리고, 값이 비면 출력이 그대로다 (NAME-03)"
    requirement: NAME-03
    verification:
      - kind: automated_ui
        ref: "bash .planning/phases/09-english-names-on-korean-pages/09-verify.sh feat commit (빈 값 사본이 부모 빌드와 diff -r 같음)"
        status: pass
      - kind: e2e
        ref: "bash .planning/phases/09-english-names-on-korean-pages/09-verify.sh live"
        status: pass
    human_judgment: false

duration: 20min
completed: 2026-12-05
---

# Phase 9 Plan 04: 푸시와 라이브 확인 Summary

푸시 전 점검 `final`·`live`를 더하고, 사용자가 승인한 `PUSH_SHA` `ead9cda`(커밋 25개)를 `main`에 한 번 푸시했다(`ac87a93..ead9cda`, 2026-12-05 23:47:09 KST). `live`가 23:47:58 KST에 통과했다: 라이브 열 경로가 200이고 sha 빌드와 바이트까지 같으며, `/` 헤더에 RunningPencil이, 열 경로 푸터 사업자 줄에 `legal_name_en` 값이 있다.

## Performance

- 기준: 09-03 마지막 커밋 `db20436`(23:28 KST) 뒤부터 기록 커밋 `b8ca6c4`(23:48 KST)까지 약 20분
- 기록된 시각: Task 1 커밋 23:37, 푸시 23:47:09, `live` 통과 23:47:58(40초), 기록 커밋 23:48 (모두 2026-12-05 KST)
- Tasks: 2 (Task 1 `final`·`live` 모드와 푸시 후보, Task 2 오케스트레이터 checkpoint (c) 승인·푸시·라이브·기록)
- 바뀐 사이트 파일: 0 (점검 스크립트와 EVIDENCE만)

## Accomplishments

- `final [sha]` (기본 `PUSH_SHA`): 원격 main이 `PUSH_BASE`(푸시 전) 또는 sha(푸시 뒤), `PUSH_BASE..sha` 커밋 25개 가운데 `.planning/` 밖을 바꾼 커밋은 STYLE·BUILD·FEAT·DOCS 넷이고 이 순서, 바뀐 파일은 여덟(`_includes/header.html`·`_includes/footer.html`·`_includes/css/common.css`·`_data/company.yml`·`scripts/check-site.sh`·`CLAUDE.md`·`.claude/CLAUDE.md`·`README.md`), 앞 모드 넷(`wordmark`·`buildc`·`feat`·`docs`) 재점검, `PUSH_BASE` 빌드 대비 출력 차이가 로고·상호 줄 범위 안, 열 페이지 모두 `lang="ko"`이고 `en/` 경로 없음, `name02`(처리방침 1줄·삭제 안내 1줄)와 음성 대조, check-site 통과 → `RESULT pass final`
- `live [sha]`: Pages 빌드가 sha인지 보고, 열 경로(`/`, 다섯 고정 URL, 처리방침 보관본 넷)를 `?cb=<sha>`로 받아 200·바이트 동일을 본 뒤 여섯 제목, `/` 헤더 글자, 열 경로 푸터 값을 판정한다. 480초 예산 안에 맞지 않으면 종료 코드 3
- 푸시 승인 (c): 오케스트레이터가 `final`을 다시 통과시키고 공개될 커밋 25개의 추가된 글과 메시지를 모두 읽었다(차단 낱말·사업자 값 순증·로컬 경로 0건). 사용자가 전체 SHA를 보고 「push (권고)」를 골랐다
- 푸시: `PUSH_APPROVED` 기록 → `final` 재실행 통과 → `core.hooksPath=.githooks` 확인 → `git push origin <PUSH_SHA>:refs/heads/main` 한 번. pre-push 훅의 check-site 통과
- `live` → `RESULT pass live ead9cda…` (40초). 기록 커밋 뒤 다시 돌려도 통과. 다섯 고정 URL과 `/`는 200, `/.planning/STATE.md`·`/CLAUDE.md`는 404인 것도 따로 확인했다

## Task Commits

1. **Task 1: `final`·`live` 모드와 푸시 후보** — `ead9cda` (docs(09-04): 푸시 전 점검 모드와 기록, 두 파일). 이 커밋이 `PUSH_SHA`다. 앞 실행자가 냈다
2. **Task 2: 푸시 SHA 승인 (c), 푸시, 라이브, 기록** — 오케스트레이터 checkpoint. 푸시는 `ac87a93..ead9cda`, 기록 커밋 `b8ca6c4` (docs(09-04): 영문 이름 표기의 라이브 확인과 기록, EVIDENCE 하나, 푸시하지 않음)

## Files Created/Modified

- `.planning/phases/09-english-names-on-korean-pages/09-verify.sh` — 모드 `final [sha]`·`live [sha]`, 함수 `name02`·`n2body`·`n2lines`·`n2esc`·`livecheck`·`lvfetch`, 전역 `SITE8`·`LIVEP`·`TRL`
- `.planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md` — `## 09-04 푸시 전 점검`, `## 09-04 푸시와 라이브` 절과 `PUSH_BASE`·`PUSH_SHA`·`PUSH_APPROVED`·`LIVE`

## Requirements

- **NAME-01**: 라이브 `/`의 헤더 홈 링크 화면 글자에 `RunningPencil`이 있다 (`live`, 2026-12-05 23:47:58 KST)
- **NAME-02**: 처리방침 본문의 「러닝펜슬 앱(이하 "서비스")」 문장과 삭제 안내 본문의 「러닝펜슬(개발자 `store_developer_name` 값) 앱의」 문장이 그대로 있다. `final`의 `name02`가 각 1줄을 확인하고 음성 대조에서 걸렸다. 라이브 두 경로는 sha 빌드와 바이트까지 같다
- **NAME-03**: 영문 법인명은 `_data/company.yml`의 `legal_name_en` 한 곳에서 읽어 푸터 사업자 줄의 상호 뒤 괄호에 그린다. 값이 비면 출력이 부모 빌드와 같다(09-02 `feat commit`). 라이브 열 경로 푸터에 그 값이 있다

## Decisions Made

- 푸시는 승인한 전체 SHA 하나만, 한 번 했다. 기록 커밋 `b8ca6c4`와 이 요약·완료 기록 커밋은 로컬에만 있다
- 단계 자체의 완료 표시는 하지 않았다(단계 검증 뒤 오케스트레이터가 한다)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - 검증 보강] `final`이 푸시 전에 sha 빌드로 `livecheck`를 돌림**
- **Found during:** Task 1
- **Issue:** 계획은 제목·헤더 글자·푸터 값을 `live`에서만 본다. 그러면 판정 자체의 잘못이 푸시 뒤에야 드러난다
- **Fix:** 같은 판정을 함수 `livecheck`로 빼고 `final`이 sha 빌드에서 먼저 돌린다
- **Files modified:** `09-verify.sh`
- **Commit:** `ead9cda`

**2. [Rule 3 - 구현] 도우미 함수와 전역을 더함**
- **Found during:** Task 1
- **Issue:** `name02`와 `live`를 계획의 꼴대로 쓰려면 본문 추출·줄 셈·escape·라이브 받기를 나눌 자리가 필요했다
- **Fix:** 함수 `n2body`·`n2lines`·`n2esc`·`livecheck`·`lvfetch`와 전역 `SITE8`·`LIVEP`·`TRL`을 더했다. 앞 모드와 공통부는 고치지 않았다
- **Files modified:** `09-verify.sh`
- **Commit:** `ead9cda`

**3. [기록] `live`의 480초 예산을 스크립트 시작부터 잼**
- **Found during:** Task 1
- **Issue:** 계획은 「모드를 시작한 때부터」이다
- **Fix:** 셸의 `SECONDS`(스크립트 시작부터)로 잰다. 모드 시작보다 앞이라 더 보수적이다
- **Files modified:** `09-verify.sh`
- **Commit:** `ead9cda`

**4. [기록] `live`의 반복 경로를 푸시 전에 돌리지 못함**
- **Found during:** Task 1
- **Issue:** 푸시 전에는 원격 main이 sha가 아니라 `live`가 빌드 전에 끝난다
- **Fix:** 오케스트레이터가 그때 라이브(`ac87a93`)로 읽기만 하는 `live` 시험을 돌려 열 경로 200·바이트 동일까지 8초에 통과하고, 옛 사이트에 RunningPencil·`legal_name_en`이 없어 예상대로 실패하는 것을 확인했다. 푸시 뒤 `live`는 통과했다
- **Files modified:** 없음
- **Commit:** 없음

## Issues Encountered

None.

## Known Stubs

None.

## Next Phase Readiness

- 단계 검증(Phase 9 verification)이 다음이다. 단계 완료 표시는 하지 않았다
- 원격 main은 `ead9cda`이고, 그 뒤 로컬 커밋(기록 커밋 `b8ca6c4`, 이 요약, 완료 기록)은 다음 푸시 때 공개된다

## Self-Check: PASSED

- FOUND: `09-verify.sh`, `09-EVIDENCE.md`, `09-04-SUMMARY.md`
- FOUND: 커밋 `ead9cda`, `b8ca6c4` (HEAD의 조상), 원격 main = `ead9cda` = `PUSH_SHA` = `PUSH_APPROVED`
- EVIDENCE에 `LIVE=2026-12-05 23:47 pass`가 있다
- `git rev-list --count db20436..b8ca6c4` = 2
