---
phase: 09-english-names-on-korean-pages
plan: 01
subsystem: shared-header-footer
tags: [wordmark, english-name, header, footer, common-css, verify-script]
status: complete

requires: []
provides:
  - "헤더 홈 링크와 푸터 로고 묶음의 두 줄 워드마크 「러닝펜슬」/「RunningPencil」 (style 커밋 0d50c46, 열 페이지 출력)"
  - "헤더 홈 링크 접근 이름 「러닝펜슬 RunningPencil 홈」"
  - "「공통」 규칙 `.rp-brand-text`(두 줄 묶음)·`.rp-brand-en`(영문 줄)"
  - "09-verify.sh 공통부, 유출 점검(leaks), `wordmark [draft|commit] [sha]` 모드"
  - "09-EVIDENCE.md 값 WORDMARK_APPROVED, WORDMARK_OK, STYLE_SHA"
affects: [09-02, 09-03, 10-console-checklist]

actuals:
  tokens: 6730
  tasks: 3
  commits: 2
plan_head_before: e76dee2c0878e10abee423d9c324827da6830f63
plan_head_after: 30e5e07ee0e1ad1745a3c16c4bc2e4d7ffb6d23e

tech-stack:
  added: []
  patterns:
    - "공유 include의 시각 변경은 화면 승인 → 승인 blob 해시 기록 → 같은 blob인지 확인 뒤 `style:` 커밋 → `wordmark commit`으로 부모 대비 출력 차이 범위·음성 대조·check-site·유출을 한 번에 판정"
    - "두 이름 사이 공백은 flex 묶음 안의 공백뿐인 글자라 화면에 그려지지 않고, textContent는 「러닝펜슬 RunningPencil」로 읽힌다"

key-files:
  created:
    - .planning/phases/09-english-names-on-korean-pages/09-verify.sh
    - .planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md
  modified:
    - _includes/header.html
    - _includes/footer.html
    - _includes/css/common.css

key-decisions:
  - "워드마크 최종 값은 출발값 그대로다: 영문 줄 12px·굵기 700·자간 0, 두 줄 묶음 줄 간격 1.15, 색은 물려받음(헤더 #2B2B2B, 푸터 영문 줄 #D8D4CB). 사용자가 1280px·375px 캡처를 보고 2026-12-05 승인했다"
  - "style 커밋은 세 사이트 파일만 담았고, 점검 스크립트와 기록은 따로 docs(09-01) 커밋 두 파일로 냈다"

patterns-established:
  - "시각 변경 커밋과 그 기록 커밋을 나누고, 기록 커밋 뒤 `wordmark commit`을 다시 돌려 기록 커밋도 유출 점검에 들어가게 한다"

duration: 15min
completed: 2026-12-05
---

# Phase 9 Plan 01: 두 줄 워드마크 Summary

헤더 홈 링크와 푸터 로고 묶음을 「러닝펜슬」 아래 작은 「RunningPencil」을 둔 두 줄 워드마크로 바꿔, 모든 HTML 페이지 열 개의 헤더 화면 글자에 영문 서비스명이 대소문자 그대로 나오게 했다 (NAME-01).

## Performance

- 시작: 2026-12-05 22:28 KST (실행 시작 기록 커밋 뒤), 끝: 2026-12-05 22:43 KST
- Tasks: 3 (Task 1 원고, Task 2 화면 승인 checkpoint, Task 3 커밋)
- 바뀐 사이트 파일: 3

## Accomplishments

- `_includes/header.html`: 홈 링크 안을 `.rp-brand-text` > `.rp-brand-name` 「러닝펜슬」 + 공백 + `.rp-brand-en` 「RunningPencil」로 바꾸고, 접근 이름을 「러닝펜슬 RunningPencil 홈」으로 바꿨다 (D-05, D-13)
- `_includes/footer.html`: 푸터 로고 묶음(`.rp-foot-logo`)도 같은 두 줄로 맞췄다. 링크가 아니라 접근 이름은 달지 않았다 (D-06, D-13)
- `_includes/css/common.css`: 「공통」에 `.rp-brand-text`(세로 flex, 줄 간격 1.15)와 `.rp-brand-en`(12px·700·자간 0) 두 줄을 더했다. 숨김 선언은 없다
- `wordmark commit` 결과: 출력 파일 23개 비교, HTML 10개 가운데 10개가 바뀜(바뀐 줄은 모두 `rp-brand`·`rp-foot-logo` 줄), 음성 대조 pass(기준 빌드 10/10개 페이지에 RunningPencil 없음, 영문 줄을 지운 랜딩 사본 pass), check-site 통과(jekyll 3.10.0), 유출 점검 통과(원격 main 뒤 커밋 10개, 문서 커밋 포함)

## Task Commits

1. **Task 1: 점검 스크립트 뼈대와 두 줄 워드마크 원고** — 설계대로 커밋하지 않음 (Task 3에서 나눠 커밋)
2. **Task 2: 워드마크 화면 승인** — 오케스트레이터 checkpoint, 사용자가 2026-12-05 「approve (권고)」. 기록은 docs 커밋에 들어감
3. **Task 3: style 커밋과 확인** — `0d50c46` (style: 헤더와 푸터 로고에 영문 서비스명 RunningPencil 워드마크 추가), `30e5e07` (docs(09-01): 점검 스크립트와 워드마크 기록)

## Files Created/Modified

- `_includes/header.html` — 두 줄 워드마크, 홈 링크 접근 이름
- `_includes/footer.html` — 푸터 로고 묶음 두 줄 워드마크
- `_includes/css/common.css` — `.rp-brand-text`·`.rp-brand-en` 규칙
- `.planning/phases/09-english-names-on-korean-pages/09-verify.sh` — 09 점검 스크립트(공통부, leaks, wordmark 모드)
- `.planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md` — 승인 기록, WORDMARK_APPROVED·WORDMARK_OK·STYLE_SHA

## Decisions Made

- 워드마크 값은 출발값에서 바꾸지 않았다(사용자가 캡처를 보고 승인).
- 커밋 전에 세 파일의 blob이 WORDMARK_APPROVED 세 해시와 같은지 다시 확인했고 같았다.

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered

None.

## Known Stubs

None.

## Next Phase Readiness

- 09-02·09-03이 `09-verify.sh` 공통부와 EVIDENCE 형식을 이어 쓴다.
- 아직 푸시하지 않았다. 푸시는 Phase 9 끝의 푸시 승인 단계에서 한다.

## Self-Check: PASSED

- FOUND: `_includes/header.html`, `_includes/footer.html`, `_includes/css/common.css`, `09-verify.sh`, `09-EVIDENCE.md`
- FOUND: 커밋 `0d50c46`, `30e5e07` (HEAD의 조상)
- `wordmark commit` → `RESULT pass wordmark 0d50c46662d6374ae000ecc36d3135756d4e8e65` (문서 커밋 뒤 재실행)
- docs(09-01) 커밋 파일 목록 점검 통과(두 파일만)
