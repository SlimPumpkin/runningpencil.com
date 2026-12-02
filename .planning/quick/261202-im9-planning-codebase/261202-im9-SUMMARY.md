---
phase: quick-261202-im9
plan: 01
subsystem: planning-docs
tags: [codebase-map, concerns, testing, deferred-items]

requires: []
provides:
  - "지금 사이트(HEAD ba90fa8 기준)와 맞춘 CONCERNS.md (랜딩 위치는 고정점)"
  - "검증 대상 그림과 점검 목록 10번 「실제 앱 화면」이 있는 TESTING.md"
  - "Phase 4·7 deferred-items 다섯 항목 모두 status: resolved"
affects: [".planning/todos/pending/2026-12-02-check-hardening-phase3-7.md"]

actuals:
  tokens: 4439
  tasks: 3
  commits: 1
plan_head_before: ba90fa842713ee35847e3bccc5a6deee0cb187b2
plan_head_after: 836f30f34f6bc53f9d2d70fb9288ef633607b5e5

tech-stack:
  added: []
  patterns: ["index.html 위치는 줄 번호 대신 한 번만 나오는 고정점 문자열로 적는다"]

key-files:
  created: []
  modified:
    - .planning/codebase/CONCERNS.md
    - .planning/codebase/TESTING.md
    - .planning/phases/04-landing-content-fix/deferred-items.md
    - .planning/phases/07-privacy-policy-rewrite/deferred-items.md

key-decisions: []
patterns-established:
  - "원본 맵에서 index.html 위치는 grep -c -F = 1인 고정점 문자열로 적는다"
requirements-completed: []

duration: 2min
completed: 2026-12-02
status: complete
---

# Quick 261202-im9: 원본 맵 CONCERNS·TESTING을 지금 사이트와 맞춤 Summary

**CONCERNS.md를 8페이지·점검 열네 가지·랜딩 77,678바이트/622줄·고정점 위치로 맞추고, TESTING.md에 보관본·`images/app/`·점검 10번 「실제 앱 화면」을 더했으며, Phase 4·7 deferred-items를 resolved로 바꿔 `audit-open`의 미룬 일을 0건으로 만들었다.**

## Performance

- **Duration:** 약 2분 (원장 기록부터 커밋까지)
- **Started:** 2026-12-02T04:45:19Z
- **Completed:** 2026-12-02T04:47:14Z
- **Tasks:** 3
- **Files modified:** 4

`commits`는 `git rev-list --count ba90fa8..HEAD` = 1로 잰 값이다. `actuals.tokens`는 커밋 diff 17,757자(`wc -m`, UTF-8) ÷ 4다.

## Accomplishments

- CONCERNS.md 17곳을 계획 문장대로 바꿨다. 「(해소됨)」 항목은 다섯 개(공유 블록, Tailwind, 렌더 차단, 처리방침 필수 항목, 문의 채널)이고, 랜딩 줄 번호 참조는 0건이다. 파일 front matter, `**Analysis Date:**`, 맨 끝 `*Concerns audit: …*` 줄은 그대로다.
- TESTING.md의 검증 대상 그림, 점검 목록 10번(끝에 붙임), E2E 「1~6과 10」, 「이메일 주소 확인」 주석 두 줄, 「내부 링크 점검」 목록(보관본 2개, WebP 6개)을 바꿨다. 12행 설명과 기존 번호 참조(6, 9)는 그대로다.
- Phase 4 두 항목을 `status: resolved`로 바꾸고 `**Done:**` 줄을 더했다. Phase 7 항목은 `status: done` → `status: resolved`.

## Task Commits

Task 1·2는 계획대로 커밋하지 않았고, Task 3에서 네 파일을 커밋 하나로 묶었다.

1. **Task 1: CONCERNS.md** - `836f30f`에 포함
2. **Task 2: TESTING.md** - `836f30f`에 포함
3. **Task 3: deferred-items, 점검, 커밋** - `836f30f` (docs) `docs(quick-261202-im9): 원본 맵 CONCERNS·TESTING의 낡은 글을 지금 사이트와 맞춤` (네 파일, +51 −41, 푸시하지 않음)

## 검증 결과

