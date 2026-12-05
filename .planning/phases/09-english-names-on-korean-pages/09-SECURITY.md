---
phase: "09"
slug: "english-names-on-korean-pages"
status: verified
# threats_open = count of OPEN threats at or above workflow.security_block_on severity (the blocking gate)
threats_open: 0
asvs_level: 1
created: "2026-12-06"
---

# Phase 09 — Security

> Per-phase security contract: threat register, accepted risks, and audit trail.
> 근거: 계획 09-01~09-04의 `<threat_model>`(계획할 때 작성, 고유 ID 14개 T-09-01~14와 계획 넷에 모두 있는 `T-09-SC`). SUMMARY 넷에는 Threat Flags 절이 없습니다.
> 이 단계에서 한 일: 공유 헤더·푸터에 두 줄 워드마크(`RunningPencil`)를 넣는 `style:` 커밋, check-site 15번을 더하는 `build:` 커밋, 푸터 사업자 줄에 영문 법인명(`legal_name_en`)을 그리는 `feat:` 커밋, 문서 동기화 `docs:` 커밋을 한 번 푸시(`ead9cda`, 2026-12-05)로 게시했습니다.
>
> 점검은 ASVS L1(grep 수준)로 했습니다. 15개 위협에 모두 근거가 있어, 워크플로의 L1 규칙에 따라 오케스트레이터가 HEAD `e39e5fb`에서 확인했고 감사 에이전트는 띄우지 않았습니다. 근거는 `09-EVIDENCE.md`(아래에서 EV), `09-verify.sh`(아래에서 VS), 저장소 파일과 git 객체, 2026-12-06에 다시 돌린 점검입니다(`09-VALIDATION.md`). `_data/company.yml`의 값은 출력하지 않고 키 이름과 건수만 셌습니다.

---

## Trust Boundaries

| Boundary | Description | Data Crossing |
|----------|-------------|---------------|
| 공유 include → 열 페이지 출력 | 헤더·푸터·「공통」 CSS를 고치면 랜딩, 다섯 고정 URL 문서, 처리방침 보관본 넷의 출력이 함께 바뀝니다 (09-01) | 모든 페이지의 머리·바닥 마크업 (공개) |
| 사용자 승인 → 커밋할 파일·푸시할 SHA | 승인한 모양·SHA와 다른 내용이 들어갈 수 있습니다 (09-01·09-04) | 워드마크 세 파일, 푸시 후보 |
| 사용자 대화 → `_data/company.yml` | 사실값이 들어오는 유일한 길입니다. 잘못 옮기면 공개 푸터에 틀린 법인명이 나갑니다 (09-02) | 영문 법인명 (공개 의도) |
| `_data/company.yml` → 푸터 출력 | Liquid가 값을 HTML에 넣습니다 (09-02) | 사업자 정보 (공개 의도) |
| 문서 원본 → 생성된 `.claude/CLAUDE.md` | 손으로 고친 생성 구간은 다음 생성 때 사라지거나 원본과 어긋납니다 (09-03) | 저장소 문서 |
| 로컬 커밋 → 원격 `main` (배포·공개) | 푸시가 곧 배포이고 원격 main 뒤의 모든 커밋과 메시지가 공개됩니다. pre-push 훅, `final`, 사람의 SHA 승인이 마지막 관문입니다 (09-01~04) | 사이트 출력 전체와 문서, 커밋 메시지 (공개) |

---

## Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation (계획) | Evidence | Status |
|-----------|----------|-----------|----------|-------------|-------------------|----------|--------|
| T-09-01 | Tampering | 공유 헤더·푸터·「공통」 CSS → 법적 본문·제목 출력 | high | mitigate | `outdiff`가 부모와 커밋의 production 빌드를 비교해 바뀐 줄이 모두 `rp-brand`·`rp-foot-logo` 줄이고 HTML 아닌 파일이 같은지 보며, check-site를 커밋으로 돌린다 (09-01) | VS `outdiff()`(91행)가 파일 목록·HTML 아닌 파일의 바이트·HTML 줄마다 허용 정규식을 봄. `wordmark commit`이 `'rp-brand|rp-foot-logo'`로 부름. 2026-12-06 `final` 재실행: 「출력 비교: 파일 23개, HTML 10개 가운데 10개가 바뀜」, check-site 통과 | closed |
| T-09-02 | Information Disclosure | 커밋·메시지·EVIDENCE·새 파일 | high | mitigate | `leaks`가 원격 main..HEAD 전체와 작업 트리를 `_data/company.yml`의 모든 값과 로컬 경로 표지로 보고, 걸린 파일과 줄 수만 찍는다 (09-01) | VS `leaks()`(61행)가 커밋마다 낸 diff, 커밋하지 않은 변경, 새 파일, 메시지를 `vals`(모든 키의 값)와 경로 표지로 봄. 모든 모드가 먼저 부름. 2026-12-06 재실행에서 걸린 줄 0, 단계 폴더 문서 14개와 미푸시 커밋 메시지를 키별로 따로 대조해도 0건 | closed |
| T-09-03 | Repudiation | 승인한 모양과 커밋한 파일 | medium | mitigate | 커밋 전과 `wordmark commit`에서 세 blob을 `WORDMARK_APPROVED`와 비교한다 (09-01) | EV `WORDMARK_APPROVED`(세 해시), `WORDMARK_OK=2026-12-05 1280·375`. 09-01 Task 2의 `bash -c`(승인 blob = `STYLE_SHA` blob)가 2026-12-06에 다시 통과 | closed |
| T-09-04 | Denial of Service | 좁은 화면의 영문 줄 | medium | mitigate | `hidden`이 원본과 열 페이지 출력에서 숨김 선언 0을 확인하고, 375px 캡처를 사용자가 본다 (09-01) | VS `hidden()`(88행). `_includes/css/common.css`에서 `HIDE` 정규식 0줄. check-site 15번(`EN_HIDE`, 381행)이 모든 출력 페이지에서 다시 봄. EV `WORDMARK_OK`에 375px 확인 | closed |
| T-09-05 | Spoofing | 영문 법인명 값의 출처 | high | mitigate | 값은 사용자가 대화로 준 것만 쓰고, `feat value`가 `store_developer_name`과의 일치 여부를 찍어 다르면 사용자에게 다시 묻는다 (09-02) | EV `VALUE_RECEIVED=2026-12-05`, `NAME_MATCH=same`. VS `namematch()`(391행). 09-02 Task 2의 `bash -c`(기록 + `feat value`)가 2026-12-06에 다시 통과 | closed |
| T-09-06 | Tampering | 푸터에 들어가는 값의 HTML | medium | mitigate | 틀이 `| escape`를 쓰고, `featcheck`가 `&`·`'`가 든 시험 값으로 escape 한 꼴만 들어가는지 본다 (09-02) | `_includes/footer.html` 24행의 `legal_name_en | escape`(상호 값이 있을 때만, `.size > 0`). VS `synth()`(128행)가 `&`·`'`가 든 시험 값을 만들고 `feat draft`의 V1 사본에서 `featcheck()`(312행)가 escape 한 꼴을 봄(EV 40행, 2026-12-05 커밋 전 통과). 2026-12-06 `final` 안의 `feat commit`은 V1을 돌리지 않으므로, 이날의 근거는 검증자가 `&`·`'`·`<`·`>`가 든 시험 값으로 만든 사본 빌드(열 페이지 모두 escape 한 값, 날 글자 0곳, `09-VERIFICATION.md`)다 | closed |
| T-09-07 | Information Disclosure | EVIDENCE·SUMMARY·커밋 메시지·점검 출력 | high | mitigate | 모드들은 키 이름과 건수만 찍고, `leaks`가 원격 main..HEAD 전체를 `_data/company.yml`의 모든 값(새 키 포함)으로 본다 (09-02) | EV의 09-02 절에 값 없이 날짜와 `NAME_MATCH`만 있음. check-site 15번은 값을 실행할 때 읽고(382행) 메시지에 키 이름만 찍음. `leaks` 0건(T-09-02와 같은 근거) | closed |
| T-09-08 | Repudiation | 15번이 실제로 막는지 | medium | mitigate | `check15`가 망가뜨린 사본 넷에서 페이지마다 한 건씩 실패하는지 확인하고, `final`(09-04)이 다시 돌린다 (09-02) | VS `check15()`(209행). 2026-12-06 `final` 재실행: 「OK M1 10건」「OK M2a 10건」「OK M2b 10건」「OK M3 10건」「OK M2c 통과」 | closed |
| T-09-09 | Elevation of Privilege | 승인하지 않은 SHA의 배포 | high | mitigate | 승인한 전체 SHA를 `PUSH_APPROVED`로 적고 `final`을 다시 통과시킨 뒤 그 SHA 하나만 푸시한다. pre-push 훅이 check-site를 다시 돈다 (09-04) | EV `PUSH_APPROVED` = `PUSH_SHA` = `ead9cda…`. 09-04 Task 2의 `bash -c`(승인 = 후보 = 원격 main, `LIVE` 통과 기록)가 2026-12-06에 다시 통과. `core.hooksPath=.githooks`, `.githooks/pre-push`가 check-site를 부름 | closed |
| T-09-10 | Information Disclosure | 공개될 커밋 전체와 메시지 | high | mitigate | `final`의 `leaks`와 오케스트레이터가 공개될 글을 사람이 모두 읽는 단계를 둘 다 거친다 (09-04) | EV 70행: 푸시 전 `final` 재통과, 공개될 커밋 25개의 추가된 글과 메시지를 모두 읽음(차단 낱말·사업자 값 순증·로컬 경로 0건). `final`의 `leaks` 0건 | closed |
| T-09-11 | Tampering | 푸시한 출력과 라이브 | medium | mitigate | `live`가 열 경로를 sha 빌드와 바이트까지 비교하고 제목·헤더 글자·푸터 값을 따로 본다 (09-04) | VS `livemode()`(586행). EV `LIVE=2026-12-05 23:47 pass`. 2026-12-06 `live` 재실행: 「라이브 열 경로가 200이고 sha 빌드와 바이트까지 같다」 | closed |
| T-09-12 | Denial of Service | 경로 고정 URL 다섯 개와 보관본 | high | mitigate | `final`이 바뀐 파일 허용 목록과 출력 차이 범위로 본문·제목이 그대로임을 보고, `live`가 열 경로의 200을 본다 (09-04) | VS `finalmode()`(507행). 2026-12-06 `final`: 사이트 커밋 4개, 출력 차이 범위, 「`<html lang="ko">` 10개, en/ 경로 0개」, 여섯 경로 제목이 PUSH_BASE 빌드와 같음. `live` 열 경로 200 | closed |
| T-09-13 | Repudiation | 생성 구간과 방침 구간 | low | mitigate | `docs`가 두 방침 구간의 같음, skills 구간 이후의 그대로임, 커밋 사본에서 다시 만든 결과의 같음을 본다 (09-03) | VS `docsrun()`(416행). 2026-12-06 `final` 안 `docs commit`: 「대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다」. 09-03 Task 1·2의 `bash -c`도 다시 통과 | closed |
| T-09-14 | Information Disclosure | 문서 커밋·기록 커밋의 글과 메시지(이름 표·결정 목록·EVIDENCE) | high | mitigate | 문서는 키 이름 `legal_name_en`으로만 가리키고, `docs`가 열한 파일의 diff에서 파일마다·값마다 사실값이 든 줄의 순증을 보며, `leaks`가 같은 셈법으로 본다 (09-03) | `docsrun()`의 순증 점검이 `docs commit`(`e3ccbde`)에서 통과. `leaks` 0건(T-09-02와 같은 근거) | closed |
| T-09-SC | Tampering | 패키지 설치 | low | accept | 새 패키지를 설치하지 않는다. ruby 표준 라이브러리(`yaml`, `cgi`)만 쓴다 (09-01~04) | `PUSH_BASE..HEAD`에서 `Gemfile`·`Gemfile.lock` 변경 없음. 아래 Accepted Risks Log | closed |

