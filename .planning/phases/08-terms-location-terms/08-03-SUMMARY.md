---
phase: 08-terms-location-terms
plan: 03
subsystem: legal-pages
tags: [location-terms, footer, focus-visible, deploy, github-pages, pre-push]
status: complete

# Dependency graph
requires:
  - phase: 08-terms-location-terms (08-02)
    provides: "승인한 위치약관 원고 blob(LT_APPROVED), check-site 10번"
provides:
  - "라이브 https://runningpencil.com/location-terms/ (HTTP 200, 시행일 2026년 12월 1일, 앵커 16개)"
  - "모든 페이지 푸터의 링크 다섯 개(D-11 순서), 처리방침·위치약관 링크 강조(rp-foot-key), 푸터 포커스 테두리 #F2B134"
  - "08-push.sh: 승인한 blob 비교(same), 푸시 게이트(gate), 푸시(push), 라이브 확인(live), 푸터 점검(footer). 08-04와 08-06도 씀"
  - "EVIDENCE 값 KOPICO, PUSH1_BASE, PUSH1_SHA, PUSH1_APPROVED"
affects: [08-04, 08-05, 08-06, 08-07, 08.1]

# Actuals (#2632)
actuals:
  tokens: 2954     # chars/4: 커밋 다섯의 추가 줄 11817자 (6814 + 298 + 1803 + 950 + 1952). SUMMARY와 기록 커밋은 제외
  tasks: 3
  commits: 5       # 측정값: git rev-list --count plan_head_before..HEAD. SUMMARY 커밋과 STATE·ROADMAP 기록 커밋은 그 뒤
plan_head_before: 84e6ec6c92dc40f4d36d084b275782e06fef9335
plan_head_after: c6e6a7d993e337fcec0a073b24169fd8a602d4d2

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "푸시는 스크립트 하나로만 한다. 게이트를 다시 통과하고 승인한 전체 SHA가 후보와 같을 때만 그 SHA를 main에 올린다"
    - "승인과 결과를 적는 문서 커밋은 후보 SHA 뒤에 만들어 이번 푸시에 넣지 않는다"

key-files:
  created:
    - .planning/phases/08-terms-location-terms/08-push.sh
    - .planning/phases/08-terms-location-terms/08-03-SUMMARY.md
  modified:
    - _includes/footer.html
    - _includes/css/common.css
    - .planning/phases/08-terms-location-terms/08-EVIDENCE.md

key-decisions:
  - "08-03 (사용자, 2026-12-01): 전체 SHA 6d8a5a12c15595e84c156399c88909843fd8e65a의 푸시를 승인함. 실행자는 권하지 않았고, 오케스트레이터가 「내 의견」으로 보인 쪽을 고름. 승인은 이 SHA를 그날 한 번 푸시하는 데만 썼음. 법률 검토는 받지 않음"
  - "08-03: 위치약관을 이용약관보다 먼저 게시함 (D-12). 2026-12-01 19:41 KST에 푸시했고 live 1이 첫 실행에서 통과함"
  - "08-03: 요구사항 LOC-01·LOC-04·SITE-02는 완료 처리하지 않음. ready-ids가 셋 다 blocked로 답함(뒤 계획도 선언)"

patterns-established:
  - "푸시한 뒤에는 원격 main이 PUSH1_BASE와 다르므로 gate 1이 실패하는 것이 맞다. 다시 확인할 때는 Task 2 verify와 live 1을 쓴다"

requirements-completed: []

