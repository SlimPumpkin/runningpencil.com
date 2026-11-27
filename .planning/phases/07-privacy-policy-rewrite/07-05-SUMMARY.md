---
phase: 07-privacy-policy-rewrite
plan: 05
subsystem: legal-docs
tags: [privacy-policy, gates, consent-items, firebase, google-analytics, naver-cloud, evidence]
status: complete

# Dependency graph
requires:
  - phase: 07-privacy-policy-rewrite
    provides: "07-01 공통 규칙·스크래치 도구(appcheck7, vals), 07-03 데이터 목록 구간 B·D, 07-04 원고의 게이트 표식 자리(2·3·8·9)"
provides:
  - "07-EVIDENCE.md `## 07-05 요청서`: 게이트 ①~⑩ 표와 앱 작업·콘솔 확인·네이버클라우드 확인·관리적 조치·처리 근거·게시 직전 안내 (Task 1, APP_PRE=6374d5e2a7d6)"
  - "`## 07-05 콘솔 답`: PROV_KAKAO·NAVER·GOOGLE·APPLE·FACEBOOK·LINE, PROV_STYLE=as-is, G4_ENTITY=Google LLC, G4_CONTACT(Firebase 지원 문의 페이지), G5_SHARING=off, G5_DPA=accepted, G5_SIGNALS=off, CONSOLE_ANSWERS=reported와 값마다의 출처 네 갈래"
  - "`## 07-05 네이버클라우드 답`: 여섯 칸 unknown, NCP_ANSWERS=user-directed, NCP_DIRECTIVE=확인된 것만 쓰자, 사용자가 확인한 지시 범위와 출처 줄"
affects: [07-06, 07-07, 07-08, 07-09, 07-10]

# Actuals (#2632)
actuals:
  tokens: 7700     # chars/4: EVIDENCE 07-05 구간 18612자 + 이 SUMMARY 약 12000자
  tasks: 3
  commits: 1       # 측정값: git rev-list --count plan_head_before..HEAD = 1 (afa6467, Task 1 요청서). 이 SUMMARY는 그 뒤 문서 커밋 하나에 EVIDENCE와 함께 들어간다
plan_head_before: fd2385aaba1f9e6d983c3b94649fe8ae9cb44edc
plan_head_after: afa6467fdbbe44f3b28da431b47712a7ebcb6994

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "게이트 답은 표식 줄(`이름=값`)만 줄 머리에 두고, 출처·과정은 `- ` 글머리나 `출처:` 줄로 표식 아래에 따로 적는다"
    - "값의 출처를 넷으로 나눈다: (A) 사용자가 콘솔에서 읽은 값, (B) 사용자 요청으로 오케스트레이터가 사용자 브라우저에서 읽은 뒤 사용자가 정한 값, (C) 사용자가 고른 값, (D) 오케스트레이터가 의견이라고 밝힌 권고와 함께 물은 값"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-05-SUMMARY.md
  modified:
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "(사용자) 제공자 필수/선택은 as-is로 적는다. 게시 때 콘솔 값을 그대로 적고, 콘솔을 바꾸면 처리방침을 개정한다"
  - "(사용자) Google·Apple·Facebook·LINE은 오케스트레이터가 읽은 콘솔 상태와 제공자 문서를 본 뒤 사용자가 정한 필수/선택 값으로 적는다(Google·Apple 전부 필수는 콘솔에 항목별 설정이 없어 사용자가 고른 값). LINE 이메일은 콘솔의 이메일 권한이 미신청이라 지금 받지 않는 것으로 기록한다"
  - "(사용자) 국외 이전받는 자는 Google LLC, 연락 경로는 Firebase 지원 문의 페이지다"
  - "(사용자) Analytics 데이터 공유 「Google 제품 및 서비스」 꺼짐, Google 신호 꺼짐, 데이터 처리 약관은 2026-11-28에 수락됐다 (dev 프로젝트 기준)"
  - "(사용자) 네이버클라우드는 확인된 것만 쓴다. 처리 위치·지도 SDK 전송 항목·보유 기간·API HUB 처리 위치·네이버㈜ 칸과 위수탁 계약 체결 여부는 처리방침에 쓰지 않는다"

patterns-established:
  - "checkpoint 답을 옮길 때 실행자는 값을 고르지 않고, 사용자 답의 표식 줄을 바이트 그대로 적은 뒤 출처를 갈래별로 적는다"

requirements-completed: []

