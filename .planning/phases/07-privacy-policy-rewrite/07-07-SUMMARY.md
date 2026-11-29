---
phase: 07-privacy-policy-rewrite
plan: 07
subsystem: legal-docs
tags: [privacy-policy, gates, safety-measures, legal-basis, app-work, data-inventory, evidence]
status: complete

# Dependency graph
requires:
  - phase: 07-privacy-policy-rewrite
    provides: "07-06 게이트 ④⑤ 답(ADM_1~8, PHYS_*, U3_SMALL, ONE_PERSON, BASIS, LOC_BASIS, DISCONNECT, NAVER_CORP_CLASS, GA_CLASS), INV_D_SHA, DRAFT2_OBJ, 07-05 요청서 「앱 작업 요청 (D-07 ①~⑤)」"
provides:
  - "데이터 목록 구간 I 관리적 행 셋·물리적 행 둘, 머리 인용문 법적 구분·Meta 문장, 결정 목록 U3 사실 대조 줄 (INV_E_SHA=eaaaf6ce72b2), 구간 I (자) 사실 문장 고침 (INV_E2_SHA=c78d7e3c0a68)"
  - "동의·제공 대조 CHECK basis 다섯 줄과 OK basis-vs-inventory checked=5 mismatches=0 (새 답 LOC_BASIS=①4호)"
  - "원고 표식 4·5를 채운 시험 객체 DRAFT3_OBJ=5117c3755491, PASS pp draft, OK draft3 gate-ids=1"
  - "07-EVIDENCE.md `## 07-07 앱 작업 보고`: APP_WORK_HEAD=f2c86631410f, APP_ITEM_1~5, META_TOGGLE=off, MKT_NOTICE=added, D32_ANSWER=not-needed, APP_WORK=reported와 받은 과정"
affects: [07-08, 07-09, 07-10, phase-07-verification]

# Actuals (#2632)
actuals:
  tokens: 6500     # chars/4: 계획 커밋 넷의 추가 줄 약 22.5KB + 이번 EVIDENCE 구간 약 5.2KB + 이 SUMMARY (한글 UTF-8 3바이트로 글자 수 환산)
  tasks: 2
  commits: 4       # 측정값: git rev-list --count plan_head_before..HEAD = 4 (eaaaf6c, 5a5c210, c78d7e3, 8ffa762). 이 SUMMARY와 Task 2 기록은 그 뒤 문서 커밋으로 들어간다
plan_head_before: f35d3674a2c2984ae82d5ea9fa19c117463a1189
plan_head_after: 8ffa762d5c3454c84a8633238bf8d97617ff488e

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "원고를 채우기 전에 게이트 답이 전제한 동의·제공을 데이터 목록 커밋의 키·행과 대조해 CHECK basis 줄로 남기고, in-app=no면 멈춰 다시 묻는다"
    - "사용자 보고는 표식으로 그대로 옮기되 사용자 보고·오케스트레이터 확인·실행자 재확인·확인 안 된 사용자 말을 갈래로 나눠 적고, 사실 판정은 뒤 계획(07-08)에 맡긴다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-07-SUMMARY.md
  modified:
    - .planning/baseline/DATA-INVENTORY.md
    - .planning/baseline/DECISIONS.md
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "(사용자) 위치 기록 근거를 LOC_BASIS=①4호로 바꿈(07-07 동의·제공 대조 멈춤에서 (ㄱ) 선택). 앱에 없는 위치정보법상 동의는 처리방침 근거로 적지 않는다"
  - "(사용자) 구간 I (자)를 「개인정보를 다루는 사람은 대표자 1명」·표현 「개인정보는 대표자 1명만 다룸」으로 고침(취급자 최소화는 물은 적이 없음, D-27)"
  - "(사용자) D-07 앱 작업 보고: APP_WORK_HEAD=f2c86631410f, Meta 대시보드 자동 이벤트 로깅 off, 마케팅 수신 결과·날짜 스낵바 추가(MKT_NOTICE=added), D32_ANSWER=not-needed(G5_SIGNALS=off)"

