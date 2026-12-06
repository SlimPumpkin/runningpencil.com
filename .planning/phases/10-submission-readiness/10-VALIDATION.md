---
phase: "10"
slug: "submission-readiness"
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: validated
nyquist_compliant: true
wave_0_complete: true
created: "2026-12-06"
validated: "2026-12-06"
---

# Phase 10 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.
> 출처는 `10-RESEARCH.md` §Validation Architecture입니다. 테스트 러너가 없으므로 bash 점검 스크립트(`scripts/check-site.sh`, 이 단계에서 만든 `scripts/check-live.sh`, 단계 판정 스크립트 `10-verify.sh`), grep 단언, 라이브 `curl`, 사람 확인(콘솔 읽기, Apple 릴레이 시험, VoiceOver)으로 검증합니다. 과제 ID와 계획 번호는 실행이 끝난 뒤(2026-12-06) 채웠습니다.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | 없음(테스트 러너 없음). `scripts/check-site.sh`(pre-push 빌드 점검) + `scripts/check-live.sh`(이 단계에서 만든 배포 뒤 라이브 점검) + `10-verify.sh`(이 단계 판정 스크립트, 09-verify의 공통부를 따름, bash 3.2 호환) |
| **Config file** | none — 판정 스크립트와 기록(`10-EVIDENCE.md`)은 이 단계 폴더에 있습니다 |
| **Quick run command** | `bash scripts/check-site.sh` / `bash scripts/check-live.sh` |
| **Full suite command** | `bash .planning/phases/10-submission-readiness/10-verify.sh final` → 사용자 SHA 승인 → 푸시 → `bash .planning/phases/10-submission-readiness/10-verify.sh live`(안에서 `scripts/check-live.sh <sha>`를 부름) |
| **Estimated runtime** | `check-site.sh` 약 30초, `check-live.sh` 라이브가 맞으면 1분 안(10-05 첫 실행 46초. Pages 빌드 대기 상한 420초 + 라이브 재확인 120초, 시간 초과면 종료 코드 3으로 다시 돌림), `final`은 빌드 비교가 들어가 몇 분 |

---

## Sampling Rate

- **After every task commit:** Run 그 과제에 맞는 `10-verify.sh` 모드 + `bash scripts/check-site.sh`. 모든 모드는 먼저 `leaks`(공개될 추가 줄·커밋 메시지에 `prepare/publish-deny.txt` 글 0건, `_data/company.yml` 값 순증 0)를 돌립니다
- **After every plan wave:** Run `bash 10-verify.sh leaks`와 그 웨이브에서 바뀐 문서의 모드
- **Before `/gsd-verify-work`:** 푸시 전 `final` 통과, 푸시 뒤 `check-live.sh`와 `live` 통과
- **Max feedback latency:** 과제 단위 점검 기준 약 60초. `same`·`final`(빌드 비교)과 라이브 대기는 몇 분 걸릴 수 있습니다

---

## Per-Task Verification Map

