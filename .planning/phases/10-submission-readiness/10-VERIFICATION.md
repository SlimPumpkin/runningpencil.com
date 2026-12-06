---
phase: 10-submission-readiness
verified: 2026-12-06T09:07:42Z
status: gaps_found
score: 30/33 must-haves verified
covered_files:
  - ".claude/CLAUDE.md"
  - ".planning/ROADMAP.md"
  - ".planning/baseline/CONSOLE-CHECKLIST.md"
  - ".planning/baseline/DATA-INVENTORY.md"
  - ".planning/baseline/DECISIONS.md"
  - ".planning/baseline/NAMES.md"
  - ".planning/baseline/URLS.md"
  - ".planning/baseline/USER-TASKS.md"
  - ".planning/phases/10-submission-readiness/10-01-PLAN.md"
  - ".planning/phases/10-submission-readiness/10-01-SUMMARY.md"
  - ".planning/phases/10-submission-readiness/10-02-PLAN.md"
  - ".planning/phases/10-submission-readiness/10-02-SUMMARY.md"
  - ".planning/phases/10-submission-readiness/10-03-PLAN.md"
  - ".planning/phases/10-submission-readiness/10-03-SUMMARY.md"
  - ".planning/phases/10-submission-readiness/10-04-PLAN.md"
  - ".planning/phases/10-submission-readiness/10-04-SUMMARY.md"
  - ".planning/phases/10-submission-readiness/10-05-PLAN.md"
  - ".planning/phases/10-submission-readiness/10-05-SUMMARY.md"
  - ".planning/phases/10-submission-readiness/10-EVIDENCE.md"
  - ".planning/phases/10-submission-readiness/10-verify.sh"
  - "CLAUDE.md"
  - "README.md"
  - "scripts/check-live.sh"
covered_digest: "v4:sha256:8cf76bfbbcbc4ed01d3f5e2f80c99148de00bf26d6a29a43d546566030d2a96d"
behavior_unverified: 0
overrides_applied: 0
gaps:
  - truth: "성공 기준 5 / SUP-05 — Apple 「이메일 가리기」 릴레이 주소로 보낸 지원 답장이 Apple 계정의 실제 받은편지함에 도착한다 (10-04 must-have: RELAY_RESULT=pass)"
    status: partial
    reason: "SPF·DKIM 레코드(dig), Email Sources 등록(도메인·지원 주소), 반송 없음은 확인·기록됐지만, 시험 답장이 받은편지함이 아니라 스팸함에 도착했다(RELAY_RESULT=spam). 사용자는 10-04 체크포인트에서 「스팸함 도착을 충분하다고 받아들임」을 고르지 않고 SUP-05 미충족으로 닫았다"
    artifacts:
      - path: ".planning/phases/10-submission-readiness/10-EVIDENCE.md"
        issue: "RELAY_RESULT=spam (통과 값 pass 아님)"
      - path: ".planning/baseline/CONSOLE-CHECKLIST.md"
        issue: "Apple 절 게이트 표 「지원 주소 발신 인증」 행이 「미충족 — 릴레이 답장 spam, 원인 확인 전」"
      - path: ".planning/baseline/USER-TASKS.md"
        issue: "작업 13 9번 하위 불릿(404행 부근)이 「등록 뒤 확인 메일로 돌릴지는 Phase 10에서 정합니다」로 남아 있다. Phase 10이 마지막 단계라 미룰 곳이 없다"
      - path: ".planning/REQUIREMENTS.md"
        issue: "SUP-05가 Pending (정확한 표시이나 미충족 상태)"
    missing:
      - "스팸 판정 원인 조사(봉투 발신 도메인이 우리 도메인이 아님, DMARC 레코드 없음 등). 절차서 작업 6 `_dmarc` 줄의 조건(「반송되거나 스팸함으로 가면 원인을 본 뒤 p=none 검토」)이 이미 충족됐으므로 p=none 여부를 결정"
      - "고친 뒤 릴레이 답장 재시험과 RELAY_RESULT=pass 기록(또는 사용자가 스팸함 도착을 기준으로 받아들이는 명시 결정과 그 근거 기록)"
      - "결과에 따라 USER-TASKS.md 작업 13 9번의 「Phase 10에서 정합니다」 문장 정리(D-11 갈래대로)"
      - "체크리스트 Apple 절 게이트 행과 REQUIREMENTS.md SUP-05 상태 갱신"
