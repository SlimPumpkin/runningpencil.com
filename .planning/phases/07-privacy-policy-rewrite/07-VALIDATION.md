---
phase: "07"
slug: "privacy-policy-rewrite"
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: validated
nyquist_compliant: true
wave_0_complete: true
created: "2026-11-27"
validated: "2026-11-30"
---

# Phase 07 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.
> 근거: `07-RESEARCH.md` §Validation Architecture. 테스트 러너가 없으므로 Phase 6처럼 빌드 산출물 grep과 스크래치 Playwright로 검증합니다.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | `scripts/check-site.sh`(빌드 + 9항목, 07-12 build 커밋부터) + 스크래치 bash grep 스크립트 + 스크래치 Playwright 1.59.1(Chromium·WebKit × 375×812·1280×800, pnpm, 커밋 안 함) |
| **Config file** | none — Wave 0가 스크래치 경로 `../runningpencil.com-p7-scratch/`에 만듦 (Phase 6 방식) |
| **Quick run command** | `scripts/check-site.sh` |
| **Full suite command** | `scripts/check-site.sh <커밋>` + `bash ../runningpencil.com-p7-scratch/p7-check.sh "$DEST"` + `pnpm --dir ../runningpencil.com-p7-scratch/pw exec node p7-privacy.mjs` |
| **Estimated runtime** | ~60 seconds |

---

## Sampling Rate

- **After every task commit:** Run `scripts/check-site.sh`
- **After every plan wave:** Run full suite (check-site + 스크래치 grep + Playwright)
- **Before `/gsd-verify-work`:** Full suite must be green + 라이브 확인(200, 제목, `noindex` 없음)
- **Max feedback latency:** 60 seconds

---

## Per-Task Verification Map

> 요구사항 단위 지도입니다 (`07-RESEARCH.md` §Phase Requirements → Test Map). 「Tasks (verify)」 칸은 그 행을 판정하는 `<verify>`를 가진 task입니다. 07 계획에는 VALIDATION 행 표시가 없어서, 2026-11-30 감사에서 각 verify가 실제로 확인하는 기록 줄(`07-EVIDENCE.md`)과 git 객체를 보고 정했습니다. 판정 도구(`p7-check.sh`·`p7-privacy.mjs`)는 07-01 Task 2·3이 만들었습니다.

| Requirement | Behavior | Test Type | Automated Command (요지) | Tasks (verify) | File Exists | Status |
|-------------|----------|-----------|--------------------------|----------------|-------------|--------|
| PRIV-01 | 굿즈·배송지·포인트·코스북·전자상거래 없음 | grep | 처리방침 출력에 `포인트\|굿즈\|코스북\|배송지\|전자상거래` 0건 (check-site 6번 보강) | 07-09 T1, 07-10 T1, 07-12 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-01 | 데이터 목록 항목과 항목 단위 일치 | grep + 수동 대조 | 재기준 데이터 목록 키워드가 본문 블록에 각 1회 이상 | 07-03 T1·T2·T3, 07-08 T2, 07-09 T1·T3, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-02 | 목적·보유 기간·파기 조항 | grep | `section id` 집합 + Phase 6 기간 낱말 존재 | 07-04 T1, 07-09 T1, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-03 | 수탁자 표에 Google·네이버클라우드, 로그인 제공자 없음 | grep | `#processors` 블록 검사 | 07-05 T3, 07-06 T1, 07-09 T1, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-04 | 국외 이전 근거 + 다섯 가지 사항 | grep | `#transfer` 블록 검사 | 07-04 T2, 07-05 T2, 07-06 T1, 07-09 T1, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-05 | 안전성 확보 조치 | grep | `section id="security"` + 관리적·기술적·물리적 | 07-03 T3, 07-06 T3, 07-07 T1, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-06 | 권리 행사·회원탈퇴·지원 이메일·10일 | grep | `#rights` 블록 + 본문 mailto | 07-04 T1, 07-09 T1·T2, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-07 / BIZ-06 | `_data` 값은 `\| escape`로 출력, 원본에 값 문자열 없음 (T-07-escape) | grep + 변형 빌드 | phone 채움/빈 값/representative 빈 값/escape 변형 | 07-01 T1·T3, 07-09 T2, 07-10 T1, 07-12 T1·T2, 07-14 T1·T3 | ✅ | ✅ green |
| PRIV-08 | 자동 수집 장치와 거부 방법 | grep | `#auto-collection` 블록 (D-07 뒤 메뉴 이름) | 07-03 T2, 07-07 T2, 07-08 T1·T2·T3, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-09 | 만 14세 미만 정책 | grep | `#children`에 「만 14세」 | 07-02 T1·T2, 07-03 T1, 07-04 T1, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| PRIV-10 | 제공자별 수신 항목 표 | grep + Playwright | figure `tabindex="0"`·`aria-label`, 여섯 제공자, 열 머리 | 07-03 T1, 07-05 T2, 07-06 T1, 07-09 T1, 07-10 T1·T3, 07-11 T1·T3, 07-14 T3 | ✅ | ✅ green |
| PRIV-11 | 시행일·변경 이력·CLAUDE.md 규칙 | grep | `#history` 날짜 = front matter `updated`, 두 CLAUDE.md 동일 | 07-10 T1, 07-13 T1·T2(명령 2개)·T3, 07-14 T3 | ✅ | ✅ green |
| U14 | `noindex`·임시 표시 없음 | grep | 출력에 `name="robots"`·「임시 게시본」 0건 | 07-04 T1, 07-10 T1·T3, 07-12 T1·T2, 07-14 T3 | ✅ | ✅ green |
| Ground rule | 경로·제목 불변 | check-site 3번 | `EXPECTED_TITLES` 통과 | 07-01 T1, 07-10 T1·T3, 07-11 T3, 07-14 T1·T3 | ✅ | ✅ green |
| 본문 규칙 | 허용 요소만, 클래스 없음, 자리표시 없음 | grep | 본문 블록 `class=` 0건, 허용 밖 태그 0건, 「미확인」「추후 기재」 0건 | 07-01 T2·T3, 07-04 T1, 07-09 T1, 07-10 T1, 07-14 T3 | ✅ | ✅ green |
| 앵커·레이아웃 | 앵커 위 끝, 375px 넘침 없음, 표는 figure 안에서만 스크롤 | Playwright | `p7-privacy.mjs` (figure 안 실제 가로 스크롤과 그림자는 재지 않음 → Manual-Only) | 07-01 T2·T3, 07-04 T1, 07-08 T3, 07-09 T1, 07-10 T1·T3, 07-14 T3 | ✅ | ✅ green |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

