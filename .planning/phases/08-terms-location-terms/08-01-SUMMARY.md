---
phase: 08-terms-location-terms
plan: 01
subsystem: planning-docs
tags: [roadmap, data-inventory, user-tasks, decisions, terms, location-terms]
status: complete

# Dependency graph
requires:
  - phase: 07-privacy-policy-rewrite
    provides: "데이터 목록(기준 앱 커밋 f2c86631), 처리방침 첫 개정(quick 261201-b0w, D-65)"
  - phase: 06-data-deletion-rewrite
    provides: "삭제 안내 #location·#request, 운영 절차 작업 13(본인 확인)"
provides:
  - "ROADMAP: 처리방침에서 위치약관으로 가는 링크가 §Phase 08.1 성공 기준 6으로 옮겨짐 (D-08)"
  - "데이터 목록 구간 J: 두 약관이 쓰는 사실 열한 행(근거, 쓰는 문서, 확인 상태)과 「확인할 것」 세 행"
  - "운영 절차 작업 14: 위치정보 권리 요청과 공개 코스 신고 처리"
  - "결정 목록 U1 절(D-51), U8 결정(D-53), U6-가·U6-나·U7의 Phase 8 결정 반영 줄"
  - "ROADMAP 외부 게이트 U6·U7·U8 「없음 (결정됨)」, §Phase 08.1 Notes에 넘긴 일 셋"
  - "08-EVIDENCE.md: APP_HEAD=285cee495f9e2c92b4e5d5233cff235d78cb17f2, 확인한 앱 사실과 찾은 범위, 홈 공지 배너 답과 과정"
affects: [08-02, 08-05, 08-07, 08.1]

# Actuals (#2632)
actuals:
  tokens: 4970     # chars/4: task 커밋 셋의 추가 줄 19878자 (1106 + 13977 + 4795). 66ff816과 SUMMARY는 제외
  tasks: 3
  commits: 4       # 측정값: git rev-list --count plan_head_before..HEAD. task 커밋 셋과 오케스트레이터의 66ff816. SUMMARY 커밋과 STATE·ROADMAP 기록 커밋은 그 뒤
plan_head_before: fe4c36da51ee93e6a8126616dcad688ebf48812c
plan_head_after: 4da7c64ed9e89f5e4117388fb95aaf869aa4d803

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "법적 본문이 새로 쓰는 사실은 본문 커밋보다 먼저 데이터 목록에 넣고, 행마다 근거와 확인 상태(앱 커밋에서 확인, 사용자 결정, 시험하지 않음)를 나눠 적는다"

key-files:
  created:
    - .planning/phases/08-terms-location-terms/08-EVIDENCE.md
    - .planning/phases/08-terms-location-terms/08-01-SUMMARY.md
  modified:
    - .planning/ROADMAP.md
    - .planning/baseline/DATA-INVENTORY.md
    - .planning/baseline/USER-TASKS.md
    - .planning/baseline/DECISIONS.md

key-decisions:
  - "08-01 (사용자, 2026-12-01): 앱에 홈 공지 배너가 있지만 약관 변경은 사이트 공지만 약속하고 배너는 공지 수단으로 약속하지 않음. 두 선택지 가운데 오케스트레이터가 「내 의견」으로 보인 쪽을 사용자가 고름 (D-10 바로잡음, 66ff816)"
  - "08-01: 구간 J의 앱 사실은 앱 커밋 285cee49에서만 확인함. 기준 앱 커밋과 다른 구간의 행 번호는 그대로 두고 재기준은 08.1에서 함"
  - "08-01: 요구사항 TERM-01·TERM-02·LOC-02·LOC-03·BIZ-07은 완료 처리하지 않음. 이 계획은 사실만 준비했고 페이지는 뒤 계획에서 게시함"

patterns-established:
  - "「찾지 못함」은 찾은 범위와 함께 적고, 해 보지 않은 일은 「확인할 것」에 확인하는 사람과 방법을 적는다"

requirements-completed: []

