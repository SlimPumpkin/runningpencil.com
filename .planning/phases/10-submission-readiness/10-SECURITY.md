---
phase: "10"
slug: "submission-readiness"
status: verified
# threats_open = count of OPEN threats at or above workflow.security_block_on severity (the blocking gate)
threats_open: 0
asvs_level: 1
created: "2026-12-06"
---

# Phase 10 — Security

> Per-phase security contract: threat register, accepted risks, and audit trail.
> 근거: 계획 10-01~10-05의 `<threat_model>`(계획할 때 작성). 고유 ID는 20개(T-10-01~20)이고, 다섯 계획에 모두 있는 `T-10-SC`가 따로 하나 있습니다. SUMMARY 다섯에는 Threat Flags 절이 없습니다.
> 이 단계에서 한 일: 배포 뒤 라이브 확인 스크립트(`scripts/check-live.sh`)와 D-14·D-15 운영 규칙을 넣었습니다. 데이터 목록과 기준 문서를 고치고, 콘솔 제출 체크리스트를 만들었습니다. 콘솔 여덟 곳은 읽기만 했고, Apple 발신처 등록과 릴레이 답장 시험을 했습니다. 마지막으로 사이트 출력이 바뀌지 않는 푸시를 한 번 하고(`9707dea`, 2026-12-06) 라이브를 확인했습니다.
>
> 점검은 ASVS L1(grep 수준)로 했습니다. 모든 위협에 근거가 있어, 워크플로의 L1 규칙에 따라 오케스트레이터가 HEAD `b608dce`에서 확인했고 감사 에이전트는 띄우지 않았습니다. 근거는 `10-EVIDENCE.md`(아래 EV), `10-verify.sh`(아래 VS), 저장소 파일과 git 객체, 2026-12-06 단계 끝에 다시 돌린 점검(`10-VALIDATION.md`: 모드 열 개, 푸시 뒤 `final`, 계획의 `bash -c` 일곱 모두 통과)입니다. `_data/company.yml`의 값은 출력하지 않고 키 이름과 건수만 셌습니다.

---

## Trust Boundaries

| Boundary | Description | Data Crossing |
|----------|-------------|---------------|
| 로컬 커밋 → 원격 `main` (배포·공개) | 푸시가 곧 배포이고 원격 main 뒤의 모든 커밋과 메시지가 공개됩니다. pre-push 훅, `final`, 사람의 전체 읽기와 SHA 승인이 마지막 관문입니다 (10-05) | 문서·스크립트·커밋 메시지 (공개) |
| 로그인한 콘솔 화면 → 공개 체크리스트·EVIDENCE | 콘솔에서 읽은 값이 공개 문서로 옮겨질 수 있고, 읽는 중 클릭이 콘솔 상태를 바꿀 수 있습니다 (10-03) | 콘솔 식별자·계정 정보 (비공개), 필드 이름과 같음·다름 판정 (공개) |
| 메일 머리·앱 계정 → 공개 EVIDENCE | 사용자가 붙여 넣은 머리 원문과 시험 계정 정보가 공개 문서로 옮겨질 수 있습니다 (10-04) | 주소·머리 원문 (비공개), 도메인 갈래와 판정 낱말 (공개) |
| 앱 저장소 → 공개 데이터 목록 | 앱의 작업 이름·주석·이유가 공개 문서로 옮겨질 수 있습니다 (10-02) | 앱 코드 사실 (결과만 공개) |
| 라이브 사이트 ↔ `check-live.sh` | 리디렉션·CDN 캐시·다른 저장소 빌드 상태 때문에 판정이 틀릴 수 있습니다 (10-01) | 공개 URL 응답 |
| 심사 중인 콘솔 → 사이트 출력 | 심사 중 출력이 바뀌면 심사자가 보는 사이트가 달라집니다 (D-14, 10-05) | 사이트 출력 전체 (공개) |

---

## Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation | Status |
|-----------|----------|-----------|----------|-------------|------------|--------|
| T-10-01 | Information Disclosure | 새 스크립트·EVIDENCE·규칙 문서·커밋 메시지 | high | mitigate | VS `leaks()`(108행)가 원격 main..HEAD의 커밋별 diff, 작업 트리, 커밋 메시지를 `_data` 값·로컬 경로·`prepare/publish-deny.txt`(44행)·`SHAPE`로 셉니다. 모든 모드가 먼저 돌고 2026-12-06 단계 끝 `RESULT pass leaks HEAD`입니다. 고정 예외는 `list_connected_browsers` 줄뿐입니다 | closed |
| T-10-02 | Tampering | `check-live.sh`의 200 판정 | high | mitigate | `scripts/check-live.sh` 132행이 `%{http_code} %{redirect_url}`로 받고 `curl -L`·`--location`은 0건이라 리디렉션을 따라가지 않습니다. `livecheck`의 음성 대조(슬래시 없는 URL·틀린 제목·없는 경로·200 금지 경로·대장 누락)가 통과했습니다(`RESULT pass livecheck 9707deab3748`) | closed |
| T-10-03 | Information Disclosure | 올리지 않는 파일의 공개 | medium | mitigate | `check-live.sh` 74~75행이 `check-site.sh`의 `FORBIDDEN`을 읽고, 항목마다 첫 추적 파일과 `_data/company.yml`이 404인지 봅니다. 푸시 뒤 `check-live: 통과 (커밋 9707deab3748, URL 10개, 404 11개)`입니다(EV `## 10-05 푸시와 라이브`) | closed |
| T-10-04 | Repudiation | 두 `CLAUDE.md`·Ground Rules의 규칙 글 어긋남 | medium | mitigate | VS `docs`(946행 `docsrun`)가 두 방침 구간 바이트 비교, Ground Rules 불릿 비교, 생성 구간 재생성 비교를 합니다(`RESULT pass docs 9b10d7c…`). 10-01 Task 3의 `bash -c` 두 명령도 종료 코드 0입니다 | closed |
| T-10-05 | Spoofing | `gh api`가 다른 저장소의 Pages 상태를 읽음 | low | accept | `check-live.sh` 115행이 `repos/{owner}/{repo}`를 git remote에서 풀고 `.status + " " + .commit`으로 커밋까지 대조하므로, 다른 저장소면 시간 초과(종료 코드 3)로 드러납니다. 아래 Accepted Risks AR-10-01 | closed |
| T-10-06 | Tampering | 데이터 목록의 세 함수 파일 인용 | medium | mitigate | VS `inventory()`(398행, 기준 커밋 310행)가 모든 인용 범위를 앱 기준 커밋에서 대조하고 옛 인용 잔존을 음성으로 봅니다(`RESULT pass inventory 9316d883cdd5`) | closed |
| T-10-07 | Information Disclosure | 앱 내부 글과 사실값 | high | mitigate | 공통 규칙 2의 「결과만」, `leaks`(facts·path·deny·shape), 10-05 푸시 승인 전 공개될 추가 줄 6,521줄과 메시지의 사람 전체 읽기(EV `## 10-05 푸시와 라이브` Task 2 승인 불릿: 사실값·식별자·차단 낱말 0건) | closed |
| T-10-08 | Repudiation | D-06 결정의 기록 위치 | low | mitigate | VS `baseline`(421~454행)이 이름 표·09-CONTEXT·결정 목록·절차서·ROADMAP 다섯 곳을 봅니다(`RESULT pass baseline 4b26d1566e12`) | closed |
| T-10-09 | Information Disclosure | 체크리스트·EVIDENCE의 콘솔 값 | high | mitigate | VS `checklist`의 `ckjudge`(508행)가 `SHAPE` 줄 0을 보고(632행), `leaks`와 10-05 사람 전체 읽기를 거쳤습니다(`RESULT pass checklist 760688ab0670`). 콘솔 식별자·계정 이메일 0건입니다 | closed |
| T-10-10 | Elevation of Privilege | 콘솔 읽기 중 상태를 바꾸는 클릭 | high | mitigate | EV 43행: 오케스트레이터가 콘솔을 읽기만 했고(이동·탭 전환만), 콘솔 하나마다 사용자 확인을 받았습니다. 바꿀 것은 사용자가 직접 하도록 체크리스트의 「다름 — 고칠 쪽」으로 넘겼습니다 | closed |
| T-10-11 | Spoofing | 다른 계정의 콘솔을 읽음 | medium | mitigate | EV 43행: 연결된 브라우저가 하나이고 사용자가 관리자 계정 브라우저라고 확인한 뒤 읽었습니다. 안 열린 콘솔은 사용자가 읽어 줬습니다 | closed |
| T-10-12 | Tampering | 체크리스트 주소가 대장과 다름 | medium | mitigate | VS `checklist`(489행 `CKU=.planning/baseline/URLS.md`)가 모든 주소를 대장 라이브 행·고정 앵커와 대조하고 음성 대조 (가)로 확인합니다(`RESULT pass checklist`) | closed |
| T-10-13 | Information Disclosure | EVIDENCE `## 10-04`·체크리스트·커밋 메시지 | high | mitigate | VS `relay()`(753행)가 `## 10-04` 절의 `SHAPE`와 메일 머리 원문 줄 머리(700행 `RLHDR`)를 0건으로 보고, `leaks`와 10-05 사람 전체 읽기를 거쳤습니다. 공개 기록은 도메인 갈래(`runningpencil.com`/`other`)와 판정 낱말뿐입니다(`RESULT pass relay 85d53a574bf4`) | closed |
| T-10-14 | Spoofing | 지원 주소 사칭(발신 도메인 위조) | low | accept | SPF 한 줄과 DKIM 레코드가 있습니다(`RESULT pass relay dns`, EV `RELAY_SPF=pass`·`RELAY_DKIM=pass`). DMARC는 D-12로 넣지 않았습니다. 시험 결과가 `RELAY_RESULT=spam`이라 계획대로 Deferred의 `p=none` 검토로 넘깁니다(SUP-05 갭과 함께). 아래 AR-10-02 | closed |
| T-10-15 | Information Disclosure | prod에 남는 시험 계정 | medium | mitigate | EV 85행 `RELAY_CLEANUP=app-withdrawal`: 결과와 상관없이 시험 계정을 앱 회원탈퇴로 정리했습니다 | closed |
| T-10-16 | Elevation of Privilege | 콘솔에서 계정을 직접 지움 | medium | mitigate | 절차서 `.planning/baseline/USER-TASKS.md` 388행 「Auth 계정은 콘솔에서 지우지 않고 앱 탈퇴나 운영자 삭제 도구로 지웁니다」(D-18, 10-02). 시험 계정도 콘솔이 아닌 앱 탈퇴로 지웠습니다(EV `RELAY_CLEANUP`) | closed |
| T-10-17 | Elevation of Privilege | 승인하지 않은 SHA의 배포 | high | mitigate | EV 95~96행 `PUSH_SHA`=`PUSH_APPROVED`=`9707deab3748a39c71208ab1a8924eb50b5eac68`이고 지금 원격 main도 같습니다. 승인 뒤 `final`을 다시 통과시키고 `"${PUSH_SHA}:refs/heads/main"` 하나만 한 번 푸시했으며, pre-push 훅의 check-site가 통과했습니다 | closed |
| T-10-18 | Information Disclosure | 공개될 커밋 전체와 메시지 | high | mitigate | `final`의 `leaks`(커밋 66개, 고정 예외 3줄)와 사람 전체 읽기(검토자가 커밋별 추가 줄 합 6,521줄을 `git log -p` 셈과 맞춰 읽음, 오케스트레이터가 후보 커밋 146줄을 읽음)를 둘 다 거쳤습니다. 처음 공개되는 글은 사실과 「내 의견」으로 나눠 보였고 사용자가 승인했습니다(EV Task 2 승인 불릿) | closed |
| T-10-19 | Denial of Service | 심사 중이거나 직전의 사이트 출력 | high | mitigate | `same`: `OK 출력 동일: 파일 23개 (대상 9707deab3748, 기준 ead9cdaa98f5)`(음성 대조 포함). `final`: 체크리스트 「지금 열린 심사」 표 데이터 행 0개. 사용자도 아직 심사를 내지 않았다고 확인했습니다 | closed |
| T-10-20 | Tampering | 푸시한 뒤 라이브 | medium | mitigate | `live`가 푸시 뒤 두 번(17:31, 기록 커밋 뒤)과 단계 끝 감사에서 통과했습니다. check-live 통과 줄과 `paths` 「세 경로가 마일스톤 시작 커밋과 같다」가 EV `LIVE=2026-12-06 17:31 KST pass`에 있습니다 | closed |
| T-10-SC | Tampering | 패키지 설치 | low | accept | 원격 main이던 `ead9cda` 뒤로 `Gemfile`·`Gemfile.lock` 변경이 0이고, 새 패키지를 설치하지 않았습니다. 아래 AR-10-03 | closed |

