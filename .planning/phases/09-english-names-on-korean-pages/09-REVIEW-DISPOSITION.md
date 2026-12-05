---
phase: 09
review: 09-REVIEW.md
titles: json
findings:
  - id: WR-01
    severity: warning
    disposition: open
    title: "점검 15번이 `hidden` 속성·인라인 `style`·글자 크기 0으로 숨긴 영문 줄을 통과시킴"
  - id: IN-01
    severity: info
    disposition: open
    title: "점검 15번이 Ruby 4.0에서 없어진 `cgi` 라이브러리를 `-rcgi`로 부름"
  - id: IN-02
    severity: info
    disposition: open
    title: "점검 15번 범위가 「출력의 모든 HTML 파일」이라 헤더가 없는 정적 HTML 파일을 더하면 푸시가 멈춤"
  - id: IN-03
    severity: info
    disposition: open
    title: "푸터 로고 묶음의 영문 줄은 있는지 보지 않음"
  - id: IN-04
    severity: info
    disposition: open
    title: "점검 15번 ②는 값이 상호 괄호 안에 있는지가 아니라 사업자 블록 어딘가에 있는지만 봄"
open: 5
total: 5
recorded: 2026-12-05T15:22:11.983Z
---

# Phase 09: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-01 | warning | open | - |
| IN-01 | info | open | - |
| IN-02 | info | open | - |
| IN-03 | info | open | - |
| IN-04 | info | open | - |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
