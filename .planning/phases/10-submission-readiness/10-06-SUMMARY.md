---
phase: 10-submission-readiness
plan: 06
subsystem: docs
tags: [apple-relay, sup-05, dmarc, console-checklist, verify-script, gap-closure]

requires:
  - phase: 10-submission-readiness
    provides: 10-04의 relay 모드와 `## 10-04 Apple 릴레이` 절(RELAY_RESULT=spam), 10-05의 푸시(원격 main), 10-VERIFICATION의 SUP-05 갭
provides:
  - 10-verify.sh 하위 모드 `relay drafts`(초안 양성 6·음성 15)와 relay의 재시험 라운드(메일별 값·D-34 다시 보내기·D-29 계산·9번 세 갈래·게이트 행·SUP-05 두 곳·`## 10-06` 절 검사), baseline의 D-27 판정과 DMARC_SHA
  - 절차서 작업 6 `_dmarc` 줄의 DMARC 재검토 결과(D-27, DNS는 그대로)
  - EVIDENCE `## 10-06 Apple 릴레이 재시험` 절(RELAY_MAIL1~3, RELAY_AUTH1~3, RELAY_DATE, RELAY_RESULT=pass, RELAY_CLEANUP, RELAY_SHA)
  - 절차서 작업 13 9번(D-29 꼴), 체크리스트 Apple 게이트 행 「충족 — 알려진 한계」, REQUIREMENTS SUP-05 Complete
affects: [10-07]

actuals:
  tokens: 17178
  tasks: 3
  commits: 4
plan_head_before: 743bc999f174d66e29d7702888d77973b22b7642
plan_head_after: 50cc886cb5ec15bf6a50a7fed80b3ee0f339fa88

tech-stack:
  added: []
  patterns:
    - "사람이 하는 시험의 기록 꼴은 시험 전에 초안 사본(양성·음성)으로 판정을 먼저 증명하고(tracer), 시험 뒤에는 값만 채운다"
    - "메일함은 공개 기록에서 이름표 ①②③으로만 부르고, 판정 낱말은 닫힌 낱말 목록의 값으로만 옮긴다"

key-files:
  created:
    - .planning/phases/10-submission-readiness/10-06-SUMMARY.md
  modified:
    - .planning/phases/10-submission-readiness/10-verify.sh
    - .planning/phases/10-submission-readiness/10-EVIDENCE.md
    - .planning/baseline/USER-TASKS.md
    - .planning/baseline/CONSOLE-CHECKLIST.md
    - .planning/REQUIREMENTS.md

key-decisions:
  - "재시험 결과 pass(D-29 갈래): 메일 1은 ① 받은편지함, 메일 2는 ② 받은편지함, 메일 3은 ③ 스팸함, 반송 없음, D-34 다시 보내기 없음. ③ 스팸함은 알려진 한계로 게이트 행에 적었다"
  - "사용자 결정: 전달 대상을 바꾸려고 iCloud+를 구독했다(오케스트레이터 권고). 시험 뒤 전달 대상은 ②로 두었다(시험 전 ③으로 되돌리지 않음)"
  - "사용자 결정: 메일함 ①의 판정 낱말은 같은 단계에서 붙은 Authentication-Results 묶음에서 읽었다(오케스트레이터 권고 「묶음으로 읽음」)"

patterns-established:
  - "게이트 행이 통과이지만 일부 메일함에서 한계가 보이면 「충족 — 알려진 한계: …」로 적고 근거 칸에 두 시험 절을 함께 든다"

requirements-completed: [SUP-05]

