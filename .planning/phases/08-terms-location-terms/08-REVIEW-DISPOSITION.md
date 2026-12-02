---
phase: 08
review: 08-REVIEW.md
titles: json
findings:
  - id: WR-01
    severity: warning
    disposition: fixed
    title: "점검 10·11번의 「공백뿐인 값도 막는다」가 로캘에 따라 달라지고, 폭 없는 공백은 늘 통과함"
  - id: WR-02
    severity: warning
    disposition: fixed
    title: "바꾸지 않기로 한 앵커 34개(위치약관 16개, 이용약관 18개)를 점검하지 않음"
  - id: WR-03
    severity: warning
    disposition: deferred
    title: "`_data/company.yml` 값을 바꾸면 게시한 약관 본문이 바뀌는데, 이때의 절차와 점검이 없음"
  - id: WR-04
    severity: warning
    disposition: fixed
    title: "`/location-terms/`의 경로를 바꾸지 않는다는 내용이 작업 규칙에 없음"
  - id: WR-05
    severity: warning
    disposition: fixed
    title: "Already-defended-elsewhere — 점검 10번의 「페이지 없이 링크가 있음」은 3번이 이미 잡음"
  - id: IN-01
    severity: info
    disposition: fixed
    title: "점검 10·11번은 권리 조항의 이메일, 책임자 이메일, 「회사」를 정의한 소개 문단을 보지 않음"
  - id: IN-02
    severity: info
    disposition: deferred
    title: "값이 비면 위치약관에 빈 조항이 생기고, 본문에 없는 이메일을 안내함"
  - id: IN-03
    severity: info
    disposition: fixed
    title: "이용약관의 위치약관 링크에 앵커를 붙이면 점검 11번이 「링크가 없습니다」로 실패함"
  - id: IN-04
    severity: info
    disposition: fixed
    title: "위치약관의 Liquid 주석 때문에 출력에 빈 줄이 남아 작성 규칙의 설명과 다름"
  - id: IN-05
    severity: info
    disposition: fixed
    title: "「법적 페이지 4종」 설명의 기준 시점이 위치약관을 만들기 전인 2026-11로 남아 있음"
  - id: IN-06
    severity: info
    disposition: fixed
    title: "보관본에 검색 제외를 계속 둔다는 규칙을 점검하지 않음"
open: 0
total: 11
recorded: 2026-12-01T14:53:35.215Z
---

# Phase 08: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-01 | warning | fixed | 2b98f6521303 — 점검 12번이 `_data/company.yml` 원본 값에 글자·숫자가 없으면 로캘과 무관하게 막음(키 이름만 출력). 10·11번의 「공백뿐인 값도 막는다」 주석을 사실대로 고침 (quick 261202-eku) |
| WR-02 | warning | fixed | 2b98f6521303 — 점검 13번이 다섯 문서의 고정 앵커 62개(이용약관 18·위치약관 16·처리방침 17·삭제 안내 8·지원 페이지 3)를 확인함. 내부 링크 전수 점검은 하지 않기로 함(사용자 결정 2026-12-02) (quick 261202-eku) |
| WR-03 | warning | deferred | 사용자 결정(2026-12-02): `_data/company.yml` 값을 처음 바꾸기 전에 절차를 정한다. 지금은 값을 바꿀 계획이 없음 |
| WR-04 | warning | fixed | 28ff95215a9b — 경로 고정 URL을 다섯 개로 넓힘(`/location-terms/`와 사용자 결정 2026-12-02로 `/support/`). ROADMAP Ground Rules·두 CLAUDE.md·URL 대장·Pages 표·Entry Points·점검 스크립트 주석 (quick 261202-eku) |
| WR-05 | warning | fixed | 1d0c2ad2d397 — 사용자 결정(2026-12-02)으로 10번의 「위치약관 페이지 없이 링크」 조건을 지움. 같은 경우를 3번이 먼저 잡음(위치약관이 빠진 빌드는 1건으로 실패) (quick 261202-eku) |
| IN-01 | info | fixed | 2b98f6521303 — 10번이 책임자 조항 이메일 줄·권리 조항 지원 이메일 문단·「(이하 "회사")」 소개 문단을, 11번이 이용약관 소개 문단을 확인함 (quick 261202-eku) |
| IN-02 | info | deferred | 사용자 결정(2026-12-02): 위치약관을 다음에 개정할 때 정한다. 이것만으로 승인한 약관 파일을 바꾸지 않음 |
| IN-03 | info | fixed | 2b98f6521303 — 11번이 `#앵커`가 붙은 위치약관 링크(`/location-terms/#…`)도 받음 (quick 261202-eku) |
| IN-04 | info | fixed | 28ff95215a9b — Liquid 주석 규칙 설명을 빌드 사실(주석 자리에 빈 줄 하나가 남고 화면 차이는 없음)대로 고침. 약관 파일은 그대로 (quick 261202-eku) |
| IN-05 | info | fixed | 28ff95215a9b — 「법적 페이지 4종」 문장의 기준 시점을 2026-12로 고침(루트 CLAUDE.md·STACK.md, 생성 구간 재생성) (quick 261202-eku) |
| IN-06 | info | fixed | 2b98f6521303 — 점검 14번이 처리방침·이용약관·위치약관 보관본마다 검색 제외(noindex)를 확인함 (quick 261202-eku) |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
