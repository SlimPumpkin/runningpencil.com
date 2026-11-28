---
phase: 07-privacy-policy-rewrite
plan: 06
subsystem: legal-docs
tags: [privacy-policy, gates, legal-basis, safety-measures, data-inventory, evidence]
status: complete

# Dependency graph
requires:
  - phase: 07-privacy-policy-rewrite
    provides: "07-01 공통 규칙·스크래치 도구(mkobj, build, p7-check.sh, vals), 07-04 원고 게이트 표식, 07-05 요청서·콘솔 답·네이버클라우드 답"
provides:
  - "데이터 목록 구간 B·D·E·H와 「확인할 것」, 결정 목록 U8에 게이트 ②③⑦⑧⑨ 답 반영 (INV_D_SHA=1e6930c0d6eb)"
  - "원고 표식 2·3·8·9를 채운 시험 객체 DRAFT2_OBJ=7b564afdaece, PASS pp draft, 남은 게이트 표식 1·4·5"
  - "07-EVIDENCE.md `## 07-06 처리 근거`: BASIS=proposal, DISCONNECT=user-request, REFUSAL=proposal, LOC_BASIS, NAVER_CORP_CLASS=not-listed, GA_CLASS=na, F7_NOTED=yes와 묻는 과정"
  - "07-EVIDENCE.md `## 07-06 관리적 조치`: ADM_1~8, PHYS_ROOM, PHYS_MEDIA, U3_SMALL, ONE_PERSON, ADM_ANSWERS=reported와 묻는 과정, Google Cloud 로그 버킷 보존 사실"
affects: [07-07, 07-08, 07-09, 07-10]

# Actuals (#2632)
actuals:
  tokens: 7500     # chars/4: 이 계획 커밋 넷의 추가 줄 20005자 + 이 SUMMARY 약 10000자
  tasks: 3
  commits: 4       # 측정값: git rev-list --count plan_head_before..HEAD = 4 (1e6930c, 8ada2f1, f77279e, d790dfe). 이 SUMMARY는 그 뒤 문서 커밋으로 들어간다
plan_head_before: 7ffb903bda38c010b8a09691093d6d2705f20bce
plan_head_after: d790dfec18b0d63ed4dc4f0051f93f7a39c607b5

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "게이트 답은 사실을 데이터 목록에 먼저 커밋하고(INV_D_SHA), 그 커밋이 HEAD의 조상인 것을 본 뒤 원고 표식을 채운다"
    - "법적 구분 물음에는 권고를 내지 않고 선택지를 같은 무게로 보이며, 계획이 선택지를 주지 않은 물음은 오케스트레이터가 만든 선택지라는 것을 기록에 남긴다"
    - "yes|no 표식으로 받기 어려운 물음은 물은 글 그대로를 표식 옆에 적어, 답의 뜻을 그 글로 읽게 한다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-06-SUMMARY.md
  modified:
    - .planning/baseline/DATA-INVENTORY.md
    - .planning/baseline/DECISIONS.md
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "(사용자) 처리 근거는 07-RESEARCH 제안 표 그대로(BASIS=proposal), 탈퇴 때 연결 해제는 이용자 요청에 따른 처리(DISCONNECT=user-request), 국외 이전 거부 방법·효과는 D-15 기본 방향 그대로(REFUSAL=proposal)"
  - "(사용자) 위치 기록 근거는 제안 표 행 그대로: ①4호 + 위치정보법상 개인위치정보 수집 동의(앱에 아직 없음, Phase 8). 앱에 없는 동의를 적으므로 07-07 Task 1이 판정한다"
  - "(사용자) 네이버㈜는 처리방침에 적지 않는다(NAVER_CORP_CLASS=not-listed). 개인정보가 가지 않는다는 것은 확인된 사실이 아니라는 것을 본 뒤 고른 답이다. Analytics는 공유 꺼짐이라 GA_CLASS=na"
  - "(사용자) 관리적·물리적 조치 가운데 「한다」는 ADM_1(U3·1인 사업장 대조)과 ADM_6(업무용 기기 잠금·보안 업데이트)뿐이다. 내부관리계획 문서, 계정 분리, 권한 내역 3년, 2단계 인증, 접속기록 1년, 매체 보관, 전산실은 모두 no"
  - "(사용자) U3_SMALL=yes(소상공인·개인 해당), ONE_PERSON=yes(1인 사업장 전제 맞음). D-02 표기 꼴은 그대로"

