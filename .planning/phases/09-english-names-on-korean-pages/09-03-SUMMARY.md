---
phase: 09-english-names-on-korean-pages
plan: 03
subsystem: docs-sync
tags: [claude-md, codebase-map, names, decisions, verify-script]
status: complete

requires:
  - "09-01: 두 줄 워드마크(.rp-brand-text·.rp-brand-en, STYLE_SHA), 09-verify.sh 공통부(mkobj·vals·mark·scan·leaks)"
  - "09-02: check-site 15번(BUILD_SHA), 새 키 legal_name_en과 푸터 상호 뒤 괄호(FEAT_SHA)"
provides:
  - "두 CLAUDE.md 방침 구간의 영문 서비스명 행·사업자 정보 표시 행을 Phase 9 적용 상태로 고침 (같은 글)"
  - "README·두 CLAUDE.md·원본 맵의 점검 개수 열다섯 가지와 15번(헤더 RunningPencil·푸터 영문 법인명)"
  - "사실값 키 목록의 legal_name_en, 워드마크 클래스 .rp-brand-text·.rp-brand-en 설명"
  - "이름 표 영문 법인명 행의 들어갈 곳 legal_name_en, 결정 목록 U11 결정됨"
  - "09-verify.sh 모드 docs [draft|commit] (함수 docsrun), EVIDENCE 값 DOCS_SHA"
affects: [09-04, 10-console-checklist]

actuals:
  tokens: 33968
  tasks: 3
  commits: 2
plan_head_before: d1598412e02fbf64eb199922d96fdabdf3eaf1fc
plan_head_after: aa4eca70014c30299b39d8f59aa542d17c7196ee

tech-stack:
  added: []
  patterns:
    - "문서 동기화는 작업 트리에서 열한 파일을 모두 고친 뒤, 그 파일만 HEAD 위에 얹은 매달린 커밋으로 커밋 뒤와 같은 점검(draft)을 먼저 통과시키고 docs: 커밋 하나로 낸다"
    - "문서의 사실값 점검은 leaks와 같은 scan 셈법(파일마다·값마다 더한 줄 − 지운 줄)으로 기준과 대상 사이 열한 파일의 diff를 본다. 전부터 값이 든 줄을 고쳐 쓴 것은 걸리지 않는다"

key-files:
  created:
    - .planning/phases/09-english-names-on-korean-pages/09-03-SUMMARY.md
  modified:
    - CLAUDE.md
    - .claude/CLAUDE.md
    - README.md
    - .planning/codebase/ARCHITECTURE.md
    - .planning/codebase/CONCERNS.md
    - .planning/codebase/CONVENTIONS.md
    - .planning/codebase/STACK.md
    - .planning/codebase/STRUCTURE.md
    - .planning/codebase/TESTING.md
    - .planning/baseline/NAMES.md
    - .planning/baseline/DECISIONS.md
    - .planning/phases/09-english-names-on-korean-pages/09-verify.sh
    - .planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md

key-decisions:
  - "U11은 결정됨(2026-12-05)으로 고쳤다. 사업자 값은 Phase 5, 영문 법인명은 Phase 9 legal_name_en이고, 값은 문서에 적지 않는다"
  - "NAME-01·NAME-03은 이 계획에서 완료로 표시하지 않는다. 라이브 확인 뒤 09-04가 표시한다. PROJECT.md·REQUIREMENTS.md는 고치지 않았다"

patterns-established:
  - "방침 구간 두 사본은 같은 Edit(같은 old·new 글)로 고쳐 바이트까지 같게 둔다"

duration: 11min
completed: 2026-12-05
---

# Phase 9 Plan 03: 문서 동기화 Summary