coverage:
  - id: D1
    description: "DNS는 그대로(SPF 한 줄·DKIM 레코드·MX 한 줄·_dmarc 0줄)이고, 절차서 작업 6 _dmarc 줄에 D-27 검토 결과가 있다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh baseline"
        status: pass
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh relay"
        status: pass
    human_judgment: false
  - id: D2
    description: "relay drafts가 두 결과의 초안 사본 여섯을 통과시키고 음성 사본 열다섯을 실패시킨다(기록 꼴을 시험 전에 증명)"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh relay drafts"
        status: pass
    human_judgment: false
  - id: D3
    description: "재시험 세 통의 메일별 값·판정 낱말·결과(pass)·정리(app-withdrawal)가 이름표로만 기록됐고, 9번·게이트 행·SUP-05 두 곳이 D-29 꼴이며, 삭제 안내는 그대로다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh relay"
        status: pass
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh checklist"
        status: pass
    human_judgment: true
    rationale: "메일이 어느 메일함의 어느 칸에 왔는지와 판정 낱말은 사용자가 보고 오케스트레이터가 옮긴 관찰이다. 점검은 기록의 꼴과 결과 계산만 본다"

duration: 약 1시간 (Task 1 커밋 22:47 KST부터 Task 3 기록 커밋까지, Task 2의 사용자 시험 포함)
completed: 2026-12-06
status: complete
---

# Phase 10 Plan 06: Apple 릴레이 재시험 Summary

**DNS는 그대로 두고(D-27) 전달 대상 메일함 셋으로 릴레이 답장을 다시 시험했다. 지원 주소에서 보낸 문의 답장 꼴의 메일이 ①·② 받은편지함에 왔고 ③은 스팸함, 반송은 없었다. 세 통 모두 SPF·DKIM `pass`다. 결과는 `pass`(D-29)라 절차서 9번을 「가리기 주소 계정에도 확인 메일을 먼저」로 바꾸고, 체크리스트 게이트 행을 「충족 — 알려진 한계: 재시험에서 메일함 ③은 스팸함」으로, SUP-05를 Complete로 표시했다.**

## Performance

- **Duration:** 약 1시간 (Task 2의 사용자 시험 포함)
- **Started:** 2026-12-06T13:31:03Z (Wave 6 시작 커밋 `743bc99` 뒤)
- **Completed:** 2026-12-06T14:30:02Z
- **Tasks:** 3
- **Files modified:** 5 (+ 이 SUMMARY)

## Accomplishments

- Task 1 (tracer): 절차서 작업 6 `_dmarc` 줄에 재검토 결과(첫 릴레이 답장이 스팸함으로 가서 `p=none`을 검토했고 지금도 넣지 않음, 이유 둘)를 적어 따로 커밋했다(`DMARC_SHA`). `relay drafts`와 재시험 라운드 판정을 더했고, 초안 양성 6개 통과·음성 15개 실패를 확인했다.
- Task 2 (사람 확인): 사용자가 prod 앱에서 「Apple로 로그인 → 이메일 가리기」로 계정 하나를 만들고, 전달 대상을 ① → ② → ③으로 바꿔 가며 지원 주소에서 한 통씩 보냈다. 기록 값은 `RELAY_MAIL1=1:1:inbox`·`RELAY_AUTH1=1:pass:pass`, `RELAY_MAIL2=2:2:inbox`·`RELAY_AUTH2=2:pass:pass`, `RELAY_MAIL3=3:3:spam`·`RELAY_AUTH3=3:pass:pass`다. 반송은 없었고, D-34로 다시 보낸 메일도 없다. 마지막 메일 뒤 시험 계정은 앱 회원탈퇴로 정리했다(`RELAY_CLEANUP=app-withdrawal`).
- Task 3 (결과 반영, D-29 갈래): 네 곳을 맞췄다.
  1. 절차서 작업 13 9번: 첫 줄을 `RL9L1`(확인 메일이 닿지 않는 계정만 대체 확인)로 바꿨다. 가리기 주소 하위 불릿은 `RL9L5`(두 릴레이 도메인, 확인 메일 먼저, 재시험 날짜 2026-12-06, `Phase 10 D-11·D-29`, 닿지 않으면 대체 확인)로 바꿨다. 9번의 다른 줄은 그대로다.
  2. 체크리스트 `### Apple` 게이트 행 「지원 주소 발신 인증」: 충족 칸은 「충족 — 알려진 한계: 재시험에서 메일함 ③은 스팸함」, 근거 칸은 「10-EVIDENCE `## 10-04`·`## 10-06`」이다.
  3. REQUIREMENTS SUP-05: `- [x] **SUP-05**:`와 `| SUP-05 | Phase 10 | Complete |`.
  4. EVIDENCE `## 10-06` 절에 결과 처리 한 줄과 `RELAY_SHA`를 적었다.