*Status: open · closed · open — below high threshold (non-blocking)*
*Severity: critical > high > medium > low — only open threats at or above workflow.security_block_on count toward threats_open*
*Disposition: mitigate (implementation required) · accept (documented risk) · transfer (third-party)*

---

## Accepted Risks Log

| Risk ID | Threat Ref | Rationale | Accepted By | Date |
|---------|------------|-----------|-------------|------|
| AR-10-01 | T-10-05 | `gh api`의 `{owner}/{repo}`는 git remote에서 풀리고 빌드 커밋까지 대조하므로, 잘못된 저장소를 읽으면 통과가 아니라 시간 초과로 드러납니다. 위험이 낮고 판정이 거짓 통과로 가지 않습니다 | 계획 10-01 (계획할 때 accept) | 2026-12-06 |
| AR-10-02 | T-10-14 | SPF·DKIM은 있고 DMARC는 D-12(Deferred)로 지금 넣지 않습니다. 릴레이 답장이 스팸함에 온 결과는 SUP-05 갭으로 넘겨 단계 검증 뒤 원인 조사와 `p=none` 검토에서 다룹니다 | 계획 10-04 (계획할 때 accept), 결과 반영 2026-12-06 | 2026-12-06 |
| AR-10-03 | T-10-SC | 이 단계는 패키지를 설치하거나 잠금 파일을 바꾸지 않습니다 | 계획 10-01~10-05 (계획할 때 accept) | 2026-12-06 |

*Accepted risks do not resurface in future audit runs.*

---

## Security Audit Trail

| Audit Date | Threats Total | Closed | Open | Run By |
|------------|---------------|--------|------|--------|
| 2026-12-06 | 21 | 21 | 0 | 오케스트레이터 (ASVS L1 grep 수준, 감사 에이전트 없음) |

---

## Sign-Off

- [x] All threats have a disposition (mitigate / accept / transfer)
- [x] Accepted risks documented in Accepted Risks Log
- [x] `threats_open: 0` confirmed
- [x] `status: verified` set in frontmatter

**Approval:** verified 2026-12-06
