---
phase: 10-submission-readiness
verified: 2026-12-06T15:34:26Z
status: human_needed
score: 46/47 must-haves verified
covered_files:
  - ".claude/CLAUDE.md"
  - ".planning/PROJECT.md"
  - ".planning/REQUIREMENTS.md"
  - ".planning/ROADMAP.md"
  - ".planning/STATE.md"
  - ".planning/baseline/CONSOLE-CHECKLIST.md"
  - ".planning/baseline/DATA-INVENTORY.md"
  - ".planning/baseline/DECISIONS.md"
  - ".planning/baseline/NAMES.md"
  - ".planning/baseline/URLS.md"
  - ".planning/baseline/USER-TASKS.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-UAT.md"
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
  - ".planning/phases/10-submission-readiness/10-06-PLAN.md"
  - ".planning/phases/10-submission-readiness/10-06-SUMMARY.md"
  - ".planning/phases/10-submission-readiness/10-07-PLAN.md"
  - ".planning/phases/10-submission-readiness/10-07-SUMMARY.md"
  - ".planning/phases/10-submission-readiness/10-CONTEXT.md"
  - ".planning/phases/10-submission-readiness/10-EVIDENCE.md"
  - ".planning/phases/10-submission-readiness/10-verify.sh"
  - "CLAUDE.md"
  - "README.md"
  - "scripts/check-live.sh"
covered_digest: "v4:sha256:f7ac14f5401aebf778c36ca91a4f9d8f28c44f80dbfc396c685527db35460a48"
behavior_unverified: 0
overrides_applied: 0
re_verification:
  previous_status: gaps_found
  previous_score: 30/33
  gaps_closed:
    - "성공 기준 5 / SUP-05 — Apple 릴레이 답장이 받은편지함에 도착한다 (10-06 재시험 RELAY_RESULT=pass, D-29 갈래)"
    - "10-04 must-have 3 — 릴레이 답장 받은편지함 도착·반송 없음 (같은 원인, 10-06 재시험 값이 10-04 값을 덮음)"
    - "USER-TASKS 작업 13 9번의 「Phase 10에서 정합니다」 미룸 문장 정리 (D-11 꼴로 바뀜)"
  gaps_remaining: []
  regressions: []
human_verification:
  - test: "실기기 iPhone Safari에서 VoiceOver를 켜고 10-EVIDENCE.md 「VoiceOver 확인 안내 (D-20)」 순서대로 /privacy-policy/의 표 여섯과 /data-deletion/의 표 하나를 확인한다"
    expected: "표마다 VoiceOver가 표 이름(aria-label)을 읽고, 넓은 표는 세 손가락 쓸기로 표 안에서만 가로로 밀리며, 한 손가락 오른쪽 쓸기로 표 다음 요소로 넘어간다"
    why_human: "보조 기술의 실제 동작은 실기기에서만 확인할 수 있다 (D-20, 10-05 human-check, Phase 3에서 넘어온 확인)"
  - test: "CONSOLE-CHECKLIST.md 「스토어 설명 문구 초안」 절을 읽는다"
    expected: "Play 짧은 설명·App Store 부제·프로모션 텍스트·키워드·전체 설명이 홈페이지 소개 범위 안이고, 앱에 없는 기능이나 과장이 없으며, 그대로 콘솔에 넣어도 되는 말투다"
    why_human: "설명 문구는 초안이고(D-05) 앱의 실제 범위와 말투는 사용자만 판단할 수 있다 (10-03 human-check)"
  - test: "첫 제출 때 「지금 열린 심사」 표에 한 행을 더하고, 결과가 나오기 전까지 사이트 출력이 바뀌는 푸시를 하지 않는 운영을 실제로 따른다 (10-03 backstop truth)"
    expected: "여러 콘솔 심사가 함께 열려도 콘솔마다 한 행이 있고, 열린 행이 있는 동안 출력 변경 푸시가 없다"
    why_human: "verification: backstop 진리값이다. 표 모양과 데이터 행 0은 final이 보지만, 운영 규칙이 실제로 지켜지는지는 존재·연결 확인으로 증명할 수 없다(insufficient_spec)"
  - test: "아래 「금지 사항(prohibitions)」 표의 flagged 항목 아홉을 확인한다 (10-02~10-05에서 넘어온 다섯, 10-06·10-07에서 새로 넷)"
    expected: "각 항목이 지켜졌다고 사람이 확인한다. 특히 10-06 「결정 checkpoint를 새로 만들지 않음」에 대해 실행 중 사용자 결정 둘(iCloud+ 구독, 메일함 ①의 판정 낱말 「묶음으로 읽음」)이 허용 범위였는지, D-31 「메일함 이름 미기재」가 비공개 메모 기준으로 0인지"
    why_human: "모두 judgment 등급 금지 사항이다. 검증자의 판정은 비권위적이고, 콘솔 조작·푸시 횟수·첫 제출 시점·비공개 이름 대응은 저장소에서 볼 수 없다 (unverified-prohibition — human review recommended)"
---

# Phase 10: 제출 준비와 최종 점검 (Submission Readiness) 검증 보고서

