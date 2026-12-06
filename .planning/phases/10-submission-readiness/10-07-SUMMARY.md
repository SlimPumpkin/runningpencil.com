---
phase: 10-submission-readiness
plan: 07
subsystem: docs
tags: [gap-closure, push, live-check, verify-script, d-32, sup-05]

requires:
  - phase: 10-submission-readiness
    provides: 10-06의 재시험 기록(`DMARC_SHA`·`RELAY_SHA`, RELAY_RESULT=pass)과 SUP-05 Complete, 10-05의 푸시(`PUSH_BASE`)와 `final`·`live` 모드, 10-VERIFICATION의 기타 경고(D-32 1~3)
provides:
  - 10-verify.sh `final`의 푸시 라운드(EVIDENCE `PUSH_ROUND`). gap 라운드는 `.planning/` 밖 변경 0(음성 대조 하나)과 기록 커밋 `DMARC_SHA`·`RELAY_SHA`로 판정
  - D-32 문서 어긋남 셋 고침(10-04 요약의 Apple ID 문장, URL 대장의 카카오 칸 이름, Play 기본 스토어 등록정보 상태)
  - 두 번째 푸시 한 번(`9707dea..0287ffa`, 커밋 28개)과 라이브 확인(EVIDENCE `## 10-07 두 번째 푸시와 라이브`, `LIVE=2026-12-07 00:14 KST pass`)
affects: [phase-10-verification, milestone-audit]

actuals:
  tokens: 1922
  tasks: 3
  commits: 4
plan_head_before: b3533de2eda99cb4fd6d4ae56691daa65f476c27
plan_head_after: eb0f248a0ec69e2344fdf1a150bee7e71d0f1648

tech-stack:
  added: []
  patterns:
    - "점검 모드에 라운드 값을 두고(EVIDENCE `PUSH_ROUND`), 비었거나 앞 라운드 값이면 앞 판정을 그대로, 새 값이면 새 판정을, 모르는 값이면 도구 오류(2)로 낸다"
    - "앞 단계 기록은 원래 관찰 글을 그대로 두고 「바로잡음 (날짜, 근거)」만 붙인다"

key-files:
  created:
    - .planning/phases/10-submission-readiness/10-07-SUMMARY.md
  modified:
    - .planning/phases/10-submission-readiness/10-verify.sh
    - .planning/phases/10-submission-readiness/10-EVIDENCE.md
    - .planning/phases/10-submission-readiness/10-04-SUMMARY.md
    - .planning/baseline/URLS.md
    - .planning/PROJECT.md
    - .planning/phases/10-submission-readiness/10-CONTEXT.md
    - .planning/STATE.md
    - .planning/phases/09-english-names-on-korean-pages/09-UAT.md
    - .planning/phases/09-english-names-on-korean-pages/09-VERIFICATION.md

key-decisions:
  - "공개 범위 읽기에서 10-06 기록 두 곳에 D-31에 걸리는 글이 있어 묻기 전에 멈췄고, 사용자가 「두 곳만 다시 써서 뺌」(오케스트레이터 권고)을 골라 푸시하지 않은 커밋 여섯을 같은 변환으로 다시 만들었다(공통 규칙 3의 예외, 사용자 승인)"
  - "사용자가 푸시 승인 (c)에서 「push (권고)」를 골라 0287ffa 하나만 한 번 푸시했다(2026-12-07 00:13:58 KST, 아직 어느 콘솔·스토어에도 심사를 내지 않음, D-26). live 통과(URL 10개 200, 404 11개, 세 경로 같음)"

patterns-established:
  - "푸시하지 않은 커밋을 다시 써야 할 때는 사용자 승인을 받고, 바뀐 것이 대상 글과 해시 참조뿐인지 `git range-diff`로 확인한다"

requirements-completed: [SUP-05]

