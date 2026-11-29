---
phase: 07-privacy-policy-rewrite
plan: 11
subsystem: legal-docs
tags: [data-deletion, deploy, push, live-check, jekyll, playwright, github-pages]

requires:
  - phase: 07-privacy-policy-rewrite (07-10)
    provides: "라이브 처리방침 PP_SHA=54e3bc9d12d8 (LIVE_PP=OK), 비교 빌드 $W/cand/"
  - phase: 07-privacy-policy-rewrite (07-03)
    provides: "데이터 목록 INV_A_SHA 구간 B(제공자별 회원번호)·구간 G(공개하지 않은 코스)"
provides:
  - "main의 보정 커밋 DD_SHA=e95432b9c76b (data-deletion/index.html 한 파일, 다섯 줄), 라이브 배포 확인 LIVE_DD=OK"
  - "07-EVIDENCE.md ## 07-11 후보·## 07-11 승인·## 07-11 라이브"
affects: [07-12 check-site 처리방침 본문 점검, 07-13 원본 맵·문서, 07-14 마지막 푸시·단계 재판정, Phase 9 영문판, Phase 10 콘솔 링크]

actuals:
  tokens: 4600       # chars/4: git diff 7c9c88edc8cc bfd67c1의 더해진 줄 18,316자 (보정 커밋 + EVIDENCE 추가 + 이 SUMMARY)
  tasks: 3
  commits: 1         # 측정: git rev-list --count 7c9c88edc8cc..HEAD (SUMMARY 작성 때). 이 SUMMARY 문서 커밋과 STATE·ROADMAP 커밋은 뒤에 더해짐
plan_head_before: 7c9c88edc8ccbc1803f3b15aa369e1ae9e0b11d4
plan_head_after: e95432b9c76bca58325b42c0c5e80bec25694ec4

tech-stack:
  added: []
  patterns:
    - "푸시 후보는 git commit-tree -p HEAD로 main 밖에 만들고 refs/p7-scratch/push2로 gc를 막는다. 승인 뒤 git merge --ff-only로 그 SHA만 main에 올리고 전체 해시로 한 번 푸시한다 (07-10과 같음)"
    - "푸시·pages_wait·라이브 확인을 서로 다른 호출로 나눠, 최대 10분 걸리는 배포 대기가 푸시 호출을 끊지 않게 한다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-11-SUMMARY.md
  modified:
    - data-deletion/index.html
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "후보 e95432b9c76b의 푸시를 사용자가 승인함 (2026-11-30 08:33~08:35 KST 무렵, 질문 창에서 「push (권고)」 선택지). 오케스트레이터가 실행자의 Task 2 내용과 자기가 다시 돌린 Task 1 verify(종료 코드 0)를 보였고, 자기 의견이라고 표시한 push 권고(이유: 처리방침이 이미 라이브에서 회원번호를 적어 두 문서가 다름. 조건: 문구를 다시 쓰고 싶으면 hold)를 덧붙였다. 사용자는 그 권고를 받아들였다. 실행자는 고르거나 권하지 않음"

patterns-established:
  - "라이브 판정은 후보를 만들 때의 빌드($W/dd/, TREE = 후보 트리)와 바이트로 비교한다. 다시 빌드하지 않는다"

requirements-completed: []

coverage:
  - id: D1
    description: "삭제 안내 보정 후보(목록 한 항목, 세 제공자 첫 문단, updated)를 만들어 check-site(8번 포함), 낱말(oldstate=0, 회원번호 google·apple·facebook), 두 엔진 × 두 폭 앵커 32줄 PASS deletion, 값 누출·로컬 경로 0, pre-push 훅 경로까지 통과시킴"
    requirement: PRIV-10
    verification:
      - kind: other
        ref: "07-11-PLAN.md Task 1 <automated> verify (EVIDENCE로 옮긴 뒤 다시 돌려 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "후보 SHA의 푸시 승인 (DD_APPROVED = DD_CAND = e95432b9c76b)"
    requirement: PRIV-10
    verification:
      - kind: other
        ref: "07-11-PLAN.md Task 2 <automated> verify (exit 0)"
        status: pass
    human_judgment: true
    rationale: "승인은 사람의 결정임"
  - id: D3
    description: "승인받은 SHA 하나만 fast-forward해 한 번 푸시, 배포 built 확인, 라이브 다섯 문서 200·같은 제목·후보 빌드와 같은 바이트, 두 엔진 × 두 폭 앵커 32줄 PASS deletion"
    requirement: PRIV-01
    verification:
      - kind: other
        ref: "07-11-PLAN.md Task 3 <automated> verify (exit 0)"
        status: pass
      - kind: automated_ui
        ref: "$W/pw/p6-deletion.mjs https://runningpencil.com ?cb=e95432b9c76b → PASS deletion"
        status: pass
    human_judgment: false