coverage:
  - id: D1
    description: "처리방침에서 위치약관으로 가는 링크 기준을 §Phase 08.1로 옮긴 ROADMAP 단독 문서 커밋"
    verification:
      - kind: other
        ref: "08-01-PLAN.md Task 1 <verify> (Task 3 커밋 뒤 다시 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "두 약관이 쓸 열한 사실(구간 J), 「확인할 것」 세 행, 작업 14, 08-EVIDENCE를 본문보다 먼저 커밋"
    verification:
      - kind: other
        ref: "08-01-PLAN.md Task 2 <verify> (Task 3 커밋 뒤 다시 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "결정 목록 U1·U6-가·U6-나·U7·U8, ROADMAP 외부 게이트, §Phase 08.1 Notes를 사용자 결정에 맞춘 문서 커밋"
    verification:
      - kind: other
        ref: "08-01-PLAN.md Task 3 <verify> (exit 0)"
        status: pass
    human_judgment: false

duration: 첫 실행 약 13분, 이어서 한 실행은 시작 시각을 재지 않음
completed: 2026-12-01
---

# Phase 8 Plan 01: 낡은 성공 기준 정정과 두 약관이 쓸 사실·결정 준비 Summary

**처리방침의 위치약관 링크 기준을 08.1로 옮기고, 두 약관이 쓸 열한 사실과 운영 절차 작업 14, U1·U6·U7·U8 결정을 본문보다 먼저 기준 문서에 넣었다**

## Performance

- **Duration:** 첫 실행은 약 13분(오케스트레이터 기록). 이어서 한 실행은 시작 시각을 재지 않았다
- **Started:** 2026-12-01T01:01:57Z (첫 실행)
- **Completed:** 2026-12-01T01:43:47Z (Task 3 커밋 시각. SUMMARY와 기록 커밋은 그 뒤)
- **Tasks:** 3
- **Files modified:** 5 (+ SUMMARY 1)

## Accomplishments
- ROADMAP §Phase 8 성공 기준 3은 이제 이용약관에서 위치약관으로 가는 링크만 요구한다. 처리방침에서 위치약관으로 가는 링크는 §Phase 08.1 성공 기준 6이다 (D-08)
- 데이터 목록 구간 J에 계획의 열한 사실을 모두 넣었다. 행마다 근거, 쓰는 문서, 확인 상태가 있고, 콘솔에서 공개 코스를 지우는 사실에는 「실제로 시험하지 않음」을 함께 적었다
- 해 보지 않았거나 정하지 않은 일 셋을 「확인할 것」에 넣었다: 공개 코스를 지우는 콘솔 절차와 남는 기록, 확인자료를 찾고 고치는 콘솔 절차, 열람·고지한 사실을 기록할 방법. 셋 다 사이트 커밋을 막지 않는다
- 작업 14는 본인을 확인하기 전에는 확인자료 조회 결과를 보내지 않고 자료도 고치지 않게 한다 (T-08-02)
- 결정 목록에 U1 절(D-51)을 만들고 U8을 D-53으로 닫았다. U6·U7·U8은 Phase 8을 더 막지 않고, 어느 것도 게시됐다고 적지 않았다. 08.1로 넘길 일 셋은 §Phase 08.1 Notes에 있다

## 두 번의 실행과 checkpoint

1. **첫 실행:** Task 1을 커밋하고 앱 커밋 `285cee49`에서 사실을 확인해 EVIDENCE에 적었다. 구간 J의 공지 문장을 코드와 대조하다가 08-CONTEXT D-10의 「앱 안 공지 기능은 없습니다」가 틀린 것을 찾았다. 앱에는 홈 공지 배너가 있다. 첫 실행자는 고르거나 권하지 않고 멈췄다.
2. **checkpoint:** 오케스트레이터가 코드와 앱 `docs/guide.md`를 다시 확인했다. 사용자에게 확인한 사실, 확인하지 못한 것(콘솔의 키와 값, 실제 기기 화면), D-59를 물을 때 배너가 선택지에 없었다는 점을 보였다.
   - 의견은 「내 의견」이라고 밝히고 함께 보였다. 사이트 공지만 유지하는 쪽이다. 배너를 약속하면 개정할 때마다 7일이나 30일 전에 켜야 하고, 콘솔과 화면을 확인하지 못했기 때문이다. 약속하지 않아도 배너는 쓸 수 있다.
3. **사용자 답 (2026-12-01 KST):** 선택지는 「사이트 공지만 유지 (내 의견)」과 「홈 배너도 약속」이었고, 사용자는 앞의 것을 골랐다. 오케스트레이터의 의견과 같은 답이다.
4. **답을 반영한 커밋:** 오케스트레이터가 D-10과 08-01 계획을 `66ff816`으로 바로잡았다. task 커밋 셋에는 들어가지 않는 별도 문서 커밋이다. 08-RESEARCH는 그때의 기록이라 고치지 않았다.
5. **이어서 한 실행:** 새 `APP_HEAD`를 읽지 않고 `285cee49`에서 구간 J에 쓸 사실을 다시 확인한 뒤 Task 2와 Task 3을 했다.