*Status: open · closed · open — below high threshold (non-blocking)*
*Severity: critical > high > medium > low — only open threats at or above workflow.security_block_on count toward threats_open*
*Disposition: mitigate (implementation required) · accept (documented risk) · transfer (third-party)*

> **재감사 (2026-12-06, quick 261206-1mq 뒤, ASVS L1).** 09-UAT 4의 리뷰 처분대로 quick 261206-1mq가 check-site 15번을 강화했다(`193a84c` build, `def84a6` docs). 그 뒤 HEAD에서 완화책을 다시 확인했고 열다섯 모두 closed 그대로다. 위 Evidence 칸의 check-site 줄 번호는 강화 전 것이고, 지금은 `EN_HIDE` 387행(0 크기·투명도를 더함, T-09-04), 영문 span 꼴 검사 `EN_SPAN` 388·407행(hidden 속성·인라인 style·덧붙인 클래스를 막음, T-09-04), 값을 실행할 때 읽는 ruby 389행(`-rcgi/escape -ryaml`, 표준 라이브러리만이라 T-09-SC 그대로), ② 비교 422행(`(값)</span>`로 묶음, T-09-07은 그대로 키 이름만 찍음)이다. `_includes/footer.html` 24행의 `| escape`(T-09-06) 그대로. `check15` 재실행 pass(M1·M2a·M2b·M3 각 10건, M2c 통과, T-09-08). `final`의 유출 점검은 원격 main 뒤 커밋 18개에 통과했고(T-09-02·07·10·14), `ac87a93..HEAD` 커밋 메시지에 사실값이 없다. `final` 자체는 `PUSH_SHA` 뒤의 quick 커밋을 「sha 뒤 변경」으로 세어 fail을 내는데, 푸시 전 모드의 설계대로다(09-VALIDATION 재감사 메모). `PUSH_BASE..HEAD`에서 `Gemfile`·`Gemfile.lock` 변경 없음.

