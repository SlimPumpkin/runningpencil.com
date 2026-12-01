---
phase: 08-terms-location-terms
plan: 04
subsystem: legal-pages
tags: [location-terms, url-registry, app-handoff, docs-only]
status: complete

# Dependency graph
requires:
  - phase: 08-terms-location-terms (08-03)
    provides: "라이브 https://runningpencil.com/location-terms/, EVIDENCE 값 KOPICO·PUSH1_SHA·PUSH1_APPROVED, 08-push.sh의 live 1"
provides:
  - "URL 대장의 /location-terms/ 행 현재 상태 「라이브, 경로 고정(D-15)」"
  - "앱 세션에 전한 글(08-EVIDENCE.md 「앱 세션에 전할 내용」, 아홉 항목)"
  - "EVIDENCE 값 APP_HANDOFF(08-05 Task 1의 시작 조건)"
affects: [08-05, 08-06, 08-07, 08.1]

# Actuals (#2632)
actuals:
  tokens: 734      # chars/4: task 커밋 둘의 추가 줄 2937자 (2233 + 704). SUMMARY와 기록 커밋은 제외
  tasks: 2
  commits: 2       # 측정값: git rev-list --count plan_head_before..HEAD. SUMMARY 커밋과 STATE·ROADMAP 기록 커밋은 그 뒤
plan_head_before: 793429f2f162a4f443ee98e164f5d18c5e9df25e
plan_head_after: 8c8173e9adb7181895324404f7e3da75bf6b8383

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "앱에 전할 글은 사이트에서 끝난 일, 앱에서 할 일, 남은 사이트 일로 나눠 적어 약관 게시를 앱 작업의 완료로 읽지 않게 한다"

key-files:
  created:
    - .planning/phases/08-terms-location-terms/08-04-SUMMARY.md
  modified:
    - .planning/baseline/URLS.md
    - .planning/phases/08-terms-location-terms/08-EVIDENCE.md

key-decisions:
  - "08-04 (사용자, 2026-12-01): 앱에 전할 글 전체를 전해 달라는 요청에 「전달함」이라고 답함(APP_HANDOFF=2026-12-01). 앱 세션의 질문이나 다른 답은 받지 않았고, 앱이 읽었거나 받아들였는지는 확인하지 않음"
  - "08-04: 확인자료의 취득경로 답장은 이 글과 별개이고, 2026-12-01 현재 사용자가 아직 보내지 않음. 08-05를 막지 않음. 앱이 코드를 확정하기 전에 받아야 함(앱 08-20의 시작 조건)"
  - "08-04: 요구사항 LOC-01은 완료 처리하지 않음. ready-ids가 blocked로 답함(08-07도 선언)"

patterns-established:
  - "앱에 전했다는 사용자의 확인만 적는다. 앱 세션이 읽었거나 받아들였다고 적지 않는다"

requirements-completed: []

coverage:
  - id: D1
    description: "URL 대장의 /location-terms/ 행이 라이브이고 경로는 그대로다"
    requirement: "LOC-01"
    verification:
      - kind: e2e
        ref: "bash .planning/phases/08-terms-location-terms/08-push.sh live 1 (첫 실행의 시작 조건. 19:49와 19:53 KST에 통과)"
        status: pass
      - kind: other
        ref: "08-04 Task 1의 첫 번째 verify (커밋의 파일 둘, URL 대장의 라이브 상태. 종료 코드 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "앱에 전할 글에 계획이 정한 일곱 내용이 있고, 약관 게시와 앱에 남은 일을 나눠 적었다"
    verification:
      - kind: other
        ref: "08-04 Task 1의 첫 번째 verify (주소, D-03, D-02, D-54, D-60, /terms/, ACPT-02가 글에 있음. 종료 코드 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "사용자가 글 전체를 앱 세션에 전했다고 답했고, 그 날짜가 EVIDENCE에 있다"
    verification:
      - kind: manual_procedural
        ref: "사용자의 답 「전달함, 취득경로 아직」 (2026-12-01 약 19:57 KST. 08-EVIDENCE.md 「08-04 앱 전달 확인」)"
        status: pass
      - kind: other
        ref: "08-04 Task 2의 verify (APP_HANDOFF의 날짜. 종료 코드 0)"
        status: pass
    human_judgment: false

duration: 9min (사용자 답을 기다린 시간 포함)
completed: 2026-12-01
---

# Phase 8 Plan 04: URL 대장과 앱 세션 전달 Summary

**URL 대장에서 `/location-terms/`를 라이브로 고치고, 위치약관 주소와 앱에 남은 일을 나눠 적은 글을 준비했다. 사용자는 이 글을 앱 세션에 전했다고 답했다(2026-12-01)**

## Performance

- **Duration:** 9분 (계획을 시작한 때부터 마지막 task 커밋까지. 사용자 답을 기다린 시간 포함)
- **Started:** 2026-12-01T10:49:28Z (첫 실행)
- **Completed:** 2026-12-01T10:58:33Z (Task 2 커밋 시각. 다시 한 검증, SUMMARY, 기록 커밋은 그 뒤)
- **Tasks:** 2
- **Files modified:** 2 (+ SUMMARY 1)

