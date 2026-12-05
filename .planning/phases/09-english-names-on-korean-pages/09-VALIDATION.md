---
phase: "09"
slug: "english-names-on-korean-pages"
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: validated
nyquist_compliant: true
wave_0_complete: true
created: "2026-12-06"
validated: "2026-12-06"
---

# Phase 09 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.
> 이 단계는 연구를 건너뛰어 계획할 때 VALIDATION.md가 없었습니다(09-CONTEXT 「연구」). 이 문서는 단계 실행이 끝난 뒤 PLAN·SUMMARY·EVIDENCE와 점검 스크립트에서 다시 만든 것입니다(validate-phase State B, 2026-12-06).
> 테스트 러너가 없으므로 빌드 산출물 점검(`scripts/check-site.sh`), 계획별 판정 스크립트(`09-verify.sh`, 08.1-verify.sh의 공통 함수를 옮겨 씀), 일부러 망가뜨린 사본과 빈 값·시험 값 사본 빌드, 부모 빌드와의 출력 비교, 라이브 바이트 비교로 검증합니다.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | `scripts/check-site.sh`(빌드와 점검 열다섯 가지, 15번은 이 단계에서 더함) + `09-verify.sh`(09-01에서 만들고 09-02~04가 모드를 더함, bash 3.2 호환) |
| **Config file** | none — 판정 스크립트와 기록(`09-EVIDENCE.md`)은 이 단계 폴더에 둡니다 |
| **Quick run command** | `bash scripts/check-site.sh` |
| **Full suite command** | `bash .planning/phases/09-english-names-on-korean-pages/09-verify.sh final` (앞 모드 `wordmark commit`·`buildc`·`feat commit`·`docs commit`을 다시 부름) + 푸시 뒤 `09-verify.sh live` |
| **Estimated runtime** | `check-site.sh` 약 30초, `final` 몇 분(production 빌드 여러 번), `live` 라이브가 맞으면 약 10초(예산 480초) |

---

## Sampling Rate

- **After every task commit:** Run `bash scripts/check-site.sh <SHA>` + 그 커밋에 맞는 `09-verify.sh` 모드(`wordmark`·`buildc`·`feat`·`docs`)
- **After every plan wave:** Run 그 계획의 `commit` 모드. 모든 모드는 먼저 `leaks`(원격 main..HEAD 커밋마다 낸 diff, 커밋하지 않은 변경, 새 파일, 커밋 메시지를 `_data/company.yml` 값과 로컬 경로 표지로 봄)를 돌립니다
- **Before `/gsd-verify-work`:** 푸시 전 `final` 통과, 푸시 뒤 `live` 통과
- **Max feedback latency:** 과제 단위 점검(`check-site` + 그 커밋의 모드) 기준. `buildc`(망가뜨린 사본 다섯 빌드)와 `final`(모든 모드를 다시 부름)은 빌드로 확인하는 방식이라 몇 분 걸릴 수 있습니다

---

## Per-Task Verification Map

