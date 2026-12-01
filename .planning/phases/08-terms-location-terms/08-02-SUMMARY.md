---
phase: 08-terms-location-terms
plan: 02
subsystem: legal-pages
tags: [location-terms, liquid, render-if-present, check-site, pre-push]
status: complete

# Dependency graph
requires:
  - phase: 08-terms-location-terms (08-01)
    provides: "데이터 목록 구간 J, 운영 절차 작업 14, 08-EVIDENCE"
  - phase: quick 261201-i2q
    provides: "2026-12-01 두 번째 개정의 라이브 처리방침 #location (D-65)"
  - phase: quick 261201-nr9
    provides: "데이터 목록 구간 C의 기록 중 안내와 D-65 덧붙임"
provides:
  - "location-terms/index.html: 조항 14개, 목차, 변경 이력. 앵커 16개(D-62). 로컬 커밋이고 아직 게시하지 않음"
  - "승인한 원고 blob LT_APPROVED=9df8a9e6c29ad12f20307886148a24af1e70df2d (08-EVIDENCE.md)"
  - "08-page.sh: 원고 점검(page)과 BIZ-07 변형 시험(data). 08-05도 씀"
  - "check-site 3번·6번에 위치약관, 새 10번(사업자 정보 조항, 책임자 조항, 검색 제외·임시 표시, 페이지 없는 링크)"
affects: [08-03, 08-04, 08-05, 08-07, 08.1]

# Actuals (#2632)
actuals:
  tokens: 5475     # chars/4: 커밋 다섯의 추가 줄 21898자 (5711 + 11292 + 548 + 1172 + 3175). SUMMARY와 기록 커밋은 제외
  tasks: 3
  commits: 5       # 측정값: git rev-list --count plan_head_before..HEAD. 오케스트레이터의 3b7d771 포함. SUMMARY 커밋과 STATE·ROADMAP 기록 커밋은 그 뒤
plan_head_before: 6b7331d117a8c3349ef0d87252a258baf1f8d706
plan_head_after: 9e572b8d6e430ef8b6a192772560266384dd5384

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "check-site의 필수 줄은 본문 전체가 아니라 조항 하나만 뽑아 확인한다. 조항의 시작이나 끝을 찾지 못하거나, 끝나기 전에 다른 조항이 시작되면 실패다 (check_lt_row)"
    - "승인한 원고는 커밋된 페이지의 git blob으로 정한다"

key-files:
  created:
    - location-terms/index.html
    - .planning/phases/08-terms-location-terms/08-page.sh
    - .planning/phases/08-terms-location-terms/08-02-SUMMARY.md
  modified:
    - scripts/check-site.sh
    - .planning/phases/08-terms-location-terms/08-EVIDENCE.md

key-decisions:
  - "08-02 (사용자, 2026-12-01): 위치약관 원고 blob 9df8a9e6을 승인함. 먼저 제3조의 두 곳만 고치기로 했고(3b7d771), 고친 원고를 다시 보고 승인함. 두 번 다 오케스트레이터가 「내 의견」으로 보인 쪽을 고름. 원고 승인이고 푸시 승인은 아니며, 법률 검토는 받지 않음"
  - "08-02: check-site 10번은 #operator의 상호·주소·이메일 줄과 #manager의 책임자 줄을 조항마다 따로 봄. 값이 공백뿐이거나 조항의 시작·끝을 찾지 못해도 실패함. phone은 필수가 아님 (D-51)"
  - "08-02: 요구사항 LOC-02·LOC-03·LOC-04·BIZ-07은 완료 처리하지 않음. 페이지를 아직 게시하지 않았고 ready-ids도 넷 다 blocked"

patterns-established:
  - "점검을 더할 때는 시험마다 실패 이유가 되는 메시지까지 확인한다. 종료 코드만 보면 다른 이유로 실패해도 통과로 센다"

requirements-completed: []