**단계 목표:** 운영자가 체크리스트만 따라 제공자 6곳과 스토어 2곳 콘솔에 같은 이름·URL·문구를 한 번에 제출할 수 있고, 제출하는 시점에 URL 대장의 모든 주소가 라이브에서 열린다
**검증 시각:** 2026-12-06T15:34:26Z (2026-12-07 00:34 KST)
**상태:** human_needed
**재검증:** 예 — 갭 계획 10-06·10-07 실행 뒤

검증자가 이 세션에서 직접 돌린 것(모두 `bash`, 종료 코드 0): `10-verify.sh`의 `relay drafts`·`relay`·`relay dns`·`baseline`·`checklist`·`leaks`·`paths`·`inventory`·`docs commit`(DOCS_SHA)·인자 없는 `final`(EVIDENCE `PUSH_SHA` 기준, 안에서 앞 모드 일곱·`same`·`check-site` 포함)·`live`(안에서 `scripts/check-live.sh` 포함), `git ls-remote origin refs/heads/main`, GSD `verify.artifacts`·`verify.key-links`(계획 일곱). 릴레이 재시험의 메일별 결과와 판정 낱말, 콘솔 화면의 값, 시험 계정 정리는 사용자가 수행하고 EVIDENCE에 남긴 **기록 증거**이며 검증자가 다시 수행한 것이 아니다.

## Goal Achievement

### Observable Truths

이전 33개(ROADMAP 성공 기준 5개 + 계획 10-01~10-05 must-have에서 겹치는 셋을 합친 것)에 갭 계획 must-have 14개(10-06 일곱, 10-07 일곱)를 더해 47개. 10-06의 결과별 두 진리(T5 통과 갈래, T6 통과 아님 갈래)는 각각 하나로 셌다. 결과가 `pass`라 T6의 조건부 앞부분은 해당 없음이고, 두 갈래 모두에 걸리는 뒷부분(9번에 Phase 10으로 미룬 문장 없음, 삭제 안내 그대로)으로 판정했다.

**ROADMAP 성공 기준**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| SC1 | 콘솔 8곳 체크리스트에서 필드별 URL·이름·로고·설명 문구·담당 이메일·도메인 인증 절차와 필수 사실값·이메일 게이트 충족 여부를 항목별로 본다 | ✓ VERIFIED (회귀 확인) | `checklist` 직접 실행 `RESULT pass checklist 760688ab0670`(음성 대조 포함). Apple 절 게이트 행이 재시험 라운드 값으로 바뀐 것도 같은 모드가 `RELAY_SHA` 고정으로 판정 |
| SC2 | 카카오·네이버 서비스 소개 자료 목록 | ✓ VERIFIED (회귀 확인) | 체크리스트 절 그대로, `checklist` 통과 |
| SC3 | URL 대장 라이브 행 전부 200, `/en/` 예약 행 제외, 기존 3개 경로가 마일스톤 시작 때와 같다는 기록 | ✓ VERIFIED | 원격 main = `0287ffa1d9c7`(`git ls-remote`). `live` 직접 실행: `check-live: 통과 (커밋 0287ffa1d9c7, URL 10개, 404 11개)`, `RESULT pass live 0287ffa1…`. D-32 3으로 고친 URL 대장으로 돈 결과다. `paths`: 「세 경로가 마일스톤 시작 커밋과 같다 (3530c42e0e97, 세 파일, 지우거나 옮긴 커밋 0)」 |
| SC4 | 배포 후 URL 확인 절차와 「심사 중 푸시 자제」 규칙을 `CLAUDE.md`에서 찾는다 | ✓ VERIFIED (회귀 확인) | `docs commit` 통과(불릿 13개, D-15 3번째·D-14 4번째). HEAD 사본에서 다시 만든 `.claude/CLAUDE.md`도 커밋된 것과 같다. 절차 품질 경고 WR-06·WR-07은 아래 그대로 open |
| SC5 | Apple 릴레이 주소로 보낸 지원 답장 시험 기록(반송 없음), SPF·DKIM `dig`, Apple Developer 발신처 등록 | ✓ VERIFIED | `relay dns` 직접 실행: SPF 한 줄, DKIM 레코드 있음, MX 한 줄, `_dmarc` 0줄(DNS 그대로, D-27). Email Sources 등록 두 행은 10-04 기록 그대로. 재시험(EVIDENCE `## 10-06`, 기록 증거): `RELAY_MAIL1=1:1:inbox`, `RELAY_MAIL2=2:2:inbox`, `RELAY_MAIL3=3:3:spam`, 세 통 모두 반송 없음, 판정 낱말 셋 모두 SPF `pass`·DKIM `pass`, D-34 다시 보내기 없음 → D-29 계산 `pass` = `RELAY_RESULT=pass`. `relay`가 이 계산과 9번·게이트 행·SUP-05 두 곳을 맞춰 보고 통과(`RESULT pass relay bff633275d43`). **통과 규칙 D-29는 재시험(23:12 KST) 전 18:31에 커밋(`c1345f6`)됐고 그 뒤 본문이 바뀌지 않았다**(그 뒤 CONTEXT 변경은 D-34 추가 21:53와 Play 줄 하나). **알려진 한계:** 메일함 ③(그 Apple 계정의 기본 전달 대상)은 10-04·10-06 두 번 모두 인증이 다 `pass`인데도 스팸함으로 분류했다. D-29가 이를 미리 「알려진 한계」로 정했고 체크리스트 게이트 행에 「충족 — 알려진 한계: 재시험에서 메일함 ③은 스팸함」으로 드러나 있다 |

