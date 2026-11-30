---
phase: "08"
slug: "terms-location-terms"
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: draft
nyquist_compliant: false
wave_0_complete: false
created: "2026-11-30"
---

# Phase 08 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.
> 근거: `08-RESEARCH.md` §Validation Architecture. 테스트 러너가 없으므로 Phase 6·7처럼 빌드 산출물 grep, 스크래치 판정 스크립트, 가짜 값 변형 빌드, 스크래치 Playwright로 검증합니다.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | `scripts/check-site.sh`(빌드 + grep 점검) + 스크래치 bash 판정 스크립트(Phase 7 tracer 꼴) + 가짜 값 변형 빌드(BIZ-07) + 스크래치 Playwright(Chromium·WebKit × 375px·넓은 폭, pnpm, 커밋 안 함) |
| **Config file** | none — Wave 0가 저장소 밖 스크래치 경로에 만듦 (Phase 6·7 방식) |
| **Quick run command** | `scripts/check-site.sh` |
| **Full suite command** | `scripts/check-site.sh <커밋>` + 스크래치 판정 스크립트 + 변형 빌드 + Playwright |
| **Estimated runtime** | ~60 seconds |

---

## Sampling Rate

- **After every task commit:** Run `scripts/check-site.sh`
- **After every plan wave:** Run full suite (check-site + 판정 스크립트 + 변형 빌드 + Playwright)
- **Before `/gsd-verify-work`:** Full suite must be green + 라이브 확인(기존 세 URL 200·같은 제목, `/location-terms/` 200)
- **Max feedback latency:** 60 seconds

---

## Per-Task Verification Map

> 요구사항 단위 지도입니다 (`08-RESEARCH.md` §Phase Requirements → Test Map). Task ID 칸은 계획이 정해지면 채웁니다.

| Requirement | Plan · Task | Behavior | Test Type | Automated Command (요지) | File Exists | Status |
|-------------|-------------|----------|-----------|--------------------------|-------------|--------|
| LOC-02 | 08-02 T1·T2 | 위치약관에 법정 항목(제19조① 1·2·3·4·4의2·5호 대응), 이용요금, 제3자 제공 통보 조항 | grep | `_site/location-terms/index.html` 본문 블록의 `h2` 목록 + 제목별 `grep -F` | ❌ W0 | ⬜ pending |
| LOC-03 | 08-02 T1·T2 | 권리 조항에 철회·일시 중지·열람·고지·정정 방법, `/data-deletion/#location` 링크, `mailto:` | grep | 본문 블록 awk + `grep -F` | ❌ W0 | ⬜ pending |
| LOC-04 / TERM-03 | 08-02 T1, 08-03 T1 / 08-05 T1, 08-06 T1 | front matter `updated`와 `#history` 첫 줄 날짜가 같음 | grep | front matter·`#history` 추출 비교 | ❌ W0 | ⬜ pending |
| BIZ-07 | 08-02 T1·T3 | 상호·주소·연락처를 `_data/company.yml`에서 읽음. `phone` 가짜 값이면 전화 줄이 나오고 빈 값이면 없음 | 변형 빌드 | 변형 빌드 두 벌 비교 + 원본에 값 문자열 없음 | ❌ W0 | ⬜ pending |
| LOC-01 / SITE-02 | 08-03 T1·T3, 08-06 T1·T3, 08-07 T3 | 푸터 다섯 링크 순서(처리방침·이용약관·위치약관·삭제 안내·지원)와 처리방침·위치약관 강조, 다섯 곳 200 | grep + 라이브 curl | `grep -o 'href="/[a-z-]*/"'` 순서 비교 / `curl -s -o /dev/null -w '%{http_code}'` | ❌ W0 | ⬜ pending |
| SITE-05 | 08-05 T1·T3, 08-06 T3 | 처리방침·이용약관·삭제 안내 출력에 `name="robots"`·「임시 게시본」 없음, `robots.txt` 없음 | grep | check-site 점검 + `test ! -e _site/robots.txt` | 처리방침·삭제 안내 ✅, 이용약관 ❌ | ⬜ pending |
| TERM-01 | 08-05 T1~T3 | 이용약관에 포인트·굿즈 없음, 코스 공개·공개 후 수정 불가·탈퇴 후 유지·신고 조항, `/support/#report` 링크 | grep | check-site 6번 확장 + `grep -F '/support/#report'` | ❌ (둘째 푸시) | ⬜ pending |
| TERM-02 | 08-05 T1·T2 | OSM 표기(「© OpenStreetMap contributors」, ODbL)와 네이버 지도 SDK 고지 문장 | grep | `grep -F 'OpenStreetMap'` + R-2 결과 문장 | ❌ | ⬜ pending |
| D-07 | 08-02 T1, 08-05 T1, 08-06 T1 | 두 문서의 목차 링크 글 = 조항 h2 글, 모든 `#앵커`가 존재 | 스크립트 | Phase 7 처리방침 tracer 재사용 | ❌ W0 | ⬜ pending |
| Ground rule | 08-02 T3, 08-03 T1·T3, 08-06 T1·T3 | 기존 URL 경로·제목 불변, 위치약관 제목 추가 | check-site 3번 | `EXPECTED_TITLES` 통과 | ✅ (위치약관 행은 build 커밋) | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] 위치약관·이용약관 원고 판정 스크립트(스크래치, Phase 7 tracer 꼴): 필수 h2, 앵커·목차 일치, 낱말 목록(6개월·10일·지체 없이 등), 금지 낱말(포인트·굿즈·임시·미확인)
- [ ] 가짜 값 변형 빌드 스크립트(BIZ-07, `phone` 채움/빈 값)
- [ ] Playwright 화면 확인 스크립트에 `/location-terms/`와 푸터 강조·포커스 추가

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| 푸터 다섯 링크 순서·강조와 포커스 테두리가 보임 | LOC-01, SITE-02 | 눈에 띄는지는 사람이 판단 | 라이브 랜딩과 법적 레이아웃 페이지 다섯 곳에서 푸터 확인, 키보드 Tab으로 포커스 확인 |
| 위치약관에서 철회·일시 중지·열람 요청 방법을 찾을 수 있음 | LOC-03 | 찾기 쉬운지는 사람이 판단 | 라이브 `/location-terms/` 목차에서 권리 조항으로 이동해 세 방법 확인 |
| 이용약관에서 포인트·굿즈가 사라짐 | TERM-01 | 최종 사용자 확인 | 라이브 `/terms/` 본문 확인 |
| 앱 08-15에서 위치약관 링크가 열림 | LOC-01 | 앱 저장소 범위 | 앱 세션의 확인 항목 |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 60s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
