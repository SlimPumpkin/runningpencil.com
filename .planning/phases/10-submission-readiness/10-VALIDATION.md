---
phase: "10"
slug: "submission-readiness"
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: draft
nyquist_compliant: false
wave_0_complete: false
created: "2026-12-06"
---

# Phase 10 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.
> 출처는 `10-RESEARCH.md` §Validation Architecture입니다. 테스트 러너가 없으므로 bash 점검 스크립트(`scripts/check-site.sh`, 새 `scripts/check-live.sh`, 단계 판정 스크립트 `10-verify.sh`), grep 단언, 라이브 `curl`, 사람 확인(콘솔 읽기, Apple 릴레이 시험, VoiceOver)으로 검증합니다. 과제 ID와 계획 번호는 계획이 정한 뒤 채웁니다.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | 없음(테스트 러너 없음). `scripts/check-site.sh`(pre-push 빌드 점검) + `scripts/check-live.sh`(이 단계에서 새로 만드는 배포 뒤 라이브 점검) + `10-verify.sh`(이 단계 판정 스크립트, 09-verify의 공통부를 따름, bash 3.2 호환) |
| **Config file** | none — 판정 스크립트와 기록(`10-EVIDENCE.md`)은 이 단계 폴더에 둡니다(Wave 0) |
| **Quick run command** | `bash scripts/check-site.sh` / `bash scripts/check-live.sh` |
| **Full suite command** | `bash .planning/phases/10-submission-readiness/10-verify.sh final <sha>` → 사용자 SHA 승인 → 푸시 → `bash scripts/check-live.sh <sha>`와 `10-verify.sh live <sha>` |
| **Estimated runtime** | `check-site.sh` 약 30초, `check-live.sh` 라이브가 맞으면 약 10초(Pages 빌드 대기 420초 + 라이브 재확인 120초. 도구 10분 제한 안에 들도록 계획에서 나눔, 시간 초과면 종료 코드 3으로 다시 돌림), `final`은 빌드 비교가 들어가 몇 분 |

---

## Sampling Rate

- **After every task commit:** Run 그 과제에 맞는 `10-verify.sh` 모드 + `bash scripts/check-site.sh`. 모든 모드는 먼저 `leaks`(공개될 추가 줄·커밋 메시지에 `prepare/publish-deny.txt` 글 0건, `_data/company.yml` 값 순증 0)를 돌립니다
- **After every plan wave:** Run `bash 10-verify.sh leaks`와 그 웨이브에서 바뀐 문서의 모드
- **Before `/gsd-verify-work`:** 푸시 전 `final` 통과, 푸시 뒤 `check-live.sh`와 `live` 통과
- **Max feedback latency:** 과제 단위 점검 기준 약 60초. `same`·`final`(빌드 비교)과 라이브 대기는 몇 분 걸릴 수 있습니다

---

## Per-Task Verification Map