**10-01 (라이브 확인 스크립트·규칙 문서)** — 회귀 확인

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | check-live가 빌드 대기 뒤 라이브 행 200·리디렉션 없음, 여섯 제목, FORBIDDEN 404, 대장·페이지 대조일 때만 통과 | ✓ VERIFIED | `live` 안 check-live 통과. 10-01 이후 `scripts/check-live.sh` 변경 없음(`final`: 「sha의 scripts/check-live.sh가 TOOL_SHA(d742c3ec3a4c)의 것과 같다」) |
| 2 | 원본 통과·음성 사본 다섯이 각각 rc=1 | ✓ VERIFIED | `final` 안 `앞 모드 RESULT pass livecheck 0287ffa1d9c7` |
| 3 | 호스팅 의존은 `wait_pages_build` 하나, 머리 주석·Deploy에 명시 | ✓ VERIFIED | 스크립트 미변경, 이전 확인 그대로 |
| 4 | EVIDENCE `MILESTONE_BASE`와 세 경로 `paths` 결과 | ✓ VERIFIED | `paths` 직접 실행 통과 |
| 5 | 두 CLAUDE.md 방침 구간 동일, 불릿 순서, ROADMAP Ground Rules 같은 두 불릿 | ✓ VERIFIED | `docs commit` 통과 |
| 6 | Deploy 절 내용, `.claude/CLAUDE.md` 생성 구간이 `generate-claude-md` 결과와 같음 | ✓ VERIFIED | `docs commit`(DOCS_SHA)과 HEAD 사본 모두 「다시 만든 .claude/CLAUDE.md가 같다」 |
| 7 | pre-push·check-site·사이트 원본 미변경 | ✓ VERIFIED | `git diff --stat 9707dea HEAD -- . ':!.planning'` 빈 출력. `final`: 「.planning/ 밖에서 바뀐 파일 0개」, `.githooks/pre-push` 그대로 |

**10-02 (기준 문서)** — 회귀 확인

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | 데이터 목록 A·C·G에 탈퇴 정리 트리거와 `699fb87c` 인용 | ✓ VERIFIED | `inventory` 직접 실행 통과(인용 54곳, 옛 인용 0) |
| 2 | 머리 기준 앱 커밋 `1bfa4795` 유지, 변경 기록 문단 하나, 이동 바이트 동일 | ✓ VERIFIED | `inventory` 통과 |
| 3 | 작업 6 `_dmarc` 줄(D-12), 작업 13 D-18 한 줄, 단계 17개 | ✓ VERIFIED | `baseline` 통과. `_dmarc` 줄은 10-06이 D-27로 넓혔고 `baseline`이 새 판정으로 봄 |
| 4 | 이름 표 Google 동의 화면 이름, 09 D-01 바로잡음, U13 결정, External Gates U13 | ✓ VERIFIED | `baseline` 통과 |
| 5 | 사이트 출력·앱 저장소 미변경 | ✓ VERIFIED | 위 10-01 #7, 출력 동일 23개 파일 |

**10-03 (콘솔 체크리스트)** — T1·T6은 SC1·SC2로 합침

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 2 | 「지금 등록된 값」 모두 콘솔 읽기로 채움, 「읽기 전」 없음 | ✓ VERIFIED | `checklist` 통과(음성 바 포함) |
| 3 | 「남은 제출」 셋과 그래픽 목록 | ✓ VERIFIED | `checklist` 통과 |
| 4 | 「지금 열린 심사」로 동시 심사 중 출력 변경 푸시 금지 (verification: backstop) | ⚠️ insufficient_spec | 표 모양·데이터 행 0은 `final`이 확인(「데이터 행 0개, 음성 대조: 한 행을 더한 사본은 1행」). 운영 준수는 존재·연결로 판정하지 않는다 → 사람 확인 |
| 5 | 모든 `https://runningpencil.com…` 주소가 대장 라이브 행 문자열이나 고정 앵커 | ✓ VERIFIED | `checklist` 통과 |
| 7 | 설명 문구 초안 길이 제한·범위 밖 낱말 없음 | ✓ VERIFIED | `checklist` 통과. 말투·범위 판단은 사람 확인 |
| 8 | 「넘어온 확인 항목」(D-21)과 「출시 뒤」 절 | ✓ VERIFIED | 체크리스트 그대로(`CHECKLIST_SHA` 고정, Apple 게이트 행만 예외) |
| 9 | U9 결정과 External Gates U9 행 | ✓ VERIFIED | `checklist` 통과 |