coverage:
  - id: D1
    description: "D-62의 조항·제목·앵커 16개, 목차, 필수 사실, 날짜가 맞고 사업자 값을 _data에서만 읽는 위치약관 페이지"
    requirement: "LOC-02"
    verification:
      - kind: other
        ref: "08-02-PLAN.md Task 1 <verify> 세 개 (08-page.sh page location HEAD, 원문·커밋 순서, check-site HEAD. 9e572b8에서 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "위치약관의 글이 사실과 맞고 세 권리의 방법을 이용자가 알 수 있다"
    requirement: "LOC-03"
    verification:
      - kind: manual_procedural
        ref: "08-EVIDENCE.md LT_APPROVED (사용자 승인, 2026-12-01), 08-02-PLAN.md Task 2 <verify> exit 0"
        status: pass
    human_judgment: true
    rationale: "글이 알맞은지는 사람이 판단한다. 원고는 승인받았지만 아직 게시하지 않았고, 푸시하는 날 날짜와 분쟁조정위원회 연락처가 바뀔 수 있다"
  - id: D3
    description: "phone 값에 따라 두 조항의 전화 줄이 나타나고 사라지며, 사업자 정보 조항의 상호·주소·이메일 줄이 하나라도 없으면 check-site가 실패한다"
    requirement: "BIZ-07"
    verification:
      - kind: integration
        ref: "bash .planning/phases/08-terms-location-terms/08-page.sh data HEAD (PASS data 9e572b8d…)"
        status: pass
      - kind: other
        ref: "08-02-PLAN.md Task 3 <verify> 두 번째 (build 커밋은 check-site.sh 하나, check-site HEAD 통과)"
        status: pass
    human_judgment: false
  - id: D4
    description: "책임자 줄·검색 제외·조항 id·페이지 없는 링크·도구 오류도 check-site가 그 이유로 막는다"
    verification:
      - kind: integration
        ref: "저장소 밖 분리한 작업 트리의 음성 시험: 실패해야 하는 25건과 통과해야 하는 4건이 모두 기대대로 (커밋하지 않은 시험)"
        status: pass
    human_judgment: false

duration: 27min (승인 대기 포함)
completed: 2026-12-01
---

# Phase 8 Plan 02: 위치약관 원고와 사업자 정보 점검 Summary

**D-62의 조항 14개로 위치기반서비스 이용약관을 새로 쓰고 사용자 승인을 blob으로 기록했다. 사업자 정보 줄이 빠지면 푸시를 막는 check-site 10번도 더했다. 아직 게시하지 않았다**

## Performance

- **Duration:** 27분 (계획을 시작한 때부터 마지막 task 커밋까지. 사용자 승인을 기다린 시간 포함)
- **Started:** 2026-12-01T09:20:05Z (첫 실행)
- **Completed:** 2026-12-01T09:47:15Z (Task 3 커밋 시각. 다시 한 검증, SUMMARY, 기록 커밋은 그 뒤)
- **Tasks:** 3
- **Files modified:** 4 (+ SUMMARY 1)

## Accomplishments
- 위치약관은 D-62의 제목과 앵커를 그 순서대로 쓴다. 동의 철회, 일시 중지, 확인자료 열람·고지·정정의 방법과 10일 기한이 있다
- 기록 중 안내를 뺀 이용 목적, 보유 기간, 통보는 라이브 처리방침 `#location`과 글자까지 같다. 제3자 제공은 위탁 조항으로 가는 링크만 다르고, 처리 목적(기록)은 처리방침의 글 뒤에 기록 중 안내만 더했다
- 사업자 정보와 책임자 조항의 값은 `_data/company.yml`에서만 읽는다. 전화 줄은 `phone` 값이 있을 때만 나온다
- check-site는 사업자 정보 조항에서 상호·주소·이메일 줄이 하나라도 없으면 그 줄을 이유로 실패한다. 책임자 조항과 푸터에 같은 값이 있어도 통과시키지 않는다
- 사용자가 승인한 원고는 blob `9df8a9e6c29ad12f20307886148a24af1e70df2d`이다. 이번 실행에서 이 페이지는 바꾸지 않았다

## 두 번 물은 승인

