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
> 근거: 계획 10-01~10-07의 `<threat_model>`(계획할 때 작성). 고유 ID는 32개(10-01~10-05의 T-10-01~20, 갭 계획 10-06의 T-10-21~26, 10-07의 T-10-27~32)이고, 모든 계획에 있는 `T-10-SC`가 따로 하나 있습니다. SUMMARY 일곱에는 Threat Flags 절이 없습니다.
> 갭 계획(2026-12-06~07): Apple 릴레이 답장을 전달 대상 셋으로 다시 시험해 `RELAY_RESULT=pass`(D-29)를 기록했고, D-32 문서 셋을 고친 뒤 사이트 출력이 바뀌지 않는 두 번째 푸시(`0287ffa`, 2026-12-07)를 한 번 하고 라이브를 확인했습니다. 갭 위협 12개는 2026-12-07에 같은 L1 방식으로 오케스트레이터가 HEAD `de4b931`에서 확인했습니다(그날 다시 돌린 `relay drafts`·`baseline`·`relay`·`checklist`·`live`·푸시 뒤 `final`·고친 대장의 `check-live`가 모두 종료 코드 0, `10-VALIDATION.md` 10-06·10-07 행).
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
| 비공개 메모 → 공개 EVIDENCE·커밋 | 재시험의 메일함 실제 이름과 봉투 발신 도메인이 공개 글로 옮겨지거나 글의 단서로 드러날 수 있습니다 (D-31, 10-06·10-07) | 메일함·도메인 이름 (비공개), 이름표 ①②③와 판정 낱말 (공개) |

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
| T-10-21 | Information Disclosure | EVIDENCE `## 10-06`·체크리스트·절차서·커밋 메시지의 메일함·봉투 도메인 이름 (D-31) | high | mitigate | 재시험 기록은 이름표 ①②③와 `RELAY_MAIL<k>`만 씁니다. VS `relay`의 `rldom`(744행)이 `## 10-06` 절에서 우리 도메인 밖 도메인 꼴 글자를 실패로 셉니다(음성 X7). 10-07 푸시 전에 공개 범위 전체를 사람이 읽고 비공개 메모의 이름마다 출현을 세어 메일함·도메인을 가리키는 줄 0을 확인했으며, D-31에 걸리는 글 두 곳은 사용자 승인으로 푸시 전에 다시 써서 뺐습니다(EV `## 10-07` 승인 불릿) | closed |
| T-10-22 | Information Disclosure | 릴레이 주소·Apple ID·메일 머리 원문·uid | high | mitigate | `RELAY_AUTH<k>`는 닫힌 낱말 목록이라 주소가 들어갈 자리가 없고, EV `## 10-06`은 판정 낱말만 옮겼습니다(「주소·서버 이름·머리 원문은 옮기지 않음」). VS `relay`의 `## 10-06` 절 SHAPE·머리 원문·도메인 검사와 `leaks`가 2026-12-07 통과했고, 10-07 공개 범위 읽기에서 주소·머리 원문 0건이었습니다 | closed |
| T-10-23 | Tampering | 메일별 관찰과 다른 `RELAY_RESULT` | medium | mitigate | VS `relay`가 메일마다 실제 도착 메일함으로 D-29 값을 계산해 `RELAY_RESULT`(EV 156행 `pass`)와 맞춰 봅니다. `relay drafts`가 양성 여섯 통과·음성 열다섯 실패(X4·X10·X12~X15 포함)로 2026-12-07에도 통과했습니다 | closed |
| T-10-24 | Elevation of Privilege | 통과가 아닌데 SUP-05가 Complete가 됨(워크플로의 자동 요구사항 표시 포함) | medium | mitigate | VS `relay`가 REQUIREMENTS의 SUP-05 체크 줄과 추적 표를 `RELAY_RESULT`와 양쪽으로 봅니다(음성 X5·X11). 결과가 `pass`라 체크 표시·`Complete`가 맞고, 10-07 메타데이터 커밋 뒤와 2026-12-07 감사에서 `RESULT pass relay`였습니다 | closed |
| T-10-25 | Information Disclosure | prod에 남는 시험 계정 | medium | mitigate | 마지막 메일 뒤 사용자가 prod 앱에서 시험 계정을 회원탈퇴했고(Apple 연결 끊기 단계 포함, 콘솔에서는 지우지 않음) EV 151행 `RELAY_CLEANUP=app-withdrawal`로 기록했습니다 | closed |
| T-10-26 | Tampering | DNS 변경(`_dmarc` 추가 등) | low | mitigate | D-27로 DNS를 바꾸지 않았습니다. 재시험 라운드의 VS `relay`가 `_dmarc` 줄이 있으면 실패로 세고 2026-12-07 통과했으며, 같은 날 `_dmarc` TXT 조회도 0줄입니다 | closed |
| T-10-27 | Elevation of Privilege | 승인하지 않은 SHA의 배포 | high | mitigate | 사용자가 새로 보인 전체 SHA를 승인했고 EV 167·168행 `PUSH_SHA`·`PUSH_APPROVED`가 같은 `0287ffa…`입니다. 승인 뒤 `final`을 다시 통과시키고 그 SHA 하나만 `refs/heads/main`으로 한 번 푸시했으며(pre-push 훅 check-site 통과), 원격 main이 그 SHA입니다. 10-05의 승인은 다시 쓰지 않았습니다. 10-07 Task 3 verify 종료 코드 0 | closed |
| T-10-28 | Information Disclosure | 공개될 커밋 전체와 메시지(10-06 재시험 기록 포함) | high | mitigate | `final`의 `leaks`가 커밋 28개에서 통과했고, 검토자가 앞 25개 커밋의 추가 줄 1,912줄(기계 셈과 같음)을, 오케스트레이터가 10-07 커밋 셋의 38줄과 메시지를 모두 읽었습니다. 사실값·식별자·계정·릴레이 주소·머리 원문·로컬 경로 0건이고, 이름 셈에서 메일함·봉투 발신 도메인을 가리키는 줄 0이었습니다. 걸린 글 두 곳은 푸시 전에 뺐습니다(EV `## 10-07`) | closed |
| T-10-29 | Denial of Service | 심사 직전·중의 사이트 출력 | high | mitigate | `final`의 gap 라운드가 `.planning/` 밖 변경 0(음성 대조 포함), `same`이 원격 main과 후보의 production 출력 23파일 동일, 「지금 열린 심사」 데이터 행 0을 확인했습니다. 푸시는 콘솔·스토어 첫 제출 전이고 사용자가 아직 심사를 내지 않았다고 확인했습니다(D-26) | closed |
| T-10-30 | Tampering | URL 대장 편집 뒤 check-live의 대장 읽기 | medium | mitigate | 「도메인만 등록하는 칸」 한 칸만 고쳤고, 커밋 전에 `CHECK_LIVE_LEDGER`로 고친 대장을 넣은 check-live가 통과했으며, 푸시 뒤 `live`가 `check-live: 통과 (커밋 0287ffa1d9c7, URL 10개, 404 11개)`로 다시 봤습니다 | closed |
| T-10-31 | Repudiation | 앞 단계 기록(09-UAT·09-VERIFICATION)을 고쳐 써서 그때의 관찰이 사라짐 | low | mitigate | 두 파일은 원래 관찰 글을 그대로 두고 「바로잡음 (2026-12-06, Phase 10 D-32)」만 붙였습니다. 09-UAT의 원래 글 1개와 두 파일의 바로잡음 각 1개를 grep으로 확인했습니다 | closed |
| T-10-32 | Elevation of Privilege | 계획을 마칠 때와 단계 완료 때의 자동 요구사항 표시가 D-30 갈래의 SUP-05를 Complete로 바꿈 | medium | mitigate | 10-06이 D-29 갈래라 표시 대상이 아닙니다. 10-07을 마칠 때 `update_requirements` 뒤 REQUIREMENTS 차이 0(`already_complete`)이었고 메타데이터 커밋 뒤 `relay`가 통과했습니다. 단계 완료 뒤 같은 판정과 되돌림은 10-07-SUMMARY 「다음 단계로 넘길 것」에 명령째 있습니다 | closed |
| T-10-SC | Tampering | 패키지 설치 | low | accept | 원격 main이던 `ead9cda` 뒤로 `Gemfile`·`Gemfile.lock` 변경이 0이고, 새 패키지를 설치하지 않았습니다. 아래 AR-10-03 | closed |

