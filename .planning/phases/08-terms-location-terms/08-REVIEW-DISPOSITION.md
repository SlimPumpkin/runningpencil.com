---
phase: 08
review: 08-REVIEW.md
titles: json
findings:
  - id: WR-01
    severity: warning
    disposition: open
    title: "점검 10·11번의 「공백뿐인 값도 막는다」가 로캘에 따라 달라지고, 폭 없는 공백은 늘 통과함"
  - id: WR-02
    severity: warning
    disposition: open
    title: "바꾸지 않기로 한 앵커 34개(위치약관 16개, 이용약관 18개)를 점검하지 않음"
  - id: WR-03
    severity: warning
    disposition: open
    title: "`_data/company.yml` 값을 바꾸면 게시한 약관 본문이 바뀌는데, 이때의 절차와 점검이 없음"
  - id: WR-04
    severity: warning
    disposition: open
    title: "`/location-terms/`의 경로를 바꾸지 않는다는 내용이 작업 규칙에 없음"
  - id: WR-05
    severity: warning
    disposition: open
    title: "Already-defended-elsewhere — 점검 10번의 「페이지 없이 링크가 있음」은 3번이 이미 잡음"
  - id: IN-01
    severity: info
    disposition: open
    title: "점검 10·11번은 권리 조항의 이메일, 책임자 이메일, 「회사」를 정의한 소개 문단을 보지 않음"
  - id: IN-02
    severity: info
    disposition: open
    title: "값이 비면 위치약관에 빈 조항이 생기고, 본문에 없는 이메일을 안내함"
  - id: IN-03
    severity: info
    disposition: open
    title: "이용약관의 위치약관 링크에 앵커를 붙이면 점검 11번이 「링크가 없습니다」로 실패함"
  - id: IN-04
    severity: info
    disposition: open
    title: "위치약관의 Liquid 주석 때문에 출력에 빈 줄이 남아 작성 규칙의 설명과 다름"
  - id: IN-05
    severity: info
    disposition: open
    title: "「법적 페이지 4종」 설명의 기준 시점이 위치약관을 만들기 전인 2026-11로 남아 있음"
  - id: IN-06
    severity: info
    disposition: open
    title: "보관본에 검색 제외를 계속 둔다는 규칙을 점검하지 않음"
open: 11
total: 11
recorded: 2026-12-01T14:53:35.215Z
---

# Phase 08: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-01 | warning | open | - |
| WR-02 | warning | open | - |
| WR-03 | warning | open | - |
| WR-04 | warning | open | - |
| WR-05 | warning | open | - |
| IN-01 | info | open | - |
| IN-02 | info | open | - |
| IN-03 | info | open | - |
| IN-04 | info | open | - |
| IN-05 | info | open | - |
| IN-06 | info | open | - |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