1. **첫 실행:** Task 1을 커밋하고(`99704aa`, `4382043`), 고르거나 권하지 않고 blob `694af09b56ed60cbb5931b870b26a405c9aa9404`에서 멈췄다.
2. **첫 번째 질문:** 오케스트레이터가 Task 1 verify를 다시 돌리고, 원고를 라이브 처리방침과 항목별로 비교했다. 로컬 미리보기를 사용자에게 열고, 390px과 1280px에서 가로로 넘치지 않는지 보고, 앱 커밋 `6ee52396`에서 세 가지를 확인했다. 확인한 사실, 확인하지 못한 항목, 「내 의견」(제3조의 두 곳을 고친 뒤 승인)을 함께 보였다. 사용자는 「두 곳만 고치기 (내 의견)」를 골랐다.
   - 저장하는 네 값을 어디에 저장하고 언제 지우는지 적지 않은 문장
   - 「시작·끝 표시」: 고리 코스에는 끝 표시가 없다
3. **고친 커밋:** 오케스트레이터가 그 두 곳만 `3b7d771`(한 줄 변경)에서 고치고 verify 세 개를 다시 통과시켰다. 내용 커밋이고 바뀐 파일은 페이지 하나다.
4. **두 번째 질문:** 새 blob과 바뀐 글, 승인해도 된다는 「내 의견」을 보였고, 사용자는 「approve: 승인 (내 의견)」을 골랐다(2026-12-01 약 18:40 KST).
5. **이어서 한 실행:** 승인을 EVIDENCE에 기록하고 Task 3을 했다. 앱 저장소는 읽지 않았다. 과정 전체는 `08-EVIDENCE.md` 「08-02 위치약관 원고 승인」에 있다.

원고 승인이고 푸시 승인은 아니다. 법률 검토는 받지 않았다.

## Task Commits

1. **Task 1: 위치약관을 내용 커밋으로 만듦 (tracer)** - `99704aa` (docs, 점검 스크립트), `4382043` (feat, 페이지). 첫 실행이 커밋했다
2. **Task 2: 원고 승인과 blob 기록** - `3b7d771` (fix, 고칠 것을 반영한 내용 커밋. 오케스트레이터가 커밋함), `caea2e7` (docs, EVIDENCE)
3. **Task 3: 위치약관 점검을 check-site에 더함** - `9e572b8` (build, `scripts/check-site.sh` 하나)

**Plan metadata:** 이 SUMMARY의 커밋과, 그 뒤의 STATE·ROADMAP 기록 커밋

## 검증

- 계획의 verify 여섯 개를 PLAN에서 글자 그대로 꺼내 build 커밋 `9e572b8`에서 돌렸다. 모두 종료 코드 0이다. Task 2 verify는 승인 기록 커밋 직후에도 통과했다
  - Task 1: `PASS page location blob=9df8a9e6…`, 원문·커밋 순서 확인(출력 없음), `check-site: 통과`
  - Task 2: 출력 없음
  - Task 3: `PASS data 9e572b8d…`, `check-site: 통과`
- `bash -n scripts/check-site.sh`를 통과했다. 시험과 점검은 모두 macOS bash 3.2로 돌렸다
- **음성 시험:** 저장소 밖에 분리한 작업 트리에서 커밋 전과 커밋 뒤에 한 번씩 돌렸다. 두 번 다 실패해야 하는 25건과 통과해야 하는 4건이 기대대로 나왔다. 실패해야 하는 시험마다 종료 코드와 이유가 되는 메시지를 함께 확인했다. 시험 파일은 저장소에 넣지 않았다

| 바꾼 것 | check-site 결과 |
|---|---|
| `#manager`에서 「위치정보관리책임자: 」 줄을 지움 | 책임자 조항의 그 줄을 이유로 실패 |
| front matter에 `noindex: true` | 위치약관의 검색 제외를 이유로 실패 |
| `#operator`의 id를 바꿈 | 조항의 시작이나 끝을 찾지 못해 상호·주소·이메일 한 줄씩 세 건으로 실패 |
| `/support/`에 임시 링크를 넣고 위치약관 페이지를 지움 | 페이지 없이 링크가 있다는 이유로 실패. 3번의 「문서가 없습니다」도 따로 나옴. 페이지가 있으면 링크가 있어도 통과 |
| 링크 없이 페이지만 지움, 제목을 바꿈 | 3번이 실패 |
| `#manager`의 id를 바꿈, `#operator`나 `#manager`의 끝 태그를 지움 | 조항의 시작이나 끝을 찾지 못해 실패 |
| `#operator`의 이메일이 `mailto:`가 아님, 세 줄을 모두 지움 | 빠진 줄마다 한 건씩 실패 |
| `address`·`support_email`이 빈 값이거나 공백, `trade_name`·`representative`가 공백 | 해당 줄을 이유로 실패 |
| 임시 표시나 출시 범위 밖 기능 이름을 넣음 | 10번 또는 6번이 실패 |
| `awk`나 `grep`이 종료 코드 2를 냄 | 도구 오류로 실패 |

