---
phase: quick-261202-jr6
plan: 01
subsystem: scripts/check-site.sh (푸시 전 점검)
tags: [check-site, review-followup, fail-closed, phase3, phase5, phase6, phase7]
status: complete
requires: [2958c28]
provides: [점검 4·5번 grep 오류 실패 처리, 7·8·9번 조항 단위 확인, 5번 tailwind 전체, 9번 「회사」 소개 문단, 12번 자리표시 낱말]
affects: [.githooks/pre-push (main 푸시마다 이 스크립트를 부름)]
tech-stack:
  added: []
  patterns: [extract_section·check_row 조항 단위 fail-closed 확인, grep·awk 종료 코드 0·1·2+ 분리]
key-files:
  created: []
  modified: [scripts/check-site.sh, README.md, CLAUDE.md, .claude/CLAUDE.md, .planning/codebase/STACK.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/STRUCTURE.md, .planning/codebase/TESTING.md, .planning/codebase/CONCERNS.md]
decisions:
  - "7·8·9번은 공유 푸터·다른 조항의 mailto로 통과하지 않게 조항 하나씩(extract_section) 뽑아 본다"
  - "8·9번 본문 블록은 extract_doc_body(fail-closed) 하나로만 뽑는다. 인라인 fail-open awk는 없앴다"
  - "12번 자리표시 정규식의 한국어 낱말은 \\u escape로 써서 LC_ALL=C에서도 ruby가 돈다"
metrics:
  duration: 약 16분 (기준 빌드 14:37 무렵 → 마지막 커밋 14:52)
  completed: 2026-12-02
actuals:
  tokens: 12479    # chars/4, LC_ALL=en_US.UTF-8 wc -m over git diff 2958c28..HEAD
  tasks: 3
  commits: 3
plan_head_before: 2958c28ef82e774a40ce33b9bdf4232f826dcf1e
plan_head_after: aee69f06913a331ec859bc3fa2e0b26c2cb5bf37
---

# Quick 261202-jr6: Phase 3·5·6·7 리뷰 점검 결함 9건 보강 Summary

`scripts/check-site.sh`만 고쳐(점검 번호 1~14와 「열네 가지」는 그대로) 공유 푸터·다른 조항·깨진 본문 경계·grep 오류 때문에 점검이 거짓 통과하던 구멍 9건을 막았다. 사이트 원본과 출력은 2958c28과 바이트까지 같다.

## 커밋

| 순서 | SHA | 제목 |
|---|---|---|
| 작업 1 | `04a5b2c` | refactor(quick-261202-jr6): 점검 스크립트의 본문·조항 추출을 함수 구획으로 옮기고 일반화함 |
| 작업 2 | `410f2a8` | fix(quick-261202-jr6): 점검 4·5번 grep 오류를 실패로 세고 7·8·9번을 조항 단위로 확인함 |
| 작업 3 | `aee69f0` | feat(quick-261202-jr6): 점검 5번을 tailwind 글자 전체로 넓히고 9번 「회사」 소개 문단·12번 자리표시 확인을 더함 |

`git rev-list --count 2958c28..HEAD` = 3. 푸시하지 않았다. STATE.md·ROADMAP·REQUIREMENTS·DISPOSITION 파일은 고치지 않았다(커밋마다 NO-SITE-SOURCE-CHANGE가 `.planning/STATE.md`·`ROADMAP.md`·`REQUIREMENTS.md`·`.planning/phases`도 함께 본다).

## 리뷰 항목별 처리

