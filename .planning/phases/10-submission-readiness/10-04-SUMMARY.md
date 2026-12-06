---
phase: 10-submission-readiness
plan: 04
subsystem: docs
tags: [apple-relay, email-sources, spf, dkim, console-checklist, verify-script]

requires:
  - phase: 10-submission-readiness
    provides: 10-01의 10-verify.sh 공통부(leaks·ev·files·trailer), 10-02의 절차서 작업 13(단계 17개), 10-03의 콘솔 제출 체크리스트와 CHECKLIST_SHA
provides:
  - 10-verify.sh 모드 relay [dns] (dig 넷, RELAY_* 값 꼴, 9번 두 갈래, 삭제 안내 그대로, 체크리스트 Email Sources 두 행, 결과 커밋 꼴)
  - EVIDENCE `## 10-04 Apple 릴레이` 절 (dig 결과, Email Sources 등록, 사전 발신 확인, 릴레이 답장 결과, 시험 계정 정리, RELAY_SHA)
  - 체크리스트 Apple 절의 Email Sources 두 행 「같음」과 게이트 표 「지원 주소 발신 인증」 행(미충족)
affects: [10-05, "10 갭 계획 (SUP-05)"]

actuals:
  tokens: 3700
  tasks: 3
  commits: 3
plan_head_before: 72f1abdef0a3e15fc0bcb60df2078654b7d56e0e
plan_head_after: e9467bca8d4dc1032c53ab63c1cf2c44b9743a57

tech-stack:
  added: []
  patterns:
    - "메일 인증 시험은 판정 낱말과 도메인 구분(우리 도메인/other)만 공개 기록에 옮기고, 주소·머리 원문·식별자는 적지 않는다"
    - "결과에 따라 기준 문서를 바꾸는 계획은 점검 모드가 두 갈래를 다 판정한다(통과이면 바뀌었는지, 아니면 바이트까지 그대로인지)"

key-files:
  created:
    - .planning/phases/10-submission-readiness/10-04-SUMMARY.md
  modified:
    - .planning/phases/10-submission-readiness/10-verify.sh
    - .planning/phases/10-submission-readiness/10-EVIDENCE.md
    - .planning/baseline/CONSOLE-CHECKLIST.md

key-decisions:
  - "릴레이 답장이 반송 없이 스팸함에 와서(RELAY_RESULT=spam) D-11의 통과가 아니므로 절차서 작업 13의 9번은 고치지 않았다"
  - "사용자 결정 (가): 10-04를 SUP-05 미충족으로 닫고, 갭은 단계 검증 뒤 /gsd-plan-phase 10 --gaps로 계획한다. (나) 10-05 전에 갭 계획, (다) 스팸함 도착을 충분하다고 받아들임은 고르지 않았다"

patterns-established:
  - "체크리스트 게이트 표의 미충족 행은 「미충족 — 」 뒤에 결과와 「원인 확인 전」을 적고 근거로 EVIDENCE 절을 든다"

requirements-completed: []

coverage:
  - id: D1
    description: "dig로 SPF 한 줄(Google 포함), google._domainkey DKIM 레코드, MX 한 줄을 확인해 값 없이 기록했고 _dmarc 줄 수(0)를 적었다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh relay dns"
        status: pass
    human_judgment: false
  - id: D2
    description: "Email Sources에 도메인과 지원 주소가 등록돼 STATUS 「SPF」가 보이고, 체크리스트 Apple 절 두 행이 「같음」이다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh relay"
        status: pass
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh checklist"
        status: pass
    human_judgment: false
  - id: D3
    description: "릴레이 답장 시험의 결과(spam), 사전 발신 확인 네 값, 시험 계정 앱 탈퇴가 값 없이 기록됐고 9번·삭제 안내는 그대로다. 성공 기준 5(받은편지함 도착)는 채워지지 않았다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh relay"
        status: pass
    human_judgment: true
    rationale: "기록은 점검이 통과하지만 SUP-05는 미충족이다. 스팸 판정의 원인과 고침은 단계 검증 뒤 갭 계획에서 사람이 정한다"

duration: 약 1시간 25분 (Task 1 시작 15:29 KST부터 Task 3 기록 커밋까지, Task 2의 사용자 시험 포함)
completed: 2026-12-06
status: complete
---

# Phase 10 Plan 04: Apple 릴레이 답장 시험 Summary

**지원 주소의 SPF·DKIM을 `dig`로 기록하고 Apple Email Sources에 도메인과 지원 주소를 등록(STATUS 「SPF」 둘)한 뒤 prod 앱의 가리기 주소로 릴레이 답장을 시험했다. 반송은 없고 Apple 쪽 DKIM도 우리 도메인으로 통과했지만 답장이 스팸함에 와서(`RELAY_RESULT=spam`) 성공 기준 5(SUP-05)는 채워지지 않았다. 계획은 설계된 비통과 갈래대로 9번을 그대로 두고 체크리스트·기록만 커밋했다.**