과제 ID는 계획이 정한 뒤 채웁니다. 아래는 요구사항·결정별로 계획이 덮어야 할 판정입니다.

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| TBD | TBD | TBD | SITE-04 | — | 대장 라이브 행 10개가 200·리디렉션 없음, 고정 6경로 제목 일치, 내부 파일 404 | live | `bash scripts/check-live.sh` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SITE-04 | — | 기존 3경로가 마일스톤 시작 `3530c42`(D-25)와 같은 파일 경로·제목, 지우거나 옮긴 커밋 0 | git 대조 | `bash 10-verify.sh paths` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SUBMIT-03 | — | 두 `CLAUDE.md` 방침 구간이 같고 D-14·D-15 규칙이 「작업 규칙」 끝 세 불릿보다 앞에 있음, Ground Rules에 같은 뜻, 생성 구간이 재생성본과 같음 | grep·cmp | `bash 10-verify.sh docs` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SUBMIT-03 | — | 라이브 확인 스크립트 음성 대조: 슬래시 없는 URL을 넣은 대장 사본·틀린 제목 사본·없는 경로 사본에서 실패, 원본에서 통과 | 음성·양성 | `bash 10-verify.sh livecheck` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SUBMIT-01 | T-10-leak | 체크리스트에 콘솔 8곳 절, 필드마다 「지금 값/사이트 정본/같음·다름」, 필수 사실값·이메일 게이트 칸, 「켤 때 할 일」 절, D-21 항목, 식별자·계정 이메일 없음 | grep 구조 | `bash 10-verify.sh checklist` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SUBMIT-02 | — | 카카오·네이버 「낸 것」·「다시 낼 목록」 절과 공식 문서 출처 | grep | `bash 10-verify.sh checklist` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SUP-05 | — | SPF 한 줄, DKIM 레코드 있음(값은 기록하지 않음) | dig | `dig +short runningpencil.com TXT`의 `"v=spf1` 줄이 1개, `dig +short google._domainkey.runningpencil.com TXT`가 비지 않음 | ✅ | ⬜ pending |
| TBD | TBD | TBD | D-17·D-23 | — | 고친 행에 트리거 인용이 있고 이동표의 옛 줄 번호가 남지 않음, 인용 줄이 앱 커밋에서 실제로 그 글 | grep + `git -C 앱 show` | `bash 10-verify.sh inventory` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | 공개 범위(D-13) | T-10-leak | 공개될 추가 줄·커밋 메시지에 deny 목록 0건, `_data` 값 순증 0 | grep | `bash 10-verify.sh leaks` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | D-14 | — | 출력이 그대로인 푸시: 원격 main 빌드와 후보 빌드가 바이트까지 같음 | 빌드 비교 | `bash 10-verify.sh same <sha>` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `.planning/phases/10-submission-readiness/10-verify.sh` — 모드 `leaks`(공통, 먼저), `paths`, `livecheck`, `docs`, `inventory`, `checklist`, `same`, `final`, `live`. 09-verify의 공통부(종료 코드 0/1/2/3, `RESULT pass/fail`, `bad`/`die`, EVIDENCE 읽기)를 따름
- [ ] `.planning/phases/10-submission-readiness/10-EVIDENCE.md` — `MILESTONE_BASE=3530c42…`(D-25), 커밋 SHA, 실행 결과, 사람 확인 결과(값 없이)
- [ ] `scripts/check-live.sh` — 이 단계의 산출물이자 검증 도구

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| 콘솔 8곳에 지금 등록된 값이 사이트 정본과 같은지 | SUBMIT-01 | 로그인한 콘솔 화면이라 스크립트로 읽을 수 없음(D-02) | Claude in Chrome으로 읽기만(먼저 `list_connected_browsers`로 SlimPumpkin 관리자 계정인지 확인), 콘솔 하나씩 사실을 보이고 사용자 확인. 안 열리면 화면·메뉴 경로·답 꼴을 적어 사용자에게 읽어 달라고 함 |
| Apple Email Sources에 도메인과 지원 주소 등록, SPF 통과 표시 | SUP-05 | Apple Developer 콘솔 설정은 사용자가 함 | 사용자가 등록(D-08 2번, D-24) 뒤 표의 표시 문구를 그대로 알려 줌 |
| 릴레이 주소로 보낸 지원 답장이 도착하고 반송 없음, 헤더 판정 | SUP-05 | prod 앱 로그인과 받은편지함 확인이 필요 | D-08 3~5번. 기록은 Return-Path 도메인, SPF 판정, DKIM 판정과 `d=` 도메인을 도메인 이름만으로(D-10·D-24) |
| 시험 계정을 앱 탈퇴로 정리 | SUP-05 / D-19 | 앱 화면 조작 | 사용자가 prod 앱에서 탈퇴, 정리가 됐는지 확인(콘솔에서 지우지 않음) |
| iPhone Safari VoiceOver로 법적 페이지 표 읽기·가로 밀기·다음 요소 | D-20 | 실기기 보조기술 | 단계 끝 UAT. Claude가 볼 페이지와 순서를 안내 |
| 푸시 SHA 승인과 공개될 글 전부 읽기 | 공개 범위 | 사람 승인 규칙 | `final` 통과 뒤 공개될 추가 줄·커밋 메시지를 보이고 SHA를 승인받음 |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 60s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