coverage:
  - id: D1
    description: "게이트 ①~⑩의 요청서 한 장이 기록되어 사용자가 앱 작업·콘솔 확인·네이버클라우드 문의·관리적 조치 답을 함께 시작할 수 있음"
    requirement: "PRIV-10"
    verification:
      - kind: other
        ref: "07-05-PLAN.md Task 1 <verify> (bash 임시 파일, 이 실행에서 다시 돌려 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "게이트 ②⑧⑨ 콘솔 답(제공자 여섯 필수/선택, 적는 방법, Google 법인·연락 경로, Analytics 공유·약관·신호)이 사용자 답 그대로 표식으로 기록됨"
    requirement: "PRIV-10"
    verification:
      - kind: other
        ref: "07-05-PLAN.md Task 2 <verify> (bash 임시 파일, exit 0. 표식 하나를 깨뜨린 사본으로는 exit 1)"
        status: pass
    human_judgment: false
  - id: D3
    description: "게이트 ③⑦ 네이버클라우드 답이 unknown 여섯 칸과 사용자 지시(user-directed)로 기록됨"
    requirement: "PRIV-03"
    verification:
      - kind: other
        ref: "07-05-PLAN.md Task 3 <verify> (bash 임시 파일, exit 0. 지시 줄을 지운 사본으로는 exit 1)"
        status: pass
    human_judgment: false
  - id: D4
    description: "기록한 출처·과정 문장이 대화에서 사용자가 답한 내용과 맞는지"
    verification: []
    human_judgment: true
    rationale: "답은 오케스트레이터 대화에서 왔고 실행자는 대화 원문을 보지 못한다. 갈래별 출처 문장이 사실과 맞는지는 사람이 본다"

# Metrics
duration: 7h 27m
completed: 2026-11-28
---

# Phase 7 Plan 05: 게이트 요청서와 콘솔·네이버클라우드 답 Summary

**게이트 ①~⑩ 요청서 위에, 제공자 여섯의 항목별 필수/선택(as-is)·Google LLC와 Firebase 지원 문의 경로·Analytics 공유 꺼짐·데이터 처리 약관 수락·Google 신호 꺼짐을 사용자 답으로 기록했고, 네이버클라우드 여섯 칸은 unknown과 사용자 지시 「확인된 것만 쓰자」로 닫았다**

## Performance

- **Duration:** 7h 27m (대부분 사용자 콘솔 확인을 기다린 시간)
- **Started:** 2026-11-27T16:01:56Z
- **Completed:** 2026-11-27T23:29:19Z
- **Tasks:** 3 (Task 1 tracer, Task 2·3 checkpoint:human-action gate="blocking-human")
- **Files modified:** 1 (`07-EVIDENCE.md`) + 이 SUMMARY

## Accomplishments

- 요청서(Task 1, 앞 실행): 게이트 열 가지 표, 앱 작업 ①~⑤의 코드 사실(iOS D-37 세 사실 포함)과 지금 앱 HEAD 탐침 `appcheck7 6374d5e2a7d6 …`, 콘솔 확인, 네이버클라우드 물음, 관리적 조치 목록, 처리 근거 제안 표, 게시 직전 안내. `OK sheet gates=10`.
- 콘솔 답(Task 2): 표식 열세 줄. 카카오·네이버는 콘솔에서 읽은 값과 사용자가 고른 회원번호 값, Google·Apple·Facebook·LINE은 오케스트레이터가 사용자 브라우저에서 읽은 콘솔 상태와 제공자 문서를 본 뒤 사용자가 정한 값이다(그 가운데 Google·Apple 전부 필수는 콘솔에 항목별 설정이 없어 사용자가 고른 값, LINE 이메일 제외는 콘솔의 이메일 권한 미신청 상태에 따름). 값마다 출처를 (A)~(D) 네 갈래로 나눠 적었다.
- 네이버클라우드 답(Task 3): 여섯 칸 모두 unknown, `NCP_ANSWERS=user-directed`, `NCP_DIRECTIVE=확인된 것만 쓰자`와 사용자가 확인한 범위(여섯 칸과 위수탁 계약 체결 여부를 쓰지 않고, Maps·NAVER API HUB 이용과 앱 용도만 씀), 출처 다섯 줄. 오케스트레이터 권고(문의 + hold)와 다른 답이라는 사실도 적었다.
- 세 task의 verify 명령을 계획 파일에서 그대로 뽑아 bash로 돌려 모두 exit 0. Task 2·3은 표식을 깨뜨린 사본으로 exit 1도 확인했다.

## Task Commits

1. **Task 1: 게이트 요청서와 앱 HEAD 탐침 (tracer)** - `afa6467` (docs, 앞 실행. 계획 출력 규칙의 「게이트 답 대기 — 요청서 기록」 커밋)
2. **Task 2: 콘솔 답 (②⑧⑨)** - 따로 커밋 없음. 계획 `<output>` 규칙대로 EVIDENCE와 이 SUMMARY를 문서 커밋 하나로 넣는다
3. **Task 3: 네이버클라우드 답 (③⑦)** - 위와 같은 문서 커밋

**Plan metadata:** 이 SUMMARY와 EVIDENCE의 문서 커밋 (docs(07-05)), 그 뒤 STATE·ROADMAP 기록 커밋