patterns-established:
  - "확인하지 않은 사용자 말(예: Kit rc.17 merge가 새 수집을 더하지 않음)은 사실 표식으로 쓰지 않고 「사용자 참고」로 적어 확인할 계획을 지정한다"

requirements-completed: []

coverage:
  - id: D1
    description: "게이트 ④ 답이 데이터 목록 구간 I(관리적 3, 물리적 2 = yes 3 + 2)와 결정 목록 U3에 커밋되고, 동의·제공 대조가 mismatches=0이며, 원고 표식 4·5가 채워져 PASS pp draft와 남은 게이트 표식 1"
    requirement: "PRIV-05"
    verification:
      - kind: other
        ref: "07-07-PLAN.md Task 1 <verify> (bash 임시 파일, 이번 실행에서 HEAD 8ffa762 위 다시 돌려 exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "D-07 앱 작업 보고가 표식(APP_WORK_HEAD, APP_ITEM_1~5, META_TOGGLE, MKT_NOTICE, D32_ANSWER, APP_WORK)으로 기록되고 앱 커밋이 앱 저장소에 있음"
    requirement: "PRIV-08"
    verification:
      - kind: other
        ref: "07-07-PLAN.md Task 2 <verify> (bash 임시 파일, 기록 뒤 exit 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "앱 작업 ①~⑤의 사실(요청서 항목별)이 APP_WORK_HEAD 코드에서 참인지, Kit rc.17 merge가 새 수집을 더하지 않는지"
    verification: []
    human_judgment: true
    rationale: "이 계획은 사용자 보고를 받기만 한다. 코드 판정은 07-08 Task 1의 몫이고 아직 하지 않았다"
  - id: D4
    description: "받은 과정 문장(Meta 대시보드 설정 이름·화면 설명, 사용자 붙여 넣은 보고)이 대화 원문과 맞는지"
    verification: []
    human_judgment: true
    rationale: "답은 오케스트레이터 대화에서 왔고 실행자는 대화 원문을 보지 못한다"

# Metrics
duration: 2d 17h (대부분 앱 작업과 사용자 답을 기다린 시간)
completed: 2026-11-30
---

# Phase 7 Plan 07: 관리적·물리적 조치 반영, 원고 표식 4·5 채움, D-07 앱 작업 보고 Summary

**게이트 ④ 답을 데이터 목록 구간 I(관리적 3·물리적 2)와 U3에 커밋하고, 동의·제공 대조에서 걸린 위치 기록 근거를 사용자 답으로 `①4호`로 바꾼 뒤 원고 표식 4·5를 채워 `PASS pp draft`(남은 게이트 표식 1)를 받았으며, 앱 작업 커밋 `f2c86631410f`·Meta 토글 off·마케팅 결과 스낵바 추가·D-32 not-needed 보고를 기록했다**

## Performance

- **Duration:** 2d 17h (대부분 앱 작업과 사용자 답을 기다린 시간)
- **Started:** 2026-11-28T00:39:01Z (Phase 07 실행 재개, STATE `last_updated`)
- **Completed:** 2026-11-29T18:23Z (KST 2026-11-30)
- **Tasks:** 2 (Task 1 tracer, Task 2 checkpoint:human-action gate="blocking-human")
- **Files modified:** 3 + 이 SUMMARY

## Accomplishments

