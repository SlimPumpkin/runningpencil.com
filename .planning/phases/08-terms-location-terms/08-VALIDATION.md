---
phase: "08"
slug: "terms-location-terms"
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: validated
nyquist_compliant: true
wave_0_complete: true
created: "2026-11-30"
validated: "2026-12-01"
---

# Phase 08 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.
> 근거: `08-RESEARCH.md` §Validation Architecture. 테스트 러너가 없으므로 빌드 산출물 점검, 원고 판정 스크립트, 가짜 값 변형 빌드, 저장소 밖 Playwright로 검증합니다.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | `scripts/check-site.sh`(빌드와 점검 열한 가지) + `08-page.sh`(원고 판정 `page`, 변형 빌드 `data`) + `08-push.sh`(푸터 `footer`, 승인한 원고 비교 `same`, 푸시 `gate`, 라이브 `live`) + 저장소 밖 Playwright 1.59.1(Chromium·WebKit × 375px·1280px, pnpm, 커밋 안 함) |
| **Config file** | none — 두 판정 스크립트는 이 단계 폴더에 있습니다. 화면 확인 스크립트는 커밋하지 않았습니다 |
| **Quick run command** | `scripts/check-site.sh` |
| **Full suite command** | `scripts/check-site.sh <커밋>` + `08-page.sh page location <커밋>` + `08-page.sh page terms <커밋>` + `08-page.sh data <커밋>` + `08-push.sh footer <커밋>` + `08-push.sh live 2`(원격 `main`이 `PUSH2_APPROVED`일 때만) |
| **Estimated runtime** | `check-site.sh` 약 1초, `08-page.sh data` 약 4초, `08-push.sh live 2` 약 5초(2026-12-01에 잰 값) |

---

## Sampling Rate

- **After every task commit:** Run `scripts/check-site.sh`
- **After every plan wave:** Run full suite (check-site + 판정 스크립트 + 변형 빌드 + Playwright)
- **Before `/gsd-verify-work`:** Full suite must be green + 라이브 확인(기존 세 URL 200·같은 제목, `/location-terms/` 200)
- **Max feedback latency:** 60 seconds

---

## Per-Task Verification Map

> 요구사항 단위 지도입니다 (`08-RESEARCH.md` §Phase Requirements → Test Map). 「Plan · Task」 칸에는 그 행을 확인하는 task를 적었습니다.

