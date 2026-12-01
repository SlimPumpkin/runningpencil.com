---
phase: 08-terms-location-terms
plan: 07
subsystem: docs
tags: [terms, location-terms, claude-md, codebase-map, decisions]
status: complete

# Dependency graph
requires:
  - phase: 08-terms-location-terms (08-03)
    provides: "라이브 위치약관, 푸터 링크 다섯 개와 강조, 시각 커밋 6d8a5a12c155"
  - phase: 08-terms-location-terms (08-06)
    provides: "라이브 이용약관, PUSH2_APPROVED, live 2 통과 기록"
provides:
  - "라이브 약관·푸터·점검과 맞춘 원본 맵, PROJECT, 두 CLAUDE.md, README, TESTING"
  - "약관을 개정할 때의 규칙(Phase 8 D-09·D-10·D-58)과 이용약관 앵커 18개, 위치약관 앵커 16개의 기록"
  - "PROJECT Key Decisions의 Phase 8 D-05·D-07·D-08·D-09·D-10·D-11"
  - "결정 목록 U6-가·U6-나·U7·U8의 「Phase 8 라이브」, Phase 5 WR-02의 fixed, Phase 7 미룬 일의 done"
affects: [08.1, 09, 10]

# Actuals (#2632)
actuals:
  tokens: 11830    # chars/4: 커밋 넷의 추가 줄 47321자(생성한 글 포함). SUMMARY와 기록 커밋은 제외
  tasks: 3
  commits: 4       # 측정값: git rev-list --count plan_head_before..HEAD. task 커밋 셋과 URL 대장 커밋. SUMMARY와 기록 커밋은 그 뒤
plan_head_before: 9c900174895cc07e23e510b65345d2585d7f098f
plan_head_after: 917ce5bed3157c2014049e652d633067c83a820e

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "방침 구간은 루트 CLAUDE.md에서 고친 뒤 그대로 .claude/CLAUDE.md로 옮기고 diff로 확인한다"

key-files:
  created:
    - .planning/phases/08-terms-location-terms/08-07-SUMMARY.md
  modified:
    - .planning/PROJECT.md
    - .planning/codebase/CONVENTIONS.md
    - .planning/codebase/ARCHITECTURE.md
    - .planning/codebase/STACK.md
    - .planning/codebase/STRUCTURE.md
    - .planning/codebase/TESTING.md
    - CLAUDE.md
    - .claude/CLAUDE.md
    - README.md
    - .planning/baseline/DECISIONS.md
    - .planning/baseline/URLS.md
    - .planning/phases/05-business-info-support-contact/05-REVIEW-DISPOSITION.md
    - .planning/phases/07-privacy-policy-rewrite/deferred-items.md

key-decisions:
  - "08-07: 새 사용자 결정은 없음. Phase 8의 결정 여섯 개(D-05, D-07~D-11)를 PROJECT에, 약관 개정 규칙(D-09·D-10·D-58)을 CONVENTIONS와 두 CLAUDE.md에 적음"
  - "08-07: 계획 밖 수정 둘(URL 대장의 /support/ 행, STATE의 낡은 글 두 곳)은 오케스트레이터가 정함"
  - "08-07: 요구사항 열 개를 완료 처리함. ready-ids가 열 개 모두 ready로 답해 mark-complete로 바꿈. 단계 검증과 UAT는 아직 하지 않음"

patterns-established:
  - "약관의 첫 개정에서 정할 일과 이미 정한 일을 나눠 적는다"

requirements-completed: [TERM-01, TERM-02, TERM-03, LOC-01, LOC-02, LOC-03, LOC-04, SITE-02, SITE-05, BIZ-07]