coverage:
  - id: D1
    description: "10-04 요약의 Apple ID 문장이 사용자 말·오케스트레이터 설명·직접 보지 않은 것으로 나뉘고, URL 대장의 카카오 칸 이름이 지금 콘솔 이름(옛 이름은 괄호)이며 고친 대장으로 check-live가 통과한다 (D-32 1·3)"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh final"
        status: pass
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh live"
        status: pass
    human_judgment: false
  - id: D2
    description: "`final`의 gap 라운드가 `.planning/` 밖 변경 0(음성 대조 하나)과 기록 커밋 DMARC_SHA·RELAY_SHA로 푸시 후보를 판정한다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh final"
        status: pass
    human_judgment: false
  - id: D3
    description: "Play 기본 스토어 등록정보 상태가 콘솔 읽기 기준(아직 만들지 않음)으로 맞춰졌고, 09-UAT·09-VERIFICATION은 원래 글에 바로잡음만 붙었다 (D-32 2)"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh final"
        status: pass
    human_judgment: true
    rationale: "콘솔 상태 자체는 10-03의 콘솔 읽기 관찰이고, 점검은 문서 글과 출력 동일만 본다"
  - id: D4
    description: "공개 범위(커밋 28개)를 사람이 모두 읽고 승인한 SHA 하나만 한 번 푸시했으며, 라이브의 대장 URL 전체와 세 경로 대조가 그 커밋으로 통과했다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh live"
        status: pass
    human_judgment: true
    rationale: "공개될 글의 사람 읽기, 비공개 이름 셈 결과의 뜻 판정, 푸시 승인은 사람(오케스트레이터·검토 에이전트·사용자)의 판단이다"
  - id: D5
    description: "계획을 마친 뒤에도 SUP-05가 10-06의 결과 갈래(D-29)대로 체크 표시·Complete다"
    requirement: "SUP-05"
    verification:
      - kind: integration
        ref: "bash .planning/phases/10-submission-readiness/10-verify.sh relay"
        status: pass
    human_judgment: false

duration: 약 37분 (Wave 7 시작 기록 커밋 23:43 KST부터 이 SUMMARY까지, Task 3의 승인·푸시·라이브 확인 포함)
completed: 2026-12-07
status: complete
---

# Phase 10 Plan 07: 문서 어긋남 고침과 두 번째 푸시 Summary

**`10-verify.sh final`에 푸시 라운드(gap: `.planning/` 밖 변경 0, 기록 커밋 DMARC_SHA·RELAY_SHA)를 더하고, D-32의 문서 어긋남 셋(10-04 요약의 Apple ID 문장, URL 대장의 카카오 칸 이름, Play 기본 스토어 등록정보 상태)을 고쳤다. 공개 범위를 모두 읽고 10-06 기록 두 곳을 사용자 승인으로 다시 써서 뺀 뒤, 승인한 `0287ffa` 하나를 한 번 푸시했고 라이브 확인이 통과했다.**

## Performance

- **Duration:** 약 37분 (Task 3의 공개 범위 읽기·승인·푸시·라이브 확인 포함)
- **Started:** 2026-12-06T14:43:19Z (Wave 7 시작 기록 커밋 `b3533de` 뒤)
- **Completed:** 2026-12-06T15:19:11Z (2026-12-07 00:19 KST)
- **Tasks:** 3
- **Files modified:** 9 (+ 이 SUMMARY)

## Accomplishments

- Task 1 (tracer): D-32 1·3을 `c517797`로 고쳤다. 10-04 요약 「Issues Encountered」의 Apple ID 문장을 사용자 말, 오케스트레이터 설명, 직접 보지 않은 것으로 나눠 EVIDENCE `e0b6688`과 같은 꼴로 바꿨다. URL 대장 「도메인만 등록하는 칸」의 카카오 칸 이름을 지금 콘솔 이름(JavaScript 키의 JavaScript SDK 도메인)으로 바꾸고, 지금은 등록하지 않는다는 것과 옛 이름을 괄호에 두었다. 고친 대장으로 돌린 `scripts/check-live.sh`가 원격 main 기준으로 통과했다. 이어 `ce9f805`에서 `final`에 푸시 라운드를 더하고 EVIDENCE `## 10-07` 절에 `PUSH_ROUND=gap`과 `PUSH_BASE`를 적었다.
- Task 2: D-32 2를 `0287ffa`로 고쳤다. `PROJECT.md` 검증 목록 줄, 10-CONTEXT 「전제가 바뀐 점」 표, `STATE.md`의 Phase 9 후속 줄을 「아직 만들지 않음」(2026-12-06 Phase 10 콘솔 읽기)으로 바꿨다. `09-UAT.md` 2번 note와 `09-VERIFICATION.md`에는 원래 관찰 글을 그대로 두고 「바로잡음 (2026-12-06, Phase 10 D-32)」을 붙였다. 고친 줄은 `.claude/CLAUDE.md` 생성 구간 밖이라 다시 만들 일이 없었다. 이 커밋이 푸시 후보다.
- Task 3 (오케스트레이터): 공개 범위 `9707dea..0287ffa`(커밋 28개)를 모두 읽었다. 검토 에이전트가 앞 25개 커밋의 추가 줄 1,912줄(기계 셈과 같음)과 메시지를, 오케스트레이터가 10-07 커밋 셋의 38줄을 읽었다. 사실값·식별자·계정·릴레이 주소·머리 원문·DKIM 값·로컬 경로는 0건이었다. 사용자 승인(「push (권고)」) 뒤 `final`을 다시 통과시키고, 2026-12-07 00:13:58 KST에 `git push origin 0287ffa…:refs/heads/main`을 한 번 했다(pre-push 훅의 check-site 통과). `live`가 통과했고 기록 커밋 `eb0f248` 뒤 `live`를 한 번 더 돌려 다시 통과했다.

