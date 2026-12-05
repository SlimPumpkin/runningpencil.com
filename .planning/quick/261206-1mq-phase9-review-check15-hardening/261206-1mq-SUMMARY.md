---
phase: quick-261206-1mq
plan: 01
subsystem: push-check
status: complete
tags: [check-site, phase-09, code-review, NAME-01, NAME-03]
requires: [Phase 9 build 커밋의 점검 15번, 09-REVIEW.md, 09-UAT 4 결정]
provides: [점검 15번 영문 span 꼴 확인, 0 크기·투명도 숨김 선언, cgi/escape, ② 「(값)</span>」 찾기, 실제 범위를 적은 문서]
affects: [scripts/check-site.sh, CLAUDE.md, .claude/CLAUDE.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/STACK.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/TESTING.md, .planning/phases/09-english-names-on-korean-pages/09-REVIEW-DISPOSITION.md]
tech-stack:
  added: []
  patterns: [화면 글자 확인이 통과한 페이지에서만 span 꼴을 확인해 페이지마다 한 종류 한 건만 셈]
key-files:
  created: []
  modified:
    - scripts/check-site.sh
    - CLAUDE.md
    - .claude/CLAUDE.md
    - .planning/codebase/CONVENTIONS.md
    - .planning/codebase/STACK.md
    - .planning/codebase/ARCHITECTURE.md
    - .planning/codebase/TESTING.md
    - .planning/phases/09-english-names-on-korean-pages/09-REVIEW-DISPOSITION.md
decisions:
  - "span 꼴 확인은 화면 글자 확인의 else 갈래 안에 중첩해 M1이 페이지마다 한 건이 되게 함 (09-verify.sh c15 계약)"
  - "숨김 선언의 0은 단위 없는 0 뒤에 ;·}·공백이 올 때만 맞춤 (letter-spacing: 0, 0.8, 11px은 걸리지 않음)"
metrics:
  duration: 원장 기록(16:40Z)부터 마지막 커밋(16:43Z)까지 약 3분을 잼. 그 앞의 작업 1 RED·GREEN 시간은 기록하지 않음
  completed: 2026-12-06
estimate:
  tokens: 110000
  tasks: 3
actuals:
  tokens: 10891
  tasks: 3
  commits: 3
plan_head_before: eb73aeb809cdec0909a3ce4c801e2e4f997acc47
plan_head_after: 31e9156149b4ff5bbae1e9a50668e5eddf358e2a
---

# Quick 261206-1mq: Phase 9 코드 리뷰 처분 실행 (점검 15번 보강) Summary

점검 15번이 헤더 영문 줄을 속성·클래스 없는 `<span class="rp-brand-en">RunningPencil</span>` 꼴로 요구하고 `rp-brand` 규칙의 `font-size: 0`·`opacity: 0`까지 숨김으로 막으며, 푸터 ②는 상호 span 끝까지 묶은 「(값)</span>」을 찾는다. 문서 문구는 실제로 막는 범위로 줄였고, 리뷰 처분 넷을 fixed로 바꿨다.

## 커밋

| 작업 | 해시(12자) | 제목 |
|------|-----------|------|
| 1 | 193a84c702df | build: 점검 15번이 영문 줄의 꼴과 0 크기·투명도 숨김까지 막음 |
| 2 | def84a6bd25d | docs: 점검 15번 설명을 실제로 막는 범위로 고침 |
| 3 | 31e9156149b4 | docs(09): 코드 리뷰 네 항목의 처분을 fixed로 바꿈 |

세 커밋 모두 로컬에만 있다(푸시하지 않음). `git rev-list --count eb73aeb..HEAD` = 3.

## 작업 1 증거

P = 10 (production 빌드 출력의 HTML 수).

하네스 RED (고치기 전, new = 저장소 스크립트 = old와 같음):

```
base old=0 new=0 old-kinds=- new-kinds=-
V-hidden old=0 new=0 old-kinds=- new-kinds=-
V-style old=0 new=0 old-kinds=- new-kinds=-
V-class old=0 new=0 old-kinds=- new-kinds=-
V-fs0 old=0 new=0 old-kinds=- new-kinds=-
V-op0 old=0 new=0 old-kinds=- new-kinds=-
V-foot old=0 new=0 old-kinds=- new-kinds=-
DONE mismatches=6
```

하네스 GREEN (고친 뒤):

```
base old=0 new=0 old-kinds=- new-kinds=-
V-hidden old=0 new=10 old-kinds=- new-kinds=SPAN:10
V-style old=0 new=10 old-kinds=- new-kinds=SPAN:10
V-class old=0 new=10 old-kinds=- new-kinds=SPAN:10
V-fs0 old=0 new=10 old-kinds=- new-kinds=HIDE:10
V-op0 old=0 new=10 old-kinds=- new-kinds=HIDE:10
V-foot old=0 new=10 old-kinds=- new-kinds=FOOT:10
DONE mismatches=0
```

(SPAN = 새 메시지 「영문 줄이 정해진 꼴(…)이 아닙니다」, HIDE = 「헤더 홈 링크(.rp-brand)를 숨기는 규칙이 있습니다」, FOOT = 「푸터 사업자 줄(.rp-foot-legal)에 legal_name_en 값이 없습니다」. 변이마다 표시 글자가 페이지마다 한 번 들어갔는지 확인함.)

