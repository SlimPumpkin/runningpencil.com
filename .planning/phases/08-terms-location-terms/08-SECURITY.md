---
phase: "08"
slug: "terms-location-terms"
status: verified
# threats_open = count of OPEN threats at or above workflow.security_block_on severity (the blocking gate)
threats_open: 0
asvs_level: 1
created: "2026-12-01"
---

# Phase 08 — Security

> Per-phase security contract: threat register, accepted risks, and audit trail.
> 근거: 계획 08-01~08-07의 `<threat_model>`(계획할 때 작성, 고유 ID 24개. `T-08-SC`는 계획 일곱 개에 모두 있음). SUMMARY 일곱 개에는 Threat Flags 절이 없습니다.
> 이 단계에서 한 일: 위치약관 `/location-terms/`를 만들어 게시했고(첫 푸시 `6d8a5a12c155`), 이용약관 `/terms/`를 다시 써서 게시했습니다(둘째 푸시 `b5aaaaa686bd`). 푸터 링크와 강조를 고쳤고, 점검에 10번과 11번을 더했습니다. 이 단계의 계획에 있는 푸시는 이 두 번뿐입니다.
>
> 점검은 ASVS L1(grep 수준)로 했습니다. 24개 위협에 모두 근거가 있어, 워크플로의 L1 규칙에 따라 오케스트레이터가 HEAD `4ba5fd0`에서 확인했고 감사 에이전트는 띄우지 않았습니다. 근거는 `08-EVIDENCE.md`(아래에서 EV), 저장소 파일과 git 객체, 다시 돌린 점검입니다(`08-VALIDATION.md`). `_data/company.yml`의 값은 출력하지 않고 건수만 셌습니다.

---

## Trust Boundaries

| Boundary | Description | Data Crossing |
|----------|-------------|---------------|
| 로컬 `main` → 원격 `main` (배포) | 푸시가 곧 배포입니다. CI가 없어 pre-push 훅, `gate`, 사람의 SHA 승인이 마지막 관문입니다 (08-03·08-06) | 사이트 출력 전체와 문서, 커밋 메시지 (공개) |
| `_data/company.yml` 값 → 출력 HTML | 빌드할 때 Liquid가 값을 HTML로 내보냅니다 (08-02·08-05) | 사업자 정보와 연락처 (공개 의도) |
| 앱 코드·공식 문서·사용자 결정 → 데이터 목록 → 약관 원고 | 적은 사실이 약관에 쓰입니다 (08-01·08-02·08-05) | 서비스·운영 사실 |
| 이 저장소 → 앱 저장소와 앱 세션 | 앱 저장소는 읽기만 하고, 전할 글은 사용자가 보냅니다 (08-01·08-04) | 코드 사실 (읽기), 전달 글 |
| 승인한 원고 → 푸시 후보 | 승인한 blob만 게시합니다 (08-03·08-06) | 약관 본문 |
| 라이브 사이트 → 다음 작업의 규칙 문서 | 낡은 설명이 남으면 법적 문서를 잘못 바꿀 수 있습니다 (08-07) | 작업 규칙 |

---

## Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation (계획) | Evidence | Status |
|-----------|----------|-----------|----------|-------------|-------------------|----------|--------|
| T-08-01 | Repudiation | 데이터 목록 구간 J | high | mitigate | 앱 커밋에서 다시 읽고, 해 보지 않은 일은 「실제로 시험하지 않음」과 「확인할 것」에 둔다 (08-01) | 구간 J에 앱 커밋 `285cee49`와 「실제로 시험하지 않음」이 있고, 데이터 목록에 「확인할 것」이 있음. 08-05가 `6ee52396`에서 이용약관이 쓰는 행을 다시 확인함(EV 「08-05 앱 사실 재확인」). 08-01 T2 verify 통과 | closed |
| T-08-02 | Spoofing | 작업 14의 확인자료 요청 | high | mitigate | 작업 13과 같은 방식으로 본인을 확인하기 전에는 조회 결과를 보내지 않는다 (08-01) | 절차서 작업 14의 3번이 작업 13의 본인 확인을 쓰고, 「본인을 확인하기 전에는 조회 결과를 보내지 않고 자료도 고치지 않습니다」라고 적음. 문서에 있는 절차이고 실제 요청을 처리한 적은 없음 | closed |
| T-08-03 | Information Disclosure | 공개 `.planning/`의 사업자·사용자 값 | high | mitigate | 키 이름과 절차만 적고, 첫 푸시의 `gate`가 모든 변경과 메시지를 검사한다 (08-01) | 첫 푸시 전에 `gate 1`이 통과함(EV). 다시 센 결과(`PUSH1_BASE`..HEAD, 커밋 49개의 추가 줄과 메시지): `representative`·`biz_reg_no`·`address`와 지원 이메일 값이 모두 0건, `phone`은 빈 값. 추적 중인 `.planning` 파일에도 앞의 세 값이 0건 | closed |
| T-08-04 | Repudiation | 위치약관의 사실과 권리 | high | mitigate | 사실 커밋을 먼저 하고, `page` 점검과 근거를 붙인 전체 원고 승인을 거친다 (08-02) | 사실 커밋이 페이지를 만든 커밋의 조상임(08-02 T1의 둘째 verify). `PASS page location`. 승인한 blob `LT_APPROVED`가 HEAD의 위치약관과 같음. 승인 과정은 EV 「08-02 위치약관 원고 승인」 | closed |
| T-08-05 | Tampering | `_data` 출력 (위치약관) | medium | mitigate | 모든 출력에 `escape`를 쓰고 `page`가 확인한다 (08-02) | `location-terms/index.html`의 출력 12곳이 모두 `escape`를 씀. `PASS page location` | closed |
| T-08-06 | Repudiation | 필수 사업자 정보 누락 | high | mitigate | check-site 10번이 `#operator`만 보고, `data`가 줄마다 빠졌을 때의 실패를 확인한다 (08-02) | `PASS data`(상호·주소·이메일 줄을 하나씩 지우면 check-site가 그 이유로 실패함). 08-02의 음성 시험 29건도 기대대로 나옴 | closed |
| T-08-07 | Tampering | 승인한 위치약관과 첫 푸시 후보 | high | mitigate | `same 1`이 승인한 blob과 후보를 비교한다. 연락처는 정해진 형식 안에서만 다를 수 있고 `KOPICO`와 같아야 한다 (08-03) | `PASS same 1`. 누리집의 번호가 기록한 `KOPICO`와 같음(2026-12-01 다시 확인) | closed |
| T-08-08 | Elevation of Privilege | 승인하지 않은 SHA의 배포 (첫 푸시) | high | mitigate | `push 1`이 게이트와 승인한 전체 SHA를 다시 확인하고 그 SHA만 푸시한다 (08-03) | `08-push.sh`의 `push`가 `gate`와 SHA 비교 뒤에만 전체 SHA를 `refs/heads/main`으로 푸시함. `PUSH1_APPROVED`가 `PUSH1_SHA`와 같음. 로컬 추적 기록에 이 SHA의 푸시가 있고, 훅도 실행됨(EV) | closed |
| T-08-09 | Information Disclosure | 푸시할 커밋과 메시지 (첫 푸시) | high | mitigate | `gate`가 사업자 값 네 종류와 로컬 경로를 찾고 값은 출력하지 않는다 (08-03) | 푸시 전 `gate 1` 통과(EV). 다시 센 값과 로컬 경로가 모두 0건(T-08-03과 같은 범위) | closed |
| T-08-10 | Denial of Service | 푸터 링크의 404 | medium | mitigate | check-site와 `live`가 링크의 페이지와 라이브 200을 확인한다 (08-03) | check-site 7번과 10번이 `/support/`와 `/location-terms/` 링크의 페이지를 확인함. `live 2`에서 푸터의 다섯 문서를 포함한 여섯 페이지가 200(23:34 KST) | closed |
| T-08-11 | Repudiation | 약관 게시를 앱 기능 완료로 오해 | medium | mitigate | 전달문에 ACPT-02와 앱에 남은 일을 나눠 적고 verify가 항목을 확인한다 (08-04) | EV 「앱 세션에 전할 내용」에 ACPT-02와 앱에 남은 일이 있음. 08-04 T1 verify 통과 | closed |
| T-08-12 | Tampering | 앱 저장소 | high | mitigate | 앱 파일은 바꾸지 않고 사용자가 글만 전한다 (08-04) | 이 저장소의 커밋은 앱 파일을 담을 수 없음. EV에는 앱을 읽기만 했고 글은 사용자가 전했다고 적혀 있음(`APP_HANDOFF`). 앱 작업 트리는 앱 세션이 따로 쓰므로 변경 유무로 판정하지 않음 | closed |
| T-08-13 | Repudiation | 이용약관의 사실과 이용허락 | high | mitigate | `page` 점검을 하고, 근거와 함께 전체 원고를 보여 blob을 승인받는다 (08-05) | `PASS page terms`. 승인한 blob `TERMS_APPROVED`가 HEAD의 이용약관과 같음. 승인 과정은 EV 「08-05 이용약관 원고 승인」 | closed |
| T-08-14 | Repudiation | 두 약관의 지도 이용 설명 | high | mitigate | D-53과 라이브 D-52 문장을 나란히 보이고 승인받는다 (08-05) | 이용약관 `#map-data`의 고지(D-53)를 라이브 위치약관의 지도, 제3자 제공, 통보 문장(D-52)과 나란히 보이고 승인받음(EV 「08-05 이용약관 원고 승인」 3) | closed |
| T-08-15 | Denial of Service | 먼저 만든 점검이 첫 푸시를 막음 | high | mitigate | 08-03·08-04에 의존하게 하고, 원격의 첫 푸시를 확인한 뒤 점검을 만든다 (08-05) | `depends_on: [08-03, 08-04]`. 이용약관 점검 커밋 `0ae218c`가 첫 푸시 `6d8a5a12c155`의 자손임 | closed |
| T-08-16 | Tampering | `_data` 출력 (이용약관) | medium | mitigate | 모든 출력에 `escape`를 쓰고 `page`가 확인한다 (08-05) | `terms/index.html`의 출력 3곳이 모두 `escape`를 씀. `PASS page terms` | closed |
| T-08-17 | Tampering | 승인한 이용약관과 둘째 푸시 후보 | high | mitigate | `same 2`가 승인한 blob의 날짜만 바꾼 결과와 후보를 바이트 단위로 비교한다 (08-06) | `PASS same 2` | closed |
| T-08-18 | Elevation of Privilege | 승인하지 않은 SHA의 배포 (둘째 푸시) | high | mitigate | `push 2`가 게이트와 승인한 전체 SHA를 다시 확인하고 그 SHA만 푸시한다 (08-06) | `PUSH2_APPROVED`가 `PUSH2_SHA`, 원격 `main`과 같음. 후보를 다시 만든 뒤 새 SHA로 승인받음. 로컬 추적 기록에 이 SHA의 푸시가 있고, 훅도 실행됨(EV) | closed |
| T-08-19 | Information Disclosure | 푸시할 문서 커밋과 메시지 (둘째 푸시) | high | mitigate | `gate 2`가 공개 범위 전체에서 사업자 값과 로컬 경로를 찾는다 (08-06) | 푸시 전 `gate 2` 통과(EV). 커밋 18개로 공개될 글도 승인을 묻기 전에 모두 읽음(08-06-SUMMARY) | closed |
| T-08-20 | Denial of Service | 기존 URL과 문서 | medium | mitigate | `live 2`가 여섯 페이지의 상태·제목·바이트와 `robots.txt`를 확인한다 (08-06) | `PASS live 2`(23:34 KST에 다시 확인). 2026-12-01 22:40 KST에 `/privacy-policy/`가 한 번 503이었고 원인은 모름. 그 뒤 `live 2`는 모두 통과함 | closed |
| T-08-21 | Tampering | 두 CLAUDE.md의 개정 방침 | medium | mitigate | 두 방침 구간을 비교하고 생성기를 다시 실행해 결과가 같은지 확인한다 (08-07) | 08-07 T2의 첫째 verify 통과. 둘째 verify의 조건(세 관리 구간이 그대로이고 생성 결과가 커밋과 같음)도 확인함 | closed |
| T-08-22 | Information Disclosure | 아직 공개하지 않은 문서 커밋 | medium | mitigate | 키 이름과 공개 SHA만 적고 문서는 푸시하지 않는다. 다음 푸시 승인 때 모든 커밋을 다시 보인다 (08-07) | 원격 `main`이 `b5aaaaa` 그대로임. `b5aaaaa`..HEAD도 T-08-03에서 센 범위에 들어 있음. 푸시하기 전에 공개될 글을 모두 읽고 SHA를 새로 승인받는다고 STATE에 적혀 있음 | closed |
| T-08-23 | Repudiation | 라이브가 아닌 일을 완료로 적음 | medium | mitigate | 승인한 SHA와 `live 2`를 확인한 뒤에만 완료로 적고, 08.1의 일은 따로 남긴다 (08-07) | 08-07은 원격 `main`과 `live 2`를 확인함. PROJECT의 D-08과 결정 목록 U7·U8이 처리방침에 남은 일을 08.1에 둠. 단계는 아직 완료로 표시하지 않음 | closed |
| T-08-SC | Tampering | npm/pip/cargo installs | high | mitigate | 패키지를 설치하지 않고, 화면 확인에는 이미 승인한 Playwright 사본만 쓴다 (계획 일곱 개에 모두 있음) | `PUSH1_BASE`..HEAD에서 `Gemfile`·`Gemfile.lock`이 바뀌지 않았고, 추적 중인 `package.json`이나 `pnpm-lock.yaml`은 없음. EV에는 1.59.1 사본을 썼다고 적혀 있고, 08-06에는 설치한 것이 없다고 적혀 있음 | closed |