- 구간 I와 U3(Task 1 1~4번, `INV_E_SHA=eaaaf6ce72b2`): `ADM_1`·`ADM_3`·`ADM_6`의 관리적 행 셋, `PHYS_ROOM`·`PHYS_MEDIA`의 물리적 행 둘(`OK inv adm rows=5 expected=5`). 머리 인용문의 법적 구분·Meta 문장과 U3 「사실 대조 답」 줄·한눈에 보기 상태 칸을 고쳤다.
- 동의·제공 대조(5번): 처음 판정에서 `LOC_BASIS`가 앱에 없는 개인위치정보 수집 동의를 근거로 적어 `in-app=no`가 나왔다. 원고를 채우기 전에 멈췄고 사용자가 (ㄱ)로 답했다(`HOLD1_` 처리, 새 `LOC_BASIS=①4호`). 다시 판정해 `OK basis-vs-inventory checked=5 mismatches=0`이다.
- (자) 고침(`INV_E2_SHA=c78d7e3c0a68`): 사용자 답대로 「취급자 최소화」를 사실 문장으로 바꿨다.
- 원고(6번): 표식 5 열여덟 자리와 표식 4 두 자리를 채웠다. 시험 객체는 `DRAFT3_OBJ=5117c3755491`이고 `check-site` 통과, `PASS pp draft`, `OK draft3 gate-ids=1`. 남은 것은 표식 1(D-32 자리, 자동 수집 거부 방법, 마케팅 철회 경로)과 날짜 표식이다.
- 앱 작업 보고(Task 2): `## 07-07 앱 작업 보고`에 표식 열 줄과 받은 과정을 적었다. 사용자 보고, 오케스트레이터의 읽기 전용 확인, 실행자의 재확인(커밋이 풀림, 두 기준의 자손, 경로 일곱 개 있음), 확인하지 않은 사용자 참고를 갈래로 나눴다. 앱 저장소는 고치지 않았다.

## Task Commits

1. **Task 1: 구간 I·U3 반영, 동의·제공 대조, 원고 표식 4·5 (tracer)**
   - `eaaaf6c` (docs, 두 목록, `INV_E_SHA`)
   - `5a5c210` (docs, EVIDENCE 동의·제공 대조 대기 기록)
   - `c78d7e3` (docs, 구간 I (자) 고침, `INV_E2_SHA`)
   - `8ffa762` (docs, EVIDENCE 앱 작업 대기, 게이트 ④⑤ 반영 기록)
2. **Task 2: D-07 앱 작업 보고 (checkpoint:human-action)** - 이 SUMMARY와 같은 문서 커밋 (docs(07-07))

**Plan metadata:** 이 SUMMARY 문서 커밋, 그 뒤 STATE·ROADMAP 기록 커밋

## Files Created/Modified

- `.planning/baseline/DATA-INVENTORY.md` - 구간 I 관리적·물리적 행, 머리 인용문 두 문장(`eaaaf6c`), (자) 행 고침(`c78d7e3`)
- `.planning/baseline/DECISIONS.md` - U3 사실 대조 줄과 한눈에 보기 상태 칸(`eaaaf6c`)
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - `## 07-07 반영`(`5a5c210`, `8ffa762`), `## 07-07 앱 작업 보고`(이번 문서 커밋)
- `.planning/phases/07-privacy-policy-rewrite/07-07-SUMMARY.md` - 이 문서

## Decisions Made

모두 사용자가 정했다. 실행자는 답을 고르거나 바꾸지 않았다.

- 위치 기록 근거 `LOC_BASIS=①4호`. 오케스트레이터는 법률 판단이라 권고하지 않았다.
- 구간 I (자)를 사실 문장으로 고침. 오케스트레이터가 자기 의견이라고 밝힌 안을 사용자가 골랐다.
- 앱 작업 보고: 앱 커밋 `f2c86631410f`, `meta=off`, `mkt=added`, `d32=not-needed`.

## Deviations from Plan

### Task 1 (앞 실행, EVIDENCE `## 07-07 반영`에 이미 적음)

