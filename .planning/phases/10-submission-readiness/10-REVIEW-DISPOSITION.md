---
phase: 10
review: 10-REVIEW.md
titles: json
findings:
  - id: WR-01
    severity: warning
    disposition: open
    title: "다른 커밋의 errored 빌드도 바로 실패로 처리합니다 (복구 절차에서 거짓 실패)"
  - id: WR-02
    severity: warning
    disposition: open
    title: "실패 원인과 종료 코드 계약이 맞지 않습니다 (gh 오류는 3, 네트워크 오류는 1)"
  - id: WR-03
    severity: warning
    disposition: open
    title: "CDN 재확인 창이 같은 캐시 키로만 다시 묻습니다"
  - id: WR-04
    severity: warning
    disposition: open
    title: "대장·페이지 대조 결과가 빌드 대기 실패 때 버려집니다"
  - id: WR-05
    severity: warning
    disposition: open
    title: "시험용 환경 변수가 남아 있어도 「통과」에 표시가 없습니다"
  - id: WR-06
    severity: warning
    disposition: open
    title: "D-14(심사 중 푸시 금지)와 D-15(실패하면 고치는 커밋을 올림)가 부딪힙니다"
  - id: WR-07
    severity: warning
    disposition: open
    title: "Deploy 절의 「출력이 그대로인 푸시」 확인 절차에 빠진 단계가 있습니다"
  - id: WR-08
    severity: warning
    disposition: open
    title: "Impossible-state guard — 커밋 해시 길이 재확인"
  - id: IN-01
    severity: info
    disposition: open
    title: "「라이브」 판정이 접두어 일치라서, 문서의 「라이브인」과 어긋납니다"
  - id: IN-02
    severity: info
    disposition: open
    title: "고정 여섯 경로가 모두 확인됐는지는 보장하지 않습니다"
  - id: IN-03
    severity: info
    disposition: open
    title: "`FORBIDDEN` 낱말 나누기에 glob 확장이 함께 일어납니다"
  - id: IN-04
    severity: info
    disposition: open
    title: "사이트 주소가 두 곳에 따로 적혀 있습니다"
  - id: IN-05
    severity: info
    disposition: open
    title: "README 한 줄 설명에 대장 대조와 종료 코드가 빠졌습니다"
open: 13
total: 13
recorded: 2026-12-06T08:59:31.627Z
---

# Phase 10: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-01 | warning | open | - |
| WR-02 | warning | open | - |
| WR-03 | warning | open | - |
| WR-04 | warning | open | - |
| WR-05 | warning | open | - |
| WR-06 | warning | open | - |
| WR-07 | warning | open | - |
| WR-08 | warning | open | - |
| IN-01 | info | open | - |
| IN-02 | info | open | - |
| IN-03 | info | open | - |
| IN-04 | info | open | - |
| IN-05 | info | open | - |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