## Files Created/Modified

- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - 구간 `## 07-05 콘솔 답`(표식, 출처 네 갈래, 뒤 계획에 넘길 것, `OK site-clean 07-05-t2 afa6467fdbbe`)과 `## 07-05 네이버클라우드 답`(표식, 지시와 범위, 확인 과정, 출처 줄, `OK site-clean 07-05-t3 afa6467fdbbe`)
- `.planning/phases/07-privacy-policy-rewrite/07-05-SUMMARY.md` - 이 문서

## Decisions Made

모두 사용자가 정했다. 실행자는 값을 고르거나 짐작하지 않았다.

- 제공자 필수/선택은 as-is(게시 때 콘솔 값, 바꾸면 개정). 오케스트레이터가 의견이라고 밝힌 권고(as-is, 확신 낮음)와 같은 답이다.
- 콘솔 상태와 문서를 본 뒤 사용자가 정한 값: Google 네 항목 필수, Apple 세 항목 필수(둘 다 콘솔에 항목별 설정 없음), Facebook 이메일만 선택, LINE 이메일 제외(콘솔 이메일 권한 미신청, 지금 받지 않음).
- 국외 이전받는 자 Google LLC(청구서 판매자는 Google Cloud Korea LLC, 약관 당사자 셋 가운데 사용자가 고름), 연락 경로 Firebase 지원 문의 페이지.
- Analytics: SlimPumpkin 계정에 dev 프로젝트 속성을 새로 연결, 공유 꺼짐, Google 신호 꺼짐, 데이터 처리 약관 수락(2026-11-28).
- 네이버클라우드: 확인된 것만 쓴다(사용자 지시, 오케스트레이터 권고와 다름).

## Deviations from Plan

None - plan executed exactly as written.

계획 `<output>` 규칙과 07-01 커밋 규칙(메시지 파일로 `git commit -F`, `gsd-tools query commit` 쓰지 않음)을 따랐다. 실행자 기본값과 다른 점이지만 계획 규칙이라 편차로 세지 않는다.

## Issues Encountered

- 요구사항 PRIV-03·PRIV-04·PRIV-10은 처리방침 페이지가 아직 커밋되지 않아 완료로 표시하지 않았다(07-04와 같은 처리).

## User Setup Required

None - 콘솔 확인은 이 계획 안에서 사용자가 끝냈다.

## Next Phase Readiness

- 07-06: `CONSOLE_ANSWERS=reported`와 `PROV_*` 여섯 줄로 데이터 목록 구간 B의 필수/선택 칸과 원고 표식 2를 채운다. `PROV_STYLE=as-is`이므로 값마다 출처 갈래를 함께 본다: Google·Apple 전부 필수는 콘솔 값이 아니라 사용자 선택((C)), Facebook·LINE은 콘솔 상태와 문서를 본 뒤 사용자가 정한 값((B)).
- 07-06 확인: LINE 줄에는 이메일이 없다(권한 미신청). 데이터 목록 구간 B의 LINE 행은 `email`을 받는 항목으로 적고 있어 어긋난다. 이 계획은 데이터 목록을 고치지 않았다.
- 07-06: `NCP_ANSWERS=user-directed`, `NCP_DPA=unknown`. 지시 그대로만 옮기고, 처리 위탁·국외 이전 표에서 네이버클라우드를 어떻게 적을지와 ⑤의 `naver=` 물음은 07-06에서 다룬다.
- 07-06·07-10 다시 확인: Google 범위·청구서·Analytics 값은 모두 dev Firebase 프로젝트 기준이다. 운영 프로젝트가 생기면 다시 본다. Google 신호는 속성 설정이라 새 속성마다 본다.
- 남은 게이트: ①(07-07·07-08), ④⑤(07-06), ⑥⑩(07-10).

## Self-Check: PASSED

- FOUND: `07-EVIDENCE.md` 구간 `## 07-05 요청서`·`## 07-05 콘솔 답`·`## 07-05 네이버클라우드 답`
- FOUND: 커밋 `afa6467`(HEAD의 조상)
- Task 1·2·3 verify bash 실행 exit 0, 두 깨끗함 줄 해시 `afa6467fdbbe`(이 계획 동안 `.planning/` 밖 변경 0)
- 값 누출 점검: 문서 커밋 `9c8e65a`·`1a2ae41`과 보충 커밋 직전에 `vals filled=3 emitted=3`, `leak .planning=0 messages=0`, `leak(c) staged=0`, `OK localpaths 0`, 홈 경로·이메일 꼴 0 (EVIDENCE `## 07-05 보충`)
- 완료 뒤 검토에서 출처 갈래 문장 하나를 고쳤다(EVIDENCE `## 07-05 보충`). 표식 줄은 바뀌지 않았다

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-28*