**10-04 (Apple 릴레이)**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | EVIDENCE에 dig 결과(값 없이), `_dmarc` 없음 | ✓ VERIFIED | `relay dns` 직접 실행 |
| 2 | Email Sources에 도메인·지원 주소 등록, SPF 표시 | ✓ VERIFIED | `relay` 통과(`RELAY_SOURCES=domain+address` 음성 대조 포함, 기록 증거) |
| 3 | 릴레이 답장이 받은편지함 도착, 반송 없음(`RELAY_RESULT=pass`), 사전 발신 판정 기록 | ✓ VERIFIED (이전 FAILED → 닫힘) | 10-06 재시험 값이 같은 이름의 마지막 값으로 10-04 값을 덮음(공통 규칙 6). 10-04 절은 이력으로 그대로 있음. `relay`가 「EVIDENCE 사본에 RELAY_RESULT=spam를 더하면 4건으로 실패」 음성 대조로 판정이 결과에 묶여 있음을 보임 |
| 4 | 시험 계정은 앱 탈퇴로만 정리 | ✓ VERIFIED | 재시험 계정도 `RELAY_CLEANUP=app-withdrawal`(기록 증거). 콘솔에서 지우지 않았다는 것은 사람 확인 |
| 5 | `pass`가 아니면 작업 13 9번 바이트 동일, 삭제 안내 미변경 | ✓ VERIFIED | 결과가 `pass`라 10-06 T5 갈래로 넘어감. 삭제 안내 미변경은 `git log 9707dea..HEAD -- data-deletion` 0건 |

**10-05 (출력 동일·푸시·라이브)** — T4는 SC3로 합침

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | 원격 main과 푸시 후보의 production 출력 바이트 동일 | ✓ VERIFIED | 두 번째 푸시도 `final`: 「출력 동일: 파일 23개 (대상 0287ffa1d9c7, 기준 9707deab3748)」 |
| 2 | 허용 파일·pre-push 그대로·check-live가 TOOL_SHA와 같음·앞 모드 일곱·check-site 통과 | ✓ VERIFIED | `RESULT pass final 0287ffa1…` |
| 3 | 승인한 SHA를 한 번 fast-forward 푸시, 그때 열린 심사 없음 | ✓ VERIFIED | 첫 푸시(10-05) 이력 그대로. 두 번째 푸시는 10-07 T6 |
| 5 | EVIDENCE에 VoiceOver 확인 안내 | ✓ VERIFIED | 안내 절 그대로. 실제 확인은 사람 확인 |

**10-06 (Apple 릴레이 재시험, 갭)**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | DNS 그대로, 작업 6 `_dmarc` 줄 넷째 칸에 D-27 검토 결과·이유 둘·재검토 조건과 `Phase 10 D-12`·`Phase 10 D-27`·`p=none` | ✓ VERIFIED | `relay dns` 직접 실행(`_dmarc` 0줄). USER-TASKS 217행 직접 읽음. `baseline`: 「_dmarc 줄의 D-27을 D-2X로 바꾼 절차서 사본이 1건으로 실패」, 「DMARC_SHA 55d3fe10e487: 절차서 하나만 바꿨고 제목 docs:, trailer 한 줄」 |
| 2 | `relay drafts`가 양성 초안 여섯 통과, 음성 열다섯 실패 | ✓ VERIFIED | 직접 실행: 「OK 초안 양성 6개 통과, 음성 15개 실패」, `RESULT pass relay drafts` |
| 3 | 재시험 세 통의 `RELAY_MAIL<k>`·`RELAY_AUTH<k>` 짝이 이름표 숫자로만 `## 10-06` 절에 있음 | ✓ VERIFIED | EVIDENCE 직접 읽음: MAIL 셋·AUTH 셋이 짝으로 있고 다시 보낸 줄 없음. `relay`가 줄 수·꼴·짝을 판정해 통과. **편차:** 메일함 ①은 맨 위 `Authentication-Results` 한 줄에 `spf=`·`dkim=`이 없어 계획 글자대로라면 멈춰야 했으나, 사용자가 「묶음으로 읽음」(같은 단계에서 붙은 줄들)을 골랐다(10-06-SUMMARY 편차 2, EVIDENCE 메일 1 본문). `RELAY_RESULT`는 `RELAY_MAIL`에서만 계산되므로 SUP-05 판정은 이 편차와 무관하다. 결정 checkpoint 금지와의 관계는 사람 확인 항목 4 |
| 4 | `RELAY_RESULT`가 메일마다 마지막 값에서 D-29로 계산한 값과 같음 | ✓ VERIFIED | ①·② 받은편지함, 반송 0 → `pass`. `relay` 통과(계산 대조 포함) |
| 5 | `pass`이면 9번 D-11 꼴, 게이트 행 「충족」(③ 스팸이면 「알려진 한계」 함께), SUP-05 체크·`Complete` | ✓ VERIFIED | USER-TASKS 401·404행 직접 읽음(첫 줄 「확인 메일이 닿지 않는 계정은」, 가리기 주소 불릿에 두 릴레이 도메인·확인 메일 먼저·2026-12-06·`Phase 10 D-11·D-29`·닿지 않으면 대체 확인). 체크리스트 126행 「충족 — 알려진 한계: 재시험에서 메일함 ③은 스팸함」. REQUIREMENTS 51행 `- [x] **SUP-05**`, 194행 `Complete`. `relay`가 9번을 `PHASE_BASE` 블록에서 만든 기대 블록과 바이트로 비교해 통과 |
| 6 | 어느 쪽이든 9번에 Phase 10으로 미룬 문장이 없고 삭제 안내 그대로 | ✓ VERIFIED | 기준 문서·요구사항·ROADMAP에서 「Phase 10에서 정합니다」 grep 0건. 삭제 안내 커밋 0건. 앞부분(통과 아님 갈래)은 해당 없음 |
| 7 | 시험 계정은 마지막 메일 뒤 앱 탈퇴로 정리, 시험 전·후 전달 대상이 이름표로만 기록 | ✓ VERIFIED | EVIDENCE `RELAY_CLEANUP=app-withdrawal`, 시험 전 ③, 끝난 뒤 사용자 결정으로 ②(기록 증거). 콘솔 미삭제는 사람 확인 |