patterns-established:
  - "checkpoint 답을 옮길 때 실행자는 값을 고르지 않고, 사용자 답의 표식 줄을 그대로 적은 뒤 물은 글과 보인 사실을 함께 적는다"

requirements-completed: []

coverage:
  - id: D1
    description: "게이트 ②③⑦⑧⑨ 답이 데이터 목록·결정 목록 U8에 먼저 커밋되고, 그 뒤 원고 표식 2·3·8·9가 채워져 원고가 다시 PASS pp draft"
    requirement: "PRIV-03"
    verification:
      - kind: other
        ref: "07-06-PLAN.md Task 1 <verify> (앞 실행 기록, 오케스트레이터가 HEAD 8ada2f1에서 다시 돌려 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "게이트 ⑤ 처리 근거·법적 구분 답이 사용자 답 그대로 표식으로 기록됨"
    requirement: "PRIV-04"
    verification:
      - kind: other
        ref: "07-06-PLAN.md Task 2 <verify> (bash 임시 파일, f77279e 커밋 전과 d790dfe 뒤 모두 exit 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "게이트 ④ 관리적·물리적 조치, U3, 1인 사업장 답이 사용자 답 그대로 표식으로 기록됨"
    requirement: "PRIV-05"
    verification:
      - kind: other
        ref: "07-06-PLAN.md Task 3 <verify> (bash 임시 파일, d790dfe 커밋 전 exit 0)"
        status: pass
    human_judgment: false
  - id: D4
    description: "기록한 묻는 과정·보인 사실·콘솔에서 읽은 사실 문장이 대화에서 사용자가 답한 내용과 맞는지"
    verification: []
    human_judgment: true
    rationale: "답은 오케스트레이터 대화에서 왔고 실행자는 대화 원문을 보지 못한다. 과정 문장이 사실과 맞는지는 사람이 본다"

# Metrics
duration: 42min
completed: 2026-11-28
---

# Phase 7 Plan 06: 데이터 목록 반영과 처리 근거·관리적 조치 답 Summary

**07-05 답을 데이터 목록·결정 목록 U8에 먼저 커밋한 뒤 원고 표식 2·3·8·9를 채워 `PASS pp draft`(남은 표식 1·4·5)를 받았고, 처리 근거는 제안 표 그대로·연결 해제는 이용자 요청·네이버㈜는 적지 않음, 관리적 조치 「한다」는 ADM_1·ADM_3·ADM_6 셋이라는 사용자 답(ADM_3은 보고 뒤 정정)을 기록했다**

## Performance

- **Duration:** 42 min (대부분 사용자 답을 기다린 시간)
- **Started:** 2026-11-27T23:39:57Z
- **Completed:** 2026-11-28T00:22:00Z
- **Tasks:** 3 (Task 1 tracer, Task 2 checkpoint:decision, Task 3 checkpoint:human-action, 둘 다 gate="blocking-human")
- **Files modified:** 3 + 이 SUMMARY

## Accomplishments

- 반영(Task 1, 앞 실행): 데이터 목록 구간 B 여섯 행 필수/선택 칸, 구간 D 네이버클라우드 칸(unknown과 사용자 지시), 구간 E Analytics 설정, 구간 H 국외 이전받는 자, 「확인할 것」 두 행, 결정 목록 U8 Phase 7 확인 줄을 한 커밋(`1e6930c`)에 넣었다. 그 뒤 원고 표식 2·3·8·9를 채워 시험 객체 `DRAFT2_OBJ=7b564afdaece`로 `check-site` 통과와 `PASS pp draft`, `OK draft2 gate-ids=1,4,5`.
- 처리 근거(Task 2): 표식 일곱 줄. 답 전에 법률 검토 전 초안이라는 사실과 D-33 어긋남을 보였고(`F7_NOTED=yes`), 어느 물음에도 권고를 내지 않았다. (라)는 계획에 선택지가 없어 오케스트레이터가 만든 두 선택지에서 사용자가 「제안 표 행 그대로」를 골랐다는 것을 적었다.
- 관리적 조치(Task 3): 표식 열세 줄. 물음마다 물은 글(ADM_3를 계정 분리로 다시 짠 것, ADM_5·ADM_6의 「모두」 조건, ADM_8과 PHYS_MEDIA를 한 답으로 채운 것)을 적었다. ADM_7은 「모르겠음」 뒤 Google Cloud 로그 버킷 보존(`_Default` 30일, `_Required` 400일)을 읽고 사용자가 no로 답했고, 그 사실을 출처·날짜와 함께 적었다.
- Task 2·3 verify 명령을 계획 파일에서 그대로 bash 임시 파일로 돌려 exit 0.