| 리뷰 항목 | 닫은 커밋 | 무엇을 바꿨나 | 증명 (하네스 줄, 두 로캘) |
|---|---|---|---|
| 03 WR-02 | `aee69f0` | 5번을 `grep -rliF -e 'tailwind'`로. Play CDN 주소 밖의 `@tailwindcss/browser`, `<style type="text/tailwindcss">`, 대소문자 섞인 낱말도 잡음 | c5-tw-browser·c5-tw-style·c5-tw-mixed: old 0건(구멍) → new 1건 「Tailwind가 출력에 남아 있습니다」 |
| 03 IN-04 | `410f2a8` | 4·5번 grep 종료 코드 2 이상을 「점검 4번/5번 grep이 실패했습니다」로 셈. `2>/dev/null` 뗌 | c4-grep-error·c5-grep-error(PATH 셈): old 0건(fail-open) → new 1건. 셈 표시 파일 줄 수가 실행마다 늘어 rc 2 갈래를 실제로 지났음(c4 6회, c5 6회) |
| 05 WR-01 | `410f2a8` | 7번이 `#contact` 조항만 뽑아 mailto를 찾음 | c7-contact: old 0건(푸터 mailto로 통과) → new 1건 「지원 페이지 문의(#contact)에 연락처(mailto)가 없습니다」 |
| 05 IN-04 | `aee69f0` | 12번 같은 ruby 한 번에 자리표시 낱말(추후·기재·예시·TBD·TODO·placeholder·lorem·example, 대소문자 무관) 확인, 키 이름만 출력 | c12-chuhu·c12-tbd·c12-lorem·c12-example: old 0건 → new 1건, 그 줄에 키 이름(address·phone·biz_reg_no·support_email), 로그에 가짜 값 없음 |
| 06 WR-01 | `410f2a8` | 8번 인라인 fail-open awk를 없애고 소개 문단은 `extract_doc_body`(fail-closed)로 뽑음 | c89-doc-end: old 2건(10·11번만) → new 4건, 「삭제 안내 본문(.rp-doc)의 시작이나 끝을 찾지 못」 포함 |
| 06 WR-02 | `410f2a8` | 8번 요청 경로를 `#request` 조항에서만 찾음 | c8-request: old 0건(문의처 조항·푸터 mailto로 통과) → new 1건 「삭제 안내 요청 방법(#request)에 지원 이메일 경로(mailto)가 없습니다」 |
| 07 WR-01 | `410f2a8` | 9번 인라인 fail-open awk를 없애고 본문 블록을 `extract_doc_body`로 뽑아 rc만 봄. 작업 3(`aee69f0`)의 「회사」 확인이 같은 본문 블록을 씀 | c89-doc-end: new에 「처리방침 본문(.rp-doc)의 시작이나 끝을 찾지 못」 포함(작업 3 뒤에도 회귀 OK) |
| 07 WR-02 | `410f2a8` | 본문 전체 mailto·책임자 grep 세 개를 없애고 `check_row "$pp" 9 처리방침 /privacy-policy/ …` 네 줄(`#officer`·`#location` × 책임자 줄·이메일 줄) | c9-officer-email·c9-location-email·c9-officer-name-empty: old 0건(다른 조항 mailto·빈 값으로 통과) → new 1건 |
| 07 WR-05 | `aee69f0` | 9번 본문 블록에서 「(이하 "회사")」 소개 문단 확인 | c9-company: old 0건 → new 1건 「처리방침 본문에 「(이하 "회사")」 소개 문단이 없습니다」 |

## 증명 방법

모든 점검 실행은 macOS `/bin/bash` 3.2.57에서 `LC_ALL=en_US.UTF-8`과 `LC_ALL=C` 두 로캘로 했다. 변이 시험은 모두 스크래치 사본(`$S/copy-<그룹>-<시각>`, rsync + `vendor` 심볼릭 링크)에서 했고 저장소 안에서는 하지 않았다. 변이는 `$S/mut.rb`(조항 범위로 좁힌 ruby)로 `LC_ALL=en_US.UTF-8`에서 했고, 실행 전 `cmp`가 달라야 하고 복구(`cp`) 뒤 같아야 했다(어긋나면 NG, 노트 파일에 기록). 세 그룹의 노트 파일은 모두 비어 있다(0바이트). 이전 스크립트는 `$S/old-2958c28.sh`(`git show 2958c28:scripts/check-site.sh`), 새 스크립트는 사본의 `scripts/check-site.sh`다. 판정은 종료 코드, `실패 — N건`의 건수, 기대 문자열 유무(old에는 없어야 함), 사실값 경우의 가짜 값 부재와 키 이름이다.

### 기준 빌드

- `git archive 2958c28` → `$S/base/src` → `JEKYLL_ENV=production bundle exec jekyll build --safe` → `$S/base/site`.
- 오케스트레이터가 작업 트리로 만든 `$S/../site-head`와 `diff -r`: 같음(BASE-EQ-SITEHEAD).

### 하네스 refactor (작업 1 커밋 직전 트리, 커밋 내용과 같음)

각 줄은 old와 new의 종료 코드가 같고 로그가 `cmp`로 바이트까지 같으며, r-base 말고는 실패(1건 이상)인지 본다. 줄 이름은 계획의 `<경우>.<old|new>` 대신 `<경우>.new=old`로 찍었다(한 줄이 두 실행의 비교라서).

```
OK r-base.new=old en_US.UTF-8 0
OK r-base.new=old C 0
OK r-lt-operator-name.new=old en_US.UTF-8 1
OK r-lt-operator-name.new=old C 1
OK r-lt-rights-id.new=old en_US.UTF-8 2
OK r-lt-rights-id.new=old C 2
OK r-lt-manager-empty.new=old en_US.UTF-8 1
OK r-lt-manager-empty.new=old C 1
OK r-doc-end.new=old en_US.UTF-8 2
OK r-doc-end.new=old C 2
DONE fails=0
```

r-lt-rights-id가 2건인 것은 10번(「위치약관 권리 조항(#rights)의 시작이나 끝을 찾지 못해 …」)과 13번(「고정 앵커가 없습니다: /location-terms/#rights」)이 함께 걸리기 때문이다(로그의 `check-site:` 줄로 확인, old도 같음).

### 하네스 t2 (작업 2 스크립트)

```
OK base.old en_US.UTF-8 0
OK base.new en_US.UTF-8 0
OK base.old C 0
OK base.new C 0
OK c4-grep-error.old en_US.UTF-8 0
OK c4-grep-error.new en_US.UTF-8 1
OK c4-grep-error.old C 0
OK c4-grep-error.new C 1
OK c5-grep-error.old en_US.UTF-8 0
OK c5-grep-error.new en_US.UTF-8 1
OK c5-grep-error.old C 0
OK c5-grep-error.new C 1
OK c7-contact.old en_US.UTF-8 0
OK c7-contact.new en_US.UTF-8 1
OK c7-contact.old C 0
OK c7-contact.new C 1
OK c8-request.old en_US.UTF-8 0
OK c8-request.new en_US.UTF-8 1
OK c8-request.old C 0
OK c8-request.new C 1
OK c89-doc-end.old en_US.UTF-8 2
OK c89-doc-end.new en_US.UTF-8 4
OK c89-doc-end.old C 2
OK c89-doc-end.new C 4
OK c9-officer-email.old en_US.UTF-8 0
OK c9-officer-email.new en_US.UTF-8 1
OK c9-officer-email.old C 0
OK c9-officer-email.new C 1
OK c9-location-email.old en_US.UTF-8 0
OK c9-location-email.new en_US.UTF-8 1
OK c9-location-email.old C 0
OK c9-location-email.new C 1
OK c9-officer-name-empty.old en_US.UTF-8 0
OK c9-officer-name-empty.new en_US.UTF-8 1
OK c9-officer-name-empty.old C 0
OK c9-officer-name-empty.new C 1
DONE fails=0
```

c89-doc-end의 로그 `check-site:` 줄: old 2건은 위치약관 본문·이용약관 본문(10·11번)의 「시작이나 끝을 찾지 못해」 두 줄뿐이고, new 4건은 그 두 줄에 삭제 안내 본문(8번)·처리방침 본문(9번)의 같은 꼴 두 줄이 더해진 것이다.

### 하네스 t3 (작업 3 스크립트, t2 경우는 new만 회귀로)

```
OK base.old en_US.UTF-8 0
OK base.new en_US.UTF-8 0
OK base.old C 0
OK base.new C 0
OK c5-tw-browser.old en_US.UTF-8 0
OK c5-tw-browser.new en_US.UTF-8 1
OK c5-tw-browser.old C 0
OK c5-tw-browser.new C 1
OK c5-tw-style.old en_US.UTF-8 0
OK c5-tw-style.new en_US.UTF-8 1
OK c5-tw-style.old C 0
OK c5-tw-style.new C 1
OK c5-tw-mixed.old en_US.UTF-8 0
OK c5-tw-mixed.new en_US.UTF-8 1
OK c5-tw-mixed.old C 0
OK c5-tw-mixed.new C 1
OK c9-company.old en_US.UTF-8 0
OK c9-company.new en_US.UTF-8 1
OK c9-company.old C 0
OK c9-company.new C 1
OK c12-chuhu.old en_US.UTF-8 0
OK c12-chuhu.new en_US.UTF-8 1
OK c12-chuhu.old C 0
OK c12-chuhu.new C 1
OK c12-tbd.old en_US.UTF-8 0
OK c12-tbd.new en_US.UTF-8 1
OK c12-tbd.old C 0
OK c12-tbd.new C 1
OK c12-lorem.old en_US.UTF-8 0
OK c12-lorem.new en_US.UTF-8 1
OK c12-lorem.old C 0
OK c12-lorem.new C 1
OK c12-example.old en_US.UTF-8 0
OK c12-example.new en_US.UTF-8 1
OK c12-example.old C 0
OK c12-example.new C 1
OK c4-grep-error.new en_US.UTF-8 1
OK c4-grep-error.new C 1
OK c5-grep-error.new en_US.UTF-8 1
OK c5-grep-error.new C 1
OK c7-contact.new en_US.UTF-8 1
OK c7-contact.new C 1
OK c8-request.new en_US.UTF-8 1
OK c8-request.new C 1
OK c89-doc-end.new en_US.UTF-8 4
OK c89-doc-end.new C 4
OK c9-officer-email.new en_US.UTF-8 1
OK c9-officer-email.new C 1
OK c9-location-email.new en_US.UTF-8 1
OK c9-location-email.new C 1
OK c9-officer-name-empty.new en_US.UTF-8 1
OK c9-officer-name-empty.new C 1
DONE fails=0
```

base가 `LC_ALL=C`에서 통과했으므로 12번 ruby는 C 로캘에서도 「invalid multibyte char」 없이 돈다. 따로 `LC_ALL=C ruby …`로 12번 ruby만 돌려도 종료 코드 0, 출력 없음(걸리는 키 없음)이었다.

### 셈(shim)으로 본 4·5번 rc 2 갈래

PATH 앞의 `$S/shim-c4/grep`(인수에 `{%`가 있으면 표시 파일에 한 줄 쓰고 2로 끝남)과 `$S/shim-c5/grep`(인수에 `tailwind`)이 실행마다 표시 파일 줄 수를 늘렸다(각 6줄: t2 old·new × 두 로캘 4회 + t3 new 두 로캘 2회). 셈이 걸리지 않으면 하네스가 NG로 세게 되어 있다. 그래서 4·5번의 「grep 종료 코드 2 이상」 갈래는 증명했다. c5 셈은 작업 2의 5번 패턴(`cdn.tailwindcss.com`·`tailwind.config`)과 작업 3의 패턴(`tailwind`) 둘 다에서 걸렸다.

### 계획에 없던 추가 회귀 (12번 기존 규칙)

12번 코드를 바꿨으므로 기존 「글자가 없는 사실값」 규칙이 그대로인지 따로 봤다(`$S/blankreg.sh`, `phone`에 전각 공백 하나인 가짜 값).

```
OK c12-blank-3000.old en_US.UTF-8 1
OK c12-blank-3000.new en_US.UTF-8 1
OK c12-blank-3000.old C 1
OK c12-blank-3000.new C 1
OK c12-blank 메시지 바이트 같음
DONE fails=0
```

new도 「글자가 없는 사실값이 있습니다 (_data/company.yml): phone」을 old와 바이트까지 같게 내고, 자리표시 메시지는 내지 않았다.

### 12번 낱말 여덟 개 모두 (빌드 없는 정규식 시험)

t3 하네스의 c12 경우는 추후·TBD·lorem·example만 지난다. 그래서 스크립트의 12번 ruby 프로그램을 `sed`로 그대로 뽑아(`$S/phregex.sh`) 가짜 YAML(`$S/ph-fake.yml`, 키마다 낱말 하나: 추후, 기재, 예시, tbd, ToDo, PLACEHOLDER, LOREM ipsum, Example, 그리고 정상값·전각 공백·빈 값)에 두 로캘로 돌렸다. 여덟 키 모두 `placeholder 키`, 전각 공백 키는 `blank 키`, 정상값과 빈 값은 출력 없음, stderr 비어 있음, 종료 코드 0이었다. 그래서 「기재」「예시」의 `\u` escape와 대소문자 무관도 C 로캘에서 증명했다.

```
OK ph-regex en_US.UTF-8
OK ph-regex C
DONE fails=0
```

### 지금 트리와 커밋 모드

- 세 커밋 각각 직전: `LC_ALL=en_US.UTF-8 /bin/bash scripts/check-site.sh`와 `LC_ALL=C /bin/bash scripts/check-site.sh` 통과.
- 마지막 커밋 뒤 커밋 모드(pre-push 훅과 같은 호출): `scripts/check-site.sh HEAD`가 두 로캘 모두 「통과 (커밋 aee69f06913a, jekyll 3.10.0)」.

### 출력 동일·값 유출 (커밋마다)

| 커밋 | SITE-IDENTICAL (`$S/base/site`와 `diff -r`) | NO-LEAK (diff·메시지에서 다섯 키 값과 로컬 경로, 키 이름만 출력) | NO-SITE-SOURCE-CHANGE | ONLY-SCRIPT |
|---|---|---|---|---|
| `04a5b2c` | 같음 | 0건 | — | 스크립트 한 파일만 |
| `410f2a8` | 같음 | 0건 | 통과 | — |
| `aee69f0` | 같음 | 0건 | 통과 | — |

`git diff --quiet 2958c28 HEAD -- _data _includes _layouts _config.yml index.html privacy-policy terms location-terms data-deletion support`도 통과(사이트 원본 변화 없음). 커밋마다 삭제된 파일 없음.

### 문서 확인

| 확인 | 작업 2 뒤 | 작업 3 뒤 |
|---|---|---|
| 옛 9번 표현 「보호책임자·위치정보관리책임자 줄」(스크립트·문서 7개) | 0 | 0 |
| 긴 목록 줄의 `#contact`·`#request`·`#officer`·`#location` | 각 8 | 각 8 |
| 긴 목록 줄의 `Tailwind Play CDN` / `` `tailwind` `` / 「(이하 "회사")」 | — | 0 / 8 / 24 |
| 개수 낱말 줄 12개 중 「자리표시」 | — | 12 |
| README 개수 낱말 줄의 「회사」 | — | 3 |
| POLICY-SAME (두 CLAUDE.md 방침 구간이 같음) | 통과 | 통과 |
| POLICY-UNCHANGED (방침 구간이 2958c28과 같음) | 통과 | 통과 |

`generate-claude-md` 재생성 diff: 작업 2는 `.claude/CLAUDE.md` 3줄(STACK `scripts/check-site.sh` 줄, CONVENTIONS Linting 줄, ARCHITECTURE 표 행), 작업 3은 4줄(그 세 줄 + ARCHITECTURE System Overview 줄)만 바뀌었다.

### 스크립트 grep 확인 (계획 verify)

- 작업 1: `extract_section() {` 1, `check_row() {` 1, `check_row "$lt" 10 위치약관 /location-terms/` 1, ORDER-OK, `(10번 앞)` 0.
- 작업 2: `{f=1;next}` 1, 4·5번 grep 실패 메시지 2, 7·8번 조항 메시지 2, `check_row "$pp" 9 처리방침 /privacy-policy/ ` 4, 8·9번 본문 경계 메시지 2, 옛 본문 전체 mailto 메시지 0, 머리 주석 2~20행의 `#contact|#request|#officer` 3.
- 작업 3: `grep -rliF -e ` 1, `Tailwind Play CDN이 출력에 남아 있습니다` 0, 새 메시지 2, `\u{CD94}\u{D6C4}` 1, 「회사」 메시지 1, 12번 구획 머리 1, 머리 주석 5·9·12번 줄 「1 1 1」.

## 증명하지 못한(하네스가 지나지 않은) 갈래

아래 갈래는 코드가 있지만 이번 하네스로 실제로 지나게 하지 않았다. 증명했다고 보지 않는다.

- 7·8·9번의 awk 종료 코드 2 이상(`extract_section`·`extract_doc_body`의 awk 오류) 갈래.
- 7·8번 조항 grep, 8번 소개 문단 grep, 9번 `check_row` grep, 9번 「회사」 grep의 종료 코드 2 이상 갈래.
- 7번 `#contact`와 8번 `#request`의 「시작이나 끝을 찾지 못해」 갈래, 9번 `check_row`의 같은 갈래. 같은 `check_row` 몸통의 이 갈래는 10번 경유로 r-lt-rights-id가 지났다(로그에 「위치약관 권리 조항(#rights)의 시작이나 끝을 찾지 못해」).
- 9번 네 번째 `check_row` 호출(`#location`의 「위치정보관리책임자: 」 줄)은 통과하는 쪽만 봤고 변이로 실패시키지 않았다. 같은 몸통·같은 정규식을 쓰는 `#officer`의 「개인정보 보호책임자: 」 줄(c9-officer-name-empty)과 10번 `#manager`의 같은 줄(r-lt-manager-empty)은 실패 쪽을 지났다.
- 12번 ruby 실패(종료 코드 0이 아님) 갈래, 그리고 빌드를 거친 점검 전체로 blank와 placeholder 메시지가 한 실행에서 함께 나오는 경우(ruby 출력은 위 정규식 시험에서 함께 나왔다).

## Deviations from Plan

1. **[계획이 조건부로 허락한 변경] CONCERNS.md 9번 설명 고침 (작업 2, `410f2a8`)**: `.planning/codebase/CONCERNS.md`의 「9번 항목이 본문의 지원 이메일 경로(mailto)와 두 책임자 줄을 확인한다」가 새 점검과 맞지 않아 「두 조항(`#officer`·`#location`)마다 책임자 줄과 이메일(mailto) 줄을 확인한다」로, 8번 문장에 「요청 방법 조항(`#request`)에서」를 더했다. 계획 7단계가 「있으면 고쳐 이 커밋과 SUMMARY에 넣는다」고 정한 경우다. 작업 3에서는 CONCERNS에 5·9·12번 설명이 새로 틀리게 된 곳이 없어 고치지 않았다. 「열네 가지」가 나오는 88·122행은 「목록은 스크립트 머리 주석」이라고만 가리키고, 22행 「Tailwind가 다시 들어오면 5번 항목이 막는다」는 새 점검과도 맞으며, 20·44·64행은 Phase 3 이력 문장이다. 「사실값 글자」「처리방침 본문」은 CONCERNS에 없다.
2. **refactor 하네스 줄 이름**: 계획의 `<경우>.<old|new>` 대신 `<경우>.new=old`로 찍었다. 한 줄이 old·new 두 실행의 종료 코드·로그 비교라서다. 줄 수(10줄)와 판정 기준은 계획과 같다.
3. **12번 시험 추가**: 계획 표에 없던 c12-blank-3000(기존 규칙 회귀)과 낱말 여덟 개 정규식 시험(ph-regex)을 따로 돌렸다(위 두 절). 12번 코드를 바꿔서 기존 메시지가 그대로인지, 하네스가 지나지 않는 낱말도 걸리는지 보려는 것이다.
4. **메시지 꼬리 차이(작은 것)**: 8번 소개 문단 grep의 종료 코드 2 이상 메시지에 계획에 없던 「, 소개 문단」을 붙였다(10·11번과 같은 꼴). 요청 경로 쪽의 「, #request」는 계획이 정한 문구다. 통과·실패 판정에는 영향이 없다.
5. **9번 머리 주석 낱말**: 작업 2에서 머리 주석 9번에 「본문 블록을 찾을 수 있고」를 넣었고, 작업 3에서 그 자리를 「본문에 「(이하 "회사")」 소개 문단이 있고」로 바꿨다(소개 문단 확인이 본문 블록을 찾는 것을 포함한다).

그 밖에는 계획대로 했다. Rule 1~4에 해당하는 자동 수정이나 인증 게이트는 없었다.

## Known Stubs

없음. 스크립트와 문서만 바꿨고 화면에 그리는 값은 없다.

## Threat Flags

없음. 새 네트워크·인증·파일 접근 경로를 만들지 않았다. T-jr6-01(값 유출)은 커밋마다 NO-LEAK와 하네스의 가짜 값 부재 판정으로, T-jr6-05(출력 변화)는 SITE-IDENTICAL로 확인했다.

## Self-Check: PASSED

- 파일: `scripts/check-site.sh`, `README.md`, `CLAUDE.md`, `.claude/CLAUDE.md`, `.planning/codebase/{STACK,CONVENTIONS,ARCHITECTURE,STRUCTURE,TESTING,CONCERNS}.md` 모두 있음.
- 커밋: `04a5b2c`, `410f2a8`, `aee69f0` 모두 HEAD의 조상.

## 오케스트레이터 확인 (실행 뒤, 2026-12-02)

실행자의 하네스와 따로, 같은 사본 방법으로 변형 셋을 `/bin/bash` 3.2의 두 로캘에서 돌렸다. 이전 스크립트는 `2958c28`의 것, 새 스크립트는 `aee69f0`의 것이다. 메시지에는 키 이름과 줄 머리만 나왔고 가짜 값은 로그에 없었다.

| 변형 | 이전 스크립트 | 새 스크립트 |
|---|---|---|
| 지원 페이지 `#contact`의 mailto를 글자로 바꿈 | 통과 | 1건 실패, 「지원 페이지 문의(#contact)에 연락처(mailto)가 없습니다」 |
| `address` 값을 가짜 자리표시로 바꿈 | 통과 | 1건 실패, 「자리표시로 보이는 사실값이 있습니다 (_data/company.yml): address」 |
| 처리방침 `#location`의 「위치정보관리책임자: 」 줄을 지움 | 1건 실패(본문 전체 기준 옛 메시지) | 1건 실패, 「처리방침 개인위치정보 조항(#location)에 「위치정보관리책임자: 」 줄이 없거나 값이 비어 있습니다」 |

셋째 변형은 이전 스크립트도 실패하므로 RED/GREEN 증거가 아니다. 위 「증명하지 못한 갈래」의 `#location` 줄은 이것으로 실패 쪽 갈래가 도는 것까지 확인했다. 7·8·9번의 awk·grep 종료 코드 2 이상, 7·8번 조항의 시작·끝을 찾지 못하는 갈래, 12번 ruby 실패 갈래는 여전히 증명하지 않았다.
