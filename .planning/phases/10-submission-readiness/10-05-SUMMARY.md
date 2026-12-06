---
phase: 10-submission-readiness
plan: 05
subsystem: infra
tags: [push-gate, same-output, check-live, live-verify, voiceover, verify-script]

requires:
  - phase: 10-submission-readiness
    provides: 10-01의 scripts/check-live.sh와 10-verify.sh 공통부·모드(leaks·livecheck·paths·docs), 10-02의 inventory·baseline, 10-03의 checklist와 체크리스트 「지금 열린 심사」 절, 10-04의 relay와 RELAY_SHA
provides:
  - 10-verify.sh 모드 same [대상] [기준], final [sha], live [sha]
  - 승인한 SHA 9707dea의 한 번 푸시와 라이브 확인 기록(EVIDENCE PUSH_BASE·PUSH_SHA·PUSH_APPROVED·LIVE)
  - EVIDENCE `## VoiceOver 확인 안내 (D-20)` 절(표 일곱, 순서, 세 칸 결과 꼴)
affects: ["10 단계 검증", "10 갭 계획 (SUP-05)", "콘솔·스토어 첫 제출"]

actuals:
  tokens: 3856
  tasks: 3
  commits: 2
plan_head_before: f622a8d593906b15d92fc8b114a5934746b5bd22
plan_head_after: deaefc615b6164a62c17d0010ee6fdcfd6add288

tech-stack:
  added: []
  patterns:
    - "출력이 그대로인 푸시는 원격 main과 푸시 후보를 각각 git archive로 꺼내 production 빌드한 두 출력의 diff -r가 빈 것으로 판정하고, 음성 대조(index.html 끝에 한 줄 더한 사본)로 판정이 살아 있는지 함께 본다"
    - "푸시 후보는 기록 커밋 하나로 만들고, 그 해시 줄(PUSH_SHA)은 커밋하지 않고 두었다가 푸시 뒤 기록 커밋에 함께 담는다"

key-files:
  created:
    - .planning/phases/10-submission-readiness/10-05-SUMMARY.md
  modified:
    - .planning/phases/10-submission-readiness/10-verify.sh
    - .planning/phases/10-submission-readiness/10-EVIDENCE.md

key-decisions:
  - "푸시 승인 (c): 사용자가 승인 화면(커밋 66개 목록, final·출력 동일 줄, 고정 예외 3줄, 공개될 글 전체 읽기 결과, 「내 의견」 권고)을 보고 「push (권고)」를 골랐다. 권고를 듣고 받아들인 답이다"
  - "같은 답으로 아직 어느 콘솔·스토어에도 심사를 내지 않았음을 확인했고, 이 푸시가 첫 제출보다 먼저다(D-26)"
  - "실기기 VoiceOver 확인은 단계 끝 UAT로 넘겼다(workflow.human_verify_mode=end-of-phase, D-20)"

patterns-established:
  - "푸시 뒤 기록 커밋은 로컬에만 두고, live를 다시 돌려 그 커밋까지 유출 점검에 들어가는지 본다"

requirements-completed: [SUBMIT-03, SITE-04]

coverage:
  - id: D1
    description: "푸시 후보 9707dea가 원격 main ead9cda와 production 빌드 출력이 바이트까지 같고(same), 허용 파일·pre-push·check-live blob·기록 커밋 trailer·앞 모드 일곱·열린 심사 없음·check-site를 통과했다(final)"
    requirement: "SUBMIT-03"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh final"
        status: pass
    human_judgment: false
  - id: D2
    description: "사용자가 승인한 전체 SHA 하나만 main에 한 번 푸시했고(pre-push 훅 check-site 통과), 원격 main이 그 SHA다"
    requirement: "SUBMIT-03"
    verification:
      - kind: other
        ref: "bash -c 'PUSH_APPROVED = PUSH_SHA = git ls-remote origin refs/heads/main, LIVE … pass' (Task 2 두 번째 verify)"
        status: pass
    human_judgment: false
  - id: D3
    description: "푸시한 커밋으로 URL 대장 라이브 행 10개가 리디렉션 없이 200, 여섯 경로 제목 같음, 올리지 않는 파일 11개 404이고, 기존 세 경로가 마일스톤 시작 커밋과 같다"
    requirement: "SITE-04"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh live"
        status: pass
    human_judgment: false
  - id: D4
    description: "EVIDENCE에 실기기 iPhone Safari VoiceOver 확인 안내(표 일곱의 aria-label 이름, 순서, 세 칸 결과 꼴)가 있다"
    verification:
      - kind: other
        ref: "Task 3 두 번째 verify (안내 절·표 이름·EVIDENCE 하나만 든 기록 커밋)"
        status: pass
    human_judgment: true
    rationale: "안내가 있는지는 점검이 보지만, VoiceOver가 표 이름을 읽고 표 안에서만 가로로 밀리며 다음 요소로 넘어가는지는 실기기에서 사람만 확인할 수 있다(D-20, 단계 끝 UAT)"