coverage:
  - id: D1
    description: "모든 페이지 푸터에 링크 다섯 개가 D-11 순서로 있고, 처리방침과 위치약관만 #F2B134와 굵기 800으로 강조된다"
    requirement: "SITE-02"
    verification:
      - kind: other
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh footer 6d8a5a12c15595e84c156399c88909843fd8e65a (PASS footer)"
        status: pass
      - kind: automated_ui
        ref: "Playwright 1.59.1 화면 확인 32개 조합 (Chromium·WebKit, 375px·1280px, 여섯 페이지와 보관본 둘. 커밋하지 않은 스크립트)"
        status: pass
      - kind: other
        ref: "라이브 여섯 페이지의 푸터 링크 순서·글·강조와 링크 대상 200 (08-EVIDENCE.md 「08-03 첫 푸시와 라이브 확인」)"
        status: pass
    human_judgment: false
  - id: D2
    description: "푸터 링크의 포커스 테두리가 #F2B134다 (Phase 5 WR-02)"
    verification:
      - kind: automated_ui
        ref: "실제 키 입력으로 푸터 링크 여섯 개의 테두리를 잼 (Chromium Tab, WebKit Option+Tab. 08-EVIDENCE.md 「08-03 첫 푸시 후보」)"
        status: pass
    human_judgment: false
  - id: D3
    description: "사용자가 승인한 SHA 하나만 main에 푸시했고, 라이브 여섯 페이지가 그 커밋의 빌드와 같다"
    requirement: "LOC-01"
    verification:
      - kind: other
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh push 1 (exit 0, 훅의 check-site 통과)"
        status: pass
      - kind: e2e
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh live 1 (PASS live 1, 두 번 실행)"
        status: pass
    human_judgment: false
  - id: D4
    description: "라이브 위치약관은 승인한 원고 blob과 같고 시행일, 변경 이력, 앵커 16개가 있으며 검색 제외가 없다"
    requirement: "LOC-04"
    verification:
      - kind: other
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh same 1 (PASS same 1, 후보의 blob이 LT_APPROVED와 같음)"
        status: pass
      - kind: e2e
        ref: "라이브 section id 16개가 D-62와 순서까지 같고 name=robots 0개 (08-EVIDENCE.md 「08-03 첫 푸시와 라이브 확인」)"
        status: pass
    human_judgment: false
  - id: D5
    description: "푸터의 강조와 포커스가 눈에 잘 띄고, 위치약관 목차에서 세 권리의 방법을 쉽게 찾을 수 있다"
    verification: []
    human_judgment: true
    rationale: "눈에 잘 띄는지와 찾기 쉬운지는 사람이 판단한다. 계획의 Task 3 사람 확인이고 아직 하지 않았다"

duration: 15min (승인 대기 포함)
completed: 2026-12-01
---

# Phase 8 Plan 03: 푸터 링크와 위치약관 첫 게시 Summary

**푸터에 위치약관 링크와 강조·포커스 색을 넣고, 사용자가 승인한 SHA 하나만 푸시해 `/location-terms/`를 게시했다. 라이브 여섯 페이지는 승인한 커밋의 빌드와 같다**

## Performance

- **Duration:** 15분 (계획을 시작한 때부터 마지막 task 커밋까지. 사용자 승인을 기다린 시간 포함)
- **Started:** 2026-12-01T10:28:22Z (첫 실행)
- **Completed:** 2026-12-01T10:43:26Z (Task 3 커밋 시각. 다시 한 검증, SUMMARY, 기록 커밋은 그 뒤)
- **Tasks:** 3
- **Files modified:** 4 (+ SUMMARY 1)

## Accomplishments
- 위치기반서비스 이용약관이 `https://runningpencil.com/location-terms/`에서 열린다(2026-12-01 19:42 KST, HTTP 200). 이용약관보다 먼저 게시했다(D-12). 앱이 이 주소를 쓰므로 경로는 바꾸지 않는다
- 모든 페이지 푸터에 개인정보처리방침, 이용약관, 위치기반서비스 이용약관, 데이터 삭제 안내, 고객 지원이 이 순서로 있다(D-11). 처리방침과 위치약관만 노랑과 굵은 글씨다
- 푸터 포커스 테두리와 바탕의 대비는 2.08:1에서 7.49:1이 됐다(Phase 5 WR-02)
- 후보의 위치약관은 `LT_APPROVED`와 같은 blob이다. 날짜와 분쟁조정위원회 연락처도 고칠 것이 없었다

## SHA 승인