**10-07 (문서 고침·두 번째 푸시, 갭)**

| # | 진리 | 상태 | 근거 |
|---|------|------|------|
| 1 | 10-04-SUMMARY Apple ID 문장이 사용자 말 꼴 | ✓ VERIFIED | 10-04-SUMMARY 157행: 사용자 말, 오케스트레이터 설명, 「직접 보지는 않음」이 나뉘어 있음 |
| 2 | Play 기본 스토어 등록정보 상태가 콘솔 읽기 값으로 맞춰짐 | ✓ VERIFIED | `PROJECT.md` 43행 「아직 만들지 않았음」, 10-CONTEXT 24행 「아직 만들지 않음」, `STATE.md` 503행 「아직 만들지 않음」. `09-UAT.md` 23행·`09-VERIFICATION.md` 205행에 원래 글 뒤 「바로잡음 (2026-12-06, Phase 10 D-32)」. `STATE.md` 420행(Phase 9 UAT 결정 기록)은 그대로 |
| 3 | `PROJECT.md` 고친 뒤에도 다시 만든 `.claude/CLAUDE.md`가 같음 | ✓ VERIFIED | HEAD 전체 해시로 `docs commit` 실행: 「대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다」. 같은 실행의 다른 FAIL 넷은 HEAD가 문서 커밋 꼴이 아니라서 나는 것이라 판정에 쓰지 않음 |
| 4 | URL 대장 카카오 칸 이름이 「JavaScript SDK 도메인」, 옛 이름은 괄호에만, 체크리스트 인용 어긋남이 SUMMARY 「알려 둘 것」에, 고친 대장으로 check-live 통과 | ✓ VERIFIED | URLS.md 39행 직접 읽음. 10-07-SUMMARY 「알려 둘 것」 3. `live`(고친 대장의 커밋 `0287ffa`) 통과 |
| 5 | gap 라운드 `final` 통과 | ✓ VERIFIED | 인자 없는 `final` 직접 실행: 「푸시 라운드: gap」, 「.planning/ 밖에서 바뀐 파일 0개 (음성 대조…1개)」, 「기록 커밋 2개와 푸시 후보가 범위 안에 있고 trailer가 한 줄」, 출력 동일 23개, 앞 모드 일곱 통과, 「지금 열린 심사」 데이터 행 0, `check-site: 통과 (커밋 0287ffa1d9c7, jekyll 3.10.0)` |
| 6 | 사용자가 공개 범위를 읽고 새로 승인한 SHA 하나를 첫 제출 전에 한 번 fast-forward 푸시, `live` 통과, EVIDENCE `LIVE` | ✓ VERIFIED | 원격 main = `PUSH_APPROVED` = `0287ffa1d9c73f3e281de34b083d4a1b12f05821`(`git ls-remote`). `live` 직접 재실행 통과, EVIDENCE `LIVE=2026-12-07 00:14 KST pass`. 승인 과정·푸시 횟수·훅 실행·첫 제출 시점은 기록 증거(사람 확인 항목 4) |
| 7 | 자동 요구사항 표시 뒤에도 SUP-05가 10-06 갈래와 같고 `relay` 종료 코드 0, 단계 완료 뒤 판정·되돌림이 SUMMARY에 명령째 | ✓ VERIFIED | REQUIREMENTS 51·194행이 D-29 갈래(체크·Complete). `relay` 직접 실행 rc=0. 10-07-SUMMARY 「다음 단계로 넘길 것」에 `bash .planning/phases/10-submission-readiness/10-verify.sh relay`와 되돌림 절차 |

**점수:** 46/47 진리 확인 (insufficient_spec 1 — 10-03 T4 backstop, 사람 확인)

### Deferred Items

없음.

### Advisory (New Scope, Unevidenced)

없음. 이번 재검증에서 새로 찾은 범위 밖 발견은 결정적 근거가 있는 것(아래 「기타 경고」, 「Anti-Patterns」)만 경고·정보로 실었다.

### Required Artifacts