human_verification:
  - test: "실기기 iPhone Safari에서 VoiceOver를 켜고 10-EVIDENCE.md 「VoiceOver 확인 안내 (D-20)」 순서대로 /privacy-policy/의 표 여섯과 /data-deletion/의 표 하나를 확인한다"
    expected: "표마다 VoiceOver가 표 이름(aria-label)을 읽고, 넓은 표는 세 손가락 쓸기로 표 안에서만 가로로 밀리며, 한 손가락 오른쪽 쓸기로 표 다음 요소로 넘어간다"
    why_human: "보조 기술의 실제 동작은 실기기에서만 확인할 수 있다 (D-20, 10-05 human-check, Phase 3에서 넘어온 확인)"
  - test: "CONSOLE-CHECKLIST.md 「스토어 설명 문구 초안」 절을 읽는다"
    expected: "Play 짧은 설명·App Store 부제·프로모션 텍스트·키워드·전체 설명이 홈페이지 소개 범위 안이고, 앱에 없는 기능이나 과장이 없으며, 그대로 콘솔에 넣어도 되는 말투다"
    why_human: "설명 문구는 초안이고(D-05) 앱의 실제 범위와 말투는 사용자만 판단할 수 있다 (10-03 human-check)"
  - test: "첫 제출 때 「지금 열린 심사」 표에 한 행을 더하고, 결과가 나오기 전까지 사이트 출력이 바뀌는 푸시를 하지 않는 운영을 실제로 따른다 (10-03 backstop truth)"
    expected: "여러 콘솔 심사가 함께 열려도 콘솔마다 한 행이 있고, 열린 행이 있는 동안 출력 변경 푸시가 없다"
    why_human: "verification: backstop 진리값이다. 표 모양과 데이터 행 0은 점검이 보지만, 운영 규칙이 실제로 지켜지는지는 존재·연결 확인으로 증명할 수 없다(insufficient_spec)"
  - test: "아래 「금지 사항(prohibitions)」 표의 판단 항목 15개를 확인한다. 특히 저장소 근거가 없는 다섯(콘솔 읽기 중 버튼 누르지 않음, 시험 계정을 콘솔에서 지우지 않음, 한 번만 푸시·훅 건너뛰지 않음, 첫 제출이 푸시보다 뒤, 앱 저장소 내부 글 미전재)"
    expected: "각 항목이 지켜졌다고 사람이 확인한다"
    why_human: "모두 judgment 등급 금지 사항이다. 검증자의 판정은 비권위적이고, 콘솔 조작·푸시 횟수는 저장소에서 볼 수 없다 (unverified-prohibition — human review recommended)"
---

# Phase 10: 제출 준비와 최종 점검 (Submission Readiness) 검증 보고서

**단계 목표:** 운영자가 체크리스트만 따라 제공자 6곳과 스토어 2곳 콘솔에 같은 이름·URL·문구를 한 번에 제출할 수 있고, 제출하는 시점에 URL 대장의 모든 주소가 라이브에서 열린다
**검증 시각:** 2026-12-06T09:07:42Z
**상태:** gaps_found
**재검증:** 아니오 (첫 검증)

검증자가 이 세션에서 직접 돌린 것: `10-verify.sh`의 `leaks`·`paths`·`docs commit`·`inventory`·`baseline`·`checklist`·`relay`·`relay dns`·`final 9707dea…`(안에서 `livecheck`·`same`·`check-site` 포함), `scripts/check-live.sh 9707dea…`(원격 main), `git ls-remote`, GSD `verify.artifacts`·`verify.key-links`(계획 다섯). 콘솔 화면의 값과 릴레이 시험 결과는 사용자가 수행하고 EVIDENCE에 남긴 **기록 증거**이며, 검증자가 다시 수행한 것이 아니다.

## Goal Achievement

### Observable Truths

ROADMAP 성공 기준 5개 + 계획 must-have 31개에서 성공 기준과 겹치는 셋(10-03 T1→SC1, 10-03 T6→SC2, 10-05 T4→SC3)을 합쳐 33개.