| Requirement | Plan · Task | Behavior | Test Type | Automated Command (요지) | File Exists | Status |
|-------------|-------------|----------|-----------|--------------------------|-------------|--------|
| LOC-02 | 08-02 T1·T2 | 위치약관에 법정 항목(제19조① 1·2·3·4·4의2·5호 대응), 이용요금, 제3자 제공 통보 조항 | 스크립트 | `08-page.sh page location`(D-62의 조항 16개와 조항별 필수 사실), check-site 10번(사업자 정보와 책임자 조항) | ✅ | ✅ green |
| LOC-03 | 08-02 T1·T2 | 권리 조항에 철회·일시 중지·열람·고지·정정 방법, `/data-deletion/#location` 링크, `mailto:` | 스크립트 | `08-page.sh page location`의 `#rights` 필수 사실 | ✅ | ✅ green |
| LOC-04 / TERM-03 | 08-02 T1, 08-03 T1 / 08-05 T1, 08-06 T1 | front matter `updated`, 시행 문장, `#history` 이력의 날짜가 같음 | 스크립트 | `08-page.sh page`(세 날짜 비교), `08-push.sh same` | ✅ | ✅ green |
| BIZ-07 | 08-02 T1·T3 | 상호·주소·연락처를 `_data/company.yml`에서 읽음. `phone` 가짜 값이면 전화 줄이 나오고 빈 값이면 없음 | 변형 빌드 | `08-page.sh data`(전화 줄, 조항에서 상호·주소·이메일 줄을 지우면 check-site가 실패), `08-page.sh page`(원본에 값 문자열 없음) | ✅ | ✅ green |
| LOC-01 / SITE-02 | 08-03 T1·T3, 08-06 T1·T3, 08-07 T3 | 푸터 다섯 링크 순서(처리방침·이용약관·위치약관·삭제 안내·지원)와 처리방침·위치약관 강조, 다섯 곳 200 | 스크립트 + 라이브 | `08-push.sh footer`, `08-push.sh live 2` | ✅ | ✅ green |
| SITE-05 | 08-05 T1·T3, 08-06 T3 | 라이브 여섯 페이지에 `name="robots"`·「임시 게시본」 없음, `robots.txt` 없음 | check-site + 라이브 | check-site 8~11번, `08-push.sh live 2` | ✅ | ✅ green |
| TERM-01 | 08-05 T1~T3 | 이용약관에 포인트·굿즈 없음, 코스 공개·공개 후 수정 불가·탈퇴 후 유지·신고 조항, `/support/#report` 링크 | 스크립트 + check-site | `08-page.sh page terms`(금지 낱말, `#courses`·`#withdrawal`·`#reports` 필수 사실), check-site 6번 | ✅ | ✅ green |
| TERM-02 | 08-05 T1·T2 | OSM 표기(「© OpenStreetMap contributors」, ODbL)와 네이버 지도 SDK 고지 문장 | 스크립트 | `08-page.sh page terms`의 `#map-data` 필수 사실 | ✅ | ✅ green |
| D-07 | 08-02 T1, 08-05 T1, 08-06 T1 | 두 문서의 목차 링크 글 = 조항 h2 글, 목차의 모든 앵커가 존재 | 스크립트 | `08-page.sh page`(D-62·D-63 목록과 조항·목차 비교) | ✅ | ✅ green |
| Ground rule | 08-02 T3, 08-03 T1·T3, 08-06 T1·T3 | 기존 URL 경로·제목 불변, 위치약관 제목 추가 | check-site + 라이브 | check-site 3번 `EXPECTED_TITLES`, `08-push.sh live 2` | ✅ | ✅ green |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

> **2026-12-01 감사 (HEAD `de92a19`):** task 20개에 `<automated>`가 31개 있고, 자동 verify가 없는 task는 없습니다. `08-01-PLAN.md`의 verify 한 곳을 고친 뒤의 결과입니다.
> - **그대로 다시 돌린 23개:** 모두 exit 0입니다.
> - **`rm`이 든 세 개(08-03 T1, 08-05 T3, 08-07 T2의 둘째):** 안전 장치가 `rm`이 든 명령을 막아 verify 글자 그대로는 돌리지 않았습니다. 임시 파일 없이 같은 조건을 확인했고 모두 exit 0입니다.
> - **`live 2`를 쓰는 두 개(08-06 T3의 첫째, 08-07 T3의 둘째):** `live 2`는 23:34:21 KST에 한 번 돌려 통과했습니다. 08-07 T3의 나머지 조건(원격 `main`, 사이트 파일, `footer`)은 따로 확인했고 모두 맞았습니다.
> - **푸시 시점에만 통과하는 세 개(08-03 T1의 `gate 1`, 08-03 T3의 `live 1`, 08-06 T1의 `gate 2`):** 원격 `main`이 이미 바뀌어 다시 통과할 수 없습니다. 푸시할 때 통과한 기록이 `08-EVIDENCE.md`에 있습니다. 지금은 `same 1`, `same 2`, `live 2`가 통과합니다.
> - **음성 대조:** 첫 푸시의 예전 이용약관은 `page terms`에서 조항·앵커 차이로, `9d951ee`의 푸터는 `footer`에서 링크 순서와 강조 차이로 실패했습니다. 예전 이용약관은 check-site에서도 08-05 T3가 정한 다섯 이유로 실패했습니다. `data`는 사업자 정보 줄을 하나씩 지운 페이지가 check-site에서 실패하는지도 확인합니다.
>
> **고친 verify:** 08-01 T2의 verify가 처음에는 exit 1이었습니다. 이 verify는 EVIDENCE의 마지막 `APP_HEAD`를 데이터 목록 구간 J에서 찾습니다. 그런데 08-05가 계획대로 앱 커밋 `6ee52396`에서 근거를 다시 확인해 EVIDENCE에 새 값을 더했습니다. 구간 J에는 08-01에서 확인한 `285cee49`가 적혀 있고, 이용약관이 쓰는 사실은 두 커밋에서 같습니다. 사용자가 고른 대로(오케스트레이터가 「내 의견」으로 권한 쪽) verify가 08-01 커밋의 EVIDENCE에 적힌 값을 읽게 고쳤고, 값이 비면 실패하게 했습니다. 고친 verify는 exit 0입니다. 구간 J에 없는 값 둘(`6ee52396`과 0만 있는 해시)은 구간 J에서 찾지 못합니다. 데이터 목록은 고치지 않았습니다.
>
> 08-01 T2의 verify는 앱 저장소를 읽고, 08-03 T1의 둘째 verify는 개인정보 분쟁조정위원회 누리집을 엽니다. `live 2`는 원격 `main`이 바뀌면 통과하지 않습니다. 위 결과는 감사할 때의 것입니다.