1. **첫 실행:** Task 1의 커밋 셋을 만들고 게이트를 통과한 뒤, 고르거나 권하지 않고 Task 2에서 멈췄다.
2. **묻기 전 확인:** 오케스트레이터가 19:36 KST에 `gate 1`과 Task 1의 두 번째 verify를 다시 돌려 둘 다 통과했다. 후보의 위치약관이 승인한 blob인 것과, `84e6ec6` 뒤에 바뀐 것이 `08-push.sh`와 계획한 푸터·CSS 줄뿐인 것을 확인했다. WebKit 375px과 Chromium 1280px의 화면 모음을 보고, 이 화면들과 로컬 미리보기를 사용자에게 열어 주었다.
3. **질문:** 전체 SHA와 기준 SHA, 시행일, 푸터와 포커스 화면, 커밋 17개, 게이트 결과, 확인하지 못한 항목을 한 메시지와 질문 창에서 보였다. 푸시하면 바로 배포되고 그 뒤에는 경로와 앵커를 바꾸지 않는다는 점도 알렸다. 권고는 사실과 나눠 「내 의견」으로 적었다. 푸시를 권했고, 확신은 높음이며 법적 판단은 아니라고 밝혔다.
4. **답:** 사용자는 「push: 이 SHA를 푸시 (내 의견)」를 골랐다(2026-12-01 약 19:37 KST). 이 SHA를 그날 한 번 푸시하는 데만 쓰는 승인이다.
5. **이어서 한 실행:** 승인을 `b547b20`에 기록하고 Task 3을 했다. 과정 전체는 `08-EVIDENCE.md` 「08-03 첫 푸시 승인」에 있다.

법률 검토는 받지 않았다.

## Task Commits

1. **Task 1: 푸터와 첫 푸시 후보 (tracer)** - `f767c14` (docs, 푸시 점검 스크립트), `6d8a5a1` (style, 푸터. 승인한 푸시 SHA), `8616ca1` (docs, EVIDENCE). 첫 실행이 커밋했다
2. **Task 2: SHA 승인 기록** - `b547b20` (docs, EVIDENCE)
3. **Task 3: 푸시와 라이브 확인** - `c6e6a7d` (docs, EVIDENCE)

**Plan metadata:** 이 SUMMARY의 커밋과, 그 뒤의 STATE·ROADMAP 기록 커밋

## 푸시한 것과 로컬에 남은 것

- **푸시함:** `3132b2b..6d8a5a1`의 커밋 17개. 사이트 파일은 `_includes/css/common.css`, `_includes/footer.html`, `location-terms/index.html`, `scripts/check-site.sh`(사이트에 나오지 않음) 네 개다. 나머지는 `.planning` 문서다. 처리방침과 이용약관의 파일은 바뀌지 않았고, 두 페이지의 출력은 푸터와 공통 CSS만 바뀌었다
- **로컬에만 있음:** `8616ca1`, `b547b20`, `c6e6a7d`와 이 SUMMARY, STATE·ROADMAP 기록 커밋. 다음 푸시(08-06)에서 승인을 받으면 함께 나간다

## 라이브 결과

| 확인 | 결과 |
|---|---|
| 푸시 | `push 1`을 19:41:30 KST에 한 번 실행했고 종료 코드는 0이다. 원격 `main`은 `3132b2b`에서 `6d8a5a1`로 fast-forward됐고 다른 ref는 생기지 않았다 |
| 훅 | 게이트가 통과한 뒤 `check-site: 통과`가 한 번 더 나왔고, git 실행 기록에 `.githooks/pre-push`가 있다 |
| Pages | 승인한 SHA의 빌드가 19:41:39에 시작했다. 푸시가 끝나고 40초 뒤 조회에서 `built`였다(API가 적은 마지막 변경 시각은 19:42:14) |
| `live 1` | 19:42:23 KST의 첫 실행에서 통과했다. 여섯 페이지의 200·제목·빌드와의 일치, `robots.txt` 404를 확인했다 |
| `/location-terms/` (쿼리 없음) | 19:42:51 KST에 200. 앵커 16개가 D-62와 순서까지 같고, 검색 제외와 임시 표시가 없다 |
| 여섯 페이지 (쿼리 없음) | 모두 200이고 제목과 내용이 빌드와 같다. 푸터 링크의 순서·글·강조가 맞고 링크 대상 다섯 곳도 200이다 |
| 처리방침 보관본 둘 | 200, `noindex` 있음, 빌드와 같음 |
| HTTP, 끝 슬래시 없는 주소 | 둘 다 301로 `https://runningpencil.com/location-terms/`에 간다 |
| 내부 파일 네 개 | `.planning/STATE.md`, `CLAUDE.md`, `scripts/check-site.sh`, `_data/company.yml` 모두 404 |