coverage:
  - id: D1
    description: "원본 맵과 PROJECT에 위치약관 페이지, 고정 앵커, 푸터, 점검 열한 가지, 약관 개정 규칙, Phase 8 결정 여섯 개가 있다"
    verification:
      - kind: other
        ref: "08-07-PLAN.md Task 1 verify (exit 0, 커밋 뒤 두 번)"
        status: pass
    human_judgment: false
  - id: D2
    description: "두 CLAUDE.md의 방침 구간이 같고, 생성기를 다시 실행해도 결과가 바뀌지 않으며, skills·workflow·profile 구간은 그대로다"
    verification:
      - kind: other
        ref: "08-07-PLAN.md Task 2 verify 둘 (둘 다 exit 0)"
        status: pass
      - kind: other
        ref: ".planning/codebase/TESTING.md의 방침 구간 diff 명령 (차이 없음)"
        status: pass
    human_judgment: false
  - id: D3
    description: "README와 TESTING이 실제 점검과 맞고, U6~U8, Phase 5 WR-02, Phase 7의 미룬 일에 결과가 적혀 있다"
    verification:
      - kind: other
        ref: "08-07-PLAN.md Task 3 첫째 verify (exit 0)"
        status: pass
    human_judgment: false
  - id: D4
    description: "원격 main과 로컬 사이트 파일이 둘째 푸시의 승인한 SHA와 같고, 라이브 여섯 페이지가 그 커밋의 빌드와 같다"
    requirement: "SITE-05"
    verification:
      - kind: e2e
        ref: "08-07-PLAN.md Task 3 둘째 verify (exit 0, PASS footer와 PASS live 2. live 2는 한 번만 실행)"
        status: pass
      - kind: other
        ref: "scripts/check-site.sh 와 scripts/check-site.sh HEAD (둘 다 통과)"
        status: pass
    human_judgment: false

duration: 약 8min
completed: 2026-12-01
---

# Phase 8 Plan 07: 문서 마무리 Summary

**두 번의 푸시로 바뀐 약관, 푸터, 점검을 원본 맵, PROJECT, 두 CLAUDE.md, README에 반영했다. 약관을 개정할 때의 규칙과 고정 앵커를 적고, U6~U8, Phase 5 WR-02, Phase 7의 미룬 일에 결과를 적었다. 아무것도 푸시하지 않았다**

## Performance

- **Duration:** 약 8분 (첫 수정 전 확인부터 SUMMARY까지. 그 앞에 파일을 읽은 시간은 제외)
- **Started:** 2026-12-01T14:13:44Z (23:13:44 KST)
- **Completed:** 2026-12-01T14:19:13Z (23:19:13 KST, URL 대장 커밋 시각). 성공 기준 대조, SUMMARY, 기록 커밋은 그 뒤
- **Tasks:** 3
- **Files modified:** 13 (+ SUMMARY 1, 기록 커밋의 STATE·ROADMAP·REQUIREMENTS)

## Accomplishments
- 원본 맵과 PROJECT를 실제 파일과 맞췄다. 페이지는 8개이고, 점검은 열한 가지다. 푸터 링크는 다섯 개이고 두 개를 강조한다. 임시 표시는 어느 페이지에도 없고, 검색 제외는 처리방침 보관본에만 있다
- CONVENTIONS에 약관을 개정할 때의 규칙을 적었다. 첫 개정 때 정할 일은 게시일과 시행일을 나누는 방법, 사전 게시 URL과 모양이다. 이전 버전의 보관, 비교 표의 모양, 같은 날 개정의 순번은 이미 정한 대로 한다
- 두 `CLAUDE.md`의 방침 구간을 한 커밋에서 똑같이 고쳤다. `.claude/CLAUDE.md`의 생성 구간은 고친 원본에서 다시 만들었다
- PROJECT Key Decisions에 Phase 8 결정 여섯 개를 더했다. D-11의 결과에는 D-61의 모양도 적었다
- 결정 목록 네 항목에 게시한 날과 적용한 문서를 적었다. Phase 5 WR-02는 `fixed`, Phase 7의 미룬 일은 `done`으로 바꿨다

## 푸시하지 않음

**아무것도 푸시하지 않았다.** 태그나 다른 ref도 만들지 않았다. 원격에는 `main`만 있고, SUMMARY를 쓰기 직전에도 `b5aaaaa686bdbb7f829c356c456de9909bdc842f`였다. `b5aaaaa` 뒤의 커밋은 모두 로컬에만 있다. 다음에 푸시하려면 공개될 글을 모두 읽고 SHA를 새로 승인받아야 한다.

## Task Commits

1. **Task 1: 원본 맵과 PROJECT (tracer)** - `f881029` (docs, 파일 5개)
2. **Task 2: 두 CLAUDE.md** - `5221480` (docs, 파일 2개)
3. **Task 3: 점검 문서와 결정·리뷰 기록** - `110fbb5` (docs, 파일 5개)

**계획 밖 수정:** `917ce5b` (docs, URL 대장. 파일 1개)
**Plan metadata:** 이 SUMMARY의 커밋과 STATE·ROADMAP·REQUIREMENTS 기록 커밋

## 검증

