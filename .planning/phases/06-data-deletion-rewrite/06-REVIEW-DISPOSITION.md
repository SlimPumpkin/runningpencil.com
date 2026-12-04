---
phase: 06
review: 06-REVIEW.md
titles: json
findings:
  - id: WR-01
    severity: warning
    disposition: fixed
    title: "점검 8번 본문 추출이 종료 줄을 못 찾으면 푸터까지 읽어 거짓 통과함 (fail-open)"
  - id: WR-02
    severity: warning
    disposition: fixed
    title: "점검 8번 mailto 검사는 `#request` 요청 경로(D-20)가 아니라 본문 아무 곳의 mailto로 통과함"
  - id: WR-03
    severity: warning
    disposition: fixed
    title: "콘솔·스토어에 등록하는 고정 앵커가 있는지 점검하지 않음"
  - id: WR-04
    severity: warning
    disposition: deferred
    title: "`support_email`이 비면 본문 참조가 어긋남 (「2~4번」·외톨이 ①·숨은 이메일을 가리키는 무조건 문장)"
open: 0
total: 4
recorded: 2026-11-27T04:54:06.526Z
---

# Phase 06: Code Review Disposition

| Finding | Severity | Disposition | Source |
|---------|----------|-------------|--------|
| WR-01 | warning | fixed | 410f2a86e092 — 점검 8번 본문 추출을 fail-closed인 `extract_doc_body`로 바꿈. 본문의 시작이나 끝을 찾지 못하면 실패로 셈 (quick 261202-jr6) |
| WR-02 | warning | fixed | 410f2a86e092 — 점검 8번이 요청 방법 조항(#request)만 뽑아 mailto를 봄. 문의처 조항의 mailto로는 통과하지 않음 (quick 261202-jr6) |
| WR-03 | warning | fixed | 2b98f6521303 — 점검 13번이 삭제 안내의 고정 앵커 8개를 확인함(08-REVIEW WR-02와 함께) (quick 261202-eku) |
| WR-04 | warning | deferred | 071eac7eb40a — 고친 것: #location의 번호 범위를 값에 따라 바꿈. 남은 것: #request에 ① 제목만 남는 부분과 제공자 섹션 여섯의 지원 이메일 안내 문장은 D-12 범위 밖이라 그대로 두고, 다음에 삭제 안내를 고칠 때 본다 (Phase 08.1 D-12) |

Dispositions: `open` (recorded, not yet triaged), `fixed`, `skipped`, `deferred`.
Set `deferred` by hand and put the reason in the Source cell; both are preserved. A `|` in the reason is kept as prose and escaped on the next run.
Re-running the gate keeps every row it can. A row the current review no longer reports is kept and its Source cell flagged, so a finding does not leave this record silently. ONE exception: when a finding id is REUSED by a different finding, the earlier decision cannot keep a row — the id is taken — and it is dropped. A RECORDED decision (anything but `open`) is named on the console when that happens; a row still at `open` is replaced silently, because `open` records no decision to lose.