duration: 약 29분 (Wave 5 시작 기록 17:07 KST부터 Task 3 live 재확인까지, Task 2의 사용자 승인 포함)
completed: 2026-12-06
status: complete
---

# Phase 10 Plan 05: 푸시 전 최종 점검·한 번 푸시·라이브 확인 Summary

**`same`·`final`·`live` 모드를 더해 푸시 후보 `9707dea`가 원격 main과 출력이 바이트까지 같고 모든 앞 점검을 통과함을 보였고, 사용자 승인 뒤 그 SHA 하나만 한 번 푸시했다. 라이브는 `check-live: 통과 (커밋 9707deab3748, URL 10개, 404 11개)`와 세 경로 대조 통과로 성공 기준 3을 푸시한 커밋에서 확인했다. 실기기 VoiceOver 확인 안내(표 일곱)를 남겨 단계 끝 UAT로 넘겼다.**

## Performance

- **Duration:** 약 29분 (Task 2의 사용자 승인 포함)
- **Started:** 2026-12-06T08:07:57Z (Wave 5 실행 시작 기록 커밋 `f622a8d`)
- **Completed:** 2026-12-06T08:36:18Z
- **Tasks:** 3 (Task 1 실행자, Task 2 오케스트레이터, Task 3 이어받은 실행자)
- **Files modified:** 2 (+ 이 SUMMARY)

## Accomplishments

- `same [대상] [기준]`: 두 커밋을 `git archive`로 꺼내 production 빌드하고 두 출력 폴더의 `diff -r`가 빈 것을 본다. 다르면 파일 이름만 찍는다. 음성 대조로 대상 출력 사본의 `index.html` 끝에 한 줄을 더하면 `index.html` 하나만 다르다고 나온다.
- `final [sha]`: 원격 main·조상 관계, `.planning/` 밖 허용 다섯 파일과 반드시 바뀔 셋, `.githooks/pre-push` 그대로, `scripts/check-live.sh`가 `TOOL_SHA`의 것과 같음, 기록 커밋 여섯과 푸시 후보의 trailer, 출력 동일, 앞 모드 일곱, 체크리스트 「지금 열린 심사」 표 데이터 행 0, `scripts/check-site.sh <sha>`를 본다. 공개될 커밋 목록과 고정 예외 줄을 찍는다.
- `live [sha]`: 원격 main이 sha인지 보고 `scripts/check-live.sh`의 종료 코드를 그대로 쓴다(3이면 시간 초과). 통과하면 `paths`를 다시 돈다.
- 푸시: 2026-12-06 17:30:09 KST에 `ead9cda..9707dea` 한 번, pre-push 훅의 `check-site: 통과 (커밋 9707deab3748, jekyll 3.10.0)`. 원격 main은 지금도 `9707deab3748a39c71208ab1a8924eb50b5eac68`이다.
- 라이브 첫 확인(17:30:17~17:31:03 KST, 종료 코드 0): `check-live: 통과 (커밋 9707deab3748, URL 10개, 404 11개)`, `paths` 「세 경로가 마일스톤 시작 커밋과 같다 (3530c42e0e97, 세 파일, 지우거나 옮긴 커밋 0)」, `RESULT pass live 9707deab3748a39c71208ab1a8924eb50b5eac68`. EVIDENCE `LIVE=2026-12-06 17:31 KST pass`.
- 라이브 두 번째 확인(Task 3 기록 커밋 뒤, 17:35 KST쯤, 종료 코드 0): 같은 check-live 통과 줄과 세 경로 대조, 유출 점검은 원격 main 뒤 커밋 1개에서 0건, `RESULT pass live 9707deab3748a39c71208ab1a8924eb50b5eac68`.
- VoiceOver 안내(D-20): 라이브 원본 HTML의 `aria-label`을 다시 읽어 처리방침 표 여섯(「처리하는 개인정보 항목과 처리 근거」, 「로그인 제공자별로 받는 정보」, 「개인정보의 보유 기간」, 「개인정보 처리의 위탁」, 「개인정보의 국외 이전」, 「2026년 12월 5일 개정 전·후 비교」)과 삭제 안내 표 하나(「탈퇴 뒤 남는 데이터」)를 적었다. 계획의 일곱과 수가 같다.

## User Decision (Task 2, 푸시 승인 (c))

