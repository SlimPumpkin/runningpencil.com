---
phase: 08-terms-location-terms
plan: 06
subsystem: legal-pages
tags: [terms, deploy, github-pages, pre-push, url-ledger]
status: complete

# Dependency graph
requires:
  - phase: 08-terms-location-terms (08-03)
    provides: "라이브 위치약관과 푸터 링크 다섯 개, PUSH1_APPROVED, 08-push.sh"
  - phase: 08-terms-location-terms (08-05)
    provides: "승인한 이용약관 원고 blob(TERMS_APPROVED), check-site 6번 대상 확대와 11번"
provides:
  - "라이브 https://runningpencil.com/terms/ (새 이용약관, HTTP 200, 시행일 2026년 12월 1일, 앵커 18개)"
  - "여섯 페이지(랜딩, 처리방침, 이용약관, 위치약관, 삭제 안내, 지원)에 검색 제외와 임시 표시가 없는 라이브"
  - "URL 대장 /terms/ 행의 현재 상태 「Phase 8 재작성됨」"
  - "EVIDENCE 값 PUSH2_BASE, PUSH2_SHA, PUSH2_APPROVED"
affects: [08-07, 08.1, 09, 10]

# Actuals (#2632)
actuals:
  tokens: 1527     # chars/4: 커밋 셋의 추가 줄 6106자 (2316 + 946 + 2844). SUMMARY와 기록 커밋은 제외
  tasks: 3
  commits: 3       # 측정값: git rev-list --count plan_head_before..HEAD. SUMMARY 커밋, STATE·ROADMAP 기록 커밋, 503 기록 커밋은 그 뒤
plan_head_before: b5aaaaa686bdbb7f829c356c456de9909bdc842f
plan_head_after: 68a09ceb2fbf80710df098b2baacb13c197f4796

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "공개될 커밋의 글을 SHA 승인을 묻기 전에 모두 읽는다. 글을 고치면 후보를 다시 만들고, 게이트와 빌드 출력을 다시 확인한 뒤 묻는다"

key-files:
  created:
    - .planning/phases/08-terms-location-terms/08-06-SUMMARY.md
  modified:
    - .planning/baseline/URLS.md
    - .planning/phases/08-terms-location-terms/08-EVIDENCE.md

key-decisions:
  - "08-06 (사용자, 2026-12-01): 전체 SHA b5aaaaa686bdbb7f829c356c456de9909bdc842f의 푸시를 승인함. 실행자는 권하지 않았고, 오케스트레이터가 「내 의견」으로 보인 쪽을 고름. 묻기 전에 문서의 글 세 곳을 빼기로 해 후보를 다시 만듦(이것도 「내 의견」으로 보인 쪽). 승인은 이 SHA를 그날 한 번 푸시하는 데만 썼음. 법률 검토는 받지 않음"
  - "08-06: 승인한 이용약관을 위치약관 뒤에 게시함 (D-12, D-63). 2026-12-01 22:36 KST에 푸시했고 시행일은 2026년 12월 1일임. live 2가 첫 실행에서 통과함"
  - "08-06: 요구사항 TERM-01·TERM-02·TERM-03·SITE-02·SITE-05는 완료 처리하지 않음. ready-ids가 다섯 다 blocked로 답함(08-07도 선언)"

patterns-established:
  - "푸시한 뒤에는 원격 main이 PUSH2_BASE와 다르므로 gate 2가 실패하는 것이 맞다. 다시 확인할 때는 Task 2 verify와 live 2를 쓴다"

requirements-completed: []