## 화면 확인 (첫 실행, 로컬 운영 빌드)

Playwright 1.59.1의 Chromium과 WebKit, 375px과 1280px에서 여섯 페이지와 보관본 둘을 보았고 조합 32개가 모두 통과했다.
- 강조한 두 링크만 `rgb(242, 177, 52)`와 굵기 800이다. 나머지 세 링크의 색과 굵기는 예전과 같다
- 실제 키 입력으로 푸터의 링크 여섯 개(이메일 포함)에 모두 갔다. 테두리는 모두 `rgb(242, 177, 52)`, 실선 3px이다. 기존 페이지에서 푸터 밖의 포커스는 예전과 같다
- 가로로 넘친 요소가 없고, 링크 글이 중간에서 나뉘지 않는다. 푸터 링크는 375px에서 세 줄, 1280px에서 한 줄이다
- 이메일 링크의 테두리는 앞 글자 「이메일」의 끝에 조금 닿는다. 상자 크기와 간격은 예전과 같고 색만 바뀌었다
- 첫 실행에서 랜딩 네 조합이 실패했다. 화면 스크립트가 앱 화면 띠의 원래 간격(-3px)을 3px로 잘못 기대한 탓이다. 그 조건만 고쳐 다시 통과했고, 사이트 파일은 고치지 않았다

자세한 값은 `08-EVIDENCE.md` 「08-03 첫 푸시 후보」에 있다.

## 검증

- **Task 1:** 첫 실행이 verify 두 개를 통과했다. 오케스트레이터가 19:36에 둘 다 다시 통과했고, 이어서 한 실행이 푸시 직전(19:41)에 `gate 1`을 다시 통과했다. `push 1` 안에서도 게이트가 통과했다. 푸시한 뒤에는 원격 `main`이 `PUSH1_BASE`와 달라 `gate 1`을 다시 돌리지 않았다
- **Task 2:** 승인 기록 커밋 직후와 Task 3 커밋 뒤에 verify의 종료 코드가 0이었다
- **Task 3:** `live 1`이 19:42:23과, Task 3 커밋 뒤의 마지막 확인(19:43:26부터)에서 모두 `PASS live 1 6d8a5a12c15595e84c156399c88909843fd8e65a`와 종료 코드 0이었다
- 마지막 확인에서 `footer`(승인한 SHA), `same 1`, `scripts/check-site.sh HEAD`도 통과했다
- **계획 전체 검증:** 게이트, 승인, 라이브 확인이 모두 같은 SHA를 가리킨다. 처리방침과 이용약관의 파일은 이번 푸시에서 바뀌지 않았다
- 이어서 한 실행은 사이트 파일, `scripts/check-site.sh`, `08-page.sh`, `08-push.sh`를 고치지 않았다. 남은 작업 트리도 없다

## Files Created/Modified
- `_includes/footer.html` - 위치약관 링크, 강조한 링크 둘
- `_includes/css/common.css` - 강조와 푸터 포커스 규칙
- `.planning/phases/08-terms-location-terms/08-push.sh` - 계획의 원문을 그대로 옮긴 푸시 점검 스크립트
- `.planning/phases/08-terms-location-terms/08-EVIDENCE.md` - 첫 푸시 후보, 승인, 푸시와 라이브 결과

`location-terms/index.html`은 계획의 파일 목록에 있지만, 날짜와 연락처가 이미 맞아 고치지 않았다.

## Decisions Made
- 새 사용자 결정은 SHA 승인 하나다. 나머지는 08-CONTEXT의 결정(D-11, D-12, D-61, D-62, D-64)을 따랐다
- 요구사항 LOC-01·LOC-04·SITE-02는 완료 처리하지 않았다. `requirements.ready-ids`가 셋 다 blocked라고 답했다(LOC-01은 08-04·08-07, LOC-04는 08-07, SITE-02는 08-06·08-07도 선언)

## Deviations from Plan

None - 계획대로 했다. 푸시 전에 `gate 1`을 한 번 더 돌린 것과 추가 라이브 확인은 읽기만 하는 점검이다.

## Issues Encountered
- 랜딩 화면 확인 네 조합의 첫 실패(위 「화면 확인」) 말고는 없다. 푸시와 `live 1`은 다시 시도하지 않았다