## Task Commits

1. **Task 1: ROADMAP을 D-08에 맞게 고침 (tracer)** - `869ddfc` (docs). 첫 실행이 커밋했다. 오케스트레이터가 다시 돌린 verify도 종료 코드 0이었다
2. **Task 2: 두 약관이 쓸 사실, 작업 14, EVIDENCE** - `1f8a052` (docs)
3. **Task 3: U1·U6·U7·U8 결정, 외부 게이트, 08.1로 넘긴 일** - `4da7c64` (docs)

**checkpoint 결과:** `66ff816` (docs, 오케스트레이터. D-10과 08-01 계획을 바로잡음)

**Plan metadata:** `ebddaa8` SUMMARY 커밋, `0a40ae7` STATE·ROADMAP 기록 커밋, 그 뒤 이 SUMMARY의 보충 커밋 하나

## 검증

- 계획의 verify 세 개를 지금 PLAN에서 글자 그대로 꺼내 Task 3 커밋 뒤 돌렸다. 모두 종료 코드 0이고 출력이 없다
- Task 1의 시작 조건 명령도 Task 3 커밋 뒤 다시 돌렸고 종료 코드 0이었다 (LINE 개정 라이브, 데이터 목록과 라이브 `#location`의 완주 판정, D-65)
- Task 2와 Task 3 커밋 전에 `scripts/check-site.sh`를 돌렸고 두 번 다 종료 코드 0으로 통과했다
- 구간 J의 사실 행은 열하나다. 데이터 목록에서 이미 있던 줄은 구간 D의 네이버 지도 SDK 행과 「확인할 것」의 네이버 지도 SDK 행 둘만 바뀌었다. 구간 C, 카카오맵 행, `searchPlaces` 행, 길찾기 할 일 파일은 바뀌지 않았다
- `fe4c36d..4da7c64`의 추가 줄과 커밋 메시지에서 `_data/company.yml`의 값 여섯 개를 값을 출력하지 않고 찾았고 0건이었다. 홈 경로와 임시 폴더 경로도 0건이었다
- 계획의 verify 세 개는 STATE·ROADMAP 기록 커밋(`0a40ae7`) 뒤에도 모두 종료 코드 0이고 출력이 없었다
- 완료 기준 「앱 저장소의 상태가 작업 전과 같다」는 전후 비교로 확인하지 않았다. 다른 세션이 앱에서 작업하고 있어 HEAD가 움직였고, 작업 트리를 읽지 않기로 했기 때문이다. 이어서 한 실행은 앱 저장소에서 커밋과 ref를 읽는 명령(`show`, `grep`, `ls-tree`, `cat-file`, `rev-parse`, `merge-base`)만 썼고, 쓰는 명령은 쓰지 않았다
- 바뀐 파일은 모두 `.planning/` 아래에 있다. 푸시하지 않았고 원격 `main`은 `9d951ee` 그대로다

## Files Created/Modified
- `.planning/ROADMAP.md` - §Phase 8 성공 기준 3, §Phase 08.1 성공 기준 6과 Notes, §Phase 7 Notes, External Gates 네 행, 「이미 결정된 항목」의 U1
- `.planning/baseline/DATA-INVENTORY.md` - 구간 J, 「확인할 것」 세 행, 네이버 지도 SDK 두 행, 「근거로 삼은 경로」 둘
- `.planning/baseline/USER-TASKS.md` - 작업 표의 작업 14 행과 작업 14 절
- `.planning/baseline/DECISIONS.md` - U1 절과 참고 문장, 한눈에 보기 네 행, U6-가·U6-나·U7의 반영 줄, U8 결정
- `.planning/phases/08-terms-location-terms/08-EVIDENCE.md` - `APP_HEAD`, 확인한 사실과 찾은 범위, 배너 답과 과정

