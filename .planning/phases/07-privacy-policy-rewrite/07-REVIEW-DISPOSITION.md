---
phase: 07
review: 07-REVIEW.md
titles: json
findings:
  - id: WR-01
    severity: warning
    disposition: fixed
    title: "점검 9번 본문 추출이 종료 줄을 못 찾으면 푸터까지 읽어 거짓 통과함 (06 WR-01과 같은 결함을 복사)"
  - id: WR-02
    severity: warning
    disposition: fixed
    title: "점검 9번은 보호책임자 연락처가 아니라 본문 아무 곳의 mailto·문구로 통과함"
  - id: WR-03
    severity: warning
    disposition: fixed
    title: "처리방침 고정 앵커 17개(D-22)를 점검하지 않음"
  - id: WR-04
    severity: warning
    disposition: deferred
    title: "`representative`·`support_email`이 비면 본문 참조가 어긋남 (빈 `#officer`, 없는 연락처를 가리키는 무조건 문장)"
  - id: WR-05
    severity: warning
    disposition: fixed
    title: "`trade_name`이 비면 「회사」 정의와 처리자 이름이 사라지는데 점검 9번이 막지 않음"
  - id: WR-06
    severity: warning
    disposition: fixed
    title: "LINE 이메일이 처리방침(「지금 받지 않음」)과 삭제 안내(「받습니다」)에서 서로 다름"
  - id: WR-07
    severity: warning
    disposition: fixed
    title: "「법적 문서 개정 때 현행본 보관」 규칙의 범위와 이번 삭제 안내 개정이 어긋남"
  - id: IN-01
    severity: info
    disposition: fixed
    title: "Liquid 주석 뒤에 빈 줄이 남아 문서화된 규칙의 설명과 다름"
  - id: IN-02
    severity: info
    disposition: fixed
    title: "보유 기간 일부가 확정되지 않은 표현으로 적힘"
  - id: IN-03
    severity: info
    disposition: fixed
    title: "Impossible-state guard — 처리방침의 `representative`·`support_email` render-if-present 분기"
open: 0
total: 10
recorded: 2026-11-30T03:47:40.180Z
---

# Phase 07: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-01 | warning | fixed | 410f2a86e092 — 점검 9번 본문 추출을 `extract_doc_body`로 바꿈(06 WR-01과 같은 함수) (quick 261202-jr6) |
| WR-02 | warning | fixed | 410f2a86e092 — 점검 9번이 #officer와 #location을 하나씩 뽑아 책임자 줄과 이메일 줄을 봄. #location의 이메일 줄은 리뷰 제안에 없던 것으로 사용자가 더하기로 정함 (quick 261202-jr6) |
| WR-03 | warning | fixed | 2b98f6521303 — 점검 13번이 처리방침의 고정 앵커 17개를 확인함(08-REVIEW WR-02와 함께) (quick 261202-eku) |
| WR-04 | warning | deferred | 071eac7eb40a — 고친 것: #rights의 두 문장을 값 조건으로 감쌈. 남은 것: representative가 빌 때 #officer 조항과 목차 링크가 남는 부분은 D-12 범위 밖이라 그대로 두고, 다음에 처리방침을 고칠 때 본다 (Phase 08.1 D-12) |
| WR-05 | warning | fixed | aee69f06913a — 점검 9번이 본문 블록의 「(이하 "회사")」 소개 문단을 확인함(10·11번과 같은 꼴) (quick 261202-jr6) |
| WR-06 | warning | fixed | 428812b7a726 — 07-UAT 4 결정대로 삭제 안내 #line을 데이터 목록 구간 B와 같은 사실로 고침(LINE 이메일은 지금 받지 않음). 처리방침 #providers 「받는 항목」 칸은 Phase 08.1 개정 때 (quick 261130-qiy) |
| WR-07 | warning | fixed | a86d8931435e — 07-UAT 5 결정 (가)대로 보관 규칙 대상을 처리방침·이용약관·위치기반서비스 이용약관과 그 영문판으로 좁힘. 삭제 안내·지원 페이지는 보관하지 않음 (두 `CLAUDE.md`, CONVENTIONS, 생성 구간 재생성, PROJECT Key Decisions. quick 261130-ot8) |
| IN-01 | info | fixed | 28ff95215a9b — 08-REVIEW IN-04와 같은 원인. 규칙 설명을 빌드 사실(빈 줄 하나가 남음)대로 고침 (quick 261202-eku) |
| IN-02 | info | fixed | 2f9d02123b40 — 보유 기간 표기를 기간을 정하는 주체와 공식 문서 출처를 밝힌 꼴로 바꿈 (Phase 08.1 D-08) |
| IN-03 | info | fixed | 071eac7eb40a — 분기를 남기고 출력을 맞추는 쪽을 골라 #rights의 두 문장을 같은 조건으로 감쌈 (Phase 08.1 D-12) |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