- 묻기 전에 `final`을 다시 돌려 통과했고, 공개될 커밋의 추가 글과 메시지를 모두 읽어 공통 규칙 2의 것이 0건임을 확인했다(고정 예외 3줄은 이미 공개된 글자라는 사실과 함께 보임).
- 오케스트레이터는 사실(커밋 66개 목록, `RESULT pass final`과 「OK 출력 동일」 줄, `.planning/` 밖 바뀐 파일, 고정 예외, 처음 공개되는 글 가운데 짚을 것)과 「내 의견」(그대로 푸시하고, 짚은 문서 고침은 단계 검증 뒤 갭 계획에서)을 나눠 보였다.
- 사용자는 **「push (권고)」**를 골랐다. 권고를 듣고 받아들인 답이다. 같은 답으로 아직 어느 콘솔·스토어에도 심사를 내지 않았음을 확인했다(D-26: 이 푸시가 첫 제출보다 먼저).
- 승인 뒤 `final`을 한 번 더 통과시키고 `core.hooksPath`가 `.githooks`인 것을 본 다음 승인한 SHA 하나만 푸시했다.

## Task Commits

1. **Task 1: 푸시 후보 한 줄기 (same → final → 후보 SHA 기록)** - `9707dea` (docs(10-05): 푸시 전 점검 모드와 기록) — 이 커밋이 `PUSH_SHA`이고 푸시됐다
2. **Task 2 (오케스트레이터): 푸시 SHA 승인 (c), 푸시 한 번, 라이브 확인** - 커밋 없음. EVIDENCE 줄만 더했고 Task 3 커밋에 담았다
3. **Task 3: VoiceOver 확인 안내와 라이브 기록** - `deaefc6` (docs(10-05): 푸시 뒤 라이브 확인과 VoiceOver 안내 기록) — EVIDENCE 하나만, 로컬에만 있음

커밋마다 바로 앞에 `bash scripts/check-site.sh` 종료 코드 0을 보았다. Task 3 커밋 전에 작업 트리로 `leaks`(`RESULT pass leaks HEAD`)를 먼저 돌렸다.

## Files Created/Modified

- `.planning/phases/10-submission-readiness/10-verify.sh` - 모드 `same`·`final`·`live`, 사용법 줄과 머리 주석에 새 모드 (Task 1)
- `.planning/phases/10-submission-readiness/10-EVIDENCE.md` - `## 10-05 푸시와 라이브` 절(`PUSH_BASE`·`PUSH_SHA`·`PUSH_APPROVED`·`LIVE`, 승인 과정, 푸시와 라이브)과 `## VoiceOver 확인 안내 (D-20)` 절

## Decisions Made

- 위 「User Decision」: 승인한 전체 SHA를 한 번 푸시했다.
- VoiceOver 안내의 결과 칸은 비워 두고 단계 끝 UAT에서 채운다. 처리방침 마지막 표의 이름은 다음 개정 때 바뀌므로 「라이브 `9707dea` 기준」이라고 적었다.

## Deviations from Plan

### Task 1의 구현 선택 (계획 글에 정하지 않은 자리, `9707dea`에서 확인함)

**1. [구현 선택] 모드 함수 이름을 `samemode`로 둠**
- **Issue:** 공통부에 이미 `same` 함수(두 파일을 `cmp`로 바이트 비교)가 있어 모드 이름과 같은 함수를 새로 둘 수 없다.
- **Fix:** 모드 `same`은 함수 `samemode <대상> <기준>`이 맡고, `final`도 이 함수를 부른다. 앞 공통부는 고치지 않았다.

**2. [구현 선택] `final`이 앞 모드 일곱을 따로 된 프로세스로 돎**
- **Issue:** 앞 모드는 한 프로세스의 전역 상태(`ERR`, 임시 폴더, 끝의 `RESULT` 줄)를 쓴다.
- **Fix:** `bash 10-verify.sh <모드>`를 모드마다 따로 돌려 종료 코드와 출력으로 판정한다.

**3. [구현 선택] 허용 파일은 두 커밋 차이로 판정**
- **Issue:** 계획은 「B..sha에서 바뀐 파일」이라고만 적었다. 커밋마다 모은 목록은 중간에 바뀌었다가 되돌아온 파일도 담는다.
- **Fix:** 허용·필수 판정은 `git diff B sha`(두 커밋 차이)로 하고, 커밋마다 모은 목록에만 있는 파일은 `NOTE`로 찍기만 한다.

**4. [구현 선택] 푸시 후보 커밋에도 trailer 한 줄을 요구**
- **Issue:** 계획은 기록 커밋 여섯의 trailer만 요구했다.
- **Fix:** 이 계획의 기록 커밋(푸시 후보)도 같은 기록 커밋이라 trailer 한 줄을 함께 요구한다. 그 밖의 커밋은 trailer가 없으면 해시와 제목만 찍는다(계획대로).

