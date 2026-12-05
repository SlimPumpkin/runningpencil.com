---
phase: 09
review: 09-REVIEW.md
titles: json
findings:
  - id: WR-01
    severity: warning
    disposition: deferred
    title: "점검 15번이 `hidden` 속성·인라인 `style`·글자 크기 0으로 숨긴 영문 줄을 통과시킴"
  - id: IN-01
    severity: info
    disposition: deferred
    title: "점검 15번이 Ruby 4.0에서 없어진 `cgi` 라이브러리를 `-rcgi`로 부름"
  - id: IN-02
    severity: info
    disposition: deferred
    title: "점검 15번 범위가 「출력의 모든 HTML 파일」이라 헤더가 없는 정적 HTML 파일을 더하면 푸시가 멈춤"
  - id: IN-03
    severity: info
    disposition: deferred
    title: "푸터 로고 묶음의 영문 줄은 있는지 보지 않음"
  - id: IN-04
    severity: info
    disposition: deferred
    title: "점검 15번 ②는 값이 상호 괄호 안에 있는지가 아니라 사업자 블록 어딘가에 있는지만 봄"
open: 0
total: 5
recorded: 2026-12-05T15:22:11.983Z
---

# Phase 09: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-01 | warning | deferred | 고치기로 정함 — 09-UAT 4(2026-12-06)에서 사용자가 권고를 받아들임. UAT 뒤 quick 작업의 `build:` 커밋(scripts/check-site.sh만)과 `docs:` 커밋으로 고치고, 커밋이 생기면 fixed로 바꾼다 (영문 span을 속성·클래스 없는 꼴로 요구하고 숨김 선언에 0 크기·투명도를 더함, 주석과 문서 문구를 실제로 막는 범위로 줄임) |
| IN-01 | info | deferred | 고치기로 정함 — 09-UAT 4(2026-12-06)에서 사용자가 권고를 받아들임. UAT 뒤 quick 작업의 `build:` 커밋(scripts/check-site.sh만)과 `docs:` 커밋으로 고치고, 커밋이 생기면 fixed로 바꾼다 (`-rcgi`를 `-rcgi/escape`로) |
| IN-02 | info | deferred | 고치지 않음 — 지금 출력에 헤더 없는 정적 HTML이 없고 D-12가 「모든 HTML 페이지」로 정했다. Phase 10에서 콘솔 소유권 확인용 HTML 파일을 더할 때 15번 앞에 예외 목록을 두고 주석·문서의 범위도 함께 고친다 (09-UAT 4, 2026-12-06) |
| IN-03 | info | deferred | 고치기로 정함 — 09-UAT 4(2026-12-06)에서 사용자가 권고를 받아들임. UAT 뒤 quick 작업의 `build:` 커밋(scripts/check-site.sh만)과 `docs:` 커밋으로 고치고, 커밋이 생기면 fixed로 바꾼다 (푸터 점검을 더하지 않고 15번 주석에 푸터 로고의 영문 줄은 보지 않는다고 적음. 요구 NAME-01은 헤더로 채워짐) |
| IN-04 | info | deferred | 고치기로 정함 — 09-UAT 4(2026-12-06)에서 사용자가 권고를 받아들임. UAT 뒤 quick 작업의 `build:` 커밋(scripts/check-site.sh만)과 `docs:` 커밋으로 고치고, 커밋이 생기면 fixed로 바꾼다 (②의 찾는 글자를 `(값)</span>`으로 묶음) |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
