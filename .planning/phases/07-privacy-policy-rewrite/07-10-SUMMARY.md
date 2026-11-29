---
phase: 07-privacy-policy-rewrite
plan: 10
subsystem: legal-docs
tags: [privacy-policy, deploy, push, live-check, jekyll, playwright, github-pages]

requires:
  - phase: 07-privacy-policy-rewrite (07-09)
    provides: "사용자가 승인한 원고 DRAFT_APPROVED(blob)·APPROVED_OBJ=ced8ce9d1b67, 공개 앵커 17개, refs/p7-scratch/approved"
provides:
  - "main의 재작성 커밋 PP_SHA=54e3bc9d12d8 (privacy-policy/index.html 한 파일, 시행일 2026년 11월 30일, 검색 제외·임시 표시 없음), 라이브 배포 확인 LIVE_PP=OK"
  - "게시 직전 재조회 DC_RECHECK=same, REMEDY_RECHECK=same (DC_CHECKED=2026년 11월 30일)"
  - "07-EVIDENCE.md ## 07-10 후보·## 07-10 승인·## 07-10 라이브"
affects: [07-11 삭제 안내 보정 푸시, 07-12 보호책임자, 07-13 점검, 07-14 단계 검증, Phase 9 영문판, Phase 10 콘솔 링크]

actuals:
  tokens: 18000      # chars/4: 재작성 커밋의 더해진 줄(약 43,600자) + EVIDENCE 추가(약 19,500자) + 이 SUMMARY (대략)
  tasks: 3
  commits: 1         # 측정: git rev-list --count ca0fe29ab297..HEAD (SUMMARY 작성 때). 이 SUMMARY 문서 커밋과 STATE·ROADMAP 커밋은 뒤에 더해짐
plan_head_before: ca0fe29ab297b3ae442f71783ec469086923f236
plan_head_after: 54e3bc9d12d81c0aee05f35c41bf8331df42335f

tech-stack:
  added: []
  patterns:
    - "푸시 후보는 git commit-tree -p HEAD로 main 밖에 만들고 refs/p7-scratch/push1로 gc를 막는다. 승인 뒤 git merge --ff-only로 그 SHA만 main에 올리고 전체 해시로 한 번 푸시한다"
    - "fast-forward 전 기록은 저장소 밖 pending 파일에 두고, fast-forward 바로 뒤 EVIDENCE 끝에 한 번만 옮긴다 (후보 무커밋 규칙)"
    - "fetch·origin 확인·KST 날짜 확인·fast-forward·pending 이동을 한 bash 파일로 이어서 해 사이에 틈을 두지 않는다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-10-SUMMARY.md
  modified:
    - privacy-policy/index.html
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "후보 54e3bc9d12d8의 푸시를 사용자가 승인함 (2026-11-30 08:10 KST 무렵, 질문 창에서 「push (권고, 조건부)」 선택지). 오케스트레이터가 실행자의 Task 2 내용 전체를 전했고, 따로 표시한 조건부 권고(hold가 맞는 조건: 라이브 전에 법률 검토를 받기로 했거나 캡처를 직접 보고 싶을 때)를 덧붙였다. 실행자는 고르거나 권하지 않음"
  - "외부 링크 중 kopico(기본 요청 400)·KISA(기본 요청 599)는 상대 누리집의 자동 요청 차단이라 되돌림 사유로 보지 않음. 브라우저 머리 GET으로는 둘 다 200"

patterns-established:
  - "라이브 판정은 후보를 만들 때의 빌드($W/cand/, TREE = 후보 트리)와 바이트로 비교한다. 다시 빌드하지 않는다"

requirements-completed: [PRIV-02, PRIV-05, PRIV-06, PRIV-08, PRIV-09]