## Decisions Made
- 새 사용자 결정은 위 checkpoint 답 하나다. 나머지는 08-CONTEXT의 결정을 옮겼다
- 요구사항 TERM-01·TERM-02·LOC-02·LOC-03·BIZ-07은 완료 처리하지 않았다. 페이지가 아직 게시되지 않았고, `requirements.ready-ids`도 다섯 개 모두 blocked(뒤 계획도 선언)라고 답했다

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - 빠진 필수 항목] 「근거로 삼은 경로」에 앱 파일 두 개를 더함**
- **Found during:** Task 2
- **Issue:** 데이터 목록은 근거로 쓴 경로를 모두 이 목록에 적게 하고 재기준 diff도 이 목록으로 돌린다. 구간 J가 새로 인용한 `home_screen.dart`와 `feature_flag.dart`가 목록에 없었다
- **Fix:** 두 경로를 더했다 (quick 261201-b0w와 같은 방식)
- **Files modified:** `.planning/baseline/DATA-INVENTORY.md`
- **Verification:** Task 2 verify exit 0 (verify는 이 목록을 보지 않음). 구간 J의 「근거」 칸에 있는 앱 파일 경로를 목록과 대조함. 「확인 상태」 칸에 검색 범위로 적은 `pubspec.lock`은 더하지 않음
- **Committed in:** `1f8a052`

**2. [Rule 1 - 어긋난 칸] 결정 목록 한눈에 보기의 「막는 단계」 네 칸을 ROADMAP에 맞춤**
- **Found during:** Task 3
- **Issue:** 계획은 U8의 상태 칸만 주었다. U6-가·U6-나·U7·U8의 「막는 단계」가 「Phase 8」로 남으면 ROADMAP의 「없음 (결정됨)」과 다르다. 결정 목록의 머리 규칙은 둘이 다르면 결정 목록을 고치게 한다
- **Fix:** 네 칸을 「없음 (결정됨)」으로 고쳤다 (07-02의 U5·P1과 같은 방식). 각 절의 「막는 단계」 줄은 결정 전 기록이라 그대로 두었다
- **Files modified:** `.planning/baseline/DECISIONS.md`
- **Verification:** Task 3 verify exit 0 (verify는 이 칸을 보지 않음)
- **Committed in:** `4da7c64`

**3. [Rule 1 - 어긋난 칸] External Gates 「네이버클라우드 처리 사실」 행의 「Phase 8 (U8)」을 고침**
- **Found during:** Task 3
- **Issue:** 이 행은 계획이 적은 세 행에 없지만 U8이 Phase 8을 막는다고 적고 있었다. 그대로 두면 완료 기준(U6·U7·U8이 Phase 8을 막지 않음)과 어긋난다
- **Fix:** 「Phase 7 커밋 (Phase 8을 막던 U8은 2026-12-01 결정됨, D-53)」으로 고쳤다. 처리 사실을 확인하지 못했다는 기록은 바꾸지 않았다
- **Files modified:** `.planning/ROADMAP.md`
- **Verification:** Task 3 verify exit 0 (verify는 이 행을 보지 않음)
- **Committed in:** `4da7c64`

**4. [Rule 1 - 바로잡음] 첫 실행이 쓴 EVIDENCE를 보충함**
- **Found during:** Task 2
- **Issue:** 배너가 보이는 조건에 「사용자가 그 문구를 닫지 않았을 때」가 빠져 있었다. 구간 J가 쓰는 「전용 절차는 없다」의 검색 범위도 없었다(도구의 검색 범위만 있었음)
- **Fix:** 같은 앱 커밋의 `announcement_bar.dart`에서 닫기 조건을 확인해 더했다. 공개 코스를 지우는 절차를 `docs`·`infra`·`tools`에서 찾은 범위와 결과도 한 줄로 더했다. 「다른 것」의 제목을 바꾸고 사용자 답과 과정을 두 문장으로 적었다
- **Files modified:** `.planning/phases/08-terms-location-terms/08-EVIDENCE.md`
- **Verification:** 앱 커밋 `285cee49`의 `announcement_bar.dart`와 앱 문서 검색 결과를 대조함
- **Committed in:** `1f8a052`

---

**Total deviations:** 4 auto-fixed (어긋난 칸 2, 빠진 항목 1, EVIDENCE 보충 1). 구간 J의 삭제 알림 행에는 무엇을 삭제하는지 보이도록 계획 문장 앞에 「공개 코스를 삭제할 때는」이라는 뜻을 더했다(「삭제는」을 바꿈).
**Impact on plan:** 모두 계획이 고치기로 한 파일 안의 일이다. 커밋마다 바뀐 파일은 계획의 목록과 같다.