## 성공 기준 5 (SUP-05): 채워짐 (10-06의 D-29 갈래)

- 10-06의 `RELAY_RESULT=pass`(D-29 갈래)라 `.planning/REQUIREMENTS.md`의 SUP-05는 이미 체크 표시·`Complete`였다. 이 계획은 그 표시를 바꾸지 않았다.
- `requirements-completed: [SUP-05]`는 PLAN의 `requirements`와 같다(D-29 갈래). D-30 갈래였다면 `[]`로 적어 execute-plan.md `create_summary`의 「그대로 옮김」과 달라졌겠지만, 이번에는 그 경우가 아니다.
- 계획을 마친 뒤 `update_requirements`가 SUP-05에 돌아도 바뀌는 것이 없는 것이 기대값이고, 메타데이터 커밋 뒤 `relay`가 이를 확인한다(「계획을 마친 뒤」 1·2).

## Task Commits

1. **Task 1: 문서 어긋남 둘과 두 번째 푸시 점검 라운드 (tracer)**
   - `c517797` (docs: 10-04 요약의 Apple ID 문장과 URL 대장의 카카오 칸 이름을 바로잡음 (Phase 10 D-32))
   - `ce9f805` (docs(10-07): 두 번째 푸시 점검 라운드와 기록)
2. **Task 2: Play 기본 스토어 등록정보 상태 맞춤 (푸시 후보)**
   - `0287ffa` (docs: Play 기본 스토어 등록정보 상태를 콘솔 읽기 기준으로 맞춤 (Phase 10 D-32))
3. **Task 3: 푸시 SHA 승인 (c), 푸시 한 번, 라이브 확인과 기록 (오케스트레이터)**
   - `eb0f248` (docs(10-07): 두 번째 푸시 뒤 라이브 확인 기록)

위 해시는 Task 3의 다시 쓰기 뒤의 해시다(아래 Deviations 1). 원격 main은 `0287ffa`이고, `eb0f248`과 이 계획의 메타데이터 커밋은 로컬에만 있다.

라이브 확인 결과:
- 푸시: `9707dea..0287ffa`, pre-push 훅 `check-site: 통과 (커밋 0287ffa1d9c7, jekyll 3.10.0)`
- `live`: `check-live: 통과 (커밋 0287ffa1d9c7, URL 10개, 404 11개)`, `paths` 「세 경로가 마일스톤 시작 커밋과 같다」, 시간 초과 없음
- Task 3 verify 두 명령 모두 종료 코드 0

## Files Created/Modified

- `.planning/phases/10-submission-readiness/10-verify.sh` - `finalmode`의 푸시 라운드(`PUSH_ROUND`), `FNRECGAP`, `fngapn`, 머리 주석의 10-07 예외 한 줄 (Task 1)
- `.planning/phases/10-submission-readiness/10-EVIDENCE.md` - `## 10-07 두 번째 푸시와 라이브` 절(Task 1·3)
- `.planning/phases/10-submission-readiness/10-04-SUMMARY.md` - Issues Encountered의 Apple ID 문장 (D-32 1)
- `.planning/baseline/URLS.md` - 「도메인만 등록하는 칸」의 카카오 칸 이름 (D-32 3)
- `.planning/PROJECT.md` - 검증 목록 Phase 9 줄 (D-32 2)
- `.planning/phases/10-submission-readiness/10-CONTEXT.md` - 「전제가 바뀐 점」 표의 Google Play Console 행 (D-32 2)
- `.planning/STATE.md` - Phase 9 후속 줄 (D-32 2)
- `.planning/phases/09-english-names-on-korean-pages/09-UAT.md` - 2번 note 끝에 바로잡음 (D-32 2)
- `.planning/phases/09-english-names-on-korean-pages/09-VERIFICATION.md` - 바로잡음 문단 (D-32 2)

## Decisions Made

- D-32 3의 칸 이름은 계획대로 「JavaScript 키의 JavaScript SDK 도메인」으로 하고 옛 이름은 괄호에만 남겼다. 체크리스트는 `CHECKLIST_SHA`에 고정돼 고치지 않았다(아래 「알려 둘 것」 3).
- 사용자 결정 둘은 위 frontmatter `key-decisions`에 있다(다시 쓰기, 푸시 승인).