- `LC_ALL=C`에서도 바꾸지 않은 페이지는 통과하고 `address`를 비우면 실패했다
- 기존 이용약관이 그대로 있는 HEAD가 check-site를 통과한다. 이용약관은 6번 대상이 아니고 새 점검도 없다
- 이용 목적·보유 기간·통보·제3자 제공은 이번에 다시 받은 라이브 처리방침(200)과 대조했다. 라이브의 해당 줄은 저장소의 처리방침과 같았다. 분쟁조정위원회 줄과 책임자 블록의 Liquid 줄도 저장소의 처리방침과 같다
- 금지 항목 둘을 원고에서 읽어 확인했다. 지도 SDK가 위치를 보내는지는 적지 않았고, 면책 조항은 회사의 고의나 과실로 생긴 책임과 손해배상 조항의 책임을 줄이지 않는다
- 08-03 gate와 같은 식으로 푸시하지 않은 커밋 전체(`3132b2b..9e572b8`)의 추가 줄과 메시지를 값을 출력하지 않고 확인했다. 사업자 값, 지원 이메일, 스토어 개발자 이름, 로컬 경로는 모두 0건이었다
- `data`와 음성 시험 뒤에 남은 작업 트리가 없고 `_data/company.yml`은 바뀌지 않았다. 푸시하지 않았다

## Files Created/Modified
- `location-terms/index.html` - 위치기반서비스 이용약관
- `.planning/phases/08-terms-location-terms/08-page.sh` - 계획의 원문을 그대로 옮긴 원고 점검과 변형 시험
- `scripts/check-site.sh` - 3번 제목, 6번 대상, 새 10번과 머리 주석
- `.planning/phases/08-terms-location-terms/08-EVIDENCE.md` - `LT_APPROVED`와 승인 과정

## Decisions Made
- 새 사용자 결정은 위의 두 답이다. 나머지는 08-CONTEXT의 결정을 따랐다
- `/location-terms/` 링크 점검은 7번과 같은 방법으로 10번에 넣었다. 페이지가 없을 때 걸려야 하므로 페이지가 있는지 보는 조건문 밖에 두었다
- 요구사항 LOC-02·LOC-03·LOC-04·BIZ-07은 완료 처리하지 않았다. 페이지를 아직 게시하지 않았고, `requirements.ready-ids`도 넷 다 blocked(뒤 계획도 선언)라고 답했다

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - 빠진 필수 항목] 값이 공백뿐인 줄도 빠진 줄로 셈**
- **Found during:** Task 3
- **Issue:** `_data` 값이 공백뿐이면 `.size > 0`이 참이라 값 없이 줄 머리만 나온다. 줄 머리만 찾으면 이런 줄도 통과한다
- **Fix:** 줄 머리 다음에 공백이 아닌 글자가 있어야 통과하게 했다. 메시지는 「줄이 없거나 값이 비어 있습니다」다
- **Files modified:** `scripts/check-site.sh`
- **Verification:** `address`, `trade_name`, `support_email`, `representative`를 공백으로 바꾼 시험이 모두 그 줄을 이유로 실패함
- **Committed in:** `9e572b8`

---

**Total deviations:** 1 auto-fixed (빠진 필수 항목 1)
**Impact on plan:** Task 3이 고치기로 한 파일 안에서 사업자 정보 누락을 더 엄격하게 막았다. 다른 범위는 늘리지 않았다. 「끝을 찾지 못하면 실패」에는 끝나기 전에 다른 조항이 시작되는 경우도 넣었다. 그대로 두면 다음 조항의 끝 태그를 이 조항의 끝으로 본다.