| Artifact | 기대 | 상태 | 세부 |
|----------|------|------|------|
| `scripts/check-live.sh` | 배포 뒤 라이브 확인 | ✓ VERIFIED | 미변경(TOOL_SHA와 같음), `live` 안에서 직접 통과 |
| `.planning/phases/10-submission-readiness/10-verify.sh` | 단계 점검 모드, `relay drafts`·재시험 라운드·`PUSH_ROUND` | ✓ VERIFIED | 위 모든 모드 rc=0 |
| `.planning/phases/10-submission-readiness/10-EVIDENCE.md` | `## 10-06`·`## 10-07` 절과 값 | ✓ VERIFIED | `DMARC_SHA`·`RELAY_MAIL1~3`·`RELAY_AUTH1~3`·`RELAY_RESULT=pass`·`RELAY_SHA`·`PUSH_ROUND=gap`·`PUSH_*`·`LIVE` |
| `.planning/baseline/USER-TASKS.md` | 작업 6 `_dmarc`(D-27), 작업 13 9번(D-29) | ✓ VERIFIED | 217행, 401·404행 |
| `.planning/baseline/CONSOLE-CHECKLIST.md` | Apple 게이트 행 재시험 결과 | ✓ VERIFIED | 126행 |
| `.planning/REQUIREMENTS.md` | SUP-05 체크·Complete | ✓ VERIFIED | 51·194행 |
| `.planning/baseline/URLS.md`, `PROJECT.md`, `10-04-SUMMARY.md` | D-32 고침 | ✓ VERIFIED | 위 10-07 T1·T2·T4 |
| `CLAUDE.md`, `.claude/CLAUDE.md`, `ROADMAP.md`, 그 밖 기준 문서 | 이전 확인 그대로 | ✓ VERIFIED | `docs`·`baseline`·`checklist`·`inventory` |

GSD `verify.artifacts`: 계획 일곱 모두 `all_passed: true` (5/5, 4/4, 3/3, 3/3, 2/2, 5/5, 6/6).

### Key Link Verification

GSD `verify.key-links`: 계획 일곱 모두 `all_verified: true` (4/4, 2/2, 3/3, 2/2, 2/2, 3/3, 3/3). 패턴 확인에 더해 동작도 봤다: `relay`가 EVIDENCE `RELAY_MAIL`에서 결과를 계산해 `RELAY_RESULT`·USER-TASKS 9번(`PHASE_BASE` 바이트 비교)·REQUIREMENTS SUP-05 두 곳과 맞춰 봄(음성 대조 rc 포함), `final`이 `PUSH_ROUND=gap`으로 허용 범위와 기록 커밋을 고름, `live`가 푸시한 커밋으로 check-live를 부름.

### Data-Flow Trace (Level 4)

해당 없음(동적 렌더링 없음). check-live 입력 흐름(대장 라이브 행 → URL 10개)은 이전 그대로 확인됐다.

### Behavioral Spot-Checks

| 동작 | 명령 | 결과 | 상태 |
|------|------|------|------|
| 재시험 기록 꼴 | `10-verify.sh relay drafts` | 양성 6 통과, 음성 15 실패, rc=0 | ✓ PASS |
| 재시험 판정 | `10-verify.sh relay` | `RESULT pass relay bff633275d43`, rc=0 | ✓ PASS |
| DNS 그대로 | `10-verify.sh relay dns` | SPF 한 줄, DKIM 있음, MX 한 줄, `_dmarc` 0줄 | ✓ PASS |
| `_dmarc` 줄·DMARC_SHA | `10-verify.sh baseline` | `RESULT pass baseline 4b26d1566e12` | ✓ PASS |
| 두 번째 푸시 후보 | `10-verify.sh final` (인자 없음) | `RESULT pass final 0287ffa1…`, rc=0 | ✓ PASS |
| 라이브 | `10-verify.sh live` | `check-live: 통과 (커밋 0287ffa1d9c7, URL 10개, 404 11개)`, rc=0 | ✓ PASS |
| 유출 점검 | `10-verify.sh leaks` | `RESULT pass leaks HEAD` | ✓ PASS |
| 릴레이 받은편지함 도착 | (사람 시험, 기록) | ①·② inbox, ③ spam(알려진 한계), 반송 0 | ✓ PASS (기록 증거) |

### Probe Execution

`scripts/*/tests/probe-*.sh` 없음. 단계 점검은 `10-verify.sh` 모드로 위에서 직접 돌렸다.

### Requirements Coverage

| 요구사항 | 계획 | 설명 | 상태 | 근거 |
|----------|------|------|------|------|
| SUBMIT-01 | 10-02, 10-03 | 콘솔별 입력값 체크리스트 | ✓ SATISFIED | SC1 |
| SUBMIT-02 | 10-03 | 카카오·네이버 소개 자료 목록 | ✓ SATISFIED | SC2 |
| SUBMIT-03 | 10-01, 10-05 | 배포 후 URL 확인 절차와 심사 중 푸시 자제 규칙 | ✓ SATISFIED | SC3·SC4 |
| SITE-04 | 10-01, 10-05 | 기존·새 URL 200, 경로 불변 | ✓ SATISFIED | `live`·`paths` 직접 실행 |
| SUP-05 | 10-02, 10-04, 10-06, 10-07 | Apple 릴레이 답장 반송 없음(SPF/DKIM, 발신 도메인 등록) | ✓ SATISFIED (이전 BLOCKED → 닫힘) | SC5. REQUIREMENTS `[x]`·`Complete` |

`grep -n -E 'SUBMIT-0[123]|SITE-04|SUP-05|Phase 10' .planning/REQUIREMENTS.md`(이번 세션 실행)의 Phase 10 추적 표 행은 다섯(SITE-04·SUP-05·SUBMIT-01·SUBMIT-02·SUBMIT-03)뿐이고 모두 계획 `requirements`에 선언돼 있다. 고아 요구사항 없음.