coverage:
  - id: D1
    description: "게시 직전 재조회(D-28 ⑩)와 시행일(⑥)로 후보를 만들고 check-site, PASS pp final, 두 엔진 × 두 폭 PASS privacy(앵커 68줄), 값 누출·로컬 경로 0, 실제 pre-push 훅 경로까지 통과시킴"
    requirement: PRIV-11
    verification:
      - kind: other
        ref: "07-10-PLAN.md Task 1 <automated> verify (EVIDENCE로 옮긴 뒤 다시 돌려 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "후보 SHA의 푸시 승인 (PP_APPROVED = PP_CAND = 54e3bc9d12d8)"
    requirement: PRIV-10
    verification:
      - kind: other
        ref: "07-10-PLAN.md Task 2 <automated> verify (exit 0)"
        status: pass
    human_judgment: true
    rationale: "승인은 사람의 결정이고, 처리방침은 법률 검토 전 초안임"
  - id: D3
    description: "승인받은 SHA 하나만 fast-forward해 한 번 푸시, 배포 built 확인, 라이브 다섯 문서 200·같은 제목·후보 빌드와 같은 바이트, 라이브 처리방침 robots=0 temp=0, 두 엔진 × 두 폭 앵커 68줄 PASS privacy"
    requirement: PRIV-01
    verification:
      - kind: other
        ref: "07-10-PLAN.md Task 3 <automated> verify (exit 0)"
        status: pass
      - kind: automated_ui
        ref: "$W/pw/p7-privacy.mjs https://runningpencil.com ?cb=54e3bc9d12d8 → PASS privacy, 캡처 $W/cap/live1/ 4장"
        status: pass
    human_judgment: true
    rationale: "실기기 iOS Safari·VoiceOver 확인(표 읽기, Tab 도달, 가로 스크롤 그림자)은 07-14 단계 끝 사람 확인으로 남음"

duration: 7min
completed: 2026-11-30
status: complete
---

# Phase 7 Plan 10: 처리방침 재작성 커밋 게시와 라이브 확인 Summary

**사용자가 승인한 원고에 시행일 2026년 11월 30일과 재조회 조회일만 넣은 후보 `54e3bc9d12d8`를 사용자가 SHA째 푸시 승인했다. 그 SHA 하나만 fast-forward로 `main`에 올려 훅을 거쳐 한 번 푸시했다. 배포 완료 뒤 라이브 다섯 문서는 200, 같은 제목이고 후보 빌드와 바이트가 같다. 라이브 처리방침에는 검색 제외와 임시 표시가 없다(U14). 앵커 17개가 두 엔진 × 두 폭에서 열렸다(`LIVE_PP=OK`).**

## Performance

- **Duration:** 7 min (이어받는 실행만. 앞 실행의 Task 1과 Task 2 checkpoint, 사용자 답을 기다린 시간은 넣지 않음)
- **Started:** 2026-11-29T23:11Z (2026-11-30 08:11 KST, 이어받는 실행)
- **Completed:** 2026-11-29T23:18Z (2026-11-30 08:18 KST)
- **Tasks:** 3/3
- **Files modified:** 2 (사이트 1: `privacy-policy/index.html`, 기록 1: `07-EVIDENCE.md`) + SUMMARY 1

## Accomplishments

- **Task 1 (tracer, 앞 실행):** 재조회와 후보 판정을 했다.
  - 데이터센터 나라 14개와 구제기관 세 번호를 다시 조회했고 둘 다 07-04와 같다(`DC_RECHECK=same`, `REMEDY_RECHECK=same`).
  - 승인 blob에서 날짜 표식 세 곳과 국외 이전 조회일만 바꾼 원고로 `git commit-tree -p HEAD` 후보 `54e3bc9d12d8`를 만들었다. 승인 원고와의 차이는 네 줄이다.
  - 판정: check-site(후보 커밋의 스크립트 사본), `PASS pp final`, 두 엔진 × 두 폭 앵커 68줄 `PASS privacy`, 값 누출·로컬 경로 0, 실제 pre-push 훅 경로 종료 코드 0.
  - `main`에는 커밋하지 않았다. 기록은 저장소 밖 pending 파일에 썼다.