coverage:
  - id: D1
    description: "사용자가 승인한 SHA 하나만 main에 푸시했고, 라이브 여섯 페이지가 그 커밋의 빌드와 같다"
    requirement: "TERM-01"
    verification:
      - kind: other
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh push 2 (exit 0, 훅의 check-site 통과)"
        status: pass
      - kind: e2e
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh live 2 (PASS live 2. 여섯 번 실행해 다섯 번 통과. 세 번째는 /privacy-policy/ 503으로 실패했고 원인은 모름. 뒤의 세 번은 통과)"
        status: pass
    human_judgment: false
  - id: D2
    description: "라이브 이용약관은 승인한 원고 blob과 같다. 시행일과 변경 이력, 앵커 18개, OpenStreetMap과 네이버 지도 고지, 위치약관 링크가 있고 출시하지 않는 기능 이름이 없다"
    requirement: "TERM-03"
    verification:
      - kind: other
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh same 2 와 08-page.sh page terms b5aaaaa686bdbb7f829c356c456de9909bdc842f (PASS same 2, PASS page terms)"
        status: pass
      - kind: e2e
        ref: "라이브 section id 18개가 D-63과 순서까지 같음 (08-EVIDENCE.md 「08-06 둘째 푸시와 라이브 확인」)"
        status: pass
      - kind: automated_ui
        ref: "Playwright 1.59.1의 Chromium·WebKit, 375px·1280px 네 화면 (첫 실행, 로컬 빌드. 08-EVIDENCE.md 「08-06 둘째 푸시 후보」)"
        status: pass
    human_judgment: false
  - id: D3
    description: "라이브 여섯 페이지에 검색 제외와 임시 표시가 없고 robots.txt가 없다"
    requirement: "SITE-05"
    verification:
      - kind: e2e
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh live 2 (여섯 페이지와 robots.txt 404)"
        status: pass
    human_judgment: false
  - id: D4
    description: "여섯 페이지의 푸터에서 다섯 문서가 모두 열린다"
    requirement: "SITE-02"
    verification:
      - kind: e2e
        ref: "라이브 여섯 페이지의 푸터 링크 순서·글·강조와 링크 대상 200 (08-EVIDENCE.md 「08-06 둘째 푸시와 라이브 확인」)"
        status: pass
    human_judgment: false
  - id: D5
    description: "라이브 이용약관이 처음부터 끝까지 잘 읽히고, 본문과 푸터의 링크를 쉽게 찾아 열 수 있다"
    verification: []
    human_judgment: true
    rationale: "문서를 찾고 이해하기 쉬운지는 사람이 판단한다. 계획의 Task 3 사람 확인이고 아직 하지 않았다"

duration: 약 25min (승인 대기 포함)
completed: 2026-12-01
---

# Phase 8 Plan 06: 이용약관 게시(둘째 푸시) Summary

**사용자가 승인한 SHA 하나만 푸시해 새 이용약관을 `/terms/`에 게시했다. 시행일은 2026년 12월 1일이다. 라이브 여섯 페이지는 승인한 커밋의 빌드와 같고, 검색 제외와 임시 표시가 없다**

## Performance

- **Duration:** 약 25분 (EVIDENCE에 적힌 확인 시작 22:13 KST부터 마지막 task 커밋까지. 후보를 다시 만든 시간과 승인을 기다린 시간 포함)
- **Started:** 2026-12-01 약 22:13 KST (첫 실행)
- **Completed:** 2026-12-01T13:38:12Z (22:38:12 KST, Task 3 커밋 시각. 다시 한 검증, SUMMARY, 기록 커밋은 그 뒤)
- **Tasks:** 3
- **Files modified:** 2 (+ SUMMARY 1)

## Accomplishments
- 새 이용약관이 `https://runningpencil.com/terms/`에서 열린다(2026-12-01 22:37 KST, HTTP 200). 푸시한 SHA는 `b5aaaaa686bdbb7f829c356c456de9909bdc842f`이고, 푸시 시각은 22:36 KST다. 위치약관이 먼저 올라가 있었다(D-12)
- 게시한 이용약관은 `TERMS_APPROVED`와 같은 blob이다. 세 날짜가 푸시한 날과 같아 고칠 것이 없었다(D-63)
- 라이브 여섯 페이지에 검색 제외와 임시 표시가 없고 `robots.txt`도 없다. 푸터에서 여는 다섯 문서가 모두 200이다
- URL 대장의 `/terms/` 행에 「Phase 8 재작성됨」을 더했다
- 이제 이용약관의 경로와 앵커 18개는 바꾸지 않는다(D-63). 글을 고치려면 개정 절차를 따른다

## SHA 승인

1~3은 오케스트레이터가 전한 과정이다. 이어서 한 실행은 커밋, 원격 `main`, 날짜만 확인했다.