*Status: open · closed. `threats_open`은 심각도가 `high` 이상인 열린 위협만 셉니다(`workflow.security_block_on`).*

---

## Accepted Risks Log

| Risk ID | Threat Ref | Rationale | Accepted By | Date |
|---------|------------|-----------|-------------|------|

이 단계의 위협 목록에는 accept·transfer로 처리한 것이 없습니다. 24개 모두 mitigate입니다.

*Accepted risks do not resurface in future audit runs.*

---

## Security Audit Trail

| Audit Date | Threats Total | Closed | Open | Run By |
|------------|---------------|--------|------|--------|
| 2026-12-01 | 24 (계획 고유 ID 24, Flag 0) | 24 | 0 | 오케스트레이터 (ASVS L1) |

목록에 없는 새 위협 표시는 없습니다. `PUSH1_BASE`..HEAD에서 문서(`.planning`, 두 `CLAUDE.md`, README)를 빼고 바뀐 파일은 `location-terms/index.html`, `terms/index.html`, `_includes/footer.html`, `_includes/css/common.css`, `scripts/check-site.sh` 다섯 개입니다. 새 입력 폼, 인증 경로, 외부 스크립트는 없습니다.

참고 (판정에 영향 없음):
- 추적 중인 파일에서 세 값(`representative`·`biz_reg_no`·`address`)을 찾으면, `_data/company.yml` 말고는 처리방침 보관본 두 개에 `representative`만 있습니다. 보관본 본문에는 게시할 때의 값을 글자로 두기로 했으므로 예외입니다.
- 이 단계에서 법률 검토는 받지 않았습니다.

---

## Sign-Off

- [x] All threats have a disposition (mitigate / accept / transfer) — 24개 모두 mitigate
- [x] Accepted risks documented in Accepted Risks Log — 해당 없음
- [x] `threats_open: 0` confirmed
- [x] `status: verified` set in frontmatter

**Approval:** verified 2026-12-01