> Status는 2026-12-06 단계 끝 감사에서 다시 돌린 결과입니다(HEAD는 10-05 기록 커밋 뒤, 원격 main은 푸시한 `9707dea`). 모드 열(`leaks`·`livecheck`·`paths`·`docs commit`·`inventory`·`baseline`·`checklist`·`relay`·`relay dns`·`live`)이 모두 종료 코드 0이었고, `final`은 원격 main이 푸시 뒤(`PUSH_SHA`)인 상태에서 통과했습니다. 각 PLAN의 `<automated>bash -c …` 명령 일곱도 그대로 꺼내 돌려 모두 종료 코드 0이었습니다. 「Automated Command」 칸의 모드는 모두 `10-verify.sh`의 모드입니다.
> SUP-05는 판정이 녹색이어도 요구사항이 채워진 것은 아닙니다. `relay`는 `RELAY_RESULT`가 무엇이든 두 갈래로 판정하고, 이번 결과는 `spam`(반송 없음, 스팸함 도착)이라 성공 기준 5는 미충족입니다. 이 점은 단계 검증이 판정합니다.

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 10-01-01 | 01 | 1 | SUBMIT-03 · SITE-04 | T-10-02 · T-10-05 | 대장 라이브 행 10개가 200·리디렉션 없음, 고정 6경로 제목 일치, 빌드 대기 함수 하나에만 `gh api`, 실행 비트 | live · 정적 | `livecheck` + `bash -c` (check-live 문법·실행 비트·`gh api` 수) | ✅ | ✅ green |
| 10-01-02 | 01 | 1 | SITE-04 | T-10-02 · T-10-03 | 올리지 않는 파일 404, 대장과 페이지 파일 대조, 음성 대조 넷(슬래시 없는 URL·틀린 제목·없는 경로·대장에서 빠진 페이지)에서 실패, 기존 3경로가 마일스톤 시작 `3530c42`(D-25)와 같은 파일 경로·제목이고 지우거나 옮긴 커밋 0 | 음성·양성 · git 대조 | `livecheck` + `paths` | ✅ | ✅ green |
| 10-01-03 | 01 | 1 | SUBMIT-03 | T-10-04 | 두 `CLAUDE.md` 「작업 규칙」에 D-14·D-15 규칙, 두 방침 구간이 같음 | grep·cmp | `bash -c` (10-01 Task 3 두 명령) | ✅ | ✅ green |
| 10-01-04 | 01 | 1 | SUBMIT-03 | T-10-01 · T-10-04 | 열 문서가 한 커밋(`DOCS_SHA`), Ground Rules에 같은 뜻, 생성 구간이 재생성본과 같음, trailer 한 줄 | grep·cmp | `docs commit` | ✅ | ✅ green |
| 10-02-01 | 02 | 2 | SUBMIT-01 (D-17·D-23) | T-10-06 · T-10-07 | 고친 행에 트리거 인용이 있고 옛 줄 번호가 남지 않음, 인용 줄이 앱 커밋에서 실제로 그 글 | grep + 앱 커밋 대조 | `inventory` | ✅ | ✅ green |
| 10-02-02 | 02 | 2 | SUBMIT-01 · SUP-05 (D-06·D-12·D-18) | T-10-07 · T-10-08 | 절차서 DMARC 보류·Auth 삭제 규칙, 이름 표·09 D-01·U13의 D-06 결과 | grep | `baseline` | ✅ | ✅ green |
| 10-03-01 | 03 | 3 | SUBMIT-01 · SUBMIT-02 | T-10-09 · T-10-12 | 체크리스트 틀: 콘솔 8곳 절, 필드마다 「지금 값/사이트 정본/같음·다름」, 정적 절, 대장과 같은 주소 | grep 구조 | `checklist draft` (Task 3 뒤에는 `checklist`가 같은 판정을 포함) | ✅ | ✅ green |
| 10-03-02 | 03 | 3 | SUBMIT-01 · SUBMIT-02 | T-10-09 · T-10-10 · T-10-11 | 콘솔 읽기 뒤 「읽기 전」 칸 0, `CONSOLE_READ` 기록 | 정적 대조 + 사람 확인 | `bash -c` (10-03 Task 2) | ✅ | ✅ green |
| 10-03-03 | 03 | 3 | SUBMIT-01 · SUBMIT-02 | T-10-09 · T-10-12 | U9 닫음, 카카오·네이버 「낸 것」·「다시 낼 목록」, 식별자·계정 이메일 없음, `CHECKLIST_SHA` | grep 구조 | `checklist` | ✅ | ✅ green |
| 10-04-01 | 04 | 4 | SUP-05 | T-10-13 · T-10-14 | SPF 한 줄, DKIM 레코드 있음(값은 기록하지 않음) | dig | `relay dns` | ✅ | ✅ green |
| 10-04-02 | 04 | 4 | SUP-05 | T-10-13 · T-10-15 · T-10-16 | `RELAY_*` 기록(발신처 등록, SPF 표시, 봉투 도메인 갈래, SPF·DKIM 판정, 결과, 정리 방법) | 정적 대조 + 사람 확인 | `bash -c` (10-04 Task 2) | ✅ | ✅ green |
| 10-04-03 | 04 | 4 | SUP-05 | T-10-13 | 결과에 따른 절차서 9번 처리(결과 `spam`이라 그대로), 체크리스트 Apple 절 | grep | `relay` + `checklist` | ✅ | ✅ green |
| 10-05-01 | 05 | 5 | SUBMIT-03 · SITE-04 (D-14·D-26) | T-10-17 · T-10-18 · T-10-19 | 원격 main 빌드와 후보 빌드가 바이트까지 같음(음성 대조 포함), 허용 파일 다섯, pre-push·check-live 그대로, 기록 커밋 trailer, 앞 모드 일곱, 열린 심사 0, check-site | 빌드 비교 · 정적 | `final` (`same` 포함) | ✅ | ✅ green |
| 10-05-02 | 05 | 5 | SUBMIT-03 · SITE-04 | T-10-17 · T-10-20 | 원격 main이 승인한 SHA, check-live 통과, 3경로 대조, `PUSH_APPROVED`·`LIVE` 기록 | live · 정적 | `live` + `bash -c` (10-05 Task 2) | ✅ | ✅ green |
| 10-05-03 | 05 | 5 | SITE-04 (D-20) | T-10-20 | VoiceOver 안내 절(표 일곱), 기록 커밋이 EVIDENCE 하나, 커밋 뒤에도 `live` 통과 | live · 정적 | `live` + `bash -c` (10-05 Task 3) | ✅ | ✅ green |
| (전 과제) | 01~05 | 1~5 | 공개 범위(D-13) | T-10-01 · T-10-07 · T-10-09 · T-10-13 · T-10-18 | 공개될 추가 줄·커밋 메시지에 deny 목록 0건, `_data` 값 순증 0(고정 예외 3줄 따로 셈), 식별자 꼴 0 | grep | `leaks` (모든 모드가 먼저 돎) | ✅ | ✅ green |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [x] `.planning/phases/10-submission-readiness/10-verify.sh` — 모드 `leaks`(공통, 먼저), `livecheck`, `paths`, `docs`, `inventory`, `baseline`, `checklist`, `relay`, `same`, `final`, `live`. 09-verify의 공통부(종료 코드 0/1/2/3, `RESULT pass/fail`, `bad`/`die`, EVIDENCE 읽기)를 따름
- [x] `.planning/phases/10-submission-readiness/10-EVIDENCE.md` — `MILESTONE_BASE`(D-25), 커밋 SHA, 실행 결과, 사람 확인 결과(값 없이)
- [x] `scripts/check-live.sh` — 이 단계의 산출물이자 검증 도구

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions | Result (2026-12-06) |
|----------|-------------|------------|-------------------|---------------------|
| 콘솔 8곳에 지금 등록된 값이 사이트 정본과 같은지 | SUBMIT-01 | 로그인한 콘솔 화면이라 스크립트로 읽을 수 없음(D-02) | Claude in Chrome으로 읽기만(먼저 `list_connected_browsers`로 운영 팀 관리자 계정인지 확인), 콘솔 하나씩 사실을 보이고 사용자 확인. 안 열리면 화면·메뉴 경로·답 꼴을 적어 사용자에게 읽어 달라고 함 | 10-03에서 함(체크리스트 「같음·다름」 칸과 EVIDENCE `CONSOLE_READ`) |
| Apple Email Sources에 도메인과 지원 주소 등록, SPF 통과 표시 | SUP-05 | Apple Developer 콘솔 설정은 사용자가 함 | 사용자가 등록(D-08 2번, D-24) 뒤 표의 표시 문구를 그대로 알려 줌 | 10-04에서 함(`RELAY_SOURCES`·`RELAY_SPF_MARK`) |
| 릴레이 주소로 보낸 지원 답장이 도착하고 반송 없음, 헤더 판정 | SUP-05 | prod 앱 로그인과 받은편지함 확인이 필요 | D-08 3~5번. 기록은 Return-Path 도메인, SPF 판정, DKIM 판정과 `d=` 도메인을 도메인 이름만으로(D-10·D-24) | 10-04에서 함. 반송 없음, 스팸함 도착(`RELAY_RESULT=spam`), 성공 기준 5 미충족 |
| 시험 계정을 앱 탈퇴로 정리 | SUP-05 / D-19 | 앱 화면 조작 | 사용자가 prod 앱에서 탈퇴, 정리가 됐는지 확인(콘솔에서 지우지 않음) | 10-04에서 함(`RELAY_CLEANUP`) |
| iPhone Safari VoiceOver로 법적 페이지 표 읽기·가로 밀기·다음 요소 | D-20 | 실기기 보조기술 | 단계 끝 UAT. EVIDENCE `## VoiceOver 확인 안내 (D-20)`의 순서와 표 일곱 | 대기 — 단계 끝 UAT |
| 푸시 SHA 승인과 공개될 글 전부 읽기 | 공개 범위 | 사람 승인 규칙 | `final` 통과 뒤 공개될 추가 줄·커밋 메시지를 보이고 SHA를 승인받음 | 10-05에서 함(`PUSH_APPROVED`) |

---

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING references
- [x] No watch-mode flags
- [x] Feedback latency: 과제 단위 점검 기준. `same`·`final`(빌드 비교)과 `live`(라이브 대기)는 빌드·배포로 확인하는 방식이라 예외
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** validated 2026-12-06

## Validation Audit 2026-12-06

| Metric | Count |
|---|---|
| Gaps found | 0 |
| Resolved | 0 |
| Escalated | 0 |