## Performance

- **Duration:** 약 1시간 25분 (Task 2의 사용자 시험 포함)
- **Started:** 2026-12-06T06:29:46Z (Wave 4 시작 커밋 뒤)
- **Completed:** 2026-12-06T07:56:51Z
- **Tasks:** 3
- **Files modified:** 3 (+ 이 SUMMARY)

## Accomplishments

- `relay [dns]` 모드: `dns`는 `dig` 넷(SPF 한 줄과 Google 포함, DKIM 레코드, MX 한 줄, `_dmarc` 줄 수 기록)만 본다. 하위 모드가 없으면 `RELAY_*` 값 꼴, EVIDENCE 절의 SHAPE·메일 머리 원문 없음, 작업 13 9번 두 갈래(D-11)와 단계 17개, 삭제 안내 그대로, 체크리스트 Email Sources 두 행 「같음」, 결과 커밋의 파일·제목·trailer를 본다.
- Email Sources 등록: 도메인 `runningpencil.com`과 지원 주소(`support_email`) 두 행, STATUS 칸이 둘 다 초록 체크 표시와 「SPF」(2026-12-06, 사용자가 Register를 직접 누름).
- 사전 발신 확인: `RELAY_RETURN_PATH=other`, `RELAY_SPF=pass`, `RELAY_DKIM=pass`, `RELAY_DKIM_D=runningpencil.com`. 등록 도메인과 맞는 인증은 DKIM이다.
- 릴레이 답장: 반송 없이 스팸함에 왔다(`RELAY_RESULT=spam`). Apple 쪽 수신 기록에 `dkim=pass header.d=runningpencil.com`이 있다.
- 정리: 시험 계정은 prod 앱 회원탈퇴로 지웠고(`RELAY_CLEANUP=app-withdrawal`), 콘솔에서는 지우지 않았다.
- 체크리스트 Apple 절: Email Sources 두 행 「같음」, 상태 줄·「읽은 날」 줄에 등록 확인, 게이트 표에 「지원 주소 발신 인증」 행을 「미충족 — 릴레이 답장 spam, 원인 확인 전」으로 더했다. 절 밖은 바이트까지 그대로다.

## 성공 기준 5 (SUP-05): 채워지지 않음

- 성공 기준 5는 가리기 주소로 보낸 지원 답장이 Apple 계정의 실제 받은편지함에 도착하는 것(`RELAY_RESULT=pass`)이다. 결과는 `spam`이라 채워지지 않았다. 이것은 시험의 결과이고, 계획의 산출물(기록·점검·커밋)이 빠진 것은 아니다.
- 그래서 `requirements-completed`는 비워 두었고 REQUIREMENTS.md의 SUP-05는 완료로 표시하지 않는다.
- 절차서 작업 13의 9번은 지금도 가리기 주소 계정의 처리를 「Phase 10에서 정한다」고 미뤄 둔 하위 불릿을 갖고 있다. 이 9번은 D-11대로 바꾸지 않았으므로, 갭 계획이 이 문장을 정리해야 한다(통과하면 D-11의 확인 메일 먼저로, 아니면 미룸의 대상을 갭이나 다음 단계로 고침).

## User Decision

오케스트레이터가 체크포인트에서 세 방법을 보였다.

- (가) 10-04를 SUP-05 미충족으로 닫고, 갭은 단계 검증 뒤에 계획한다
- (나) 10-05 전에 갭 계획을 세운다
- (다) 스팸함 도착을 충분하다고 받아들인다

오케스트레이터는 자기 의견이라고 밝히고 확신 중간으로 (가)를 권했다. 이유: 릴레이 자체는 동작했다(반송 없음, Apple 쪽 DKIM이 `runningpencil.com`으로 통과). 스팸 판정은 Apple이 다시 서명한 뒤 마지막 메일함이 내린 것이라 우리 DNS를 고쳐도 바뀌지 않을 수 있다(확신 낮음). 심사 제출과 사이트 출력은 이 결과에 기대지 않는다. **사용자는 (가)를 골랐다.**

## Task Commits

1. **Task 1: 릴레이 시험 한 줄기 (DNS 레코드 → 기록 → 점검 모드 → 커밋)** - `e6ab7b4` (docs(10-04): 릴레이 시험 점검 모드와 DNS 기록)
2. **Task 2: Apple 발신처 등록과 릴레이 답장 시험 (오케스트레이터와 사용자)** - 계획대로 따로 커밋하지 않고 Task 3의 기록 커밋에 담음
3. **Task 3: 체크리스트 Apple 행 반영과 기록** - `85d53a5` (docs: Apple 릴레이 답장 시험 결과를 체크리스트에 반영 (SUP-05), `RELAY_SHA`), `e9467bc` (docs(10-04): Apple 릴레이 답장 시험 기록)