## Deviations from Plan

### Task 3에서 생긴 편차

**1. [Task 3 - 사용자 결정] 공개 범위의 D-31에 걸리는 글 두 곳을 다시 써서 뺌**
- **Found during:** Task 3 「묻기 전에」의 공개 범위 읽기
- **Issue:** 10-06 기록 두 곳에 D-31에 걸리는 글이 있었다. 계획대로 묻기 전에 멈추고 알렸다.
- **Fix:** 사용자가 「두 곳만 다시 써서 뺌」(오케스트레이터 권고)을 골랐다. 푸시하지 않은 커밋 여섯(10-06 재시험 기록 커밋부터 첫 푸시 후보까지)을 같은 변환으로 다시 만들었다. 바뀐 것은 그 두 문장과 다시 만든 커밋을 가리키는 해시 참조(10-06-SUMMARY 넷, STATE의 `state_head`, EVIDENCE의 D-32 1·3 커밋)뿐이다. 메시지와 작성자는 그대로다(`git range-diff`로 확인). `DMARC_SHA`·`RELAY_SHA`는 바뀌지 않았다.
- **결과:** 다시 만든 후보로 `final`이 통과한 뒤 승인을 물었다. 이 SUMMARY의 Task 1·2 해시는 다시 만든 뒤의 해시다.

**2. [공통 규칙 3의 예외] amend·rebase 금지의 예외 둘**
- (1) 위 다시 쓰기(사용자 승인).
- (2) 오케스트레이터가 Wave 7 시작 기록 커밋(`b3533de`)을 만든 직후, 제목과 본문 사이 빈 줄만 고친 amend 한 번.

**3. [Task 3 - D-31 확인] 비공개 이름 셈**
- 비공개 메모의 이름마다 공개 범위의 추가 줄과 메시지에서 셌다. 받는 메일함이나 봉투 발신 도메인을 가리키는 줄은 0이었다. 다른 뜻의 출현은 승인 메시지에만 개수와 뜻으로 보였다(이름과 뜻은 여기에 적지 않음).

### Task 1·2에서 처음 실행자가 알린 점 (계획과 다른 점)

**4. 머리 주석의 「출력 첫 줄」 표현**
- `10-verify.sh` 머리 주석의 「출력 첫 줄은 「OK 푸시 라운드: …」」는 `finalmode` 출력의 첫 줄이라는 뜻이다. `final` 전체 출력에서는 그 앞에 `leaks`의 세 줄이 나온다.

**5. 실행하지 않고 코드로만 확인한 갈래**
- 라운드 값이 비었거나 `10-05`인 갈래와 모르는 값(도구 오류 2) 갈래는 실행하지 않고 코드로만 확인했다. 10-05 갈래의 판정 코드는 그대로 `else` 안으로 옮겼고, 기록 커밋 수는 `${#fnks[@]}`로 센다(값은 그대로 6).

**6. 같은 함수로 판정과 음성 대조**
- gap 판정과 음성 대조가 같은 함수 `fngapn`을 쓰고, gap 라운드의 기록 커밋은 상수 배열 `FNRECGAP=(DMARC_SHA RELAY_SHA)`다.

---

**Total deviations:** 6 (Task 3의 사용자 결정 하나와 규칙 예외·확인 기록, Task 1의 구현 세부 셋)
**Impact on plan:** 푸시 후보의 내용은 두 문장과 해시 참조만 달라졌고, 판정(`final`·`live`)과 SUP-05 갈래는 바뀌지 않았다. Task 2에서 `STATE.md`를 빼지 않았으므로 「계획을 마친 뒤」 4는 할 일이 없다.

## Issues Encountered

- 공개 범위 읽기에서 D-31에 걸리는 글 두 곳을 찾았다(위 Deviations 1). 사용자 결정으로 다시 써서 뺀 뒤 진행했다.

## 알려 둘 것

1. 체크리스트 카카오 절 「앱 대표 도메인」 행이 사이트 정본을 URL 대장 「도메인만 등록하는 칸」으로 가리키지만, 그 칸은 `https://` 주소 꼴로 등록돼 있어 대장 표의 「스킴 없음」 설명과 맞지 않는다. 이 계획 범위 밖이라 고치지 않았다.
2. `STATE.md`의 Phase 9 UAT 결정 기록 줄(계획할 때 418행)은 그때의 기록으로 두었다.
3. 체크리스트 카카오 절 「Web 플랫폼 사이트 도메인」 행의 마지막 칸이 「옛 콘솔 이름」이라고 인용한 대장 줄 글(카카오와 옛 이름을 이은 글)은 D-32 3 뒤 대장에 그대로는 없다. 옛 이름은 괄호에만 남는다. 체크리스트는 `CHECKLIST_SHA`에 고정돼 이 계획에서 고치지 않았다. 다음에 체크리스트를 고치는 일에서 그 인용을 맞춘다.
4. 10-VALIDATION.md에 10-06·10-07 행이 없다. 실행 뒤 `/gsd-validate-phase 10`으로 더한다.