duration: 5min
completed: 2026-11-30
status: complete
---

# Phase 7 Plan 11: 삭제 안내 보정(D-35) 게시와 라이브 확인 Summary

**삭제 안내의 「공개하지 않은 코스(비공개·검수 대기 등)」를 「공개하지 않은 코스」로 고치고 Google·Apple·Facebook 섹션 첫 문단 맨 앞에 회원번호를 더한 후보 `e95432b9c76b`를 사용자가 SHA째 푸시 승인했다. 그 SHA 하나만 fast-forward로 `main`에 올려 훅을 거쳐 한 번 푸시했다. 배포 완료 뒤 라이브 다섯 문서는 200, 같은 제목이고 후보 빌드와 바이트가 같다. 앵커 여덟 개가 두 엔진 × 두 폭에서 열렸다(`LIVE_DD=OK`). 이제 삭제 안내와 처리방침이 데이터 목록 구간 B·G와 같은 제공자 항목을 적는다.**

## Performance

- **Duration:** 5 min (이어받는 실행만. 앞 실행의 Task 1과 Task 2 checkpoint, 사용자 답을 기다린 시간은 넣지 않음)
- **Started:** 2026-11-29T23:36Z (2026-11-30 08:36 KST, 이어받는 실행)
- **Completed:** 2026-11-29T23:41Z (2026-11-30 08:41 KST)
- **Tasks:** 3/3
- **Files modified:** 2 (사이트 1: `data-deletion/index.html`, 기록 1: `07-EVIDENCE.md`) + SUMMARY 1

## Accomplishments

- **Task 1 (tracer, 앞 실행):** 후보를 만들고 끝까지 판정했다.
  - HEAD의 삭제 안내에서 다섯 줄만 바꾼 원고로 `git commit-tree -p HEAD` 후보 `e95432b9c76b`를 만들었다(`refs/p7-scratch/push2`). 바꾼 곳은 목록 한 항목, 세 제공자 첫 문단, `updated: "2026년 11월 30일"`이다.
  - 판정: check-site(후보 커밋의 스크립트 사본, 8번 포함), `OK dd words oldstate=0 member=google,apple,facebook`, 두 엔진 × 두 폭 앵커 32줄 `PASS deletion`, 값 누출·로컬 경로 0, 실제 pre-push 훅 경로 종료 코드 0.
  - `main`에는 커밋하지 않았다. 기록은 저장소 밖 pending 파일에 썼다.
- **Task 2 (checkpoint:decision, blocking-human):** 사용자가 push를 골랐다.
  - 오케스트레이터가 후보 전체 해시, 차이 다섯 줄 전체, 푸시 범위 3커밋, 자기가 다시 돌린 Task 1 verify 결과(종료 코드 0), 판정 요약을 보였다.
  - 오케스트레이터가 자기 의견이라고 표시한 push 권고를 붙였고, 사용자는 「push (권고)」 선택지를 골랐다. 실행자는 고르거나 권하지 않았다.
  - 이어받는 실행이 상태를 다시 확인했다(HEAD, scratch ref, `origin/main`, KST 날짜, `$W/dd/TREE`). 그 뒤 `DD_APPROVED=e95432b9c76b`과 답이 나온 과정을 pending `## 07-11 승인`에 적었다. Task 2 verify는 exit 0이다.
