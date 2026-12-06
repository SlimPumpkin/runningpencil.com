# Phase 10 — UI Review

**Audited:** 2026-12-06
**Baseline:** abstract 6-pillar standards (UI-SPEC.md 없음). 앞 단계 감사 `09-UI-REVIEW.md`를 이어받음
**Screenshots:** not captured (이 단계에서 바뀐 출력이 없어 새로 캡처하지 않음. 같은 출력의 캡처는 09 감사에 있음)
**Interaction captures:** off (workflow.ui_interaction_capture is false)

## 이 단계에서 바뀐 UI 없음

- `git diff --stat ead9cda HEAD -- index.html '*/index.html' _includes _layouts _data favicon images`의 출력이 비어 있다(0줄). 페이지 파일·공유 블록·사실값·에셋에 변경이 없다.
- 계획 다섯 개(10-01~10-05)의 `files_modified`는 `scripts/check-live.sh`, 두 `CLAUDE.md`, `README.md`, `.planning/` 문서와 `10-verify.sh`·`10-EVIDENCE.md`뿐이다. 프런트엔드 파일이 없다.
- 10-05의 `same` 점검이 `ead9cda`와 이 단계 푸시 `9707dea`의 production 빌드 출력(파일 23개)이 바이트까지 같다고 확인했다.
- 그래서 점수와 발견은 `09-UI-REVIEW.md`(같은 출력을 감사함)를 그대로 이어받는다. 이 단계가 새로 만든 결함도, 고친 결함도 없다.

## 이어받은 발견이 지금도 사실인지 (코드 확인)

- `_includes/footer.html:25`·`:26`·`:34`: 구분점 `&nbsp;· `가 여전히 다음 항목 `<span>` 밖 앞에 있다. 09 우선 고침 1(좁은 화면에서 구분점이 줄 끝에 남음)은 그대로 열려 있다.
- `_includes/css/common.css:14`: `.rp-brand-en`이 여전히 `font-size: 12px; font-weight: 700; letter-spacing: 0`이다. 09 우선 고침 2(영문 줄 12px)도 그대로이고, 승인한 결정(D-05·D-06·D-13)이라 제안으로만 둔다.
- 09 우선 고침 3(괄호 속 영문 법인명의 단서 없음)은 사이트 글이 아니라 콘솔 체크리스트에 적기로 한 항목이다. 이 단계는 사이트 출력을 바꾸지 않았으므로 화면은 그대로다.

---

## Pillar Scores

| Pillar | Score | Key Finding |
|--------|-------|-------------|
| 1. Copywriting | 3/4 | 09와 같음. 괄호 속 영문 법인명에 단서 글이 없다 (WARNING) |
| 2. Visuals | 3/4 | 09와 같음. 두 줄 워드마크가 타일 가운데에 맞고 위계가 선다. 12px 영문 줄이 덜 띈다 (WARNING) |
| 3. Color | 4/4 | 09와 같음. 새 색 없음, 대비 충분 |
| 4. Typography | 3/4 | 09와 같음. 12px 영문 줄이 「공통」에서 가장 작은 글자다 (WARNING) |
| 5. Spacing | 3/4 | 09와 같음. 375px 이하에서 사업자 줄 구분점이 줄 끝에 남는다 (`footer.html:25`·`:26`, WARNING) |
| 6. Experience Design | 3/4 | 09와 같음. 가로 넘침 없음, 점검 15번이 헤더를 지킨다. 실기기 VoiceOver 확인(D-20)은 사람 확인으로 남아 있어 코드로 판정하지 않았다 |

**Overall: 19/24** (09와 같음)

**BLOCKER는 없다.** 모두 WARNING이다.

---

## Top 3 Priority Fixes

09 보고서의 세 가지를 그대로 이어받는다. 이 단계가 사이트 출력을 바꾸지 않는 단계라 여기서 고치지 않았다. 고치려면 심사가 열려 있지 않을 때 시각 변경만 담은 `style:` 커밋으로 낸다(작업 규칙: 심사 중 출력 변경 금지, 시각·내용 변경을 섞지 않음).

1. **(WARNING) 좁은 화면 사업자 줄의 구분점이 줄 끝에 남음** — 읽기가 끊긴다 — `_includes/footer.html:25`·`:26`의 `&nbsp;· `를 다음 `<span>` 안 앞으로 옮긴다.
2. **(WARNING) 영문 줄 12px** — 심사자가 영문 이름을 찾을 때 덜 띈다 — 승인한 값이라 그대로 두어도 된다. 바꾼다면 `common.css:14`를 13px(푸터 사업자 줄과 같은 단계)로.
3. **(WARNING) 괄호 속 영문 법인명의 단서 없음** — 대조가 짐작에 기댄다 — 사이트는 그대로 두고 콘솔 체크리스트에 「푸터 상호 뒤 괄호가 영문 법인명」을 적는다.

---

## Detailed Findings

### Pillar 1: Copywriting (3/4)
변경 없음. 09 발견(접근 이름 「러닝펜슬 RunningPencil 홈」은 보이는 글자 순서와 같음, 괄호 단서 없음)을 이어받는다.

### Pillar 2: Visuals (3/4)
변경 없음. 09 발견을 이어받는다.

### Pillar 3: Color (4/4)
변경 없음. 새 hex·토큰 없음(`_includes`·`_layouts` diff 0줄).

### Pillar 4: Typography (3/4)
변경 없음. `common.css:14`의 12px·700 그대로.

### Pillar 5: Spacing (3/4)
변경 없음. `footer.html:25`·`:26`·`:34`의 구분점 위치 그대로.

### Pillar 6: Experience Design (3/4)
변경 없음. 이 단계에서 더한 `scripts/check-live.sh`와 점검 15번 보강은 배포 안전망이고 화면에 나오지 않는다. D-20(iPhone Safari VoiceOver로 표 이름·가로 밀기 확인)은 단계 끝 사람 확인 항목이라 이 감사에서 판정하지 않았다.

---

## Files Audited
- `.planning/phases/10-submission-readiness/10-0[1-5]-PLAN.md` (frontmatter `files_modified`)
- `.planning/phases/10-submission-readiness/10-CONTEXT.md` (D-20)
- `.planning/phases/09-english-names-on-korean-pages/09-UI-REVIEW.md`
- `_includes/footer.html`, `_includes/css/common.css`
- `git diff ead9cda HEAD` (페이지·`_includes`·`_layouts`·`_data`·`favicon`·`images`)