## Accomplishments
- URL 대장의 `/location-terms/` 행에서 현재 상태만 「라이브, 경로 고정(D-15)」으로 바꿨다. URL, 언어, 만드는 단계, 콘솔 칸은 그대로다
- 앱에 전할 글을 `08-EVIDENCE.md` 「앱 세션에 전할 내용」에 넣었다. 사이트에서 끝난 일, 앱에서 정하거나 할 일, 아직 남은 사이트 일로 나눴다
- 사용자가 그 글을 앱 세션에 전했다고 답했고 `APP_HANDOFF=2026-12-01`을 적었다. 08-05 Task 1의 시작 조건에 필요한 값이다

## 전할 글의 항목

| 번호 | 내용 | 결정 |
|---|---|---|
| 1 | 위치약관의 주소 `https://runningpencil.com/location-terms/`와 HTTP 200 확인. 앱은 이 주소를 쓰고, 바꿔야 하면 먼저 사이트와 맞춤 | D-12 |
| 2 | 위치기반서비스사업 신고는 2026-12-01에 수리됨. 위치약관 게시와는 별개 | ACPT-02 |
| 3 | 약관에 동의 화면과 시점을 적지 않음. 동의 결과를 저장할지는 앱이 정하고, 저장하면 데이터 목록을 다시 맞춤 | D-03 |
| 4 | 확인자료 열람·고지는 지원 이메일로 받고 운영자가 답장함. 기록 위치·항목·기간은 앱 todo에서 정함 | D-02 |
| 5 | 일시 중지에 앱 기능이 필요한지 검토 | D-54 |
| 6 | 운영자가 지운 공개 코스에 앱이 보이는 문구를 고칠지 앱이 정함 | D-60, F6 |
| 7 (더함) | 위치약관에 적은 위치 관련 동작은 바꾸기 전에 먼저 사이트에 알림. 변경 공지 기간과 제3조의 기록 중 안내를 함께 적음 | D-10, D-65 |
| 8 | `/terms/`에는 둘째 푸시 전까지 예전 이용약관이 있음. 지인에게 앱을 배포하기 전에 둘째 푸시를 끝내야 함 | D-12 |
| 9 (더함) | 기록 중 안내는 08.1에서 처리방침에 넣음. 08.1이 라이브에 올라가기 전에는 지인을 초대하지 않음. 이미 전한 조건이고 새 요청이 아님 | D-65 |

7번과 9번은 계획이 정한 일곱 내용에 없고, 오케스트레이터의 요청으로 첫 실행이 더했다.

## 앱 세션 전달

1. **첫 실행:** Task 1을 커밋하고 verify 두 개를 통과한 뒤 Task 2에서 멈췄다. `APP_HANDOFF`는 적지 않았다.
2. **묻기 전 확인:** 오케스트레이터가 Task 1의 verify 두 개를 다시 돌려 둘 다 통과했다.
3. **요청과 질문:** 오케스트레이터가 글 전체를 앱 세션에 전해 달라고 했다. 확인자료의 취득경로(Android/iOS)에 관한 이전 답장도 앱에 보냈는지는 따로 물었다.
4. **답:** 사용자는 대화에서 「전달함, 취득경로 아직」이라고 답했다(2026-12-01 약 19:57 KST).
   - 「전달함」은 글 전체를 전해 달라는 요청의 답이다. 이 답으로 `APP_HANDOFF=2026-12-01`을 적었다.
   - 「취득경로 아직」은 따로 한 질문의 답이다. 이 답장은 아직 보내지 않았다. 08-04의 글에 들어 있지 않고 08-05를 막지 않는다. 앱이 코드를 확정하기 전에 받아야 한다(앱 08-20의 시작 조건).
5. **이어서 한 실행:** 답을 `8c8173e`에 기록했다. 「아직 전하지 않았다」고 쓴 문장은 지금 상태로 고쳤고 전할 글은 바꾸지 않았다(고치기 전과 후의 글이 같은지 비교함).

사용자가 전한 앱 세션의 질문이나 다른 답은 없다. 사이트의 결정 가운데 바꿀 것도 없다.

## Task Commits

1. **Task 1: URL 대장과 앱에 전할 글 (tracer)** - `e4323f5` (docs, URL 대장과 EVIDENCE). 첫 실행이 커밋했다
2. **Task 2: 앱 세션 전달 확인** - `8c8173e` (docs, EVIDENCE)

**Plan metadata:** 이 SUMMARY의 커밋과, 그 뒤의 STATE·ROADMAP 기록 커밋

## 검증

- **시작 조건:** 첫 실행에서 `08-push.sh live 1`이 19:49와 19:53 KST에 통과했다. 이어서 한 실행에서는 다시 돌리지 않았다
- **Task 1:** verify 두 개가 첫 실행, 오케스트레이터의 재실행, Task 2 커밋 뒤(19:58 KST)에 모두 종료 코드 0이었다
- **Task 2:** Task 2 커밋 뒤 verify의 종료 코드가 0이었다
- **분쟁조정위원회 연락처:** 로컬과 라이브 처리방침이 `KOPICO`와 같아(첫 실행에서 비교함) ROADMAP §08.1에 더한 것이 없다
- **계획 전체 검증:** 푸시하지 않았고(원격 `main`은 `PUSH1_SHA` 그대로다) 앱 저장소를 바꾸지 않았다. 사이트 파일과 스크립트도 고치지 않았다