## 확인하지 못한 것
- 법률 검토는 받지 않았다
- 실제 기기, 설치된 Safari, 화면 낭독기로는 확인하지 않았다. 화면 확인은 로컬 빌드를 Playwright의 Chromium과 WebKit으로 본 것이다. 라이브는 HTTP 응답과 파일 내용만 보았고 브라우저로 열어 보지 않았다
- 라이브 HTTP 확인은 한 곳에서만 했다. 다른 지역의 CDN 응답은 확인하지 않았다
- 분쟁조정위원회 누리집은 curl로 받은 응답만 보았다. 브라우저로 열거나 전화해 보지는 않았다
- 앱에서 이 주소를 여는 것은 확인하지 않았다(앱 08-15의 일)

**사람 확인 (아직 안 함):** 사용자가 단계 끝 UAT에서 한다. 라이브 여섯 페이지에서 푸터를 보고 Tab으로 링크를 하나씩 옮긴다. `/location-terms/` 목차에서 권리 조항을 열어 철회, 일시 중지, 열람·고지·정정 요구 방법을 찾는다.

## User Setup Required
None - 바로 할 사용자 작업은 없다. 앱 세션에 전할 글은 08-04에서 준비한다.

## Next Phase Readiness
- **다음은 08-04다.** 위치약관은 라이브지만 앱 세션에는 아직 알리지 않았다. 앱 08-15는 그 전달을 기다린다
- **08-04에서 할 일:**
  - URL 대장(`URLS.md`)에 첫 푸시의 결과를 적는다. `/location-terms/` 행의 현재 상태를 라이브로 바꾼다
  - 앱 세션에 전할 글을 준비한다. 라이브 주소 `https://runningpencil.com/location-terms/`와 HTTP 200 결과(2026-12-01 19:42 KST)를 넣고, 사용자가 전했다고 답하면 `APP_HANDOFF`를 적는다
  - 분쟁조정위원회 연락처가 처리방침과 다르면 08.1 항목으로 적는다. 지금은 같으므로(라이브에서 비교함) 적을 것이 없다
- **08.1까지:** 처리방침에는 기록 중 안내가 아직 없고 위치약관에만 있다. 08.1에서 처리방침에 더한다. 08.1이 라이브에 올라가기 전에는 지인을 초대하지 않는다
- **08-05와 08-06:** 이용약관에는 검색 제외와 임시 표시가 남아 있고, 08-05의 재작성 커밋에서 둘 다 지운다. 둘째 푸시의 SHA는 08-06에서 따로 승인받는다. 이번 승인은 다시 쓸 수 없다
- **08-07:** Phase 5 처분(`05-REVIEW-DISPOSITION.md`)의 WR-02를 시각 커밋 `6d8a5a12c155`로 닫는다. 처분 파일은 아직 open이다. 두 CLAUDE.md와 원본 맵의 푸터·점검 설명도 거기서 고친다
- **커밋 메시지:** 뒤 커밋의 제목이나 본문에 이 계획의 task 커밋 제목을 되풀이하지 않는다. `git log --grep`을 쓰는 verify가 엉뚱한 커밋을 고를 수 있다

## Self-Check: PASSED

- 있는 파일: _includes/footer.html, _includes/css/common.css, location-terms/index.html, 08-push.sh, 08-EVIDENCE.md, 08-03-SUMMARY.md
- HEAD 이력에 있는 커밋: f767c14, 6d8a5a1, 8616ca1, b547b20, c6e6a7d. `check evaluation-scope --plan 08-03 --commits-only`는 제목에 계획 번호가 있는 문서 커밋 넷을 찾음. 시각 커밋의 제목은 계획이 정한 글이라 번호가 없음
- 세 task의 완료 기준을 확인함. Task 1의 화면과 게이트는 첫 실행과 푸시 전의 결과로, Task 2와 Task 3은 마지막 verify로 확인함. 사람 확인은 아직 하지 않음
- 값 없이 그리는 자리, 자리표시 문구, 건너뛴 시험은 없음. 위협 목록에 없는 새 경로나 입력도 없음

---
*Phase: 08-terms-location-terms*
*Completed: 2026-12-01*