> **2026-11-30 감사:** 38개 task의 `<automated>` 39개(07-13 T2만 2개)를 HEAD `0ef2ba3`에서 다시 돌려 모두 exit 0(39/39)입니다. 자동 verify가 없는 task는 0개입니다. 판정 문자열을 바꾼 음성 대조 4개(07-10 T1 `PASS pp final`, 07-14 T3 `PHASE7_SC`, 07-09 T2 escape, 07-09 T1 `unpaired`)는 모두 실패했습니다.
> 처음 다시 돌릴 때 07-06 T2가 exit 1이었습니다. 07-07 Task 1의 보류·재실행 절차(07-01 규칙)가 `## 07-06 처리 근거`의 `LOC_BASIS=` 줄에 `HOLD1_`을 붙였고(커밋 `8ffa762`), 새 답은 `## 07-07 반영`에 있어 07-07 T1 verify가 확인하기 때문입니다. 사용자가 고른 대로 07-06 T2 verify를 HOLD 인식 조건으로 고쳤습니다. 고친 verify는 exit 0이고, 음성 대조 2개(새 줄 없음, HOLD 줄만 있음)는 모두 exit 1입니다.
> 여러 verify가 스크래치(`$W` 9개, `refs/p7-scratch/*` 3개, 그 ref로만 닿는 commit-tree 객체 10개)와 앱 저장소(4개)를 읽습니다. 스크래치나 ref를 지운 뒤에는 이 verify들이 red가 되며, 위 결과는 스크래치가 있던 감사 시점의 것입니다.

---

## Wave 0 Requirements

- [x] `../runningpencil.com-p7-scratch/p7-check.sh` — grep 항목(PRIV-01~11, U14, 본문 규칙, 자리표시) (07-01 T2·T3)
- [x] `../runningpencil.com-p7-scratch/pw/p7-privacy.mjs` — 앵커·레이아웃·표 스크롤 (Phase 6 `p6-deletion.mjs`를 복사해 고침) (07-01 T2·T3)
- [x] 변형 빌드 세 가지 이상 (`phone` 채움, 빈 값, `representative` 빈 값, escape) — Phase 6 `d-empty`/`d-full`/`d-escape` 방식 (07-09 T2, 여섯 가지)
- [x] `scripts/check-site.sh` 보강 (별도 build 커밋, 재작성 라이브 확인 뒤): 6번 대상에 처리방침 추가, 보호책임자 줄·mailto 있음, `noindex`·임시 표시 없음 (07-12 T1·T2, build 커밋 `28520f62d05e`, 07-14에서 라이브)

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| 실기기 iOS Safari + VoiceOver 표 읽기·Tab 도달·스크롤 그림자 | PRIV-03, PRIV-04, PRIV-10 | 실기기 화면 낭독기는 Playwright로 대신하지 않음 (CONTEXT UAT, Phase 3에서 넘어옴). 2026-11-30 기준 아직 하지 않음(07-14 SUMMARY 열린 항목) | 처리 위탁·국외 이전·제공자 표를 VoiceOver로 읽고, Tab으로 figure에 도달해 가로 스크롤과 그림자 확인. 결과는 `/gsd-verify-work 7`에서 기록 |
| 게이트 답(G1~G6, D-28 ②③④⑤⑥)이 원고에 그대로 들어감 | PRIV-01~PRIV-10 | 사용자 결정 대조 | 승인 때 사용자가 원고와 답을 대조 |
| 법률 판단 문장이 「법률 검토 전 초안」임을 알고 게시 승인 | PRIV-02, PRIV-04 | 법률 판단 | 게시 전 사용자 승인 체크포인트 |

---

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING references
- [x] No watch-mode flags
- [x] Feedback latency < 60s
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** validated 2026-11-30 (자동 verify 39/39 green, 빈틈 0. 07-06 T2 verify는 HOLD 인식 조건으로 고친 뒤 green. 사람 확인 항목은 Manual-Only 표에 따로 둠)

## Validation Audit 2026-11-30

| Metric | Count |
|---|---|
| Gaps found | 0 |
| Resolved | 1 |
| Escalated | 0 |