두 `CLAUDE.md`, 원본 맵 여섯, README, 이름 표, 결정 목록을 Phase 9 뒤의 사이트(두 줄 워드마크 `RunningPencil`, 푸터 영문 법인명 `legal_name_en`)와 점검 열다섯 가지에 맞춰 고치고 `docs:` 커밋 하나(`e3ccbde`)로 냈다. `.claude/CLAUDE.md` 생성 구간은 원본을 고친 뒤 `generate-claude-md`로만 다시 만들었다.

## Performance

- 시작: 2026-12-05 23:13 KST, 끝: 2026-12-05 23:24 KST
- Tasks: 3 (Task 1 원본 맵과 생성 구간, Task 2 사람이 고치는 다섯 파일, Task 3 `docs` 모드와 커밋)
- 바뀐 사이트 파일: 0 (문서만)

## Accomplishments

- 원본 맵: ARCHITECTURE(점검 개수 두 곳과 15번, 「공통」 CSS 행의 워드마크 클래스, 헤더 행의 두 줄 워드마크와 접근 이름, 푸터 행의 로고 묶음 워드마크와 상호 뒤 괄호 영문 법인명), CONVENTIONS(「CSS classes」 워드마크 항목, Linting 줄 열다섯과 15번, Content & Naming Rules의 Phase 9 문장 두 줄과 푸터 사업자 줄, 「사실값 슬롯」 키 목록 `legal_name_en`), STACK(`_data/company.yml` 키 목록과 영문 법인명 문장, check-site 개수와 15번), STRUCTURE(`header.html`·`footer.html`·`common.css` 주석, check-site 개수와 목록), TESTING(개수와 15번), CONCERNS(개수 두 곳)
- `.claude/CLAUDE.md` 생성 구간을 `generate-claude-md`로 다시 만들었다. 방침 구간과 skills 구간 이후는 HEAD와 같았다
- 두 `CLAUDE.md` 방침 구간: 「영문 서비스명 RunningPencil」 행 현재 상태를 Phase 9 적용 상태로, 「사업자 정보 표시」 행 마지막 문장을 `legal_name_en` 문장으로 고쳤다(같은 글)
- 루트 `CLAUDE.md` 나머지: Repository purpose의 `_data/company.yml` 줄(영문 법인명, `legal_name_en` 문장), 공통 블록 목록(`common.css`·`header.html`·`footer.html`), Architecture의 푸터 줄, Content language의 Phase 9 문장 두 개(운영 회사 이름 문장과 도메인 문장은 같은 줄에 글자 그대로), Deploy의 열다섯 가지와 15번
- README check-site 줄, 이름 표 영문 법인명 행, 결정 목록 U11 표 행과 결정 줄
- `docs draft`(커밋 전)와 `docs`(커밋 뒤, 기록 커밋 뒤 한 번 더) 모두 `RESULT pass docs`. 「열다섯」 14줄, 그 가운데 RunningPencil도 든 줄 12줄, 사실값이 든 줄의 순증 없음, 유출 점검 통과(원격 main 뒤 커밋 21개)

## Task Commits

1. **Task 1: 원본 맵 여섯과 생성 구간** — 커밋하지 않음(계획대로). Task 3의 `docs:` 커밋에 들어갔다
2. **Task 2: 두 CLAUDE.md 방침 구간, 루트 CLAUDE.md, README, 이름 표, 결정 목록** — 커밋하지 않음(계획대로). Task 3의 `docs:` 커밋에 들어갔다
3. **Task 3: `docs` 모드와 커밋** — `e3ccbde` (docs: 영문 이름 표기에 맞춰 원본 맵과 CLAUDE.md를 고침, 열한 파일), `aa4eca7` (docs(09-03): 문서 점검 모드와 기록, 두 파일)

## Files Created/Modified