**1. [기록] 데이터 목록 머리 인용문의 Meta 문장을 계획 글보다 덧붙여 씀**
- **Found during:** Task 1 2번
- **Issue:** 계획 글은 「Meta로의 자동 이벤트 전송은 앱에서 끔(D-06)」이다. 그때는 앱 작업 보고 전이라 「끔」을 이미 된 사실로 적을 수 없었다(threat model 「사용자 보고 → 기록」).
- **Fix:** 「앱에서 끕니다(D-06)」 뒤에 「앱 작업(D-07)이 끝났는지는 07-08이 앱 커밋에서 확인하고, 그 전까지 구간 E의 Facebook SDK 행은 기준 앱 커밋의 사실 그대로」를 덧붙였다.
- **Committed in:** `eaaaf6c`

**2. [사용자 답] 구간 I (자) 표현을 사실 문장으로 고친 별도 문서 커밋**
- **Found during:** Task 1 5번 멈춤 뒤
- **Issue:** (자) 「대표자 1명으로 최소화」는 실행자가 `ADM_1`과 `ADM_3` 보충으로 지은 글이었고, 「취급자 최소화」는 물은 적이 없었다.
- **Fix:** 사용자 답대로 조치 이름·표현 칸만 고쳤다. `INV_E_SHA`는 그대로 두고 새 커밋 `INV_E2_SHA=c78d7e3c0a68`에 담았다(`DATA-INVENTORY.md` 하나, 행 수 그대로).
- **Committed in:** `c78d7e3`

**3. [기록] 원고 표식 채우기의 꼴** (EVIDENCE 「계획 글과 다르게 한 것」)
- 「검색과 경로 맞춤 요청」 행 처리 근거를 실행자가 ①4호로 채웠다(아래 Issues 1).
- 처리 근거 칸의 법률 이름은 표 위 문단에 한 번만 적었다.
- 관리적·물리적 자리를 `<p>` 하나 대신 `ul`로 썼다.
- 국외 이전 거부 문단에 회원탈퇴 방법 링크 한 문장을 더했다.

### Task 2 (이번 실행)

**4. [기록] 확인하지 않은 사용자 참고를 사실 표식 밖에 적음**
- 사용자 보고 끝의 「Kit rc.17 merge가 들어 있지만 로그인 이벤트 함수는 비어 있어 새로 모으는 정보는 없음」은 표식으로 만들지 않았다. 「사용자 참고 (확인하지 않은 사용자 말)」로 적고 07-08이 `APP_WORK_HEAD`에서 확인하게 했다. 데이터 목록은 이 계획에서 고치지 않았다.

**5. [기록] `APP_ITEM_2`·`APP_ITEM_3`에 보조 파일을 함께 적음**
- 사용자가 끄기 호출·유지와 `termsAccepted.marketing` 쓰기의 위치로 함께 적은 파일·줄을 한 줄에 쉼표로 이었다. verify는 `^APP_ITEM_<n>=.+`만 본다.

---

**Total deviations:** 5건 (앞 실행 기록 3, 이번 실행 기록 2). 자동 수정(Rule 1~3)은 없다.
**Impact on plan:** 표식과 verify 판정은 계획대로다. 아래 Issues 3은 단계 검증 전에 풀어야 한다.

## Issues Encountered

뒤 계획에서 다룰 것:

1. **「검색과 경로 맞춤 요청」 행 처리 근거 ①4호는 실행자가 채웠다.** 제안 표에 이 행을 가리키는 묶음이 없어 데이터 목록 구간 D의 자리를 따라 「코스·기록·뱃지」 묶음으로 채웠다. 사용자는 이 행의 근거를 본 적이 없다 → 07-09 원고 승인 때 보인다.
2. **`#location` 문장과 위치 기록 근거가 어긋나 보일 수 있다.** 「파기 절차와 방법」 줄은 「위치정보 동의를 철회하거나 …」로 시작하고 `/data-deletion/#location` 「위치정보 동의 철회」로 잇는다. 한편 위치 기록 근거는 이제 ①4호이고, 항목 표에서 위치 기록은 「동의 없이」 처리하는 항목이다 → 07-09 검토.
3. **07-06 Task 2 verify가 지금 exit 1이다.** 그 verify는 `## 07-06 처리 근거` 구간에서 `^LOC_BASIS=.+` 줄을 찾는다. 07-07 Task 1 5번 (ㄱ) 절차(07-01 「보류·중단과 다시 실행」)가 그 줄 머리에 `HOLD1_`을 붙였고, 새 `LOC_BASIS=①4호`는 `## 07-07 반영` 구간에 있다. 그래서 07-06 verify가 실패한다. 이 실행에서 bash 임시 파일로 다시 돌려 rc=1을 확인했다. 07-07 Task 1·2 verify는 exit 0이다. 단계 검증 전에 다룬다. 방법은 07-06 verify를 `HOLD` 뒤 새 답을 인정하도록 고치거나, 검증자가 이 사정을 근거로 판정하는 것이고, 고르지 않았다. STATE blocker로 남긴다.
4. **(자) 문장 고침 커밋 `c78d7e3c0a68`(`INV_E2_SHA`).** 원고 표식 4는 `INV_E2_SHA`의 표현 칸을 썼다. 07-08 재기준과 07-09 원고 승인은 `INV_E_SHA`가 아니라 `INV_E2_SHA` 뒤의 데이터 목록을 기준으로 본다.
5. **Meta 머리 인용문 문장(위 Deviation 1).** 07-08이 앱 작업 ①을 확인한 뒤 「그 전까지 … 기준 앱 커밋의 사실 그대로」 부분을 재기준에 맞게 고친다.
6. **확인하지 않은 Kit rc.17 사용자 참고** → 07-08이 `APP_WORK_HEAD`에서 그 merge가 새 수집(로그인 이벤트 등)을 더하지 않는지 확인한다.

기타:
- 요구사항 PRIV-02·05·08은 처리방침 페이지가 아직 커밋되지 않아 완료로 표시하지 않는다(07-06과 같은 이유).
- `.planning/STATE.md`에 오케스트레이터의 `state.begin-phase` 변경이 커밋되지 않은 채 있었다. 이 문서 커밋에 넣지 않았고 STATE·ROADMAP 기록 커밋에서 함께 넣는다.

## User Setup Required

None - 앱 작업과 Meta 대시보드 설정은 사용자가 이 계획 안에서 끝냈다.

## Next Phase Readiness

- 07-08 Task 1: `APP_WORK_HEAD=f2c86631410f`에서 요청서 ①~⑤ 사실을 읽기 전용으로 판정한다. 기준 `92e986c3`의 자손인지, D-37 iOS 세 사실, Kit rc.17 사용자 참고도 본다. 그 뒤 데이터 목록을 재기준하고(D-10) 원고 표식 1(메뉴 이름은 앱 ARB에서)을 채운다.
- 남은 게이트: ①의 뒤 절반(07-08), ⑥⑩(07-10). ②③④⑤⑦⑧⑨는 닫혔다.
- 사이트 파일은 고치지 않았고 라이브는 그대로다.

## Self-Check: PASSED

- FOUND: `07-EVIDENCE.md` 구간 `## 07-07 반영`·`## 07-07 앱 작업 보고`
- FOUND: 커밋 `eaaaf6c`·`5a5c210`·`c78d7e3`·`8ffa762` (모두 HEAD의 조상)
- FOUND: 앱 커밋 `f2c86631410f` (`$APP`에서 `cat-file -e` 통과, `92e986c3`·`f60763a9`의 자손, 보고 경로 일곱 개 있음)
- 07-07 Task 2 verify exit 0, Task 1 verify exit 0 (bash 임시 파일, 계획 파일의 `<automated>` 그대로)
- 깨끗함 줄 `OK site-clean 07-07-t2 8ffa762d5c34`, 작업 트리 `check-site: 통과`
- 이번 EVIDENCE 추가 줄에 로컬 경로·토큰 꼴(`LPX`)과 홈 경로 문자열 0건

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-30*