리터럴 판정: SYNTAX-OK, `-rcgi/escape` 1, 옛 `ruby -rcgi -ryaml` 0, 새 숨김 정규식 1, `grep -qF "$EN_SPAN"` 1, span 글자 1, `(${en_legal})</span>` 1, 옛 `grep -qF -- "$en_legal"` 0, 메시지 넷 「1 1 1 1」, 머리 주석 판정 「1 1 1 0 2 2」.

- `09-verify.sh check15 scripts/check-site.sh` (커밋 전): `RESULT pass check15 scripts/check-site.sh` — 기준 통과, M1·M2a·M2b·M3 각 10건, M2c 통과, 유출 FAIL 없음
- check-site 작업 트리: `bash` / `/bin/bash` / `LC_ALL=C /bin/bash` 세 번 모두 「check-site: 통과 (작업 트리, jekyll 3.10.0)」
- 커밋 뒤: BUILD-COMMIT-OK, 「check-site: 통과 (커밋 193a84c702df, jekyll 3.10.0)」, `RESULT pass buildc 193a84c702df48d03a1aca517b16cff9cb6f5a07`

## 작업 2 증거

- 옛 문구 「숨기는 규칙이 없음」 0곳, 「점검 15번이 본다」 0곳
- 파일별 줄 수(CLAUDE.md, .claude/CLAUDE.md, CONVENTIONS, STACK, ARCHITECTURE, TESTING): 「속성·클래스를 더하지 않음」·「그 밖의 숨김은 잡지 못함」·「상호 바로 뒤 괄호에 그 값이 있음」 각 `1 3 1 1 1 1`, 「푸터 로고 묶음의 영문 줄은 보지 않는다」 `0 1 1 0 0 0`, 「열다섯」 `1 4 1 1 2 1`(그대로)
- `.claude/CLAUDE.md` 재생성(`generate-claude-md`): 바뀐 줄은 96(stack), 127·155(conventions), 353(architecture) 네 줄뿐. 방침 구간 두 사본 같음, skills 구간 이후 같음(POLICY-SAME-SKILLS-SAME, 커밋 전후 모두)
- numstat: `4 4 .claude/CLAUDE.md; 1 1 ARCHITECTURE.md; 2 2 CONVENTIONS.md; 1 1 STACK.md; 1 1 TESTING.md; 1 1 CLAUDE.md`, DOCS-SUBJECT-OK
- 커밋 뒤: 「check-site: 통과 (커밋 def84a6bd25d, jekyll 3.10.0)」, `RESULT pass check15 scripts/check-site.sh`
- `README.md`와 `.planning/codebase/STRUCTURE.md`는 짧은 꼴이라 고치지 않음

## 작업 3 증거

- 판정 「4 1 4 1 0」(fixed 넷, deferred 하나, fixed 행 넷, IN-02 deferred 행 하나, 칸 수가 어긋난 행 0)
- build 해시 4행, docs 해시 3행(「4 3」)
- DISPOSITION-COMMIT-OK, 「check-site: 통과 (커밋 31e9156149b4, jekyll 3.10.0)」, `RESULT pass check15 scripts/check-site.sh`, VERIFY-TOOLS-UNTOUCHED(09-verify.sh·09-EVIDENCE.md 그대로)
- `git status --porcelain`: 이 quick 폴더만 추적하지 않는 상태로 남음

## 리뷰 항목별 처리

| 항목 | 처분 | 커밋 |
|------|------|------|
| WR-01 | fixed | 193a84c702df (스크립트), def84a6bd25d (문서) |
| IN-01 | fixed | 193a84c702df |
| IN-02 | deferred 그대로 | — (Phase 10에서 헤더 없는 정적 HTML을 더할 때 예외 목록) |
| IN-03 | fixed | 193a84c702df (주석), def84a6bd25d (CONVENTIONS 워드마크 줄) |
| IN-04 | fixed | 193a84c702df (스크립트), def84a6bd25d (문서) |

## 점검 15번이 여전히 잡지 못하는 숨김

- `rp-brand`가 들어가지 않은 선택자의 규칙(예: `.rp-head span`, 속성 선택자 등)
- `.rp-brand-text`나 홈 링크 자체의 속성·인라인 style(부모 요소에서 숨김)
- `clip`·`clip-path`·위치 밖으로 밀기 같은 다른 숨김 방법
- 단위를 붙인 0(`font-size: 0px`, `opacity: 0.0` 등)
- 푸터 로고 묶음의 영문 줄(보지 않음, 요구 NAME-01은 헤더로 채워짐)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] 편집 중 ruby 호출의 공백이 빠짐**
- **Found during:** 작업 1 GREEN 첫 실행
- **Issue:** Edit로 `-rcgi`를 `-rcgi/escape`로 바꿀 때 `-ryaml`과 `-e` 사이 공백이 빠져 ruby가 LoadError로 실패함(하네스의 모든 줄에 OTHER 한 건)
- **Fix:** 공백을 되살리고 하네스를 다시 돌려 DONE mismatches=0 확인
- **Files modified:** scripts/check-site.sh (커밋 전 수정)
- **Commit:** 193a84c702df에 포함

그 밖에는 계획대로 실행함. 하네스는 계획대로 저장소 밖 스크래치 폴더에 두었고 저장소에 넣지 않았다.

## Known Stubs

없음.

## Self-Check: PASSED

- FOUND: scripts/check-site.sh, .planning/phases/09-english-names-on-korean-pages/09-REVIEW-DISPOSITION.md
- FOUND (HEAD 조상): 193a84c702df, def84a6bd25d, 31e9156149b4