## Issues Encountered
- 첫 번째 원고 질문에서 고칠 것이 두 곳 나와, 고친 뒤 다시 물었다(위 「두 번 물은 승인」). Task 2의 계획에 있는 흐름이다

## 확인하지 못한 것
- 법률 검토는 받지 않았다
- 앱 커밋 `6ee52396`에서 확인한 세 가지와 화면 폭 확인은 오케스트레이터가 했다. 이어서 한 실행은 앱 저장소와 브라우저로 다시 확인하지 않았다
- 네이버 지도 SDK가 기기 위치를 보내는지는 확인하지 못했다. 원고에도 보낸다거나 보내지 않는다고 적지 않았다
- 실제 기기에서 기록 중 안내와 위치 권한을 껐을 때의 동작을 확인하지 않았다
- 분쟁조정위원회 연락처는 처리방침과 같은지만 보았다. 기관 누리집에서는 다시 확인하지 않았다(08-03에서 함)
- 잘못된 커밋의 푸시를 pre-push 훅으로 막는 시험은 하지 않았다. 훅이 부르는 check-site만 시험했다

## User Setup Required
None - 이 계획에서 바로 할 사용자 작업은 없다.

## Next Phase Readiness
- **다음은 08-03이다.** 위치약관은 원고만 승인되었고 아직 게시하지 않았다. 앱 08-15는 게시와 앱 전달(08-04)을 기다린다
- **08-03에서 할 일:**
  - 게시하기 직전에 분쟁조정위원회 누리집에서 연락처를 다시 확인한다(`KOPICO`)
  - 세 날짜(front matter `updated`, `#history`의 시행 문장, 「제정·시행」 줄)를 푸시하는 날(KST)에 맞춘다. 지금은 셋 다 2026년 12월 1일이다
  - 세 날짜와 분쟁조정위원회 연락처 말고 다른 것을 바꾸면 원고를 다시 승인받는다. `LT_APPROVED`와 비교해 판정한다
  - SHA는 따로 승인받는다. 원고 승인은 푸시 승인이 아니다
- **푸시 뒤의 check-site:** 푸시하는 커밋에 위치약관 페이지가 없으면 3번이 실패한다
- **08-05:** 10번 다음 번호(11번)로 이용약관 점검을 만든다. 6번에 이용약관을 넣고 관련 주석도 고친다
- **08-07:** 두 CLAUDE.md와 원본 맵의 「아홉 가지」 점검 설명을 고친다. 이 계획의 build 커밋은 스크립트 하나만 바꾸므로 문서는 그대로 두었다
- **08.1:** 처리방침의 처리 목적에 기록 중 안내를 더한다. 08.1이 라이브에 올라가기 전에는 지인을 초대하지 않는다. 데이터 목록 구간 C의 「기록 중 안내」 ⑥은 「시작(S)·끝(E) 표시」라고만 적어 고리 코스에 끝 표시가 없다는 점이 없다. 원고는 시작 지점만 적어 이 목록과 어긋나지 않는다. 재기준할 때 앱에서 확인해 맞춘다(이번에는 목록을 고치지 않음)
- **커밋 메시지:** 뒤 커밋의 제목이나 본문에 이 계획의 task 커밋 제목을 되풀이하면 `git log --grep`을 쓰는 verify가 엉뚱한 커밋을 고른다

## Self-Check: PASSED

- 있는 파일: location-terms/index.html, 08-page.sh, 08-EVIDENCE.md, scripts/check-site.sh, 08-02-SUMMARY.md
- HEAD 이력에 있는 커밋: 99704aa, 4382043, 3b7d771, caea2e7, 9e572b8. `check evaluation-scope --plan 08-02 --commits-only`는 제목에 계획 번호가 있는 문서 커밋 둘을 찾음
- 세 task의 verify 여섯 개와 완료 기준을 다시 확인해 모두 통과. 다만 이용 목적의 사실은 데이터 목록, 처리방침과 대조했고 앱 커밋에서 다시 확인하지 않음
- 값 없이 그리는 자리, 자리표시 문구, 건너뛴 시험은 없음. 위협 목록에 없는 새 경로나 입력도 없음

---
*Phase: 08-terms-location-terms*
*Completed: 2026-12-01*