- **Task 2 (checkpoint:decision, blocking-human):** 사용자가 push를 골랐다.
  - 오케스트레이터가 후보 전체 해시, 시행일, 재조회 결과, 차이 네 줄, 푸시 범위 67커밋(기존 66커밋은 `.planning/` 아래 문서만 바꿈), 판정 요약, 「법률 검토 전 초안」을 전했다.
  - 오케스트레이터가 따로 표시한 조건부 권고를 붙였고, 사용자는 「push (권고, 조건부)」 선택지를 골랐다. 실행자는 고르거나 권하지 않았다.
  - 이어받는 실행이 `PP_APPROVED=54e3bc9d12d8`과 답이 나온 과정을 pending `## 07-10 승인`에 적었다. Task 2 verify는 exit 0이다.
- **Task 3:** fast-forward, 푸시, 라이브 확인을 했다.
  - 한 bash 파일 안에서 fetch, `OK origin = pp-prev`, KST 날짜 확인, `git merge --ff-only`(`OK ff main = cand`), pending을 EVIDENCE 끝으로 옮기기(`OK pending moved`)를 이어서 했다.
  - `git push origin "${FULL}:refs/heads/main"`로 한 번 푸시했다(08:14 KST). 훅의 check-site가 통과했고 범위는 `a7e96c9..54e3bc9`다. 원격 `main`이 후보 전체 해시인 것을 확인했다.
  - `pages_wait`: `OK 빌드 54e3bc9d12d8 built 2026-11-29T23:14:37Z`.
  - `live live1 54e3bc9d12d8 cand`: 다섯 줄 모두 `200 … bytes=same`이다. 라이브 처리방침은 `robots=0 temp=0`이다.
  - 라이브 Playwright는 두 엔진 × 두 폭 모두 `ids=17 toc=16 figures=5/5 overflow=0`, 앵커 68줄, `PASS privacy`다.
  - 외부 링크: `www.google.com`·`firebase.google.com`·`ecrm.police.go.kr` 200. kopico·KISA는 기본 요청에서 차단 응답(400·599)을 받아 `FAIL link` 두 줄로 남겼다. 아래 「Issues Encountered」를 본다.
  - `LIVE_PP=OK`, `OK site-clean 07-10-t3 54e3bc9d12d8`. Task 3 verify는 exit 0이다.

## Task Commits

1. **Task 1: 후보 판정** — 커밋 없음 (후보 무커밋 규칙. 기록은 pending에서 이 문서 커밋으로 옮김)
2. **Task 2: 푸시 승인** — 커밋 없음 (같은 규칙)
3. **Task 3: fast-forward·푸시·라이브 확인** — `54e3bc9` (feat, 처리방침 재작성 커밋. fast-forward로 `main`에 올라가 푸시됨)

**Plan metadata:** SUMMARY·EVIDENCE 문서 커밋, 이어서 STATE·ROADMAP 커밋. 두 문서 커밋은 이번에 푸시하지 않고 다음 푸시(07-11)에 함께 나간다.

## Files Created/Modified

- `privacy-policy/index.html`: 재작성한 개인정보처리방침. 앵커 17개, `updated: "2026년 11월 30일"`, 검색 제외 줄과 임시 표시 없음 (커밋 `54e3bc9`, 라이브)
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md`: `## 07-10 후보`, `## 07-10 승인`(pending에서 옮김), `## 07-10 라이브`
- (저장소 밖) `$W/07-10-pending.md`, `$W/draft/final.html`, `$W/cand/`, `$W/live1/`, `$W/cap/live1/`(사업자 값이 보이는 캡처), 로그 `$W/t-07-10-*.log`
- (ref, 푸시 안 함) `refs/p7-scratch/push1` → `54e3bc9d12d8`

## Decisions Made

- **푸시 승인 (사용자, 2026-11-30 08:10 KST 무렵):** 사용자는 질문 창에서 「push (권고, 조건부)」를 골랐다.
  - 권고는 오케스트레이터가 따로 표시해 낸 것이다. 실행자는 고르거나 권하지 않았다.
  - 승인은 이 SHA의 푸시 한 번에 썼다. 이 계획에서 두 번째 푸시는 없다.