---

## Accepted Risks Log

| Risk ID | Threat Ref | Rationale | Accepted By | Date |
|---------|------------|-----------|-------------|------|
| AR-09-01 | T-09-SC | 이 단계는 새 패키지를 설치하지 않았고 `Gemfile.lock`이 그대로입니다. 점검 스크립트는 이미 쓰던 Jekyll 3.10.0과 ruby 표준 라이브러리만 씁니다. 공급망 위험은 계획할 때 low로 받아들였습니다 | 계획 09-01~04 위협 모델 (계획할 때 결정) | 2026-12-05 |

*Accepted risks do not resurface in future audit runs.*

---

## Security Audit Trail

| Audit Date | Threats Total | Closed | Open | Run By |
|------------|---------------|--------|------|--------|
| 2026-12-06 | 15 | 15 | 0 | 오케스트레이터 (secure-phase State B, ASVS L1, 감사 에이전트 없이) |

---

## Sign-Off

- [x] All threats have a disposition (mitigate / accept / transfer)
- [x] Accepted risks documented in Accepted Risks Log
- [x] `threats_open: 0` confirmed
- [x] `status: verified` set in frontmatter

**Approval:** verified 2026-12-06

## Security Audit 2026-12-06

| Metric | Count |
|---|---|
| Threats found | 15 |
| Closed | 15 |
| Open | 0 |