## Issues Encountered
- 배너 사실이 D-10과 달라 Task 2에서 한 번 멈췄다(위 checkpoint). 다른 사실은 데이터 목록, CONTEXT와 같았다
- 이어서 한 실행에서 읽은 앱 저장소 체크아웃의 HEAD는 `08201c48`이었고 `285cee49`는 그 조상이었다. 바뀐 내용은 읽지 않았고, 모든 사실은 `285cee49`에서만 확인했다
- ROADMAP §Phase 8의 External gates 문장(「U6, U7, U8 결정이 필요합니다」)은 계획에 없어 고치지 않았다. 세 결정은 모두 났다
- STATE의 Blockers에 있던 U6·U7·U8 상태는 ROADMAP과 맞춰 기록 커밋에서 고쳤다(`0a40ae7`)

## 확인하지 못한 것
- 콘솔: 홈 공지 배너의 키와 값, 공개 코스를 지우는 절차와 남는 기록, 확인자료를 찾고 고치는 절차
- 실제 기기: 배너가 보이는 화면, 위치 권한을 껐을 때의 동작
- 네이버 지도 SDK: 기기 위치를 보내는지, 지도 타일 요청과 클라이언트 ID 말고 무엇을 보내는지, 이용 정보에 위치가 있는지
- NCP Maps 이용약관은 2026-12-01에 다시 받지 않았다. 2026-11-30에 확인한 원문(08-RESEARCH R-2)을 따랐다

## User Setup Required
None - 이 계획에서 바로 할 사용자 작업은 없다. 작업 14는 두 약관이 게시된 뒤의 운영 절차다.

## Next Phase Readiness
- **08-02 시작 전:** `.planning/todos/pending/2026-12-01-directions-location-use.md`가 아직 `pending`에 있다. 사용자가 정해 `completed/`로 옮기기 전에는 08-02 Task 1을 시작할 수 없다. 이 계획은 길찾기, 카카오맵에 넘기는 좌표, 장소 검색의 지도 중심 좌표를 다루지 않았다
- **08-02의 `#service`와 08-05의 `#map-data`:** 네이버 지도 문장은 구간 J의 D-52·D-53 행을 따른다. SDK가 기기 위치를 보내는지는 확인하지 못했다
- **08-05 시작:** 그때의 앱 HEAD에서 구간 J를 다시 확인한다. 이미 새 커밋이 있다
- **08-05 `#reports`에서 볼 것 (고치지 않았고, 원고 승인 때 사용자에게 보일 사실):**
  - 작업 13의 9번에 따르면 Apple 「이메일 가리기」 주소에는 확인 메일이 닿지 않는 계정이 있다(Phase 10의 발신 도메인 등록 전). D-06은 「이메일이 없는 계정에는 알릴 수 없다」만 정했다
  - 앱 `285cee49`에는 설정의 「의견 보내기」가 있다(처리방침 반영은 08.1). 앱의 한국어 문구에서 「신고」는 찾지 못했다
  - 운영자가 지운 코스도 앱에는 「만든 사람이 지운 코스예요」로 보이게 되어 있다(F6, 앱 세션에 전달할 일). 실제 화면은 보지 않았다
- **08.1:** 데이터 목록 구간 E의 Remote Config 행에 배너 용도 추가, 처리방침의 네이버㈜, `#location`의 보호의무자 문장이 §Phase 08.1 Notes에 있다
- **커밋 메시지:** 뒤 커밋의 제목이나 본문에 이 계획의 task 커밋 제목을 되풀이하면 `git log --grep`을 쓰는 verify가 엉뚱한 커밋을 고른다
- 푸시하지 않았다. 이 커밋들은 08-03의 첫 푸시 때 함께 올라간다

## Self-Check: PASSED

- 있는 파일: 08-EVIDENCE.md, 08-01-SUMMARY.md, ROADMAP.md, DATA-INVENTORY.md, USER-TASKS.md, DECISIONS.md
- HEAD 이력에 있는 커밋: 869ddfc, 66ff816, 1f8a052, 4da7c64. `check evaluation-scope --plan 08-01 --commits-only`도 task 커밋 셋을 찾음
- 세 task의 verify를 다시 돌려 모두 통과. 완료 기준은 앱 저장소 상태(위 「검증」에 적은 범위까지만 확인)를 빼고 모두 확인함

---
*Phase: 08-terms-location-terms*
*Completed: 2026-12-01*