| 확인 | 결과 |
|---|---|
| 시작 조건 | `git ls-remote`로 본 원격 `main`이 `PUSH2_APPROVED`와 같았고, EVIDENCE에 `live 2` 통과 기록이 있었다. 사이트 파일도 `b5aaaaa`와 같았다 |
| Task 1 verify | 종료 코드 0. 출력은 없다. tracer라서 Task 2를 시작하기 전에 한 번 더 돌렸고, 결과가 같았다 |
| Task 2 verify (첫째) | 종료 코드 0. 출력은 없다. 방침 구간이 서로 같고 새 규칙이 들어 있다 |
| Task 2 verify (둘째) | 종료 코드 0. `skills`·`workflow`·`profile` 구간이 바뀌지 않았고, 생성기를 다시 실행한 결과가 커밋과 같다 |
| Task 3 verify (첫째) | 종료 코드 0. 출력은 없다 |
| Task 3 verify (둘째) | 23:18:57에 시작해 23:19:06 KST에 종료 코드 0으로 끝났다. 출력은 아래 두 줄이다 |
| `scripts/check-site.sh` | 작업 트리와 커밋 `917ce5bed315`에서 모두 통과했다(23:19 KST) |
| 생성기 | 고치기 전 HEAD의 저장소 밖 사본에서 실행했을 때 결과가 같았다. 고친 뒤 바뀐 곳은 모두 `skills` 구간보다 앞이다. 생성 구간에서는 stack·conventions·architecture만 바뀌었다 |

```
PASS footer b5aaaaa686bdbb7f829c356c456de9909bdc842f
PASS live 2 b5aaaaa686bdbb7f829c356c456de9909bdc842f
```

`live 2`는 이번 계획에서 한 번만 실행했다. 완료 기준을 확인할 때도 이 결과를 썼다. 503은 다시 나오지 않았다.

**Phase 8 성공 기준 1~6과 요구사항 10개:** `b5aaaaa`를 production과 `--safe`로 빌드해 성공 기준과 대조했고, 여섯 개 모두 맞았다. `live 2`가 확인한 라이브 여섯 페이지는 이 빌드와 같다. 이용약관과 위치약관의 앵커는 각각 18개와 16개다. 정해진 글과 링크가 있는지 본 것이고 법률 판단은 아니다.

| 기준 | 확인한 것 | 요구사항 |
|---|---|---|
| 1 | 이용약관의 공개 코스(되돌리기·수정 불가, 탈퇴 뒤 유지), 신고, OpenStreetMap, 네이버 지도 조항. 출시 범위 밖 기능 이름이 없는 것은 check-site 6번 | TERM-01, TERM-02 |
| 2 | 위치약관의 사업자 정보, 서비스 내용, 보유 목적과 기간, 확인자료의 근거와 기간, 권리 행사 방법 | LOC-02, LOC-03 |
| 3 | 두 약관의 시행일과 변경 이력, 이용약관 본문의 위치약관 링크 | TERM-03, LOC-04 |
| 4 | 푸터 링크 다섯 개의 순서와 강조(`PASS footer`), 빌드에 있는 다섯 문서, URL 대장의 처리방침 주소 | SITE-02, LOC-01 |
| 5 | 여섯 페이지에 검색 제외와 임시 표시가 없고 `robots.txt`가 없음(`PASS live 2`) | SITE-05 |
| 6 | 위치약관 원본에 상호·대표자·사업자등록번호·주소·지원 이메일 값이 글자로 없음. 저장소 밖 사본의 `phone`에 시험 값을 넣으면 사업자 정보와 책임자 조항에 전화 줄이 나오고, 비어 있으면 나오지 않음 | BIZ-07 |

**요구사항:** `requirements.ready-ids`가 열 개 모두 `ready`, `blocked`는 없다고 답했다. `requirements.mark-complete`로 열 개를 완료로 바꿨다. 도구는 `REQUIREMENTS.md`의 체크와 표를 모두 고쳤다고 답했고, 바뀐 줄도 확인했다. 이 파일은 기록 커밋에 넣는다. 단계 검증과 UAT는 아직 하지 않았다.

## 공개할 글 확인

SUMMARY를 쓰기 전의 커밋 네 개에서 추가한 줄 165개와 커밋 메시지, 아직 커밋하지 않은 STATE와 REQUIREMENTS의 추가 줄을 확인했다. 값은 출력하지 않고 건수만 셌다.