## 성공 기준 5 (SUP-05): 채워짐

- `RELAY_RESULT=pass`다. 반송이 없고, 메일함 ①과 ②에 각각 받은편지함 도착이 있어 D-29 규칙을 채운다.
- **알려진 한계:** 메일함 ③은 SPF·DKIM·DMARC가 모두 `pass`인데도 스팸함으로 분류했다. 10-04 때와 같은 메일함이고, 이번 메일은 문의 답장 꼴이었다. 게이트 행에 이 한계를 함께 적었다.
- `requirements-completed: [SUP-05]`는 PLAN의 `requirements`와 같다(D-29 갈래).

## Task Commits

1. **Task 1: 재시험 판정과 `_dmarc` 검토 (tracer)**
   - `55d3fe1` (docs: 절차서 작업 6 _dmarc 줄에 DMARC 재검토 결과를 적음 (Phase 10 D-27), `DMARC_SHA`)
   - `512dee7` (docs(10-06): 릴레이 재시험 판정 모드와 초안 시험)
2. **Task 2: 사용자 재시험 (오케스트레이터와 사용자)**
   - 계획대로 따로 커밋하지 않았다. 기록은 Task 3의 기록 커밋에 담았다.
3. **Task 3: 결과 반영과 기록**
   - `bff6332` (docs: Apple 릴레이 재시험 통과를 절차서·체크리스트·요구사항에 반영 (SUP-05, D-29), `RELAY_SHA`)
   - `50cc886` (docs(10-06): Apple 릴레이 재시험 기록)

커밋마다 바로 앞에 `leaks`와 `bash scripts/check-site.sh`(종료 코드 0)를 보았다. `bff6332` 전에는 `relay`·`checklist`가 `NOTE … 건너뜀`(결과 커밋 전)과 함께 통과했고, `baseline`도 통과했다. `50cc886` 전 결과는 다음과 같다.
- `relay`: `RESULT pass relay bff633275d43`(음성 대조 둘 포함)
- `checklist`: `RESULT pass checklist 760688ab0670`(새 `RELAY_SHA`에 고정, 건너뜀 없음)
- `baseline`: `RESULT pass baseline 4b26d1566e12`
- `relay drafts`: `RESULT pass relay drafts`(양성 6·음성 15)
- `leaks`: `RESULT pass leaks HEAD`

## Files Created/Modified

- `.planning/phases/10-submission-readiness/10-verify.sh` - `relay drafts`, 재시험 라운드, baseline의 D-27, checklist의 `RELAY_SHA` 고정 조건 (Task 1)
- `.planning/phases/10-submission-readiness/10-EVIDENCE.md` - `## 10-06 Apple 릴레이 재시험` 절
- `.planning/baseline/USER-TASKS.md` - 작업 6 `_dmarc` 줄(Task 1), 작업 13 9번의 두 줄(Task 3)
- `.planning/baseline/CONSOLE-CHECKLIST.md` - Apple 게이트 행 한 줄의 두 칸
- `.planning/REQUIREMENTS.md` - SUP-05 두 줄

## Decisions Made

- D-29 갈래를 그대로 따랐다. 정해진 두 갈래 밖의 처리는 만들지 않았다.
- 결과 처리 줄에는 파일 이름과 릴레이 도메인을 적지 않았다. 「절차서 작업 13의 9번」, 「이 절」 같은 말로 가리켰다(`## 10-06` 절의 도메인 검사, D-31).
- 사용자 결정은 위 frontmatter `key-decisions`에 있다(iCloud+ 구독, 「묶음으로 읽음」, 시험 뒤 전달 대상 ②).

## Deviations from Plan

### Task 2에서 생긴 편차 (EVIDENCE 본문에 같은 내용이 있음)