---

## Wave 0 Requirements

- [x] 위치약관·이용약관 원고 판정 스크립트 — `08-page.sh`의 `page` (조항·앵커·목차, 필수 사실, 금지 낱말, 날짜, 허용 요소). 저장소 밖이 아니라 이 단계 폴더에 있음 (08-02 T1)
- [x] 가짜 값 변형 빌드 스크립트(BIZ-07, `phone` 채움/빈 값) — `08-page.sh`의 `data` (08-02 T1·T3)
- [x] Playwright 화면 확인 스크립트에 `/location-terms/`와 푸터 강조·포커스 추가 — 커밋하지 않은 스크립트 (08-03 T1, 이용약관은 08-06 T1). 이번 감사에서는 다시 돌리지 않음

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| 푸터 다섯 링크 순서·강조와 포커스 테두리가 보임 | LOC-01, SITE-02 | 눈에 띄는지는 사람이 판단. 2026-12-01 기준 아직 하지 않음 | 라이브 랜딩과 법적 레이아웃 페이지 다섯 곳에서 푸터 확인, 키보드 Tab으로 포커스 확인 |
| 위치약관에서 철회·일시 중지·열람 요청 방법을 찾을 수 있음 | LOC-03 | 찾기 쉬운지는 사람이 판단. 2026-12-01 기준 아직 하지 않음 | 라이브 `/location-terms/` 목차에서 권리 조항으로 이동해 세 방법 확인 |
| 새 이용약관이 잘 읽히고 링크가 열리며, 포인트·굿즈가 없음 | TERM-01, TERM-02 | 최종 사용자 확인. 2026-12-01 기준 아직 하지 않음 | 라이브 `/terms/`를 처음부터 끝까지 읽고 위치약관·처리방침·삭제 안내·신고 링크를 엶 |
| 두 약관 원고와 푸시할 SHA의 승인 | LOC-02, LOC-03, TERM-01, TERM-02 | 사용자 결정. 승인은 08-02·08-03·08-05·08-06에서 받음(법률 검토는 받지 않음) | `08-EVIDENCE.md`의 승인 기록을 확인 |
| 앱 08-15에서 위치약관 링크가 열림 | LOC-01 | 앱 저장소 범위 | 앱 세션의 확인 항목 |

---

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING references
- [x] No watch-mode flags
- [x] Feedback latency < 60s
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** validated 2026-12-01 (자동 verify 31개 중 23개를 그대로, 5개는 같은 조건을 나눠 다시 확인했고 모두 통과함. 나머지 3개는 푸시 시점의 통과 기록으로 확인함. 08-01 T2의 verify를 고쳐 남은 빈틈은 0. 사람 확인 항목은 Manual-Only 표에 따로 둠)

## Validation Audit 2026-12-01

| Metric | Count |
|---|---|
| Gaps found | 1 |
| Resolved | 1 |
| Escalated | 0 |