- **Task 3:** fast-forward, 푸시, 라이브 확인을 했다.
  - 한 bash 파일 안에서 fetch, `OK origin = dd-prev`, KST 날짜 확인, `git merge --ff-only`(`OK ff main = dd`), pending을 EVIDENCE 끝으로 옮기기(`OK pending moved`)를 이어서 했다.
  - `git push origin "${FULL}:refs/heads/main"`로 한 번 푸시했다(08:39 KST). 훅의 check-site가 통과했고 범위는 `54e3bc9..e95432b`다. 원격 `main`이 후보 전체 해시인 것을 확인했다.
  - `pages_wait`: `OK 빌드 e95432b9c76b built 2026-11-29T23:39:05Z`.
  - `live live2 e95432b9c76b dd`: 다섯 줄 모두 `200 … bytes=same`이다.
  - 라이브 Playwright는 두 엔진 × 두 폭 모두 `ids=request,location,google,apple,facebook,kakao,naver,line … figures=1/1`, 앵커 32줄, `PASS deletion`이다.
  - `LIVE_DD=OK`, `OK site-clean 07-11-t3 e95432b9c76b`. Task 3 verify는 exit 0이다.

## Task Commits

1. **Task 1: 후보 판정**: 커밋 없음 (후보 무커밋 규칙. 기록은 pending에서 이 문서 커밋으로 옮김)
2. **Task 2: 푸시 승인**: 커밋 없음 (같은 규칙)
3. **Task 3: fast-forward·푸시·라이브 확인**: `e95432b` (fix, 삭제 안내 보정 커밋. fast-forward로 `main`에 올라가 푸시됨)

**Plan metadata:** SUMMARY·EVIDENCE 문서 커밋, 이어서 STATE·ROADMAP 커밋. 두 문서 커밋은 이번에 푸시하지 않고 다음 푸시(07-14)에 함께 나간다.

## Files Created/Modified

- `data-deletion/index.html`: 지워지는 데이터 목록의 「공개하지 않은 코스」, `#google`·`#apple`·`#facebook` 첫 문단의 회원번호, `updated: "2026년 11월 30일"`. 앵커 여덟 개와 다른 문장은 그대로다 (커밋 `e95432b`, 라이브)
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md`: `## 07-11 후보`, `## 07-11 승인`(pending에서 옮김), `## 07-11 라이브`
- (저장소 밖) `$W/07-11-pending.md`, `$W/dd/`(후보 빌드), `$W/live2/`, 로그 `$W/t-07-11-*.log`
- (ref, 푸시 안 함) `refs/p7-scratch/push2` → `e95432b9c76b`

## Decisions Made

- **푸시 승인 (사용자, 2026-11-30 08:33~08:35 KST 무렵):** 사용자는 질문 창에서 「push (권고)」를 골랐다.
  - 권고는 오케스트레이터가 자기 의견이라고 표시해 낸 것이다. 실행자는 고르거나 권하지 않았다.
  - 승인은 이 SHA의 푸시 한 번에 썼다. 이 계획에서 두 번째 푸시는 없다.

## Deviations from Plan

None - plan executed exactly as written.

(Task 1·2의 무커밋은 07-01 「후보 무커밋 규칙」이 정한 대로이므로 deviation이 아니다.)

## Issues Encountered

- 없음. 라이브 확인에 FAIL 줄이 없어 되돌리기 절차를 쓰지 않았다.

## Known Stubs

없음. 삭제 안내에 자리표시가 없다(check-site 8번 통과, 「검수」 0번).

## Threat Flags

없음. 새 네트워크 끝점·인증 경로·스키마는 없다. 정적 법적 문서 한 개의 다섯 줄만 바꿨다.

## User Setup Required

없음.

## Next Phase Readiness

- 07-12(check-site 6번 확장·9번 처리방침 본문 점검 build 커밋)가 다음이다. 이 계획의 문서 커밋 두 개는 07-14의 푸시 범위에 함께 들어간다.
- Phase 6 06-07이 넘긴 열린 항목 둘(앱에 없는 상태 이름, 회원번호 누락)이 닫혔다.
- 요구 사항 표시: 이 계획의 PRIV-10·PRIV-01은 07-12·07-14가 다시 선언하므로 07-10과 같이 이 계획에서 완료로 표시하지 않는다.

## Self-Check: PASSED

- FOUND: `data-deletion/index.html`, `07-11-SUMMARY.md`, `07-EVIDENCE.md`
- FOUND: `e95432b`(main과 origin/main의 조상)
- Task 1·2·3 `<automated>` verify exit 0
