# Phase 09 — UI Review

**Audited:** 2026-12-06
**Baseline:** abstract 6-pillar standards (UI-SPEC.md 없음). 형식은 `08.1-UI-REVIEW.md`를 따름
**Screenshots:** captured (라이브 https://runningpencil.com/ 을 Playwright Chromium으로 열었음. 1280×800, 375×812, 320×640에서 `/`와 `/privacy-policy/`의 헤더·푸터. 캡처는 `.planning/ui-reviews/`(gitignore)에만 둠)
**Interaction captures:** off (workflow.ui_interaction_capture is false)

대상은 이번 단계가 바꾼 공유 블록 셋이다: `_includes/header.html`(두 줄 워드마크, 홈 링크 `aria-label`), `_includes/footer.html`(로고 묶음 워드마크, 사업자 줄 상호 뒤 괄호의 `legal_name_en`), `_includes/css/common.css`(`.rp-brand-text`·`.rp-brand-en`). 이 블록은 출력 페이지 열 개에 모두 들어간다. 사업자 값은 `_data/company.yml`의 키 이름으로만 적는다.

## 확인 방법

- **화면:** 라이브(커밋 `ead9cda`와 바이트가 같다고 09-04에서 확인됨)를 세 폭 × 두 페이지(조합 6개)로 열고, 요소 위치를 `getBoundingClientRect`로 쟀다. Pretendard는 모든 조합에서 불러왔다.
- **코드:** 위 세 파일과 「랜딩 전용」의 글자 크기를 grep으로 보았다.
- **숫자 표시:** [측정]은 화면에서 잰 값, [계산]은 측정값으로 계산한 값, [추정]은 눈으로 본 판단이다.
- 워드마크 모양(12px·700·자간 0·줄 간격 1.15, 색 상속)은 사용자가 2026-12-05 승인한 결정(D-05·D-06·D-13)이라 결함으로 세지 않고 제안으로만 적는다.

---

## Pillar Scores

| Pillar | Score | Key Finding |
|--------|-------|-------------|
| 1. Copywriting | 3/4 | 접근 이름 「러닝펜슬 RunningPencil 홈」이 보이는 글자 순서와 같다. 괄호 속 영문 법인명에는 무엇인지 알리는 단서가 없다(D-10 결정) |
| 2. Visuals | 3/4 | 두 줄 글 묶음(39px)이 타일(40px) 가운데에 맞고 두 줄 폭이 같다(81px). 푸터에서 영문 줄이 한국어 줄보다 한 단계 어두워 위계가 선다 |
| 3. Color | 4/4 | 새 색 없음. 헤더 영문 줄 `#2B2B2B`/`#F2B134` 약 7.4:1, 푸터 영문 줄 `#D8D4CB`/`#2B2B2B` 약 10:1 [계산] |
| 4. Typography | 3/4 | 12px는 「공통」에서 가장 작은 글자이고 랜딩의 11px·12px과 같은 단계다. 한국어 줄은 자간 -0.03em, 영문 줄은 0이다 |
| 5. Spacing | 3/4 | 헤더 높이 84px 그대로. 두 줄 사이 1px 틈 [측정]. 375px 이하에서 사업자 줄의 구분점 「·」이 줄 끝에 홀로 남는다 |
| 6. Experience Design | 3/4 | 세 폭 모두 가로 넘침 없음, 영문 줄을 숨기지 않음. 푸시 전 점검 15번이 헤더·푸터를 지킨다. 좁은 화면 사업자 줄의 끊김이 읽기를 조금 해친다 |

**Overall: 19/24**

**BLOCKER는 없다.** 아래 「문제」는 모두 WARNING이다.

---

## Top 3 Priority Fixes

1. **(WARNING) 좁은 화면 사업자 줄의 구분점이 줄 끝에 남음** — 375px·320px에서 둘째 항목 뒤 「&nbsp;·」가 첫 줄 끝에 붙고 셋째 항목이 다음 줄로 내려간다 [측정: 셋째 `span` y가 21px 아래, x=20]. 상호 `span`이 괄호 값으로 길어져(154px [측정]) 이번 단계부터 늘 이렇게 보인다 — 구분점을 다음 항목 `span` 앞쪽 안으로 옮기거나(`<span>· 대표자 …</span>`), 줄바꿈 때 구분점이 줄 앞에 오도록 묶는다. 공유 푸터의 시각 변경이므로 따로 `style:` 커밋으로 낸다.
2. **(WARNING) 영문 줄 12px의 위치** — 헤더 영문 줄은 사이트 공통 블록에서 가장 작은 글자(12px·700)다. 대비는 충분하지만 콘솔 심사자가 「홈페이지에 보이는 이름」을 찾을 때 눈에 덜 띈다 [추정] — 승인한 값이므로 바꾸지 않아도 된다. 바꾼다면 13px(푸터 사업자 줄과 같은 단계)로 올리는 것이 크기 단계를 늘리지 않는 방법이다.
3. **(WARNING) 괄호 속 영문 법인명의 단서 없음** — 사업자 줄에서 「상호 ○○(…)」의 괄호가 영문 법인명이라는 것을 글로 알리지 않는다. 심사자가 Apple Legal Entity Name과 대조할 때 짐작에 기댄다 — D-10에서 이름표 없이 정했으므로 지금은 그대로 두고, Phase 10 콘솔 체크리스트에 「푸터 상호 뒤 괄호가 영문 법인명」이라고 적어 두면 충분하다.

---

## Detailed Findings

### Pillar 1: Copywriting (3/4)

- 관찰: `_includes/header.html:4` `aria-label="러닝펜슬 RunningPencil 홈"`이 보이는 두 줄과 같은 순서로 시작한다(WCAG 2.5.3). 여섯 측정 조합 모두 같은 값 [측정].
- 관찰: 두 이름 사이 공백 하나(`header.html:6`, `footer.html:8`) 덕에 글로 읽을 때 「러닝펜슬RunningPencil」로 붙지 않는다.
- 문제(WARNING): `footer.html:25` 괄호 값 앞에 이름표가 없다. 위 Top 3 #3. D-10 결정이라 제안으로만 둔다.
- 관찰: `<title>`·메타·법적 본문은 바뀌지 않았다(D-08·D-09). 범위 밖이라 점수에 넣지 않았다.

### Pillar 2: Visuals (3/4)

- 헤더: 타일 y=20~60, 글 묶음 y=22~62(25px + 14px) [측정]. 세로 가운데가 맞는다. 두 줄 폭이 모두 81px [측정]이라 왼쪽·오른쪽 끝이 함께 맞아 한 덩어리로 보인다 [추정].
- 푸터: 한국어 줄 `#FAFAF7`, 영문 줄 `#D8D4CB`(상속)로 한국어 이름이 주가 된다. 헤더는 두 줄 모두 `#2B2B2B`라 크기·굵기로만 위계를 준다.
- 문제(WARNING, 제안): 헤더에서 두 줄의 색이 같고 굵기 차이(800/700)도 작아, 12px 영문 줄이 한국어 줄의 부제처럼 무겁게 보인다 [추정]. 승인한 모양이므로 바꾸지 않아도 된다.

### Pillar 3: Color (4/4)

- `common.css:13-14`의 새 규칙 둘에 색 선언이 없다. 헤더는 `.rp-brand`의 `#2B2B2B`, 푸터는 `.rp-foot`의 `#D8D4CB`를 물려받는다 [측정: computed color].
- 노랑 `#F2B134`·`#7C580D`를 작은 글자에 쓰지 않았다(CONTEXT 출발값과 같음).
- 관찰: 푸터에는 이미 `#FAFAF7`·`#D8D4CB`·`#B5B0A7` 세 단계 회색이 있고 이번 단계는 새 단계를 더하지 않았다.

### Pillar 4: Typography (3/4)

- 글자 크기: 「공통」에 22px(이름)·12px(영문 줄)·15px(푸터)·13px(사업자 줄). 12px는 「공통」에서 새 최소값이고, 랜딩에는 이미 11px·12px이 하나씩 있다(grep). 사이트 전체 크기 단계는 늘지 않았다.
- 굵기: 800(이름)과 700(영문 줄). 둘 다 이미 쓰는 굵기다.
- 문제(WARNING, 제안): 한국어 줄 자간 -0.03em, 영문 줄 0. 12px 라틴 굵은 글자에 0은 읽기 좋지만 두 줄의 글자 밀도가 달라 보인다 [추정]. 승인값이라 그대로 둬도 된다.
- 줄 간격 1.15로 두 줄 사이가 1px [측정]. 한국어 줄에 내림 글자가 없어 겹쳐 보이지 않는다 [추정].

### Pillar 5: Spacing (3/4)

- 헤더 높이 84px, 홈 링크 높이 44px(최소 44px 유지), 너비 131px — 세 폭 모두 같다 [측정]. 320px에서도 메뉴가 숨은 상태라 밀림이 없다.
- 푸터 로고 묶음 높이는 타일 40px에 맞고 아래 소개 문장(gap 12px) 간격이 그대로다.
- 문제(WARNING): 375px·320px 사업자 줄 — 항목 `span`은 `inline-block`인데 구분점 `&nbsp;· `은 `span` 밖에 있어 줄 끝에 남는다. 1280px에서는 한 줄(y 같음)이라 문제가 없다 [측정]. Top 3 #1.

### Pillar 6: Experience Design (3/4)

- 세 폭 × 두 페이지 모두 `scrollWidth > innerWidth`가 거짓 [측정]. 영문 줄을 숨기는 규칙이 없고, 점검 15번(`scripts/check-site.sh`)이 헤더 화면 글자와 숨김 선언, 푸터 `legal_name_en`을 푸시마다 지킨다.
- 상호 값이 비면 괄호도 그리지 않는다(`footer.html:25`의 중첩 `if`) — 빈 괄호 「()」가 나올 길이 없다.
- 푸터 로고 묶음은 링크가 아니라 접근 이름이 따로 없고, 글로 「러닝펜슬 RunningPencil」로 읽힌다. 문제 없음.
- 문제(WARNING): 좁은 화면 사업자 줄의 끊김(Pillar 5)이 읽기 흐름을 조금 해친다.

---

## 전체 수정 제안

| # | 종류 | 내용 | 결정 필요 |
|---|------|------|-----------|
| 1 | WARNING | 사업자 줄 구분점을 다음 항목 `span` 안으로 옮김 (공유 푸터, `style:` 커밋) | 아니오 |
| 2 | WARNING | 영문 줄 12px → 13px 검토 | 예 (D-05 승인값) |
| 3 | WARNING | Phase 10 체크리스트에 「상호 뒤 괄호 = 영문 법인명」 적기 | 아니오 |
| 4 | 제안 | 헤더 영문 줄 색을 한 단계 옅게(예: 기존 토큰) 해 위계를 키움 — 노랑 바탕 대비 확인 필요 | 예 |
| 5 | 제안 | 영문 줄 자간을 한국어 줄과 맞출지 화면으로 비교 | 예 |

---

## Files Audited

- `_includes/header.html`
- `_includes/footer.html`
- `_includes/css/common.css`
- `index.html` (글자 크기 grep만)
- 라이브 출력 `/`, `/privacy-policy/` (세 폭)
- `.planning/phases/09-english-names-on-korean-pages/09-0{1..4}-SUMMARY.md`·`-PLAN.md`, `09-CONTEXT.md`