- `CLAUDE.md`, `.claude/CLAUDE.md` — 방침 구간 두 행, 루트의 나머지 절, 생성 구간(도구로 다시 만듦)
- `README.md` — check-site 줄 열다섯 가지와 15번
- `.planning/codebase/ARCHITECTURE.md`·`CONCERNS.md`·`CONVENTIONS.md`·`STACK.md`·`STRUCTURE.md`·`TESTING.md` — 위 Accomplishments
- `.planning/baseline/NAMES.md` — 영문 법인명 행의 들어갈 곳과 근거
- `.planning/baseline/DECISIONS.md` — U11 표 행 상태, `### U11` 절 결정 줄
- `.planning/phases/09-english-names-on-korean-pages/09-verify.sh` — 모드 `docs [draft|commit] [sha]`, 함수 `docsrun`, 상수 `DOCSA`·`DOCSF`·`STALE14`·`STALE9`
- `.planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md` — `## 09-03 문서` 절, `DOCS_SHA`

## Decisions Made

- 문서는 값을 적지 않고 키 이름(`legal_name_en`, `trade_name`, `store_developer_name`)으로만 가리켰다. 고친 뒤에도 열한 파일 모두 파일마다 값이 든 줄 수가 HEAD와 같았다
- NAME-01·NAME-03 완료 표시, PROJECT.md·REQUIREMENTS.md는 이 계획에서 고치지 않았다(09-04와 단계 전환이 맡는다)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - 실행 환경] verify 명령 셋을 `rm` 없이, `git stash create` 없이 같은 단계로 돌림**
- **Found during:** Task 1·2·3 verify
- **Issue:** Task 1·2·3(둘째) verify 명령에 `rm -rf`가 든 `bash -c`가 있어 안전 훅에 막히고, Task 1 verify의 `git stash create`는 stash 금지 지시와 맞지 않는다
- **Fix:** 같은 판정 단계를 저장소 밖 스크래치 폴더에서 `rm` 없이 돌렸다. Task 1 verify의 작업 트리 사본은 `git stash create` 대신 임시 index(`read-tree HEAD`, `add -u`, `write-tree`)로 만든 트리를 `git archive`로 풀었다. 세 명령 모두 종료 코드 0
- **Files modified:** 없음
- **Commit:** 없음

**2. [Rule 2 - 검증 보강] `docs` 모드 음성 대조**
- **Found during:** Task 3
- **Issue:** 사실값·낡은 표기 판정이 헛돌아도(늘 통과해도) 드러나지 않는다
- **Fix:** HEAD 위에 열한 문서를 얹고 이름 표에 `store_developer_name` 값이 든 시험 줄, README에 낡은 점검 개수 줄을 더한 매달린 커밋을 `docs commit`으로 돌려, `STALE14` 1줄과 「사실값: .planning/baseline/NAMES.md」로 `RESULT fail docs 2건`이 나오는 것을 확인했다(시험 줄은 저장소 밖 사본에만 있음). 스크립트에는 음성 대조를 넣지 않고 EVIDENCE에 기록했다
- **Files modified:** `09-EVIDENCE.md`
- **Commit:** `aa4eca7`

## Issues Encountered

None.

## Known Stubs

None.

## Next Phase Readiness

- 09-04가 `final`·`live` 모드를 더하고 푸시 SHA 승인, 푸시, 라이브 확인, NAME-01·NAME-03 완료 표시를 한다
- 아직 푸시하지 않았다(원격 main은 이 계획을 시작할 때와 같다)

## Self-Check: PASSED

- FOUND: 열한 문서, `09-verify.sh`, `09-EVIDENCE.md`, `09-03-SUMMARY.md`
- FOUND: 커밋 `e3ccbde`, `aa4eca7` (HEAD의 조상)
- `docs` → `RESULT pass docs e3ccbded6d83dcff7323681a3f25aed7c2250173` (기록 커밋 뒤 재실행, 유출 점검 커밋 21개)
- Task 3 둘째 verify(문서 커밋 사본의 낡은 표기 0줄, 다시 만든 `.claude/CLAUDE.md`가 커밋·작업 트리와 같음, 기록 커밋은 두 파일만) 통과
- 원격 main 뒤 `docs: ` 제목 커밋 1개, 원격 main은 시작할 때와 같음