**1. [Task 2 - 사용자 결정] 전달 대상을 바꾸려고 iCloud+를 구독함**
- **Issue:** 사용자의 Apple 계정에 iCloud+가 없어 「전달 대상」을 바꿀 수 없었다. Apple 지원 문서 105078은 전달 주소 변경을 iCloud+가 있을 때만 허용한다.
- **Fix:** 계획(D-28)대로 메일함을 바꿔 보내려고 사용자가 iCloud+를 구독했다. 오케스트레이터가 권고했고 사용자가 정했다. 시험 전 전달 대상은 ③으로 기록했다.
- **순서:** 전달 대상 메뉴는 가리기 주소 계정이 생긴 뒤에야 나타났다. 그래서 단계 3(계정 만들기)을 기본 전달 대상 읽기보다 먼저 했다.

**2. [Task 2 - 사용자 결정] 메일함 ①의 판정 낱말을 「묶음으로 읽음」**
- **Issue:** 메일함 ①은 판정을 여러 줄의 `Authentication-Results`로 나눠 붙인다. 맨 위 한 줄에는 `spf=`·`dkim=`이 없다. 계획의 글자 그대로의 규칙대로라면 여기서 멈춰야 했다.
- **Fix:** 사용자가 「묶음으로 읽음」(오케스트레이터 권고)을 골랐다. 받는 메일함이 같은 단계에서 붙인 줄들에서 첫 `spf=`와 From 도메인 서명의 `dkim=`을 읽었다. 결과는 `1:pass:pass`다.
- 메일함 ②·③은 맨 위 한 줄에서 계획의 규칙 그대로 읽었다.

**3. [Task 2 - 사용자 결정] 시험 뒤 전달 대상을 ②로 둠**
- 시험이 끝난 뒤 사용자가 전달 대상을 ②로 두었다. 시험 전의 ③으로 되돌리지 않았다. EVIDENCE에 기록했다.

**4. [Task 2 - 진행 방식] 오케스트레이터가 쓰기 창에 제목과 본문을 넣음**
- 오케스트레이터는 연결된 브라우저의 지원 메일함 쓰기 창에 제목과 본문만 넣었다. 보내는 사람·받는 사람 칸과 보내기는 사용자가 했다.

### Task 3

None - 계획대로 했다.

---

**Total deviations:** 4 (모두 Task 2, 사용자 결정 또는 진행 방식)
**Impact on plan:** 결과 계산(D-29)과 기록 꼴은 바뀌지 않았다. 편차 2는 메일함 ①에서 판정 낱말을 읽는 자리만 넓혔고, 읽은 낱말은 닫힌 목록의 값이다.

## Issues Encountered

- 메일함 ③이 인증이 모두 `pass`인 메일을 스팸함으로 분류했다(알려진 한계). 메일함 ②도 ARC `fail`이었지만 받은편지함에 넣었다. 그래서 ③의 분류는 그 메일함의 자체 판단으로 보인다(오케스트레이터 해석). 우리 쪽 DNS로 고칠 일로 보지 않았고, D-27대로 DNS는 그대로다.

## User Setup Required

None - 시험 계정은 앱 탈퇴로 정리했고, 콘솔과 DNS는 바꾸지 않았다.

## Next Phase Readiness

- 다음은 10-07(문서 고침과 푸시)이다.
- 이 계획의 커밋 넷과 메타데이터 커밋은 푸시하지 않았다. 푸시는 10-07에서 따로 승인받는다(D-33).
- 10-07도 SUP-05를 선언한다. 10-07을 마칠 때와 단계를 완료할 때는 10-07이 같은 판정(`relay`)을 맡는다.

## Self-Check: PASSED

- 파일: `10-verify.sh`, `10-EVIDENCE.md`, `USER-TASKS.md`, `CONSOLE-CHECKLIST.md`, `REQUIREMENTS.md`가 있고, 이 SUMMARY를 만들었다.
- 커밋: `55d3fe1`, `512dee7`, `bff6332`, `50cc886`가 HEAD의 조상이다.
- 점검: `relay`, `checklist`, `baseline`, `relay drafts`, `leaks`, `scripts/check-site.sh`가 통과한다.