*Status: open · closed · open — below high threshold (non-blocking)*
*Severity: critical > high > medium > low — only open threats at or above workflow.security_block_on count toward threats_open*
*Disposition: mitigate (implementation required) · accept (documented risk) · transfer (third-party)*

---

## Accepted Risks Log

| Risk ID | Threat Ref | Rationale | Accepted By | Date |
|---------|------------|-----------|-------------|------|
| AR-10-01 | T-10-05 | `gh api`의 `{owner}/{repo}`는 git remote에서 풀리고 빌드 커밋까지 대조하므로, 잘못된 저장소를 읽으면 통과가 아니라 시간 초과로 드러납니다. 위험이 낮고 판정이 거짓 통과로 가지 않습니다 | 계획 10-01 (계획할 때 accept) | 2026-12-06 |
| AR-10-02 | T-10-14 | SPF·DKIM은 있고 DMARC는 D-12(Deferred)로 지금 넣지 않습니다. 릴레이 답장이 스팸함에 온 결과는 SUP-05 갭으로 넘겼고, 갭 계획에서 DMARC를 다시 검토해 넣지 않기로 했으며(D-27) 재시험 결과는 `pass`(D-29)입니다 | 계획 10-04 (계획할 때 accept), 결과 반영 2026-12-06 | 2026-12-06 |
| AR-10-03 | T-10-SC | 이 단계는 패키지를 설치하거나 잠금 파일을 바꾸지 않습니다 | 계획 10-01~10-05 (계획할 때 accept) | 2026-12-06 |

*Accepted risks do not resurface in future audit runs.*

---

## Security Audit Trail

| Audit Date | Threats Total | Closed | Open | Run By |
|------------|---------------|--------|------|--------|
| 2026-12-06 | 21 | 21 | 0 | 오케스트레이터 (ASVS L1 grep 수준, 감사 에이전트 없음) |
| 2026-12-07 | 33 | 33 | 0 | 오케스트레이터 (갭 계획 10-06·10-07의 12개를 더함, ASVS L1 grep 수준, 감사 에이전트 없음) |

---

## Sign-Off

- [x] All threats have a disposition (mitigate / accept / transfer)
- [x] Accepted risks documented in Accepted Risks Log
- [x] `threats_open: 0` confirmed
- [x] `status: verified` set in frontmatter

**Approval:** verified 2026-12-06, 갭 계획 위협 더함 2026-12-07

## Security Audit 2026-12-06

| Metric | Count |
|---|---|
| Threats found | 33 |
| Closed | 33 |
| Open | 0 |