**5. [구현 선택] `same` 음성 대조 방식**
- **Fix:** 대상 출력 사본의 `index.html` 끝에 한 줄을 더한 뒤, 같은 비교(기준 대 사본)가 「`index.html` 하나만 다름」을 내는지 본다. 다른 파일 수가 1이 아니면 실패다.

**6. [구현 선택] 「지금 열린 심사」 표에도 음성 대조를 더함**
- **Fix:** 표 구분 줄 아래에 데이터 행 하나를 더한 사본을 1행으로 세는지 본다(계획에는 음성 대조가 적혀 있지 않았다). 판정 함수가 표를 못 읽어 늘 0을 내는 경우를 막는다.

**7. [구현 선택] 사용법 줄은 한 줄만 바꿈**
- **Fix:** `usage`의 한 줄에 `same [대상] [기준] | final [sha] | live [sha]`를 더했고, 앞 모드의 분기와 공통부는 고치지 않았다(공통 규칙 5).

---

**Total deviations:** 7 (모두 Task 1의 구현 선택. 자동 고침 0건)
**Impact on plan:** 판정 범위를 넓히거나 좁히지 않았다. 4·6은 점검을 더 엄하게 했고, 1·2·3·5·7은 계획이 정하지 않은 자리를 채운 것이다. Task 3에는 편차가 없다. 표 수는 계획대로 일곱이다.

## Issues Encountered

- `live`의 빌드 대기와 시간 초과 경로(종료 코드 3)는 이번에 실제로 타지 않았다. 두 번 모두 시간 초과 없이 통과했다(첫 실행 46초).

## User Setup Required

None - 콘솔 작업은 없다. 실기기 VoiceOver 확인은 단계 끝 UAT에서 사용자가 한다.

## 다음 단계로 넘길 것 (단계 검증 뒤 갭 계획 후보)

1. **SUP-05 미충족:** 릴레이 답장이 스팸함에 왔다(`RELAY_RESULT=spam`). 원인 조사와 재시험, 절차서 작업 13 9번의 「Phase 10에서 정한다」 줄 정리가 남았다.
2. **10-04-SUMMARY 「Issues Encountered」:** Apple ID 사정 문장이 사용자 말 꼴이 아니라 단정으로 남아 있다(EVIDENCE는 `e0b6688`에서 사용자 말 그대로 고쳤음).
3. **Play 기본 스토어 등록정보 상태가 문서끼리 다르다:** `09-UAT.md`·`PROJECT.md`·10-CONTEXT는 「초안 있음」, 콘솔을 읽은 체크리스트·EVIDENCE는 「만들지 않음」이다.
4. **URL 대장 「도메인만 등록하는 칸」:** 「카카오 — Web 플랫폼 사이트 도메인」은 지금 콘솔에 없는 옛 칸 이름이다(체크리스트가 설명함).
5. **`phone` 출력 변경:** 첫 제출 전에 Play 공개 전화에 맞춘 `phone` 값 커밋(사이트 출력이 바뀜)과 그 라이브 확인이 따로 있어야 한다(체크리스트 「남은 제출」 머리의 순서).
6. **실기기 VoiceOver 확인:** EVIDENCE `## VoiceOver 확인 안내 (D-20)`의 표 일곱을 단계 끝 UAT에서 확인한다.

## Next Phase Readiness

- Phase 10의 계획 다섯이 모두 끝났다. 다음은 단계 검증(`/gsd-verify-work 10` 또는 execute-phase의 검증)이고, 위 1~6은 그 뒤 `/gsd-plan-phase 10 --gaps` 후보다.
- 원격 main은 승인한 `9707dea` 그대로이고, `deaefc6`과 이 SUMMARY·상태 커밋은 로컬에만 있다(다음 푸시 때 공개). 콘솔·스토어 첫 제출은 이 푸시 뒤에 할 수 있다(D-26). 단, 위 5번의 `phone` 커밋은 첫 제출 전에 따로 올린다.

## Self-Check: PASSED

- 파일: `10-verify.sh`, `10-EVIDENCE.md`가 있고, 이 SUMMARY를 만들었다.
- 커밋: `9707deab3748a39c71208ab1a8924eb50b5eac68`, `deaefc615b6164a62c17d0010ee6fdcfd6add288`이 HEAD의 조상이다.
- 점검: Task 3 precondition(승인 기록·원격 main·LIVE) 통과, 기록 커밋 뒤 `live` 통과(`RESULT pass live 9707deab3748a39c71208ab1a8924eb50b5eac68`), Task 3 두 번째 verify 통과, `git ls-remote`의 원격 main이 `9707deab3748a39c71208ab1a8924eb50b5eac68`.