파일 표시 참고: 지금 `REQUIREMENTS.md`는 SUP-05만 체크·`Complete`이고, 나머지 넷(SITE-04·SUBMIT-01·SUBMIT-02·SUBMIT-03)은 체크 없음·`Gaps Found`다. 첫 검증이 gaps_found로 끝났을 때 `requirements.revert-phase`가 되돌린 표시이고, 단계 완료(`phase.complete`) 때 `Complete`로 바뀐다. 검증자 판정은 다섯 모두 SATISFIED이며 `REQUIREMENTS.md`는 고치지 않았다.

### 금지 사항 (prohibitions, 모두 judgment 등급 — 검증자 판정은 비권위적)

10-01~10-05의 열다섯은 이전 보고서 판정 그대로이고(flagged 다섯: 10-02 앱 저장소 내부 글 미전재, 10-03 콘솔 읽기 중 버튼, 10-04 시험 계정 콘솔 삭제, 10-05 푸시 횟수·훅, 10-05 첫 제출 시점), 갭 계획 열둘은 아래와 같다.

| 계획 | 금지 | 검증자 판정 | 근거 |
|------|------|-------------|------|
| 10-06 | 메일함 ①②③·봉투 발신 도메인 이름 기재 (D-31) | 판단 불가 — flagged | `leaks` 통과. 흔한 메일 서비스 이름 낱말 grep이 `## 10-06` 절·두 SUMMARY·`9707dea..HEAD` 커밋 메시지에서 0건(어림). 비공개 메모의 대응은 검증자가 읽지 않음 |
| 10-06 | 릴레이 주소·Apple ID·머리 원문·uid·DKIM 값·계정 이메일 기록 | 지켜짐 | `leaks`(SHAPE·facts·deny), `relay`의 `## 10-06` 절 검사 |
| 10-06 | DNS 변경·변경 안내 | 지켜짐 | `relay dns` 결과가 10-04와 같은 꼴, `_dmarc` 0줄 |
| 10-06 | 시험 계정 콘솔 삭제 | 판단 불가 — flagged | `RELAY_CLEANUP=app-withdrawal`는 기록뿐 |
| 10-06 | `data-deletion/index.html` 수정 | 지켜짐 | 커밋 0건 |
| 10-06 | `pass`가 아닌데 SUP-05 Complete | 지켜짐 | 결과 `pass`, `relay`가 양쪽 대조 |
| 10-06 | 새 결정 checkpoint·두 결과 밖 갈래 | 부분 — flagged | 결과 갈래는 D-29 하나. 다만 실행 중 사용자 결정 둘(iCloud+ 구독, 메일함 ① 「묶음으로 읽음」)이 있었다(10-06-SUMMARY 편차 1·2). 계획이 「멈춤」으로 정한 자리에서 고른 것이라 허용 범위인지는 사람 판단 |
| 10-07 | 미승인 SHA·두 번 이상 푸시·훅 건너뜀 | 부분 확인 — flagged | 원격 main = 승인 SHA. 훅 통과 줄·횟수는 기록뿐 |
| 10-07 | `.planning/` 밖 변경·사이트 출력 변경 | 지켜짐 | `final` 0개, 출력 동일 23개 |
| 10-07 | 첫 제출을 이 푸시보다 먼저 | 판단 불가 — flagged | 사용자 진술(「아직 어느 콘솔에도 내지 않음」)과 「지금 열린 심사」 데이터 행 0 |
| 10-07 | 범위 밖 일(REVIEW 13건, `phone` 커밋, 사람 확인 넷) | 지켜짐 | `.planning/` 밖 변경 0, REVIEW 항목 open 그대로 |
| 10-07 | 메일함 이름 기재 (D-31) | 판단 불가 — flagged | 10-06 첫 행과 같음. 10-07-SUMMARY는 공개 범위 읽기에서 걸린 두 곳을 다시 써서 뺐다고 기록 |

unverified-prohibition — human review recommended: 이전 다섯 + 새 넷(D-31 이름 기재를 한 항목으로 묶음, 콘솔 삭제, 결정 checkpoint, 푸시·첫 제출).

### Anti-Patterns Found

| 파일 | 줄 | 패턴 | 심각도 | 영향 |
|------|----|------|--------|------|
| `.planning/baseline/USER-TASKS.md` | 404 | 이전 「Phase 10에서 정합니다」 | — | 닫힘(D-11 꼴로 바뀜) |
| `scripts/check-live.sh` | 112-149 | 10-REVIEW WR-01~05, WR-08 open | ⚠️ Warning | 현재 통과를 거짓으로 만든 증거 없음. 복구·오류 경로의 운영 혼선 가능 |
| `CLAUDE.md`, `.claude/CLAUDE.md` | 방침 구간 | WR-06 D-14·D-15 우선순위 미기재 | ⚠️ Warning | 심사 중 check-live 실패 시 어느 규칙이 앞서는지 불명확 |
| `CLAUDE.md` | Deploy | WR-07 출력 동일 손 절차에 실제 경로·빌드 성공 확인 빠짐 | ⚠️ Warning | 손 절차로 하면 거짓 「같음」 가능(`10-verify.sh same`은 바르게 함) |
| `.planning/baseline/CONSOLE-CHECKLIST.md` | 카카오 절 | 「옛 콘솔 이름」 인용이 고친 URL 대장 글과 어긋남, 「앱 대표 도메인」 행의 스킴 표기 어긋남 | ℹ️ Info | 10-07-SUMMARY 「알려 둘 것」 1·3에 기록, `CHECKLIST_SHA` 고정이라 다음 체크리스트 수정 때 맞춤 |