- `trade_name`·`representative`·`biz_reg_no`·`address`·`support_email`·`store_developer_name`의 값은 모두 0건이다. `phone`은 빈 값이라 셀 것이 없다
- 로컬 절대 경로도 0건이다. 커밋 서명 줄의 주소를 빼면 이메일 주소도 없다
- 추가한 줄도 읽었다. SUMMARY와 기록 커밋을 포함한 마지막 확인의 결과는 실행자의 보고에 있다

## Files Created/Modified
- `.planning/codebase/CONVENTIONS.md` - 약관 개정 규칙, 두 약관의 앵커 목록, 푸터 강조와 포커스, 점검 열한 가지, 검색 제외와 임시 표시
- `.planning/codebase/ARCHITECTURE.md`, `STACK.md`, `STRUCTURE.md` - 위치약관 페이지, 페이지 수, 푸터, 점검. STRUCTURE는 삭제 안내와 이용약관 줄도 「noindex 없음」으로 고침
- `.planning/PROJECT.md` - 사이트의 현재 상태와 Key Decisions. Active 항목의 체크는 바꾸지 않았다(단계 검증에서 정함)
- `CLAUDE.md`, `.claude/CLAUDE.md` - 같은 방침 구간, 루트 본문, 다시 만든 생성 구간
- `README.md`, `.planning/codebase/TESTING.md` - 점검 열한 가지. TESTING에는 위치약관, 푸터 링크 다섯 개, `/location-terms/`도 넣음
- `.planning/baseline/DECISIONS.md` - U6-가·U6-나·U7·U8의 「Phase 8 라이브 (2026-12-01 KST)」. 게시 전에 쓴 「쓸 예정입니다」와 「아직 게시하지 않았습니다」는 이 결과로 바꿈. 처리방침의 네이버㈜ 표현과 보호의무자 문장은 08.1에 남김
- `.planning/baseline/URLS.md` - `/support/` 행의 현재 상태(계획 밖)
- `05-REVIEW-DISPOSITION.md` - WR-02를 front matter와 표에서 `fixed`로 바꾸고 `6d8a5a12c155`와 D-61을 적음. 남은 수 `open`은 7에서 6으로 고침
- `07-privacy-policy-rewrite/deferred-items.md` - 미룬 일을 `done`으로 바꾸고 STRUCTURE를 고친 커밋 `f881029`를 적음

## Decisions Made
- 새 사용자 결정은 없다. 08-CONTEXT의 결정과 계획을 따랐다
- 두 `CLAUDE.md`에서는 계획에 이름이 나온 행과 문장 말고도 세 곳을 고쳤다. 사업자 정보 행에 위치약관(BIZ-07)을 적었고, 앵커 규칙에 두 약관을 넣고 그 원본을 설명하는 글도 맞췄다. 2026-12의 결과가 들어간 방침 표의 머리는 「2026-12 기준」으로 고쳤다. 모두 이 단계의 결과를 적은 것이고 두 사본이 같다

## Deviations from Plan

### 계획 밖 수정(오케스트레이터가 정함)

**1. URL 대장의 `/support/` 행**
- **이유:** 한국어 `/support/` 행이 아직 「없음」이었다. 페이지는 Phase 5부터 라이브이고, `live 2`도 200을 확인한다. 계획의 파일 목록에는 `URLS.md`가 없었다
- **고친 것:** Task 3의 라이브 확인이 통과한 뒤 그 행의 「현재 상태」만 「라이브」로 바꿨다. 경로 고정이나 리디렉션 금지는 적지 않았다. `/en/support/`와 다른 행은 그대로다
- **커밋:** `917ce5b` (파일 1개)

**2. STATE의 낡은 글 두 곳** (기록 커밋에서 고침)
- **이유:** STATE의 현재 상태가 사실과 달랐다. 두 사실은 오케스트레이터가 앱 커밋에서 확인했고, 이 실행에서는 앱 저장소를 열지 않았다
- **새 이용약관 게시 알림:** 아직 보내지 않았다고 적혀 있었다. 실제로는 사용자가 앱에 전했고, 앱이 `15fdea9f`(2026-12-01 22:53 KST)에 기록했다. 다시 보내지 않는다
- **카카오맵:** 앱이 `look`으로 바꿀 수 있다는 글이 남아 있었다. 사용자가 2026-12-01에 앱 세션에서 Android와 iPhone 모두 `route`를 유지하기로 정했다(앱 `d468bd12`). 그래서 이 결과 때문에 위치약관 제7조와 처리방침을 고칠 필요는 없다
- `08-06-SUMMARY.md`와 `08-EVIDENCE.md`에도 알림을 보내지 않았다고 적혀 있다. 그때의 사실이므로 고치지 않았다