> Status는 2026-12-06에 다시 돌린 결과입니다. `final`은 원격 main이 푸시 뒤(`PUSH_SHA`)인 상태도 받도록 만든 모드라 푸시 뒤에도 그대로 돌았습니다(「OK 원격 main: 푸시 뒤 (sha)」, 커밋 25개, `RESULT pass final`). 「Automated Command」 칸의 모드는 모두 `09-verify.sh`의 모드이고, `bash -c` 칸은 각 PLAN의 `<automated>` 명령 그대로입니다.

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 09-01-01 | 01 | 1 | NAME-01 | T-09-01 · T-09-02 · T-09-04 | 열 페이지 헤더 홈 링크 화면 글자에 `RunningPencil` 한 번, 두 이름 사이 공백 하나, 숨김 선언 0, 출력 차이는 `rp-brand`·`rp-foot-logo` 줄뿐, 음성 대조 둘(기준 빌드, 영문 줄을 지운 랜딩 사본) | 출력 비교 | `wordmark` (STYLE_SHA가 있으면 commit으로 돎. `final`이 다시 부름) | ✅ | ✅ green |
| 09-01-02 | 01 | 1 | NAME-01 | T-09-03 | 사용자가 승인한 세 blob(`WORDMARK_APPROVED`)과 `STYLE_SHA`의 세 파일이 같음 | blob 대조 | `bash -c` (`WORDMARK_APPROVED`와 `git rev-parse <STYLE_SHA>:<경로>`) | ✅ | ✅ green |
| 09-01-03 | 01 | 1 | NAME-01 | T-09-01 · T-09-02 · T-09-03 | `style:` 커밋이 세 파일만 바꿈, 제목·trailer, 문서 커밋은 두 파일 | 커밋 구성 | `wordmark commit` + `bash -c` (docs(09-01) 커밋 파일 목록) | ✅ | ✅ green |
| 09-02-01 | 02 | 2 | NAME-01 (D-12) | T-09-07 · T-09-08 | check-site 15번이 기준을 통과시키고 M1·M2a·M2b·M3 사본에서 페이지마다 한 건씩(각 10건) 실패, M2c는 통과. 스크립트에 사실값 없음 | 망가뜨린 사본 | `buildc` (`check15` 포함) | ✅ | ✅ green |
| 09-02-02 | 02 | 2 | NAME-03 | T-09-05 · T-09-07 | 값을 대화로 받은 날짜와 `NAME_MATCH` 기록, `legal_name_en` 줄이 빈 값·자리표시가 아님. EVIDENCE에 값 없음 | 정적 대조 | `bash -c` (`VALUE_RECEIVED`·`NAME_MATCH`) + `feat value` | ✅ | ✅ green |
| 09-02-03 | 02 | 2 | NAME-03 | T-09-06 · T-09-07 | 모든 페이지 상호 뒤 괄호 하나(HTML escape), 빈 값 사본(V0) 출력이 부모와 같음, `feat:` 커밋은 두 파일 | 출력 비교 · 변형 빌드 | `feat commit` + `bash -c` (docs(09-02) 커밋 파일 목록) | ✅ | ✅ green |
| 09-03-01 | 03 | 3 | NAME-01 · NAME-03 | T-09-13 | 원본 맵·생성 구간에 `STALE14`·`STALE9` 0줄, 다시 만든 `.claude/CLAUDE.md` 생성 구간이 같음 | 정적 대조 | `bash -c` (09-03 Task 1) | ✅ | ✅ green |
| 09-03-02 | 03 | 3 | NAME-01 · NAME-03 | T-09-13 · T-09-14 | 두 `CLAUDE.md` 방침 구간이 같음, README·이름 표·결정 목록 행 | 정적 대조 | `bash -c` (09-03 Task 2) | ✅ | ✅ green |
| 09-03-03 | 03 | 3 | NAME-01 · NAME-03 | T-09-13 · T-09-14 | `docs:` 커밋이 열한 파일만 바꿈, 「열다섯」 줄, 파일마다·값마다 사실값 든 줄의 순증 없음 | 정적 대조 | `docs` (DOCS_SHA가 있으면 commit) + `bash -c` (커밋 사본의 STALE 대조) | ✅ | ✅ green |
| 09-04-01 | 04 | 4 | NAME-01 · NAME-02 · NAME-03 | T-09-09 · T-09-10 · T-09-12 | 푸시 범위의 사이트 커밋 넷(style·build·feat·docs) 순서와 파일 여덟, 앞 모드 재점검, PUSH_BASE 대비 출력 차이 범위, `lang="ko"` 10개·`en/` 0개, name02(처리방침·삭제 안내 이름 문장)와 그 음성 대조, check-site | 출력 비교 | `final` | ✅ | ✅ green |
| 09-04-02 | 04 | 4 | NAME-01 · NAME-03 | T-09-09 · T-09-11 | 승인한 SHA만 푸시, 라이브 열 경로 200이고 sha 빌드와 바이트까지 같음, 여섯 경로 제목, `/` 헤더의 `RunningPencil`, 열 경로 푸터의 `legal_name_en` 값 | cmp · 라이브 | `live` + `bash -c` (`PUSH_APPROVED` = `PUSH_SHA` = 원격 main, `LIVE` 통과 기록) | ✅ | ✅ green |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