TBD·FIXME·XXX 부채 표지: 갭 계획이 고친 파일 아홉(`10-verify.sh`, EVIDENCE, USER-TASKS, 체크리스트, REQUIREMENTS, URLS, PROJECT, 10-04-SUMMARY, 10-CONTEXT)에서 `mktemp` 템플릿 밖 0건.

### 기타 경고 (갭 아님)

- **사이트 `phone` 먼저 올리기:** 체크리스트 Play 절 「개발자 전화번호 — 다름 — 고칠 쪽: 사이트」와 「남은 제출」 머리의 안내 그대로다. 어느 심사든 내기 전에 `phone` 커밋(사이트 출력 변경, 처리방침 `#officer`·위치약관 `#operator`·`#manager`에도 그려짐)을 따로 올리고 라이브를 확인해야 한다. 체크리스트가 순서를 안내하므로 SC1은 충족하지만, 「체크리스트만 따라 한 번에 제출」 전에 사용자가 줄 값과 문서 개정 규칙 검토가 먼저 필요하다. 갭 계획이 범위 밖으로 정했다(D-32).
- **Google 사용자 지원 이메일:** 「다름 — 콘솔 제약」 그대로. 기록돼 있으나 해소되지 않음.
- **메일함 ③ 스팸 분류(알려진 한계):** 인증이 모두 `pass`인데도 두 번 스팸함이었다. ③은 시험한 Apple 계정의 기본 전달 대상이었다. 실제 사용자의 전달 대상 메일함에 따라 지원 답장이 스팸함에 갈 수 있으므로, 작업 13 9번의 「확인 메일이 닿지 않으면 대체 확인」 갈래가 이 경우를 받는다.
- **이력 다시 쓰기:** 10-07에서 푸시하지 않은 커밋 여섯을 사용자 승인으로 다시 만들었고(D-31 글 두 곳 제거), Wave 7 시작 기록 커밋 amend 한 번이 있다. 공통 규칙 3의 예외로 EVIDENCE·10-07-SUMMARY에 기록됐고 `DMARC_SHA`·`RELAY_SHA`는 바뀌지 않았다(`baseline`·`relay`가 두 SHA를 판정해 통과).
- **10-REVIEW WR 8·IN 5 open:** 지난 리뷰 뒤 `.planning/` 밖 변경 0이라 새 리뷰는 없었다. advisory로 남는다.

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

### 4. 금지 사항 확인 (flagged 아홉)

**Test:** 위 「금지 사항」의 flagged 항목을 확인한다. 이전 다섯과, 갭 계획의 D-31 메일함 이름 미기재(비공개 메모 기준), 재시험 계정 콘솔 미삭제, 실행 중 사용자 결정 둘이 결정 checkpoint 금지의 허용 범위였는지, 두 번째 푸시가 한 번·훅 통과·첫 제출 전이었는지.
**Expected:** 모두 지켜졌다.
**Why human:** 콘솔 조작·푸시 횟수·첫 제출 시점·비공개 이름 대응은 저장소에서 볼 수 없다.

### Gaps Summary

이전 갭(SUP-05, 성공 기준 5)은 닫혔다. DNS는 그대로 둔 채(`_dmarc` 0줄, D-27 검토 결과는 절차서 작업 6에 기록) 전달 대상 메일함 셋으로 다시 시험했고, ①·②는 받은편지함, ③은 스팸함, 반송은 0이었다. 재시험 전에 커밋된 통과 규칙 D-29로 계산한 결과는 `pass`이고, `relay`가 이 계산과 절차서 9번(D-11 꼴)·체크리스트 게이트 행(「충족 — 알려진 한계」)·REQUIREMENTS SUP-05(체크·Complete)를 함께 맞춰 봐 통과했다. 기록 꼴은 시험 전에 `relay drafts`(양성 6, 음성 15)로 증명됐다.

10-07은 문서 어긋남 셋(D-32)을 고쳤고, 두 번째 푸시(`0287ffa`)는 `.planning/` 밖 변경 0·출력 동일로 판정된 뒤 라이브 확인까지 통과했다. 지금 원격 main에서 URL 대장 라이브 행 10개가 모두 리디렉션 없이 200이고, 여섯 경로 제목이 같으며, 올리지 않는 파일 11개가 404다.

FAILED 진리는 없다. 남은 것은 사람 확인 넷(VoiceOver, 설명 문구 초안, 「지금 열린 심사」 운영, judgment 금지 사항)이라 상태는 `human_needed`다. 「체크리스트만 따라 한 번에 제출」하기 전에 사이트 `phone` 커밋이 먼저라는 점은 체크리스트가 안내하는 경고로 남는다.

---

_Verified: 2026-12-06T15:34:26Z_
_Verifier: Claude (gsd-verifier)_