---

**Total deviations:** 계획 밖 수정 2건(오케스트레이터가 정함), 자동 수정 0건
**Impact on plan:** 세 task 커밋의 파일 목록과 제목은 계획과 같다

## Issues Encountered
- Phase 7 `deferred-items.md`는 계획대로 `status: done`으로 적었다. 그런데 GSD의 미룬 일 점검은 `status: resolved`만 끝난 것으로 본다(실행자 안내서 `executor-examples.md`). 그래서 이 항목이 감사에서 계속 열린 일로 나올 수 있다. 계획의 verify가 `done`을 요구해서 그대로 두었다

## 고치지 않고 남긴 낡은 글

계획에 이름이 없어 고치지 않았다.
- `.planning/codebase/CONCERNS.md`: 세 페이지의 임시 표시와 `noindex`, 5페이지, 점검 항목, 문서 5개 같은 예전 설명이 남아 있다
- `.planning/codebase/TESTING.md`: 「검증 대상」 그림에 `support/index.html`이 없다. 이메일 주소 확인 명령의 설명에는 주소가 나오는 곳으로 푸터와 `/support/`만 있다
- `.planning/PROJECT.md` Context: 「현재 처리방침의 빈 곳」과 「조사 필요」에 예전 상태가 남아 있다
- CLAUDE.md, CONVENTIONS, STACK의 일부 문장에 「2026-11 기준」이 남아 있다. 내용은 지금도 맞다

## 확인하지 못한 것
- 법률 검토는 받지 않았다
- 이번에는 문서만 고쳤다. 브라우저, 실제 기기, 설치된 Safari, 화면 낭독기로 새로 확인하지 않았다
- 라이브 HTTP 확인은 한 곳에서만 했다. 08-06 뒤에 나온 503의 원인은 여전히 모른다
- 약관과 앱을 다시 대조하지 않았고, 앱 저장소도 열지 않았다

**사람 확인 (아직 안 함):** 사용자가 단계 끝 UAT에서 한다.
- **08-03:** 라이브 여섯 페이지에서 푸터를 보고 Tab으로 링크를 하나씩 옮긴다. 위치약관 목차에서 권리 조항을 열어 철회, 일시 중지, 열람·고지·정정 요구 방법을 찾는다
- **08-06:** 라이브 `/terms/`를 처음부터 끝까지 읽고 위치약관, 처리방침, 삭제 안내, 신고 링크를 연다. 푸터 링크 다섯 개도 다시 열고, 다섯 문서에 미완성 표시가 없는지 본다

## User Setup Required

None

## Next Phase Readiness

**다음은 단계 끝 확인(코드 리뷰와 검증)이고, 그다음은 UAT다.** Phase 8의 계획 일곱 개를 모두 실행했다. 단계를 완료로 바꾸는 일은 검증을 마친 뒤 오케스트레이터가 한다.

- **08.1:** 처리방침의 위치약관 링크, 네이버㈜ 표현, 보호의무자 문장과 STATE에 08.1로 넘긴 일이 남아 있다. 08.1이 라이브에 올라가기 전에는 지인을 초대하지 않는다
- **약관의 첫 개정:** 규칙은 CONVENTIONS 「법적 문서 개정과 이전 버전 보관 (Phase 7)」에 있다. 공지를 시작하기 전에 게시일과 시행일을 나누는 방법, 사전 게시 URL과 모양을 정한다
- **커밋 메시지:** 뒤 커밋의 제목이나 본문에 이 계획의 task 커밋 제목과 08-03 시각 커밋의 제목을 되풀이하지 않는다. verify가 `git log --grep`으로 커밋을 찾는다

## Self-Check: PASSED

- 있는 파일: 위 「Files Created/Modified」의 13개와 08-07-SUMMARY.md
- HEAD 이력에 있는 커밋: f881029, 5221480, 110fbb5, 917ce5b. `check evaluation-scope --plan 08-07 --commits-only`도 이 넷을 찾음
- 세 task의 완료 기준을 파일과 위의 verify 결과로 확인함. `live 2`는 다시 실행하지 않고 23:18:57에 시작한 결과를 씀
- 자리표시 문구, 건너뛴 시험, 실행하지 못한 verify는 없음. 위협 목록에 없는 새 경로나 입력도 없음

---
*Phase: 08-terms-location-terms*
*Completed: 2026-12-01*