## Files Created/Modified
- `.planning/baseline/URLS.md` - `/location-terms/` 행의 현재 상태
- `.planning/phases/08-terms-location-terms/08-EVIDENCE.md` - 라이브와 연락처 확인, 앱에 전할 글, 전달 확인과 `APP_HANDOFF`

`.planning/ROADMAP.md`는 계획의 파일 목록에 있지만, 분쟁조정위원회 연락처가 같아 두 task에서 고치지 않았다. 진행 상태만 기록 커밋에서 고친다.

## Decisions Made
- 사이트에 관한 새 결정은 없다. 08-CONTEXT의 결정(D-02, D-03, D-10, D-12, D-54, D-60, D-65)을 따랐다
- 요구사항 LOC-01은 완료 처리하지 않았다. `requirements.ready-ids`가 blocked라고 답했다(08-07도 선언). 그래서 `requirements-completed`도 비웠다(08-01~08-03과 같음)

## Deviations from Plan

None - 계획대로 했다. 더한 두 항목(7번, 9번)은 오케스트레이터의 요청이고, 계획이 정한 일곱 내용은 모두 있다.

## Issues Encountered
None

## 확인하지 못한 것
- 앱 세션의 반응은 확인하지 않았다. 글을 읽었는지, 받아들였는지, 앱 08-15나 다른 작업을 시작했는지 모른다. 전달도 사용자의 답으로만 확인했다
- 앱 저장소는 읽지 않았다. 앱의 지금 코드가 글에 적은 동작과 같은지는 이 계획에서 확인하지 않았다
- 법률 검토는 받지 않았다

## User Setup Required
None - 08-05를 시작하는 데 필요한 사용자 작업은 없다. 취득경로 답장은 앱이 코드를 확정하기 전에 사용자가 앱에 보내야 한다.

## Next Phase Readiness
- **다음은 08-05다.** 시작 조건 가운데 `PUSH1_APPROVED`와 `APP_HANDOFF`는 EVIDENCE에 있다. `live 1`은 08-05를 시작할 때 다시 통과해야 한다
- **08-05에서 먼저 할 일:** 본문이 쓰는 데이터 목록 구간 J의 사실과 앱 메뉴를 그때의 앱 HEAD에서 읽기만 해서 다시 확인한다. `APP_HEAD`가 바뀌었으면 새 전체 해시를 EVIDENCE에 적고 문서 커밋한다. 사실이 달라졌으면 본문을 쓰지 말고 멈추고 묻는다
- **경로와 앵커:** 앱에 주소를 전했으므로 `/location-terms/`의 경로와 앵커를 바꾸지 않는다. 바꿔야 하면 앱과 먼저 맞춘다(D-12)
- **앱에서 올 수 있는 답:** 동의 결과를 저장하기로 하면 데이터 목록을 다시 맞춘다. 위치 관련 동작을 바꾼다고 하면 먼저 공지하고 위치약관을 개정해야 할 수 있다
- **지인 배포 전:** 둘째 푸시(08-06)와 08.1이 모두 라이브에 있어야 한다. 08.1 전까지 처리방침에는 기록 중 안내가 없고 위치약관에만 있다
- **푸시:** `6d8a5a1` 뒤의 커밋은 모두 로컬에만 있다. 08-06에서 SHA를 따로 승인받아 함께 푸시한다
- **08-07에서 정할 일 (이 계획의 범위가 아니어서 고치지 않음):** URL 대장의 `/support/` 행은 페이지가 라이브인데도 현재 상태가 아직 「없음」이다. 고칠지는 08-07에서 정한다. 지금 08-07의 파일 목록에는 `URLS.md`가 없다
- **커밋 메시지:** 뒤 커밋의 제목이나 본문에 이 계획의 task 커밋 제목을 되풀이하지 않는다. Task 1의 verify가 `git log --grep`으로 커밋을 고른다

## Self-Check: PASSED

- 있는 파일: URLS.md, 08-EVIDENCE.md, 08-04-SUMMARY.md
- HEAD 이력에 있는 커밋: e4323f5, 8c8173e. `check evaluation-scope --plan 08-04 --commits-only`도 이 둘을 찾음
- 두 task의 완료 기준을 확인함. URL 대장은 위치약관 행만 바뀌었고, 글에 일곱 내용이 있으며 사업자 값과 사용자 값은 없음. 사용자가 전했다고 직접 답함. 앱 저장소와 앱 세션은 바꾸지 않음
- 값 없이 그리는 자리, 자리표시 문구, 건너뛴 시험은 없음. 위협 목록에 없는 새 경로나 입력도 없음

---
*Phase: 08-terms-location-terms*
*Completed: 2026-12-01*