## Task Commits

1. **Task 1: 데이터 목록·결정 목록 반영과 원고 표식 2·3·8·9 판정 (tracer)** - `1e6930c` (docs, 두 목록), `8ada2f1` (docs, EVIDENCE `## 07-06 반영`과 답 대기 줄. 앞 실행)
2. **Task 2: 처리 근거·법적 구분 (⑤)** - `f77279e` (docs)
3. **Task 3: 관리적·물리적 조치, U3, 1인 사업장 (④)** - `d790dfe` (docs)

**Plan metadata:** 이 SUMMARY의 문서 커밋 (docs(07-06)), 그 뒤 STATE·ROADMAP 기록 커밋

## Files Created/Modified

- `.planning/baseline/DATA-INVENTORY.md` - 구간 B·D·E·H, 「확인할 것」 (Task 1)
- `.planning/baseline/DECISIONS.md` - U8 「Phase 7 확인」 줄 (Task 1)
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - `## 07-06 반영`(Task 1), `## 07-06 처리 근거`(Task 2, 답 대기 줄을 닫음), `## 07-06 관리적 조치`(Task 3)
- `.planning/phases/07-privacy-policy-rewrite/07-06-SUMMARY.md` - 이 문서

## Decisions Made

모두 사용자가 정했다. 실행자는 답을 고르거나 바꾸지 않았다.

- 처리 근거 제안 표 그대로, 연결 해제는 이용자 요청 처리, 국외 이전 거부 문장은 D-15 기본 방향 그대로.
- 위치 기록 근거는 제안 표 행 그대로(`LOC_BASIS=①4호 + 위치정보법상 개인위치정보 수집 동의(앱에 아직 없음, Phase 8)`).
- 네이버㈜는 적지 않음, Analytics는 묻지 않음(`G5_SHARING=off`).
- 관리적 조치 yes는 ADM_1·ADM_3·ADM_6(ADM_3은 Wave 6 보고 뒤 사용자 정정: 1인 사업장이라 콘솔 접근자가 대표 1명뿐이고 계정 공유 없음), 나머지와 물리적 두 물음은 no. U3_SMALL=yes, ONE_PERSON=yes.

## Deviations from Plan

### Task 1 (앞 실행, EVIDENCE `## 07-06 반영` 「계획 글과 다르게 한 것」에 이미 적음)

- 데이터 목록 출처 표기를 「콘솔 확인」 하나로 적지 않고 `## 07-05 보충`이 고친 갈래대로 행마다 나눠 적었다. 이전받는 자도 「사용자가 고른 값」으로 적었다.
- 「확인할 것」 네이버 지도 SDK 행과 U8 줄은 확인값 대신 unknown과 지시를 적었다(`NCP_SDK_ITEMS=unknown`).
- 표식 3 자리는 표식만 지우면 빈 칸·빈 문단이 남아 행 둘과 문단 하나를 뺐다. 그래서 원고 표식 5가 18개가 됐다.
- LINE 이메일은 데이터 목록 왼쪽 칸과 원고 「받는 항목」 칸에 그대로 두고 필수/선택 칸에만 「지금 받지 않음」을 적었다.

### 이어받은 실행 (Task 2·3)

