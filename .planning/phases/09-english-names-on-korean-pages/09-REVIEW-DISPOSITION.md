---
phase: 09
review: 09-REVIEW.md
titles: json
findings:
  - id: WR-02
    severity: warning
    disposition: fixed
    title: "영문 줄을 HTML 주석으로 감싸면 점검 15번 ①을 모두 통과함"
  - id: IN-05
    severity: info
    disposition: fixed
    title: "`EN_HIDE`가 주석에 적은 「단위 없는 0」 가운데 `!important`가 바로 붙은 꼴과 대문자 키워드를 놓침"
  - id: WR-01
    severity: warning
    disposition: fixed
    title: "점검 15번이 `hidden` 속성·인라인 `style`·글자 크기 0으로 숨긴 영문 줄을 통과시킴"
  - id: IN-01
    severity: info
    disposition: fixed
    title: "점검 15번이 Ruby 4.0에서 없어진 `cgi` 라이브러리를 `-rcgi`로 부름"
  - id: IN-02
    severity: info
    disposition: deferred
    title: "점검 15번 범위가 「출력의 모든 HTML 파일」이라 헤더가 없는 정적 HTML 파일을 더하면 푸시가 멈춤"
  - id: IN-03
    severity: info
    disposition: fixed
    title: "푸터 로고 묶음의 영문 줄은 있는지 보지 않음"
  - id: IN-04
    severity: info
    disposition: fixed
    title: "점검 15번 ②는 값이 상호 괄호 안에 있는지가 아니라 사업자 블록 어딘가에 있는지만 봄"
open: 0
total: 7
recorded: 2026-12-05T17:01:07.583Z
---

# Phase 09: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-02 | warning | fixed | fa815edd5eab — 점검 15번이 헤더 홈 링크 블록 안의 HTML 주석을 실패로 세고, 화면 글자와 영문 span 꼴은 주석이 없을 때만 봄, 링크 앞 줄에서 시작하는 주석은 잡지 못한다고 주석에 적음. 5a9c9593cede — 원본 맵과 두 CLAUDE.md의 15번 문구에 홈 링크 안의 HTML 주석을 더함 (quick 261206-2u9, 2026-12-06) |
| IN-05 | info | fixed | fa815edd5eab — 숨김 선언을 대소문자 무시로 찾고 0 뒤의 `!`·줄 끝, px·em·rem·% 단위, 소수 꼴까지 잡음, 그 밖의 단위는 잡지 못한다고 주석에 적음. 5a9c9593cede — 문서의 숨김 선언 설명을 같은 범위로 맞춤 (quick 261206-2u9, 2026-12-06) |
| WR-01 | warning | fixed | 193a84c702df — 점검 15번이 헤더 홈 링크의 영문 줄을 속성·클래스 없는 꼴로 요구하고 `rp-brand` 규칙의 숨김 선언에 `font-size: 0`·`opacity: 0`을 더함, 잡지 못하는 숨김은 주석에 적음. def84a6bd25d — 원본 맵과 두 CLAUDE.md의 15번 문구를 실제로 막는 범위로 줄임 (09-UAT 4, 2026-12-06) (not in the current review) |
| IN-01 | info | fixed | 193a84c702df — 점검 15번 ruby가 `cgi` 대신 `cgi/escape`를 부름 (09-UAT 4, 2026-12-06) (not in the current review) |
| IN-02 | info | deferred | 고치지 않음 — 지금 출력에 헤더 없는 정적 HTML이 없고 D-12가 「모든 HTML 페이지」로 정했다. Phase 10에서 콘솔 소유권 확인용 HTML 파일을 더할 때 15번 앞에 예외 목록을 두고 주석·문서의 범위도 함께 고친다 (09-UAT 4, 2026-12-06) (not in the current review) |
| IN-03 | info | fixed | 193a84c702df — 15번 주석에 푸터 로고 묶음의 영문 줄은 보지 않는다고 적음(요구 NAME-01은 헤더로 채워짐). def84a6bd25d — CONVENTIONS 워드마크 줄에도 같은 범위를 적음 (09-UAT 4, 2026-12-06) (not in the current review) |
| IN-04 | info | fixed | 193a84c702df — ②가 상호 span 끝까지 묶은 `(값)</span>`을 찾음. def84a6bd25d — 문서의 ② 문구를 「상호 바로 뒤 괄호」로 맞춤 (09-UAT 4, 2026-12-06) (not in the current review) |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