Task 1
- verify 1 (낡은 문구·랜딩 줄 번호 0건): 통과
- verify 2 (고정점 13개가 `index.html`에 한 번씩): 편집 전과 커밋 뒤 모두 통과
- verify 3 (「(해소됨):」 제목 ≥5): 통과 (5)
- verify 4 (새 글 6개): 통과 (6/6)

Task 2
- verify 1 (`images/app` 줄 ≥3): 통과 (3)
- verify 2 (새 글 4개 + 기존 참조 2개): 통과 (6/6)
- verify 3 (`git ls-files images/app 'privacy-policy/20*'` = 8): 통과
- 이메일 주석의 사실은 파일 이름만 출력하는 `grep -l`로 확인했다. 원본에서 주소가 있는 `.html`은 처리방침 보관본 두 파일뿐이다. 주소 값은 출력하지 않았다.

Task 3
- verify 1 (resolved 아닌 status 줄 0): 통과
- verify 2 (resolved ≥5): 통과 (5)
- verify 3 (`audit-open`에 Deferred Items 없음): 통과
- `generate-claude-md`: `action: updated`, 5/6 구간 생성(skills는 fallback)이라고 답했지만 `git status --porcelain -- CLAUDE.md .claude/CLAUDE.md`는 비어 있다. 두 사본 모두 내용 변화가 없어 되돌릴 것이 없었다.
- verify 4 (`scripts/check-site.sh` 통과 + CLAUDE.md 변경 없음): 통과 (「check-site: 통과 (작업 트리, jekyll 3.10.0)」, Homebrew Ruby를 PATH 앞에 넣고 돌림)
- 커밋 전 값 유출 점검(스테이징한 `+` 줄과 커밋 메시지 파일, 값이 있는 키 6개): 출력 없음
- verify 5 (커밋 뒤 company.yml 값 0): 통과
- verify 6 (커밋에 네 파일만, 트레일러 있음): 통과
- 커밋 뒤 삭제된 추적 파일 없음.

## Files Created/Modified

- `.planning/codebase/CONCERNS.md` - 페이지 수·점검 항목·랜딩 크기·noindex·지원 이메일 위치를 지금 사이트와 맞추고 랜딩 위치를 고정점으로 바꿈
- `.planning/codebase/TESTING.md` - 검증 대상 그림, 점검 목록 10번 「실제 앱 화면」, 이메일 확인 주석, 내부 링크 점검 목록
- `.planning/phases/04-landing-content-fix/deferred-items.md` - 두 항목 resolved와 Done 줄
- `.planning/phases/07-privacy-policy-rewrite/deferred-items.md` - status: resolved

## Decisions Made

없음. 계획대로 했다.

## Deviations from Plan

**1. [문장 다듬기] CONCERNS 「법적 페이지 OG 메타 없음」 Problem 문장**
- **Found during:** Task 1 (15번 항목)
- **Issue:** 계획은 랜딩 참조 `index.html:15-20`을 「`index.html` `<head>`의 `og:` meta」로 바꾸라고 했다. 그대로 넣으면 「…의 `og:` meta에는 og 태그가 있으나」가 되어 같은 말이 겹친다.
- **Fix:** 「`index.html` `<head>`에는 `og:` meta가 있으나」로 썼다. 뜻은 같다.
- **Files modified:** `.planning/codebase/CONCERNS.md`
- **Committed in:** `836f30f`

**Total deviations:** 1 (문장 다듬기)
**Impact on plan:** 없음. STATE.md, ROADMAP.md, 할 일 파일은 건드리지 않았다.

## Issues Encountered

없음.

## Known Stubs

없음 (문서만 고침, 사이트 출력 변화 없음).

## User Setup Required

없음.

## Next Phase Readiness

- 점검 보강 할 일(`2026-12-02-check-hardening-phase3-7.md`)이 고친 원본 맵을 근거로 쓸 수 있다.
- STATE.md 갱신과 할 일 파일(`2026-12-02-codebase-map-stale-text.md`) 이동은 오케스트레이터가 한다.

## Self-Check: PASSED

- FOUND: .planning/codebase/CONCERNS.md, .planning/codebase/TESTING.md, 두 deferred-items.md (커밋 뒤 `[ -f ]`로 확인)
- FOUND: 836f30f (`git merge-base --is-ancestor`)

---
*Phase: quick-261202-im9*
*Completed: 2026-12-02*