1. **첫 실행:** 처음 후보를 만들어 확인한 뒤, 고르거나 권하지 않고 Task 2에서 멈췄다.
2. **묻기 전 확인:** 읽기 전용 검토자가 커밋 18개로 공개될 글을 모두 읽었고, 오케스트레이터가 중요한 것을 원본과, 이미 공개된 커밋과 비교했다. 사용자는 문서의 글 세 곳을 빼기로 했다(약 22:28 KST, 「내 의견」으로 보인 쪽). 오케스트레이터가 마지막 문서 커밋 네 개와 Task 1의 EVIDENCE 커밋을 다시 만들었다. 사이트 파일과 승인한 이용약관 blob은 바뀌지 않았다. 22:30 KST에 새 후보가 게이트를 모두 통과했고, 빌드 출력은 처음 후보와 같았다.
3. **질문과 답:** 오케스트레이터가 22:31 KST에 `gate 2`를 다시 통과시키고 전체 SHA, 시행일, 승인한 blob, 화면 두 장, 커밋 18개, 게이트 결과, 확인하지 못한 것을 보였다. 앱이 `6ee52396` 뒤에 위치약관 동의 줄을 더했고, 이용약관 전체를 앱과 다시 대조하지 않았다는 점도 알렸다. 푸시하자는 「내 의견」은 사실과 나눠 적었다. 사용자는 약 22:32 KST에 「push」라고 답했다.
4. **이어서 한 실행:** 승인을 `97da639`에 기록하고 Task 3을 했다. 이 SHA를 그날 한 번 푸시하는 데만 쓰는 승인이다. 과정 전체는 `08-EVIDENCE.md` 「08-06 둘째 푸시 승인」에 있다.

법률 검토는 받지 않았다.

## Task Commits

1. **Task 1: 둘째 푸시 후보 (tracer)** - `fad6853` (docs, EVIDENCE). 첫 실행이 만들었고, 오케스트레이터가 새 후보에 맞춰 다시 만들었다. 날짜가 맞아 내용 커밋은 없다
2. **Task 2: SHA 승인 기록** - `97da639` (docs, EVIDENCE)
3. **Task 3: 푸시와 라이브 확인** - `68a09ce` (docs, URL 대장과 EVIDENCE)

**Plan metadata:** 이 SUMMARY의 커밋, STATE·ROADMAP 기록 커밋, 503을 적은 기록 커밋

## 푸시한 것과 로컬에 남은 것

- **푸시함:** `6d8a5a1..b5aaaaa`의 커밋 18개(문서 15개, 이용약관 2개, check-site 1개). `.planning` 밖에서 바뀐 파일은 `terms/index.html`과 `scripts/check-site.sh`(사이트에 나오지 않음) 둘이다. 처리방침, 위치약관, 삭제 안내, 지원 페이지의 원본은 바뀌지 않았다
- **로컬에만 있음:** `fad6853`, `97da639`, `68a09ce`와 이 SUMMARY, STATE·ROADMAP 기록 커밋, 503 기록 커밋. Phase 8에서 하기로 한 푸시 두 번은 모두 끝났다. 문서 커밋만 따로 푸시하지 않고, 다음에 푸시하려면 SHA를 새로 승인받아야 한다

## 라이브 결과

| 확인 | 결과 |
|---|---|
| 푸시 전 | 22:36:05 KST에 시작한 `gate 2`가 통과했다. 날짜, `core.hooksPath`, 원격 `main`도 맞았다 |
| 푸시 | `push 2`를 22:36:16 KST에 한 번 실행했고 22:36:24에 끝났다. 종료 코드는 0이다. 원격 `main`은 `6d8a5a1`에서 `b5aaaaa`로 fast-forward됐고 다른 ref는 생기지 않았다 |
| 훅 | 게이트가 통과한 뒤 `check-site: 통과`가 한 번 더 나왔고, git 실행 기록에 `.githooks/pre-push`가 있다 |
| Pages | 승인한 SHA의 빌드가 22:36:25에 시작했다. 22:37:04 조회에서 `built`였다(API가 적은 마지막 변경 시각은 22:37:01) |
| `live 2` | 22:37:07 KST에 시작한 첫 실행이 통과했다. 여섯 페이지의 200·제목·빌드와의 일치, 검색 제외·임시 표시 없음, `robots.txt` 404를 확인했다. 여섯 번 실행해 다섯 번 통과했고, 세 번째는 `/privacy-policy/` 503으로 실패했다(아래 「Issues Encountered」) |
| 여섯 페이지 (쿼리 없음) | 모두 200이고 빌드와 같다. 포인트·굿즈·코스북·배송지·전자상거래가 없다. 푸터 링크가 서로 같고 링크 대상 다섯 곳도 200이다 |
| `/terms/` | 앵커 18개가 D-63과, 목차 링크 17개가 나머지 앵커와 순서까지 같다. 세 날짜가 모두 2026년 12월 1일이다. 본문의 위치약관·처리방침·삭제 안내·신고 링크가 모두 200이다 |
| 처리방침 보관본 둘 | 200, `noindex` 있음, 빌드와 같음 |
| HTTP, 끝 슬래시 없는 주소 | 둘 다 301로 `https://runningpencil.com/terms/`에 간다 |
| 내부 파일 다섯 개 | `.planning` 문서 둘, `CLAUDE.md`, `scripts/check-site.sh`, `_data/company.yml` 모두 404 |