**ROADMAP 성공 기준**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| SC1 | 콘솔 8곳 체크리스트에서 필드별 URL·이름·로고·설명 문구·담당 이메일·도메인 인증 절차와 필수 사실값·이메일 게이트 충족 여부를 항목별로 본다 | ✓ VERIFIED | `CONSOLE-CHECKLIST.md`에 콘솔 절 8개(카카오·네이버·Google·Apple·Facebook·LINE·App Store Connect·Google Play Console), 절마다 대조표·담당 이메일 행·로고 행·게이트 표·읽은 날 줄. `checklist` 모드 `RESULT pass checklist 760688ab0670`(음성 대조 포함, 「읽기 전」 0) |
| SC2 | 카카오·네이버 서비스 소개 자료 목록 | ✓ VERIFIED | 체크리스트 「카카오·네이버 소개 자료」 절에 「낸 것」·「다시 낼 목록」(카카오 developers 문서, 네이버 공식 저장소 출처). 캡처 파일은 만들지 않음(D-04) |
| SC3 | URL 대장 라이브 행 전부 200, `/en/` 예약 행 제외, 기존 3개 경로가 마일스톤 시작 때와 같다는 기록 | ✓ VERIFIED | 검증자가 `scripts/check-live.sh 9707deab3748…` 실행: `check-live: 통과 (커밋 9707deab3748, URL 10개, 404 11개)`, rc=0. `paths`: 「세 경로가 마일스톤 시작 커밋과 같다 (3530c42e0e97, 세 파일, 지우거나 옮긴 커밋 0)」. EVIDENCE `MILESTONE_BASE`·`LIVE=2026-12-06 17:31 KST pass` |
| SC4 | 배포 후 URL 확인 절차와 「심사 중 푸시 자제」 규칙을 `CLAUDE.md`에서 찾는다 | ✓ VERIFIED | 두 `CLAUDE.md` 「작업 규칙」에 D-15(check-live)·D-14(심사 중 푸시) 불릿, 루트 「Deploy」에 부르는 법·종료 코드·출력 동일 확인법. `docs commit` 통과(불릿 13개, D-15 3번째·D-14 4번째, 생성 구간 재생성 일치). 절차 품질 경고는 아래 WR-06·WR-07 |
| SC5 | Apple 릴레이 주소로 보낸 지원 답장 시험 기록(반송 없음), SPF·DKIM `dig`, Apple Developer 발신처 등록 | ✗ FAILED (partial) | 충족된 부분: `relay dns` 직접 실행(SPF 1줄·Google 포함, `google._domainkey` DKIM 있음, MX 1줄), Email Sources 등록 두 행(기록), 반송 없음(기록). 실패 부분: 이 단계가 정한 통과 기준(D-08 5번, 10-04 must-have)은 받은편지함 도착(`RELAY_RESULT=pass`)인데 기록은 `spam`. 사용자는 「스팸함 도착 수용」을 고르지 않고 SUP-05 미충족으로 닫음. 성공 기준 글자만 보면 「반송되지 않았다」는 충족되지만, 단계의 결정·요구사항 상태(Pending)·체크리스트(미충족)가 모두 미충족으로 일치하므로 override를 제안하지 않는다 |

**10-01 (라이브 확인 스크립트·규칙 문서)**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | check-live가 빌드 대기 뒤 라이브 행 200·리디렉션 없음, 여섯 제목, FORBIDDEN 404, 대장·페이지 대조일 때만 통과 | ✓ VERIFIED | 직접 실행 rc=0. 코드: `curl -sS`에 `-L` 없음, `%{http_code} %{redirect_url}`가 정확히 `'200 '`일 때만 통과 |
| 2 | 원본 통과·음성 사본 다섯이 각각 rc=1 | ✓ VERIFIED | `final` 안 `앞 모드 RESULT pass livecheck 9707deab3748` |
| 3 | 호스팅 의존은 `wait_pages_build` 하나, 머리 주석·Deploy에 명시 | ✓ VERIFIED | `scripts/check-live.sh` 14행 머리 주석, 111행 함수, 루트 `CLAUDE.md` Deploy 문단. 스크립트에 단계 번호(phase·D-번호) 없음(grep 0건) |
| 4 | EVIDENCE `MILESTONE_BASE`와 세 경로 `paths` 결과 | ✓ VERIFIED | `paths` 직접 실행 통과(음성 대조 둘 포함) |
| 5 | 두 CLAUDE.md 방침 구간 동일, 불릿 순서, ROADMAP Ground Rules 같은 두 불릿 | ✓ VERIFIED | `docs commit` 통과 |
| 6 | Deploy 절 내용, `.claude/CLAUDE.md` 생성 구간이 `generate-claude-md` 결과와 같음 | ✓ VERIFIED | `docs commit`: 「대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다」 |
| 7 | pre-push·check-site·사이트 원본 미변경 | ✓ VERIFIED | `git log PHASE_BASE..HEAD -- scripts/check-site.sh .githooks/pre-push _data _includes _layouts index.html privacy-policy terms location-terms support data-deletion/index.html _config.yml` 0건 |