**1. [오케스트레이터 지시] 커밋을 task마다 나눔**
- **Found during:** Task 2·3 커밋
- **Issue:** 계획 `<output>`은 SUMMARY와 `07-EVIDENCE.md`를 같은 문서 커밋으로 넣게 한다(07-05는 답 두 task와 SUMMARY를 한 커밋에 넣음). 이번 실행 지시는 task마다 커밋하게 했다.
- **Fix:** Task 2·3 EVIDENCE를 각각 커밋(`f77279e`, `d790dfe`)하고 SUMMARY는 따로 문서 커밋으로 넣었다. 커밋마다 07-01 규칙대로 메시지 파일로 `git commit -F`, 작업 트리 `scripts/check-site.sh` 통과, 값 누출 점검 (a)(b)(c)를 지켰다.
- **Files modified:** `07-EVIDENCE.md`, 이 SUMMARY
- **Verification:** 세 커밋 직전 모두 `leak .planning=0 messages=0`, `leak(c) staged=0`
- **Committed in:** `f77279e`, `d790dfe`, 이 SUMMARY 커밋

**2. [기록] Task 2 (라)의 선택지는 오케스트레이터가 만들었다**
- 계획은 (라)에 선택지 목록을 주지 않는다. 오케스트레이터가 「제안 표 행 그대로」와 「다르게 적음」 둘을 냈고, EVIDENCE에 그렇게 적었다. 답의 판정은 07-07 Task 1에 맡겼다.

---

**Total deviations:** 이어받은 실행 1건(커밋 나눔, 오케스트레이터 지시) + 기록 1건. Task 1 편차 4건은 앞 실행이 EVIDENCE에 적었다.
**Impact on plan:** 기록 내용과 verify 판정은 바뀌지 않는다. 커밋 모양만 다르다.

## Issues Encountered

- 요구사항 PRIV-02·03·04·05·07은 처리방침 페이지가 아직 커밋되지 않아 완료로 표시하지 않았다. `requirements.ready-ids`도 다섯 모두 blocked(뒤 계획이 같은 요구사항을 갖고 SUMMARY가 없음)였다.
- `.planning/STATE.md`에 오케스트레이터의 `state.begin-phase` 변경이 커밋되지 않은 채 있었다. task 커밋에 넣지 않았고 STATE·ROADMAP 기록 커밋에서 함께 넣는다.

## User Setup Required

None - 답은 이 계획 안에서 사용자가 끝냈다.

## Next Phase Readiness

- 07-07 Task 1 (처리 근거): `LOC_BASIS`는 앱에 아직 없는 위치정보법상 개인위치정보 수집 동의를 함께 적는다(결정 목록 U2). `CHECK basis`가 `in-app=no`로 판정하면 원고 표식 5를 채우기 전에 멈춰 사용자에게 다시 묻는다. 원고 표식 5는 18개다.
- 07-07 Task 1 (관리적 조치): `yes`는 `ADM_1`·`ADM_3`·`ADM_6` 셋이다. 이 셋만 데이터 목록 구간 I에 옮기고 원고 표식 4를 채운다. 물리적 두 표식은 no다.
- 운영 의무 (처리방침 밖): 권한 내역 3년(제5조③, ADM_4=no)과 접속기록 1년(제8조①, ADM_7=no)은 규모와 상관없는 의무라는 것을 사용자가 보고 답했다. 처리방침에는 쓰지 않지만 의무는 남는다. 지금 운영자 삭제 도구 실행 기록은 30일 `_Default` 버킷에 있다.
- 07-09 원고 승인 때 볼 것(앞 실행이 적음): LINE 행의 이메일과 「계정 이메일 표시와 확인」 용도, 네이버 「별명」과 원고 「닉네임」, 네이버클라우드가 처리 위탁 표에만 남는 것.
- 남은 게이트: ①(07-07·07-08), ⑥⑩(07-10). ④⑤는 답을 받았고 07-07이 원고에 옮긴다.

## Self-Check: PASSED

- FOUND: `07-EVIDENCE.md` 구간 `## 07-06 반영`·`## 07-06 처리 근거`·`## 07-06 관리적 조치`
- FOUND: 커밋 `1e6930c`·`8ada2f1`·`f77279e`·`d790dfe` (모두 HEAD의 조상)
- Task 2·3 verify bash 실행 exit 0, 깨끗함 줄 `OK site-clean 07-06-t2 8ada2f1dcf14`, `OK site-clean 07-06-t3 f77279edc7e9`
- 커밋 직전마다 작업 트리 `check-site: 통과`, `vals filled=3 emitted=3`, `leak .planning=0 messages=0`, `leak(c) staged=0`, 홈 경로·이메일 꼴 0
- 데이터 목록·결정 목록은 이어받은 실행에서 고치지 않았다

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-28*