## User Setup Required

None - 콘솔·스토어·DNS는 바꾸지 않았다.

## 다음 단계로 넘길 것

**단계 완료의 위험 (계획 `<output>` 그대로):**

단계 완료(gsd-core `phase.complete`)는 단계 검증이 통과로 끝났을 때만 돈다(`/gsd-execute-phase`의 검증이 passed일 때, 또는 사람 확인 항목이 있어 `/gsd-verify-work 10`이 UAT를 통과시킨 뒤의 자동 전환). 돌면 ROADMAP Phase 10의 Requirements 줄에 적힌 ID마다 `.planning/REQUIREMENTS.md`의 두 곳, 체크 줄(`- [ ] **ID**:` → `- [x] **ID**:`)과 추적 표 행의 상태(`Pending`·`In Progress`·`Gaps Found` → `Complete`)를 바꾼다. SUP-05가 그 줄에 있으므로 D-30 갈래이면 SUP-05의 두 줄이 체크 표시·`Complete`가 된다. 검증이 gaps_found이면 `phase.complete`는 돌지 않고 `requirements.revert-phase`가 이 단계 ID 가운데 `Complete`인 것만 체크 없음과 `Gaps Found`로 되돌린다(`Pending`이 아니고, 체크 없음·`Pending`인 SUP-05는 건드리지 않는다). 그래서 D-30 갈래이면 되돌림은 아래처럼 직접 한다. 단계를 완료한 바로 뒤에 `bash .planning/phases/10-submission-readiness/10-verify.sh relay`를 돌리고, 종료 코드 1이고 FAIL 줄이 SUP-05 판정이면 `.planning/REQUIREMENTS.md`의 SUP-05 두 줄만 체크 없음(`- [ ] **SUP-05**:`)과 추적 표 `Pending`으로 되돌려 `leaks`·`bash scripts/check-site.sh`를 통과시킨 뒤 그 파일 하나만 `docs:` 커밋으로 남기고 `relay`를 다시 돌린다(D-30, 마일스톤 감사로 넘김). 추적 표 칸을 Pending 밖의 낱말로 바꿔 피하지 않는다(D-30이 Pending으로 정함).

이번 결과는 D-29 갈래라 SUP-05가 체크 표시·`Complete`인 것이 맞다. 단계 완료 뒤에도 `relay`를 돌려 종료 코드 0을 보는 것으로 충분하고, 위 되돌림은 D-30 갈래일 때만 쓴다.

**그 밖에 남은 일:**

- 단계 검증: Phase 10의 계획 7/7이 끝났다. 다음은 오케스트레이터의 단계 검증이고, 단계 완료(`phase.complete`)는 그 뒤의 일이다.
- `/gsd-verify-work 10`: 단계 검증의 사람 확인 항목(실기기 VoiceOver 확인 등)을 UAT로 본다.
- `/gsd-validate-phase 10`: 10-VALIDATION.md에 10-06·10-07 행을 더한다(「알려 둘 것」 4).
- 10-REVIEW의 WR·IN 13건: `/gsd-quick`으로 처리한다.
- 콘솔·스토어 첫 제출 전 `phone` 커밋: 어느 심사든 내기 전에 따로 된 커밋으로 한다(D-32, 이 계획 밖).
- 이 계획의 기록 커밋 `eb0f248`과 메타데이터 커밋은 푸시하지 않았다. 다음 푸시 때 공개될 글을 다시 모두 읽는다.

## Self-Check: PASSED

- 파일: `10-verify.sh`, `10-EVIDENCE.md`, `10-04-SUMMARY.md`, `URLS.md`, `PROJECT.md`, `10-CONTEXT.md`, `STATE.md`, `09-UAT.md`, `09-VERIFICATION.md`가 있고, 이 SUMMARY를 만들었다.
- 커밋: `c517797`, `ce9f805`, `0287ffa`, `eb0f248`이 HEAD의 조상이다.
- 원격 main은 `0287ffa`(`git ls-remote`)이고, 이 계획에서 푸시는 한 번뿐이다.