통과가 아니므로 체크리스트 커밋 제목에서 「와 절차서」와 「, D-11」을 뺐다. 커밋마다 바로 앞에 `bash scripts/check-site.sh` 종료 코드 0을 보았다. 커밋 뒤 `relay`는 `RESULT pass relay 85d53a574bf4`, `checklist`는 `RESULT pass checklist 760688ab0670`, `leaks`는 `RESULT pass leaks HEAD`였다.

## Files Created/Modified

- `.planning/phases/10-submission-readiness/10-verify.sh` - 모드 `relay [dns]`, `checklist`의 CHECKLIST_SHA 고정을 Apple 절 밖으로 좁힘(아래 편차)
- `.planning/phases/10-submission-readiness/10-EVIDENCE.md` - `## 10-04 Apple 릴레이` 절과 `RELAY_*` 값
- `.planning/baseline/CONSOLE-CHECKLIST.md` - Apple 절만 (Email Sources 두 행, 상태 줄, 게이트 표 한 행, 읽은 날)

## Decisions Made

- 9번은 한 글자도 바꾸지 않았다(D-11, 비통과 갈래). 삭제 안내 페이지도 그대로다.
- 체크리스트의 「지금 등록된 값」은 도메인 행에 `runningpencil.com`, 주소 행에 「지원 주소(`support_email`)」로 적고 값은 키 이름으로만 가리켰다.
- 위 「User Decision」: (가) SUP-05 미충족으로 닫고 갭은 단계 검증 뒤에 계획한다.

## Deviations from Plan

### 선언한 편차

**1. [Task 1 - 오케스트레이터 결정] `checklist`의 CHECKLIST_SHA 고정을 바꿈**
- **Found during:** Task 1
- **Issue:** 10-03의 `checklist`는 작업 트리의 체크리스트가 CHECKLIST_SHA 커밋과 바이트까지 같아야 했다. 10-04 Task 3이 Apple 절을 고치므로 그대로 두면 `checklist`가 실패한다. 「뒤 계획은 앞 모드를 고치지 않는다」는 공통 규칙의 예외다.
- **Fix:** 고정을 「`### Apple` 절 밖에서 바이트까지 같음」으로 좁히고, Apple 절 밖 한 줄을 바꾼 사본이 실패하는 음성 대조를 더했다. `RELAY_SHA`가 있으면 작업 트리의 체크리스트가 그 커밋과 같아야 한다. 10-verify.sh 머리 주석에 예외 한 줄로 적었다.
- **Files modified:** `.planning/phases/10-submission-readiness/10-verify.sh`
- **Verification:** `checklist` 통과(음성 대조 포함), Task 3 커밋 뒤에도 통과
- **Committed in:** `e6ab7b4`

---

**Total deviations:** 1 (오케스트레이터 결정, 점검 범위 조정)
**Impact on plan:** Apple 절 밖의 체크리스트는 여전히 고정돼 있고, Apple 절은 RELAY_SHA로 고정된다. 범위가 넓어지지 않았다.

## Issues Encountered

- 사용자 말로는 그 Apple ID로 prod 앱에 이미 가입한 계정이 있었고 가리기 주소로 가입하지 않은 것 같았다. 그래서 같은 Apple ID로 다시 로그인해서는 가리기 주소 계정을 새로 만들 수 없다고 보았다(Apple은 한 Apple ID가 한 개발자 팀에 처음 가입할 때만 이메일 공유·가리기를 묻는다는 오케스트레이터 설명. 선택 창이 안 나오는 것을 직접 보지는 않음). 사용자가 기존 계정을 먼저 탈퇴하는 방법을 골라 가리기 주소 계정을 새로 만들었다(EVIDENCE에 과정 기록, 2026-12-06 `e0b6688`과 같은 꼴로 고침, Phase 10 D-32).
- 릴레이 답장이 스팸함에 왔다. 원인 조사와 고침(봉투 발신 도메인, DMARC `p=none` 검토, D-12 Deferred)은 이 계획 밖의 결정이고, 사용자 결정 (가)에 따라 단계 검증 뒤 갭 계획으로 넘긴다.

## User Setup Required

None - 이 계획의 콘솔 작업(Email Sources 등록)은 끝났다.

## Next Phase Readiness

- 다음: `/gsd-execute-phase 10 --wave 5` (10-05 푸시).
- SUP-05(성공 기준 5) 갭은 단계 검증 뒤 `/gsd-plan-phase 10 --gaps`로 계획한다. 갭 계획은 작업 13 9번의 「Phase 10에서 정한다」 문장도 정리한다.
- 푸시하지 않았다.

## Self-Check: PASSED

- 파일: `10-verify.sh`, `10-EVIDENCE.md`, `CONSOLE-CHECKLIST.md`가 있고, 이 SUMMARY를 만들었다.
- 커밋: `e6ab7b4`, `85d53a5`, `e9467bc`가 HEAD의 조상이다.
- 점검: `relay`, `checklist`, `leaks`가 통과한다. 위 「성공 기준 5」의 미충족은 시험 결과이고 산출물 실패가 아니다.