**10-02 (기준 문서)**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | 데이터 목록 A·C·G에 탈퇴 정리 트리거와 `699fb87c` 인용 | ✓ VERIFIED | `inventory` 통과: 인용 54곳이 `699fb87c` 안, 옛 인용 0, A 일곱 행·C 불릿·G 두 행 |
| 2 | 머리 기준 앱 커밋 `1bfa4795` 유지, 변경 기록 문단 하나, 이동 바이트 동일 | ✓ VERIFIED | `inventory` 통과(음성 대조 포함) |
| 3 | 작업 6 `_dmarc` 줄(D-12), 작업 13 D-18 한 줄, 단계 17개 | ✓ VERIFIED | `baseline` 통과 |
| 4 | 이름 표 Google 동의 화면 이름, 09 D-01 바로잡음, U13 결정, External Gates U13 | ✓ VERIFIED | `baseline` 통과(음성 대조 둘) |
| 5 | 사이트 출력·앱 저장소 미변경 | ✓ VERIFIED | 사이트 원본 커밋 0건(위 10-01 #7), 앱 저장소는 `git show`로만 읽음(`inventory` 코드) |

**10-03 (콘솔 체크리스트)** — T1·T6은 SC1·SC2로 합침

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 2 | 「지금 등록된 값」 모두 콘솔 읽기로 채움, 「읽기 전」 없음, 같음/다름 다섯 말 | ✓ VERIFIED | `checklist`(draft 아님) 통과. 값 자체는 사용자·브라우저 읽기의 기록 증거 |
| 3 | 「남은 제출」 셋과 그래픽 목록, 끝난 제출 재안내 없음 | ✓ VERIFIED | 체크리스트 238~270행 읽음, `checklist` 통과 |
| 4 | 「지금 열린 심사」로 동시 심사 중 출력 변경 푸시 금지 (verification: backstop) | ⚠️ insufficient_spec | 절·표·「없음」 시작과 데이터 행 0은 `final`이 확인(음성 대조 포함). 그러나 backstop 진리는 존재·연결로 판정하지 않는다 → 사람 확인 |
| 5 | 모든 `https://runningpencil.com…` 주소가 대장 라이브 행 문자열이나 고정 앵커 | ✓ VERIFIED | `checklist` 통과(주소 대조 포함) |
| 7 | 설명 문구 초안 길이 제한·범위 밖 낱말 없음, 개인정보 답안은 앵커·구간만 | ✓ VERIFIED | `checklist`의 길이·check-site 6번 낱말 판정 통과. 말투·범위 판단은 사람 확인 항목 |
| 8 | 「넘어온 확인 항목」(D-21)과 「출시 뒤」 절 | ✓ VERIFIED | 체크리스트 284~299행 |
| 9 | U9 결정과 External Gates U9 행 | ✓ VERIFIED | `checklist`(non-draft의 U9 판정) 통과, ROADMAP 569행 |

**10-04 (Apple 릴레이)**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | EVIDENCE에 dig 결과(값 없이), `_dmarc` 없음 | ✓ VERIFIED | `relay dns` 직접 실행 통과, `_dmarc` 0줄 |
| 2 | Email Sources에 도메인·지원 주소 등록, SPF 표시, 체크리스트 두 행 「같음」 | ✓ VERIFIED | `relay` 통과, EVIDENCE `RELAY_SOURCES=domain+address`·`RELAY_SPF_MARK`(기록 증거) |
| 3 | 릴레이 답장이 받은편지함 도착, 반송 없음(`RELAY_RESULT=pass`), 사전 발신 판정 기록 | ✗ FAILED | `RELAY_RESULT=spam`. 사전 발신 판정(`RELAY_SPF=pass`, `RELAY_DKIM=pass`, `RELAY_DKIM_D=runningpencil.com`, `RELAY_RETURN_PATH=other`)은 기록됨. SC5와 같은 원인 |
| 4 | 시험 계정은 앱 탈퇴로만 정리 | ✓ VERIFIED | `RELAY_CLEANUP=app-withdrawal`(기록 증거). 콘솔에서 지우지 않았다는 것은 사람 확인 |
| 5 | `pass`가 아니면 작업 13 9번 바이트 동일, 삭제 안내 미변경 | ✓ VERIFIED | `relay`: 「9번 두 갈래(RELAY_RESULT spam)…삭제 안내 그대로」 |

**10-05 (출력 동일·푸시·라이브)** — T4는 SC3로 합침

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | 원격 main과 푸시 후보의 production 출력 바이트 동일 | ✓ VERIFIED | `final` 직접 실행: 「OK 출력 동일: 파일 23개 (대상 9707deab3748, 기준 ead9cdaa98f5)」, 음성 대조 통과 |
| 2 | 허용 파일·pre-push 그대로·check-live가 TOOL_SHA와 같음·앞 모드 일곱·check-site 통과 | ✓ VERIFIED | `RESULT pass final 9707deab3748a39c71208ab1a8924eb50b5eac68`, rc=0 |
| 3 | 승인한 SHA를 한 번 fast-forward 푸시, 그때 열린 심사 없음 | ✓ VERIFIED | `git ls-remote` 원격 main = `PUSH_APPROVED` = `9707deab3748a39c71208ab1a8924eb50b5eac68`, 체크리스트 「지금 열린 심사」 「없음」. 푸시 횟수·훅 실행은 기록 증거(사람 확인 항목) |
| 5 | EVIDENCE에 VoiceOver 확인 안내 | ✓ VERIFIED | EVIDENCE 「VoiceOver 확인 안내 (D-20)」 절(표 일곱). 실제 확인은 사람 확인 항목 |

**점수:** 30/33 진리 확인 (FAILED 2 — 같은 원인, insufficient_spec 1)

### Deferred Items

없음. Phase 10이 이번 마일스톤의 마지막 단계라 SUP-05를 넘길 뒤 단계가 없다.

### Required Artifacts

| Artifact | 기대 | 상태 | 세부 |
|----------|------|------|------|
| `scripts/check-live.sh` | 배포 뒤 라이브 확인 | ✓ VERIFIED | 존재·내용(`wait_pages_build`)·연결(CLAUDE.md Deploy, `10-verify.sh live`)·직접 실행 통과 |
| `.planning/phases/10-submission-readiness/10-verify.sh` | 단계 점검 모드 | ✓ VERIFIED | 모든 모드 통과 |
| `.planning/phases/10-submission-readiness/10-EVIDENCE.md` | 값·기록 | ✓ VERIFIED | `MILESTONE_BASE`·`RELAY_*`·`PUSH_*`·`LIVE` |
| `CLAUDE.md`, `.claude/CLAUDE.md` | D-14·D-15 불릿, Deploy | ✓ VERIFIED | `docs commit` |
| `.planning/ROADMAP.md` | Ground Rules 두 불릿, U9·U13 행 | ✓ VERIFIED | `docs`·`baseline`·`checklist` |
| `.planning/baseline/CONSOLE-CHECKLIST.md` | 콘솔 8곳 대조·남은 제출 등 | ✓ VERIFIED | `checklist` |
| `.planning/baseline/DATA-INVENTORY.md`, `USER-TASKS.md`, `DECISIONS.md`, `NAMES.md` | 기준 문서 갱신 | ✓ VERIFIED | `inventory`·`baseline`·`checklist` |

GSD `verify.artifacts`: 계획 다섯 모두 `all_passed: true` (5/5, 4/4, 3/3, 3/3, 2/2).

### Key Link Verification

GSD `verify.key-links`: 계획 다섯 모두 `all_verified: true` (4/4, 2/2, 3/3, 2/2, 2/2). 패턴 확인에 더해 실제 동작도 봤다: check-live가 그 커밋의 `URLS.md`와 `check-site.sh`의 `EXPECTED_TITLES`·`FORBIDDEN`을 읽어 URL 10개·404 11개를 확인(직접 실행), `10-verify.sh live/final`이 check-live·check-site를 부름(`final` 로그).

### Data-Flow Trace (Level 4)

해당 없음(동적 렌더링 없음). 대신 check-live의 입력 흐름을 확인: 대장 라이브 행 → `${W}/urls` → curl 상태·리디렉션·제목 판정. 대장의 라이브 행 10개가 그대로 URL 10개로 세어졌다.

### Behavioral Spot-Checks

| 동작 | 명령 | 결과 | 상태 |
|------|------|------|------|
| 라이브 URL 확인 | `bash scripts/check-live.sh 9707deab…` | `check-live: 통과 (커밋 9707deab3748, URL 10개, 404 11개)`, rc=0 | ✓ PASS |
| 세 경로 마일스톤 대조 | `10-verify.sh paths` | `RESULT pass paths 3530c42e0e97` | ✓ PASS |
| 출력 동일·최종 | `10-verify.sh final 9707deab…` | `RESULT pass final …`, rc=0 | ✓ PASS |
| DNS 레코드 | `10-verify.sh relay dns` | SPF 1·DKIM 있음·MX 1·`_dmarc` 0 | ✓ PASS |
| 유출 점검 | `10-verify.sh leaks` | `RESULT pass leaks HEAD` | ✓ PASS |
| 릴레이 받은편지함 도착 | (사람 시험, 기록) | `RELAY_RESULT=spam` | ✗ FAIL |

### Probe Execution

`scripts/*/tests/probe-*.sh` 없음. 단계 점검은 `10-verify.sh` 모드로 위에서 직접 돌렸다.

### Requirements Coverage

| 요구사항 | 계획 | 설명 | 상태 | 근거 |
|----------|------|------|------|------|
| SUBMIT-01 | 10-02, 10-03 | 콘솔별 입력값 체크리스트 | ✓ SATISFIED | SC1 |
| SUBMIT-02 | 10-03 | 카카오·네이버 소개 자료 목록 | ✓ SATISFIED | SC2 |
| SUBMIT-03 | 10-01, 10-05 | 배포 후 URL 확인 절차와 심사 중 푸시 자제 규칙 | ✓ SATISFIED | SC3·SC4 |
| SITE-04 | 10-01, 10-05 | 기존·새 URL 200, 경로 불변 | ✓ SATISFIED | check-live·paths 직접 실행 |
| SUP-05 | 10-02, 10-04 | Apple 릴레이 답장 반송 없음(SPF/DKIM, 발신 도메인 등록) | ✗ BLOCKED | 반송은 없으나 단계 통과 기준(받은편지함)을 채우지 못함, REQUIREMENTS.md Pending |

`grep -n "Phase 10" .planning/REQUIREMENTS.md`의 매핑 행은 SITE-04·SUP-05·SUBMIT-01·SUBMIT-02·SUBMIT-03 다섯뿐이고 모두 계획 `requirements`에 선언돼 있다. 고아 요구사항 없음.

### 금지 사항 (prohibitions, 모두 judgment 등급 — 검증자 판정은 비권위적)

| 계획 | 금지 | 검증자 판정 | 근거 |
|------|------|-------------|------|
| 10-01 | 리디렉션을 따라간 응답으로 200 판정 | 지켜짐 | curl에 `-L` 없음, `'200 '`(redirect_url 빈 값) 비교 |
| 10-01 | pre-push·check-site 수정 | 지켜짐 | PHASE_BASE 이후 두 파일 커밋 0 |
| 10-01 | 본문·`_data` 값 출력 | 지켜짐 | 실패 메시지는 URL·상태 코드·「제목이 다릅니다」만 |
| 10-01 | `.claude/CLAUDE.md` 생성 구간 손수 수정 | 지켜짐 | `docs commit` 재생성 일치 |
| 10-02 | 기준 앱 커밋 올림·전체 재맞춤 | 지켜짐 | `inventory` |
| 10-02 | 앱 저장소 내부 이름·주석·이유 전재 | 판단 불가 — flagged | 유출 점검은 값 꼴·deny 낱말만 봄 |
| 10-02 | D-18 한 줄에 이유·번호 변경 | 지켜짐 | `baseline` |
| 10-03 | 콘솔 읽기 중 설정·수락·저장·제출 버튼 | 판단 불가 — flagged | 콘솔 조작은 저장소에 흔적 없음 |
| 10-03 | 개인정보 답안 대신 작성 | 지켜짐 | 체크리스트는 앵커·구간만, 「답을 쓰지 않고」 |
| 10-03 | 콘솔 식별자·계정 이메일 등 기록 | 지켜짐 | `leaks`(SHAPE·facts·deny) 통과 |
| 10-04 | 릴레이 주소·Apple ID·헤더 원문·uid·DKIM 키 기록 | 지켜짐 | `relay`(절의 SHAPE·머리 원문 없음), `leaks` |
| 10-04 | 시험 계정을 콘솔에서 삭제 | 판단 불가 — flagged | `RELAY_CLEANUP=app-withdrawal`는 기록뿐 |
| 10-04 | 삭제 안내 수정·DMARC 추가 | 지켜짐 | `relay` 「삭제 안내 그대로」, dig `_dmarc` 0 |
| 10-05 | 미승인 SHA·두 번 이상 푸시·훅 건너뜀 | 부분 확인 — flagged | 원격 main = 승인 SHA. 횟수·훅 실행은 기록뿐 |
| 10-05 | 첫 제출을 마지막 푸시보다 먼저 | 판단 불가 — flagged | 사용자 진술 기록뿐 |

unverified-prohibition — human review recommended: 위 flagged 다섯.

### Anti-Patterns Found

| 파일 | 줄 | 패턴 | 심각도 | 영향 |
|------|----|------|--------|------|
| `.planning/baseline/USER-TASKS.md` | 404 부근 | 「Phase 10에서 정합니다」 — 끝난 단계로 미룬 결정 | ⚠️ Warning | SUP-05 갭에 포함(위 gaps.missing) |
| `scripts/check-live.sh` | 116-119, 112-149 | 10-REVIEW WR-01~05, WR-08 (errored 빌드 커밋 비교 없음, 종료 코드 계약 불일치, CDN 캐시 키, 대조 결과 버림, 시험 변수 표시 없음, 해시 길이) | ⚠️ Warning | 현재 통과를 거짓으로 만든 증거 없음. 복구·오류 경로의 운영 혼선 가능 |
| `CLAUDE.md`, `.claude/CLAUDE.md` | 25-26 / 21-22 | WR-06 D-14·D-15 우선순위 미기재 | ⚠️ Warning | 심사 중 check-live 실패 시 어느 규칙이 앞서는지 불명확 |
| `CLAUDE.md` | 147 | WR-07 출력 동일 손 절차에 실제 경로·빌드 성공 확인 빠짐 | ⚠️ Warning | 손 절차로 하면 거짓 「같음」 가능(`10-verify.sh same`은 바르게 함) |

TBD·FIXME·XXX 부채 표지: 없음. 계획들의 `files_modified` 전체(스크립트 둘, EVIDENCE, 기준 문서 여섯, 원본 맵 다섯, 09-CONTEXT, 두 CLAUDE.md, README)를 grep했고, 걸린 것은 `mktemp` 템플릿 `XXXXXX` 둘(`scripts/check-live.sh` 49행, `10-verify.sh` 68행)과 check-site 자리표시 낱말 목록 설명(「TBD·TODO」)뿐이라 표지가 아니다. 10-REVIEW 13건(Warning 8·Info 5)은 모두 open이며 SC4를 깨지 않으므로 갭이 아니라 경고로 둔다.

### 기타 경고 (갭 아님)

- **사이트 `phone` 먼저 올리기:** 체크리스트 Play 절이 「개발자 전화번호 — 다름 — 고칠 쪽: 사이트」이고, 「남은 제출」 머리가 어느 콘솔이든 제출 전에 `phone` 커밋(사이트 출력 변경, 처리방침 `#officer`·위치약관 `#operator`·`#manager`에도 그려짐)을 따로 올리고 라이브를 확인하라고 안내한다. 체크리스트가 순서를 안내하므로 SC1은 충족하지만, 「체크리스트만 따라 한 번에 제출」하려면 사용자가 줄 값과 문서 개정 규칙 검토가 먼저 필요하다.
- **Google 사용자 지원 이메일:** 「다름 — 콘솔 제약」(지원 주소를 고를 수 없음). 기록돼 있으나 해소되지 않음.
- **문서 간 불일치(10-05-SUMMARY 넘길 것 2~4):** 10-04-SUMMARY의 Apple ID 사정 문장 꼴, Play 기본 스토어 등록정보 상태(09-UAT·PROJECT·10-CONTEXT 「초안 있음」 대 체크리스트·EVIDENCE 「만들지 않음」), URL 대장 「도메인만 등록하는 칸」의 옛 카카오 칸 이름.

### Human Verification Required

### 1. 실기기 VoiceOver (D-20)

**Test:** iPhone Safari에서 VoiceOver를 켜고 EVIDENCE 「VoiceOver 확인 안내 (D-20)」 순서대로 `/privacy-policy/`의 표 여섯과 `/data-deletion/`의 표 하나를 확인한다.
**Expected:** 표 이름(aria-label)을 읽고, 넓은 표는 세 손가락 쓸기로 표 안에서만 가로로 밀리며, 한 손가락 오른쪽 쓸기로 다음 요소로 넘어간다.
**Why human:** 보조 기술의 실제 동작은 실기기에서만 확인된다.

### 2. 스토어 설명 문구 초안

**Test:** 체크리스트 「스토어 설명 문구 초안」 절을 읽는다.
**Expected:** 홈페이지 소개 범위 안, 앱에 없는 기능·과장 없음, 그대로 넣어도 되는 말투.
**Why human:** 초안의 범위와 말투는 사용자만 판단한다(D-05).

### 3. 「지금 열린 심사」 운영 (backstop)

**Test:** 첫 제출부터 콘솔마다 한 행을 더하고, 열린 행이 있는 동안 출력 변경 푸시를 하지 않는다.
**Expected:** 동시 심사에서도 행이 빠지지 않고 출력 변경 푸시가 없다.
**Why human:** 운영 규칙 준수는 존재·연결 확인으로 증명되지 않는다(insufficient_spec).

### 4. 금지 사항 확인 (flagged 다섯)

**Test:** 위 「금지 사항」 표의 flagged 다섯을 확인한다.
**Expected:** 모두 지켜졌다.
**Why human:** 콘솔 조작·푸시 횟수·첫 제출 시점은 저장소에서 볼 수 없다.

### Gaps Summary

갭은 하나의 원인에서 나온다: **SUP-05(성공 기준 5)**. 발신 인증의 전제(SPF·DKIM 레코드, Apple Email Sources에 도메인·지원 주소 등록)와 반송 없음은 갖춰졌고, Apple 쪽 수신 기록에서 DKIM도 우리 도메인으로 통과했다. 그러나 시험 답장이 받은편지함이 아니라 스팸함에 도착해, 이 단계가 정한 통과 기준(`RELAY_RESULT=pass`)을 채우지 못했다. 사용자는 10-04에서 이 결과를 미충족으로 닫고 단계 검증 뒤 갭 계획에서 다루기로 정했다. 갭 계획은 (1) 스팸 판정 원인(봉투 발신 도메인, DMARC 부재)과 절차서 작업 6 `_dmarc` 줄의 `p=none` 검토, (2) 재시험과 `pass` 기록 — 또는 스팸함 도착을 기준으로 받아들이는 명시 결정, (3) 절차서 작업 13 9번의 「Phase 10에서 정합니다」 정리, (4) 체크리스트 게이트 행과 REQUIREMENTS SUP-05 갱신을 다뤄야 한다.

나머지 목표 — 콘솔 8곳 체크리스트(SUBMIT-01·02), 라이브 URL 전부 200과 경로 불변(SITE-04), 배포 뒤 확인 절차와 심사 중 푸시 규칙(SUBMIT-03) — 은 코드와 직접 실행으로 확인했다. 사이트 원본은 이 단계에서 바뀌지 않았고, 원격 main(`9707dea`)의 production 출력은 푸시 전 원격 main(`ead9cda`)과 바이트까지 같다(`same`).

---

_Verified: 2026-12-06T09:07:42Z_
_Verifier: Claude (gsd-verifier)_