## 화면 확인 (첫 실행, 로컬 빌드)

Playwright 1.59.1의 Chromium과 WebKit, 375px과 1280px 네 화면이 모두 통과했다. 목차 링크 17개와 위치약관 본문 링크가 작동하고, 가로로 넘친 것이 없다. 새 후보의 빌드 출력이 화면을 본 빌드와 같아서 다시 돌리지 않았다. 화면 스크립트를 고친 두 곳과 자세한 값은 `08-EVIDENCE.md` 「08-06 둘째 푸시 후보」에 있다.

## 검증

- **Task 1:** 첫 실행이 처음 후보에서, 오케스트레이터가 새 후보에서 verify를 통과했다. 이어서 한 실행도 푸시 직전에 `gate 2`를, 푸시한 뒤에 `page terms`와 `footer`(승인한 SHA)를 다시 통과했다. `push 2` 안에서도 게이트가 통과했다. 푸시한 뒤에는 원격 `main`이 `PUSH2_BASE`와 달라 `gate 2`를 다시 돌리지 않았다
- **Task 2:** 승인 기록 커밋 직후와 Task 3 커밋 뒤에 verify의 종료 코드가 0이었다
- **Task 3:** `live 2`가 22:37:07에 시작한 첫 실행과 Task 3 커밋 뒤의 두 번째 실행(22:38:39부터)에서 모두 `PASS live 2 b5aaaaa686bdbb7f829c356c456de9909bdc842f`와 종료 코드 0이었다. STATE 기록 커밋 뒤의 세 번째 실행(22:40:46부터)은 `FAIL /privacy-policy/ 503`과 종료 코드 1이었고, 이어서 한 세 번(22:42:45부터)은 모두 통과했다. 둘째 verify는 커밋 직후와 그 뒤의 확인에서 모두 종료 코드가 0이었다
- 22:38:39와 22:40:46부터 한 확인에서 `same 2`와 `scripts/check-site.sh HEAD`도 통과했다
- **계획 전체 검증:** 게이트, 승인, 원격 `main`, Pages 빌드, 라이브 파일이 모두 같은 SHA를 가리킨다. 둘째 푸시에서 처리방침, 위치약관, 삭제 안내, 지원 페이지의 원본은 바뀌지 않았다
- 푸시하지 않은 커밋 셋의 추가 줄과 메시지를 값을 출력하지 않고 확인했다. 사업자 값, 지원 이메일, 스토어 개발자 이름, 로컬 경로가 모두 0건이다
- 이어서 한 실행은 사이트 파일, `scripts/check-site.sh`, `08-page.sh`, `08-push.sh`를 고치지 않았다

## Files Created/Modified
- `.planning/baseline/URLS.md` - `/terms/` 행의 현재 상태
- `.planning/phases/08-terms-location-terms/08-EVIDENCE.md` - 둘째 푸시 후보, 승인, 푸시와 라이브 결과

`terms/index.html`은 계획의 파일 목록에 있지만, 세 날짜가 이미 맞아 고치지 않았다.

## Decisions Made
- 새 사용자 결정은 문서의 글 세 곳을 빼는 것과 SHA 승인이다. 나머지는 08-CONTEXT의 결정(D-12, D-63)과 계획을 따랐다
- 요구사항 TERM-01·TERM-02·TERM-03·SITE-02·SITE-05는 완료 처리하지 않았다. `requirements.ready-ids`가 다섯 다 blocked라고 답했다(모두 08-07도 선언)

## Deviations from Plan

None - 계획대로 했다. SHA를 묻기 전에 후보를 다시 만든 것은 사용자가 정했고, 새 후보로 게이트를 다시 통과한 뒤 물었다. 푸시 전에 `gate 2`를 한 번 더 돌린 것과 추가 라이브 확인은 읽기만 하는 점검이다.

## Issues Encountered
- SHA 승인을 묻기 전에 문서의 글 세 곳을 빼기로 해 후보를 다시 만들었다(위 「SHA 승인」). 푸시는 다시 시도하지 않았다
- **`/privacy-policy/`가 한 번 503이었다.** 두 번 통과한 뒤 세 번째 `live 2`(22:40:46부터)에서 나왔다. 그때의 응답을 남기지 않아 원인은 모른다. 이어서 여섯 페이지를 72번 열었을 때 모두 200이었고, 그 뒤 `live 2`도 세 번 모두 통과했다. 이 페이지는 이번 푸시에서 원본과 빌드 출력이 바뀌지 않았다. Pages 빌드는 승인한 SHA의 `built`였고, GitHub 상태 페이지에도 장애 표시가 없었다. 되돌리거나 다시 푸시하지 않았다. 자세한 기록은 `08-EVIDENCE.md` 「08-06 둘째 푸시와 라이브 확인」에 있다

