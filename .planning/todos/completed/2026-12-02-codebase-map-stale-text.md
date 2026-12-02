---
created: 2026-12-02T14:00
title: 원본 맵(.planning/codebase)의 낡은 글 정리
area: docs
files:
  - .planning/codebase/CONCERNS.md
  - .planning/codebase/TESTING.md
  - .planning/phases/04-landing-content-fix/deferred-items.md
  - .planning/phases/07-privacy-policy-rewrite/deferred-items.md
  - .planning/STATE.md
---

## Problem

Phase 5~8과 quick 261202-eku가 사이트와 점검을 바꿨다. 그런데 원본 맵의 일부 글은 그 전 상태로 남아 있다. 08-VERIFICATION의 경고와 STATE 「Phase 8 후속」에도 이 일이 있다. 사이트 출력과는 관계가 없는 문서 일이다.

2026-12-02(HEAD `5962db4`)에 찾은 곳이다. 고치기 전에 줄 번호를 다시 확인한다.

- `CONCERNS.md`
  - 20행 「법적 3종」
  - 36행 「세 페이지 모두 "최종 업데이트: 2026년 10월 31일" 하드코딩」
  - 52행 「세 페이지 모두 "임시 게시본" 명시 …, `noindex`」
  - 58행 「원본 72KB, 586줄」(Phase 4 deferred)
  - 65행 「법적 3종 공통」
  - 88행 「문서 5개(기존 URL 4개와 `/support/`)」로 시작하는 점검 목록(지금은 열네 가지)
  - 94행 「5페이지 (랜딩, 법적 3종, 고객 지원)」(지금은 8페이지)
  - 117행 「`noindex` 페이지라 우선순위 낮음」
  - 123행 「법적 페이지 3종」
- `TESTING.md`의 「검증 대상」 그림과 수동 점검 목록에 `images/app/`과 「실제 앱 화면」 구간 확인이 없다(Phase 4 deferred). 확인할 것은 WebP 404 없음, 좁은 화면의 가로 띠, 키보드로 밀기다.
- `.planning/phases/04-landing-content-fix/deferred-items.md`: 위 두 항목이 `status: open`이다.
- `.planning/phases/07-privacy-policy-rewrite/deferred-items.md`: 이미 끝난 항목이 `status: done`이다. GSD의 미룬 일 점검은 `resolved`만 끝난 것으로 본다.

## Solution

`/gsd-quick`으로 한다. `/gsd-map-codebase`로 다시 만들지는 않는다. STACK·CONVENTIONS·ARCHITECTURE에는 손으로 다듬은 규칙과 결정이 있어서, 다시 만들면 그 내용이 사라질 수 있다.

1. 위의 줄마다 지금 사실을 파일에서 확인하고 고친다. 짐작으로 쓰지 않는다.
   - 페이지 수와 경로: `CLAUDE.md`의 Pages 표와 `_config.yml`
   - 점검 항목: `scripts/check-site.sh` 머리 주석(열네 가지)
   - 랜딩 크기: `wc -c index.html`, `wc -l index.html`
   - 해소된 걱정은 지우지 않고 「해소됨」으로 적는다(20·64행의 기존 꼴).
2. `TESTING.md`에 「실제 앱 화면」 점검 항목을 더한다. 근거는 `CLAUDE.md` 「Architecture / styling notes」의 「실제 앱 화면」 글머리다.
3. Phase 4 deferred 두 항목을 `status: resolved`로, Phase 7 항목을 `done`에서 `resolved`로 바꾼다. 바꾸기 전에 GSD 점검이 쓰는 값이 정말 `resolved`인지 확인한다(예: `gsd-tools` audit-open).
4. CONCERNS·TESTING은 `.claude/CLAUDE.md` 생성 구간의 원본이 아니다. 그래도 `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md`를 돌려 바뀌는 것이 없는지 본다.
5. STATE의 「Phase 4 후속」 원본 맵 줄(406행 근처)과 「Phase 8 후속」 CONCERNS 줄(436행 근처)을 끝난 것으로 고친다.
6. 문서 커밋 하나로 한다(Conventional Commits, 제목은 한국어). 커밋 전에 `scripts/check-site.sh`를 통과시키고, 푸시는 하지 않는다.

순서: 이 일을 먼저 하고, 점검 보강(`2026-12-02-check-hardening-phase3-7.md`)은 그 뒤에 한다. 두 일 모두 `TESTING.md`를 고친다.

## 진행

- **2026-12-02, 끝남 (quick 261202-im9):** 내용 커밋은 `836f30f`이고 네 파일(`CONCERNS.md`, `TESTING.md`, Phase 4·7 `deferred-items.md`)만 고쳤다. 푸시는 하지 않았다.
  - 위 목록의 줄에 더해, 같은 사실이 남은 줄도 함께 고쳤다. CONCERNS 14행 「법적 3종」, 49~53행 「개인정보처리방침 필수 항목 누락 가능성」 전체(해소됨으로), 95행 「다섯 문서」, 113행 「법적 문서 본문에는 지원 이메일이 아직 없음」(「문의 채널」도 해소됨으로), 122행 점검 설명, TESTING 「이메일 주소 확인」 주석 두 줄이다.
  - **사용자 결정:** CONCERNS의 `index.html:NNN` 줄 번호는 새 번호가 아니라 고정점으로 바꿨다. 고정점은 `index.html`에 한 번만 나오는 문자열이고, ARCHITECTURE와 같은 꼴이다. 다른 파일(`_layouts`·`_includes`·front matter)의 줄 번호는 지금도 맞아서 그대로 뒀다.
  - TESTING은 검증 대상 그림에 지원 페이지, 처리방침 보관본 2개, `images/app/`을 더했다. 수동 점검 목록에는 10번 「실제 앱 화면」을 맨 끝에 붙여, 「점검 목록 6」·「점검 목록 9」 참조가 바뀌지 않게 했다. 「내부 링크 점검」 목록에는 보관본 2개와 WebP 6개를 더했다.
  - 원본 맵의 `last_mapped_commit`, Analysis Date, 맨 끝 날짜 줄은 그대로 뒀다. 원본 맵을 다시 만든 것이 아니기 때문이다.
  - `generate-claude-md`를 돌렸지만 두 CLAUDE.md는 바뀌지 않았다. `scripts/check-site.sh`는 통과했고, `audit-open`에 미룬 일(Deferred Items)은 나오지 않는다.
  - STATE 406·433·436행은 끝난 것으로 고쳤다. 커밋은 할 일에 적은 「하나」가 아니라 두 개다. 내용 커밋 `836f30f`과 quick 기록 커밋(PLAN·SUMMARY·STATE·이 파일 이동)이다.