> **재감사 (2026-12-06, quick 261206-1mq 뒤).** 09-UAT 4에서 정한 리뷰 처분대로 quick 261206-1mq가 점검 15번을 강화했다(`193a84c` build: 영문 span을 속성·클래스 없는 꼴로 요구, 숨김 선언에 0 크기·투명도, ②는 `(값)</span>`로 묶음, `-rcgi/escape`. `def84a6` docs: 문서의 15번 범위 문구). 그 뒤 HEAD(`3053092`)에서 다시 돌린 결과: `check15` pass(M1·M2a·M2b·M3 각 10건, M2c 통과), `buildc` pass(기본값 `BUILD_SHA` 커밋), `check-site.sh HEAD` 통과. quick의 실행자는 `buildc 193a84c…`도 통과시켰고, 저장소 밖 하네스에서 망가뜨린 사본 여섯(`hidden` 속성, 인라인 style, 덧붙인 클래스, `font-size: 0`, `opacity: 0`, 푸터 괄호를 다른 문단으로 옮김)이 고치기 전 0건에서 고친 뒤 각 10건으로 바뀌는 것을 확인했다(quick SUMMARY). `final`은 `PUSH_SHA`(`ead9cda`) 범위를 보는 푸시 전 모드라 그 뒤의 quick 커밋 셋(`.planning` 밖 파일 셋)을 「sha 뒤 변경」으로 세어 `RESULT fail final 1건`을 낸다. 설계대로이고 회귀가 아니다(유출 점검은 커밋 18개에 통과). 09-04-01의 ✅는 Phase 9 푸시 때의 판정이고, quick 커밋은 다음 푸시 때 pre-push 훅의 check-site가 본다.

---

## Wave 0 Requirements

- [x] `.planning/phases/09-english-names-on-korean-pages/09-verify.sh` — 유출 점검, 출력 차이 범위, 화면 글자, 음성 대조, 망가뜨린 사본, 빈 값·시험 값 사본, 문서 대조, 푸시 범위, 라이브 비교 (09-01 Task 1에서 만들고 09-02~04가 모드를 더함)
- [x] `.planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md` — 스크립트가 읽는 값(`이름=값`, 마지막 값)과 checkpoint 답의 기록 (09-01에서 만듦)

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| 워드마크 모양 승인 (09-01 checkpoint a) | NAME-01 | 크기·굵기·색·줄 간격과 좁은 화면 모양은 사용자가 정함 | 1280px·375px에서 `/`와 `/privacy-policy/`의 헤더·푸터를 캡처해 보이고, 승인한 세 파일의 blob을 `WORDMARK_APPROVED`에 적음(그 뒤 대조는 자동) |
| 영문 법인명 값 받기 (09-02 checkpoint b) | NAME-03 | 사실값은 사용자가 주고 추측하지 않음 | 커밋 직전에 대화로 받고, 날짜와 `NAME_MATCH`만 EVIDENCE에 적음(값은 적지 않음) |
| 푸시 SHA 승인 (09-04 checkpoint c) | 전체 | `main` 푸시가 곧 배포 | 공개될 커밋과 글을 보이고 SHA를 승인받아 `PUSH_APPROVED`에 적음(그 뒤 대조는 자동) |

---

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING references
- [x] No watch-mode flags
- [x] Feedback latency: 과제 단위 점검 기준. `buildc`·`final`은 빌드로 확인하는 방식이라 예외
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** validated 2026-12-06

## Validation Audit 2026-12-06

| Metric | Count |
|---|---|
| Gaps found | 0 |
| Resolved | 0 |
| Escalated | 0 |