## 확인하지 못한 것
- 법률 검토는 받지 않았다
- 실제 기기, 설치된 Safari, 화면 낭독기로 확인하지 않았다. 이번 화면 확인에서는 키보드로 링크를 옮겨 보지 않았다. 라이브는 HTTP 응답과 파일 내용만 보았고 브라우저로 열어 보지 않았다
- 라이브 HTTP 확인은 한 곳에서만 했다. 다른 지역의 CDN 응답은 확인하지 않았다
- 한 번 나온 503의 원인은 확인하지 못했다
- OpenStreetMap 링크는 주소만 보고 열지 않았다. 지원 이메일 링크도 누르지 않았다
- 이용약관 전체를 앱과 다시 대조하지 않았다. 이용약관의 근거를 확인한 앱 커밋은 `6ee52396`이다

**사람 확인 (아직 안 함):** 사용자가 단계 끝 UAT에서 한다. 라이브 `/terms/`를 처음부터 끝까지 보고 위치약관, 처리방침, 삭제 안내, 신고 링크를 연다. 푸터 링크 다섯 개도 다시 연다. 포인트와 굿즈가 없는지, 공개 코스와 지도 출처·이용 정보가 잘 읽히는지, 다섯 문서에 미완성 표시가 없는지 본다.

## User Setup Required

**앱에 알리기 (아직 보내지 않음):** 새 이용약관이 라이브라고 앱 세션에 알려야 한다. 앱 08-21을 시작하는 조건이고, 08-06과 08-07 계획에는 없는 일이다. 보낼 글은 오케스트레이터가 사용자에게 준다.

## Next Phase Readiness

**다음은 08-07(문서 마무리)이다.** `/gsd-execute-phase 8`로 이어 간다. 그다음은 단계 끝 검증과 UAT다.

- **08-07의 시작 조건:** 원격 `main`이 `PUSH2_APPROVED`(`b5aaaaa686bdbb7f829c356c456de9909bdc842f`)와 같고, EVIDENCE에 `live 2` 통과 기록이 있다
- **08-07에서 볼 것:** 지금 두 `CLAUDE.md`와 원본 맵에는 이용약관이 아직 임시 게시본이고 검색 제외가 있다고 적혀 있다. 08-07에서 라이브에 맞춰 고친다. 낡은 점검 수와 설명, Phase 5 처분의 WR-02, 결정 목록의 「Phase 8 라이브」도 08-07에 있다. 이용약관을 게시한 날은 2026-12-01(KST)이다. URL 대장의 `/support/` 행은 아직 「없음」이고, 이번에는 고치지 않았다(08-07에서 정한다)
- **단계 끝 UAT:** 08-03의 사람 확인(푸터 강조와 Tab 포커스, 위치약관 목차)과 위의 08-06 사람 확인이 남아 있다
- **08.1:** 08.1이 라이브에 올라가기 전에는 지인을 초대하지 않는다. 08.1에서 볼 것은 `08-05-SUMMARY.md`와 STATE에 있고, 이번에 바뀐 것은 없다
- **푸시:** 08-07의 커밋도 푸시하지 않는다. 이번 승인은 다시 쓸 수 없다
- **커밋 메시지:** 뒤 커밋의 제목이나 본문에 이 계획의 task 커밋 제목을 되풀이하지 않는다. `git log --grep`을 쓰는 verify가 엉뚱한 커밋을 고를 수 있다

## Self-Check: PASSED

- 있는 파일: terms/index.html, URLS.md, 08-EVIDENCE.md, 08-push.sh, 08-06-SUMMARY.md
- HEAD 이력에 있는 커밋: fad6853, 97da639, 68a09ce. `check evaluation-scope --plan 08-06 --commits-only`도 이 셋을 찾음
- 세 task의 완료 기준을 확인함. Task 1의 화면은 첫 실행의 결과로, 게이트는 푸시 전의 결과로, Task 2와 Task 3은 다시 돌린 verify로 확인함(`live 2`의 503 한 번은 위 「Issues Encountered」). 사람 확인은 아직 하지 않음
- 값 없이 그리는 자리, 자리표시 문구, 건너뛴 시험은 없음. 위협 목록에 없는 새 경로나 입력도 없음

---
*Phase: 08-terms-location-terms*
*Completed: 2026-12-01*