- **외부 링크 차단 응답:** 사이트 결함이 아니어서 되돌리지 않았다(계획 Task 3 4번).

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] 날짜 표식을 두 곳이 아니라 세 곳 바꿈 (Task 1, 앞 실행)**
- **Found during:** Task 1
- **Issue:** 계획 글은 「날짜 표식 두 곳」이다. 그러나 승인 원고에는 `@@DATE@@`가 세 곳(front matter `updated`, 시행 문장, 연혁 줄) 있다. 07-09 승인 메모와 07-09 deviation 1도 세 곳이라고 적었다. Task 1 verify는 날짜 표식이 하나도 남지 않을 것을 요구한다.
- **Fix:** 세 곳을 모두 「2026년 11월 30일」로 바꿨다. 국외 이전 조회일 한 줄을 더해 승인 blob과의 차이는 네 줄이다. 대치를 되돌리면 두 파일이 같다(대치 밖 차이 0).
- **Files modified:** `privacy-policy/index.html` (후보 blob)
- **Commit:** `54e3bc9`

**2. [Rule 3 - Blocking] 외부 링크 확인에 브라우저 머리 GET을 더함 (Task 3)**
- **Found during:** Task 3 4번
- **Issue:** 계획의 `curl -sIL`이 kopico에서 400, KISA에서 599(자동 요청 차단 안내), ecrm에서 404(HEAD 요청)를 받았다.
- **Fix:** 일반 브라우저 User-Agent와 `Accept-Language: ko-KR`를 붙인 GET으로 다시 받았다(개인 정보 없음). 다섯 링크 모두 200이다. 기본 요청이 막힌 kopico·KISA는 `FAIL link` 줄로 남겼고, ecrm은 기본 GET 200이라 OK로 적었다.
- **Files modified:** `07-EVIDENCE.md`
- **Commit:** 이 SUMMARY와 같은 문서 커밋

---

**Total deviations:** 2 auto-fixed (2 blocking)
**Impact on plan:** 두 경우 모두 게시 글을 바꾸지 않는다. 승인한 SHA가 그대로 푸시됐다.

## Issues Encountered

- **외부 링크 FAIL 두 줄 (사용자에게 보임):** `FAIL link www.kopico.go.kr default=400`, `FAIL link privacy.kisa.or.kr default=599`. 07-10 Task 1 재조회 때와 같은 자동 요청 차단이다. 브라우저 머리로는 둘 다 200이고 kopico는 `kopico.go.kr`로 옮겨 간다. 사이트에 있는 링크(`https://www.kopico.go.kr`, `https://privacy.kisa.or.kr`)는 브라우저에서 열린다. 링크를 바꿀지는 이 계획 범위 밖이다(공개 문장 변경은 개정 절차 D-16·D-36).

## Known Stubs

없음. 처리방침에 자리표시·게이트·날짜 표식이 없다(`PASS pp final`의 `placeholder=0`, `gates=0 date=0`).

## Threat Flags

없음. 새 네트워크 끝점·인증 경로·스키마는 없다. 정적 법적 문서 한 개만 바꿨다.

## User Setup Required

없음.

## Next Phase Readiness

- 07-11(삭제 안내 보정 D-35)이 다음 푸시 후보를 만든다. 이 계획의 문서 커밋 두 개(SUMMARY·EVIDENCE, STATE·ROADMAP)가 그 푸시 범위에 함께 들어간다.
- 열린 항목: 둘러보기(익명) 계정 보유 기간 공백(07-09에서 넘김), 처리방침은 법률 검토 전 초안, 실기기 iOS Safari·VoiceOver 확인은 07-14.
- 요구 사항 표시: PRIV-02·PRIV-05·PRIV-06·PRIV-08·PRIV-09는 07-11~07-14가 선언하지 않아 이 계획에서 완료로 표시한다. PRIV-01·PRIV-03·PRIV-04·PRIV-07·PRIV-10·PRIV-11·BIZ-06은 뒤 계획이 선언하므로 아직 표시하지 않는다.

## Self-Check: PASSED

- FOUND: `privacy-policy/index.html`, `07-10-SUMMARY.md`, `07-EVIDENCE.md`
- FOUND: `54e3bc9`(main과 origin/main의 조상), `81da19d`(main의 조상)
- Task 1·2·3 `<automated>` verify exit 0
