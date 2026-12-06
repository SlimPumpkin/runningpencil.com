# Phase 9: 영문 이름 표기 (English Names on Korean Pages) - Context

**Gathered:** 2026-12-05
**Status:** 계획할 수 있음

<domain>
## Phase Boundary

콘솔·스토어에 넣을 영문 이름(앱 이름 `RunningPencil`, 영문 법인명)을 국문 페이지에 같은 글자로 보입니다. Google·Google Play가 콘솔의 이름을 사이트와 대조할 때 찾을 수 있게 하는 것이 목적입니다. 범위와 성공 기준 1~5는 `.planning/ROADMAP.md` §Phase 9에 있고, 이 문서는 그 범위 안에서 정한 방법만 적습니다.

이번 논의로 바뀌는 곳은 세 곳으로 좁혀졌습니다.

1. 공유 헤더 `_includes/header.html`
2. 공유 푸터 `_includes/footer.html`
3. `_data/company.yml`에 새로 더하는 키 하나

다섯 고정 URL 문서(처리방침·이용약관·위치약관·삭제 안내·지원 페이지)의 본문과 `<title>`, 랜딩의 메타는 고치지 않습니다. `/en/`은 만들지 않고(백로그 999.2), `lang="ko"`도 그대로입니다.

### 성공 기준별로 채우는 방법

| 성공 기준 | 채우는 방법 |
|---|---|
| 1. 홈페이지에 `RunningPencil`이 보이는 글자로 있음 | 헤더 워드마크(D-05) |
| 2. 처리방침에 Play 등록정보의 앱 이름이나 개발자 이름 | 지금 본문 그대로 채워집니다. Play 앱 이름은 「러닝펜슬」로 정했고(D-02), 처리방침 소개 문단에 「러닝펜슬 앱」이 있습니다 |
| 3. 삭제 안내에 Play 앱 이름이나 개발자 이름 | 지금 본문 그대로 채워집니다. 소개 문단이 「러닝펜슬(개발자 `store_developer_name`)」이고, 이 값은 Play 개발자 이름과 같습니다(Phase 6 UAT 2026-11-27, `06-08-SUMMARY.md`) |
| 4. 영문 법인명을 `_data/company.yml` 한 곳에서 읽고 값이 없으면 그리지 않음 | 새 키(D-03)와 푸터 사업자 줄(D-10) |
| 5. `/en/` 없음, 다섯 고정 URL과 `lang="ko"` 그대로, `scripts/check-site.sh` 통과 | 본문·`<title>`을 고치지 않음(D-08·D-09) |

</domain>

<decisions>
## Implementation Decisions

### 콘솔·스토어에 넣을 이름

- **D-01 (Google 동의 화면 앱 이름):** `RunningPencil`입니다. ROADMAP 성공 기준 1과 이름 표(D-20)에서 이미 정한 것이라 다시 묻지 않았습니다.
  - **바로잡음 (2026-12-06, Phase 10 D-06):** 콘솔 앱 이름은 `러닝펜슬`이었고 Phase 10에서 그대로 두기로 정했습니다(선택지 A). 브랜드 확인은 지금 신청하지 않습니다(U13). 홈페이지 헤더에는 「러닝펜슬」과 `RunningPencil`이 모두 있어 동의 화면 이름 = 홈페이지에 보이는 이름 조건은 그대로 맞습니다.
- **D-02 (Google Play 등록정보):** 기본 언어는 한국어이고 제목은 「러닝펜슬」입니다. 2026-12-05 기준 앱은 아직 만들지 않았습니다. 영어 등록정보를 더하면 제목은 `RunningPencil`입니다. Claude 권고(확신 중간)를 사용자가 골랐습니다.
  - **Reversibility:** costly — Play 등록정보의 기본 언어를 영어로 바꾸면 성공 기준 2를 처리방침 본문으로 다시 채워야 합니다. 처리방침 소개 문단에 이름을 더하는 개정(보관본·비교 표)이 필요해집니다.
- **D-03 (영문 법인명의 값과 키):** 영문 법인명은 Apple Developer 멤버십의 「법인명」과 같고, Play 개발자 이름(`store_developer_name` 값)과도 글자까지 같습니다(사용자 확인). `_data/company.yml`에 **새 키를 더하고 같은 값**을 넣습니다. `store_developer_name`은 지금처럼 삭제 안내가 씁니다. 둘은 지금 글자가 같을 뿐 서로 다른 사실입니다(법인 이름 / Play에서 바꿀 수 있는 표시 이름). Phase 10에서도 각각 다른 콘솔과 대조합니다. Claude 권고(확신 중간)를 사용자가 골랐습니다.
  - 키 이름은 `legal_name_en`입니다(D-11). 템플릿과 이후 영문판(v2)이 참조하므로 바꾸지 않습니다.
  - 값은 Phase 6 D-18처럼 **커밋 직전에 대화로** 받습니다. 값은 `.planning` 문서·SUMMARY·커밋 메시지에 적지 않습니다(Phase 5 D-02).
  - **Reversibility:** costly — 푸터 템플릿과 이후 영문판이 키 이름을 참조합니다.

### 홈페이지의 RunningPencil

- **D-04 (자리):** **헤더 워드마크**에 붙입니다. 공유 헤더라 랜딩·법적 페이지·보관본·지원 페이지 모두의 상단에 보입니다. Claude는 히어로 설명 문장을 권했지만(확신 중간 아래), 사용자가 모든 페이지 상단에 브랜드로 보이는 헤더를 골랐습니다.
- **D-05 (모양):** **두 줄**입니다. 「러닝펜슬」 아래에 작은 「RunningPencil」을 둡니다. 좌우 폭은 거의 그대로 두고, 좁은 화면(860px 이하, 메뉴가 숨는 폭)에서도 줄이 밀리지 않게 합니다. 크기·굵기·색·줄 간격은 계획에서 정하고, **커밋 전에 사용자가 화면(넓은 화면·좁은 화면)으로 확인**합니다. Claude 권고를 사용자가 골랐습니다.
- **D-06 (푸터 로고):** 푸터 왼쪽 위 로고 묶음(`.rp-foot-logo`)에도 **같은 모양**으로 붙입니다. Claude 권고를 사용자가 골랐습니다.
- **D-07 (커밋 분리):** 워드마크(헤더·푸터 로고의 마크업과 공통 CSS)는 **시각 변경 커밋으로 따로** 냅니다(Phase 8 D-11·D-61 푸터 강조와 같은 처리). 이 커밋에는 사실값이 필요 없습니다.
- **D-08 (메타):** `<title>`, `og:*` 태그, 매니페스트(`favicon/site.webmanifest`)의 이름은 **모두 그대로** 둡니다. 성공 기준은 화면에 보이는 글자이고 헤더가 그것을 채웁니다. `<title>`은 `check-site.sh` 3번 항목과 고정 URL 규칙(같은 문서 제목)이 지키는 값입니다. `og:site_name`을 더하지 않으므로 카카오톡 공유 카드도 그대로입니다. Claude 권고를 사용자가 골랐습니다.

### 법적 페이지와 지원 페이지

- **D-09 (본문 그대로):** 처리방침·삭제 안내·이용약관·위치기반서비스 이용약관·지원 페이지의 **본문(`.rp-doc`)과 front matter를 고치지 않습니다.** 성공 기준 2·3은 지금 본문으로 채워집니다(위 표). 이 다섯 페이지에는 헤더·푸터 변경으로만 `RunningPencil`과 영문 법인명이 보입니다. 따라서 처리방침 개정·보관본·비교 표가 없고, 약관의 첫 개정(Phase 8 D-10)도 생기지 않습니다. 삭제 안내 소개 문단의 「러닝펜슬(개발자 」 문구(`check-site.sh`가 찾는 문구)도 그대로입니다. Claude 권고를 사용자가 골랐습니다.
  - 보관본(`privacy-policy/<시행일>/`)의 헤더·푸터도 현재 값을 보입니다. 이것은 이미 정한 규칙입니다(공통 블록은 현재 값, 2026-12-01 결정).
  - **Reversibility:** reversible — 다만 D-02가 뒤집히면 처리방침 본문에 이름을 더하는 개정이 필요합니다(D-02 참고).

### 영문 법인명의 표시 자리

- **D-10 (푸터 사업자 줄):** 영문 법인명은 푸터 사업자 줄의 **상호 바로 뒤에 괄호로** 붙입니다(「상호 ○○(영문 이름) · 대표자 … · 사업자등록번호 …」 꼴). 따로 이름표(「영문 법인명」 등)를 달지 않습니다. 값 뒤에 조사를 붙이지 않습니다(CONVENTIONS 사실값 슬롯 규칙). 판정은 `site.data.company.<키>.size > 0`만 쓰고 출력에는 `| escape`를 붙입니다. 값이 없으면 괄호째 그리지 않습니다(render-if-present). Claude 권고(확신 중간)를 사용자가 골랐습니다.
  - 이 변경은 사실값을 읽는 **내용 변경 커밋**입니다. 워드마크 시각 변경 커밋(D-07)과 섞지 않습니다.

### 계획 전에 정한 것 (2026-12-05, `/gsd-plan-phase 9`)

세 질문 모두 Claude 권고를 사용자가 골랐습니다. 다시 묻지 않습니다.

- **D-11 (새 키 이름):** `_data/company.yml`의 영문 법인명 키는 **`legal_name_en`**입니다. 이름 표·U11의 「영문 법인명」, Apple의 Legal Entity Name과 뜻이 같아 Phase 10 대조 때 찾기 쉽습니다. 머리 주석에 이 키의 설명 한 줄(영문 법인명, 푸터 사업자 줄 상호 뒤 괄호, 값은 커밋 직전에 대화로 받음)을 더합니다.
  - **Reversibility:** costly — D-03과 같습니다.
- **D-12 (푸시 전 점검 15번):** `scripts/check-site.sh`에 **15번 항목**을 더합니다. ① 출력의 모든 HTML 페이지에서 헤더 홈 링크(`.rp-brand`) 안에 대소문자 그대로의 `RunningPencil`이 화면 글자로 있다. ② `legal_name_en` 값이 있으면 모든 페이지 푸터 사업자 줄(`.rp-foot-legal`)에 그 값이 있다. 기대값은 실행할 때 `_data/company.yml`에서 읽고 스크립트에 글자로 적지 않으며, 메시지에는 키 이름만 적습니다. 새 키의 빈 글자·자리표시 점검은 12번이 이미 합니다. 점검 개수(「열네 가지」→「열다섯 가지」)를 적은 두 `CLAUDE.md`와 원본 맵도 이번 단계의 문서 커밋에서 함께 고칩니다. 점검 스크립트 변경은 이전 선례(`build:` 커밋)처럼 사이트 커밋과 따로 냅니다.
- **D-13 (헤더 링크의 접근 이름):** `_includes/header.html`의 `.rp-brand` 링크 `aria-label`을 **「러닝펜슬 RunningPencil 홈」**으로 바꿉니다(WCAG 2.5.3 Label in Name: 보이는 두 줄을 같은 순서로 담고 「홈」 목적은 남김). 워드마크 시각 변경 커밋(D-07)에 함께 넣습니다. 푸터 로고 묶음은 링크가 아니라 바꾸지 않습니다.
- **연구:** 이번 단계는 연구(RESEARCH.md)와 VALIDATION.md 없이 계획합니다. ROADMAP의 Research flag가 「아니요」이고 바뀌는 곳이 세 파일이라서입니다. nyquist 설정은 바꾸지 않았습니다.

### Claude's Discretion

계획 전에 Claude가 정한 출발값입니다. 워드마크 모양은 D-05대로 사용자가 커밋 전에 화면으로 확인하고 고칠 수 있습니다.

- **워드마크 모양(D-05·D-06):** 「러닝펜슬」(22px·800)은 그대로 두고 그 아래에 「RunningPencil」을 둡니다. 출발값은 12px·굵기 700·자간 0이고, 두 줄 묶음의 줄 간격은 1.15 안팎입니다. 헤더 글자색은 흑연 `#2B2B2B`(노랑 바탕 대비 약 7.5:1), 푸터 로고는 푸터 본문색 `#D8D4CB`입니다. 노랑 `#F2B134`와 `#7C580D`는 이 작은 글자에 쓰지 않습니다. 새 클래스는 `rp-` 접두사로 짓고 「공통」(`_includes/css/common.css`)에 더합니다. 860px 이하에서도 숨기는 규칙을 두지 않습니다. `.rp-brand`의 `min-height: 44px`와 타일(40px)은 그대로라 헤더 높이는 거의 바뀌지 않습니다.
- **상호 없이 영문 법인명만 있을 때(D-10):** 영문 법인명은 상호 `<span>` 안에서만 그립니다. 상호 값이 없으면 영문 법인명도 그리지 않습니다. 지금은 두 값이 모두 있어 화면에 차이가 없고, 상호를 비우는 일이 생기면 그때 다시 정합니다.
- 커밋·푸시 순서. 시각 변경 커밋은 값을 기다리지 않고 먼저 낼 수 있습니다. 순서는 Phase 4~08.1과 같습니다: 사이트 커밋 → 문서 커밋(두 `CLAUDE.md`·원본 맵 등, 같은 푸시에 포함) → SHA 승인 → 푸시 → 라이브 확인 → 기록 커밋.
- 두 `CLAUDE.md`(방침 표 「영문 서비스명 RunningPencil」 행의 현재 상태, Pages·Architecture의 헤더·푸터 설명, 사실값 슬롯 키 목록)를 갱신합니다. 원본 맵(`.planning/codebase/CONVENTIONS.md`·`ARCHITECTURE.md`·`STACK.md`)을 고친 뒤 `generate-claude-md`로 `.claude/CLAUDE.md` 생성 구간을 다시 만듭니다. 이름 표(`NAMES.md`의 영문 법인명 「들어갈 곳」)와 결정 목록(U11의 영문 법인명)도 갱신합니다. 값은 적지 않고 키 이름으로만 가리킵니다.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### 범위와 요구사항
- `.planning/ROADMAP.md` §Phase 9 — 목표, 성공 기준 1~5, External gates, Notes(이름 자리와 개정 여부를 이 논의에서 정한다는 문장)
- `.planning/REQUIREMENTS.md` — NAME-01~03
- `.planning/research/SITE-LANGUAGE-REQUIREMENTS.md` — Google 동의 화면 이름 = 홈페이지 이름, Play 처리방침·삭제 페이지의 이름 요건(인용·출처), 영문판을 v2로 미룬 결정

### 이름과 사실값
- `.planning/baseline/NAMES.md` — 서비스명·영문 법인명·스토어 개발자 이름 행, 표시명 규칙 D-20
- `.planning/baseline/DECISIONS.md` — U11(사업자 값과 영문 법인명), U13(Google 브랜드 검증, Phase 10)
- `.planning/phases/06-data-deletion-rewrite/06-08-SUMMARY.md` — Play 개발자 이름과 Apple 법인명을 `store_developer_name`과 콘솔에서 대조한 기록(2026-11-27). 스토어 공개 등록정보는 그때 없었음
- `_data/company.yml` — 사실값 슬롯. 머리 주석의 규칙(큰따옴표, `""`, `.size > 0`)

### 규칙과 선례
- `CLAUDE.md`, `.claude/CLAUDE.md` — 방침 표(영문 서비스명 행), 작업 규칙(리팩터·시각·내용 분리, 고정 URL과 같은 문서 제목, render-if-present, CLAUDE.md 동시 갱신), 공통 블록 네 곳, include 공백 규칙
- `.planning/codebase/CONVENTIONS.md` — 「사실값 슬롯 (_data/company.yml)」, 「CSS classes」(`rp-` 접두사, 푸터 사업자 줄 `span`), 「색 토큰」(노랑은 밝은 바탕 글자에 쓰지 않음), 「접근성 기본값」(클릭 대상 44px, 포커스)
- `.planning/codebase/ARCHITECTURE.md` — 공유 헤더/푸터(로고는 `<use>` 없이 인라인), 컴포넌트 표의 헤더·푸터 행
- `.planning/phases/08-terms-location-terms/08-CONTEXT.md` — D-11·D-61(공유 푸터 시각 변경을 따로 낸 선례), D-10(약관 첫 개정은 아직 정하지 않음, 이번에 건드리지 않는 이유)
- `scripts/check-site.sh` — 3번(문서 `<title>` 기대값), 8번(삭제 안내 소개 문단 「러닝펜슬(개발자 」), 12번(사실값 글자·자리표시, 모든 키를 돎)

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `_includes/header.html` — `.rp-brand` 링크(`aria-label="러닝펜슬 홈"`, 랜딩은 `#top`, 나머지는 `/`) 안에 `.rp-brand-tile`(인라인 SVG 로고)과 `.rp-brand-name`(「러닝펜슬」). 랜딩은 `{% include header.html home=true %}`로 같은 마크업을 씁니다.
- `_includes/footer.html` — `.rp-foot-logo`(타일 + `.rp-brand-name`)가 헤더와 같은 꼴이고, `.rp-foot-legal`의 사업자 줄은 항목마다 `<span>`과 `{%- if site.data.company.<키>.size > 0 %}` 분기로 그립니다(구분자 `&nbsp;· `).
- `_includes/css/common.css` — `.rp-brand`(flex, gap 10px, `min-height: 44px`), `.rp-brand-name`(22px·800·자간 -0.03em), `.rp-foot-logo .rp-brand-name`(글자색 `#FAFAF7`), `.rp-foot-legal`(13px·`#B5B0A7`), `@media (max-width: 860px) { .rp-nav { display: none; } }`.

### Established Patterns
- 헤더 바탕은 연필 노랑 `#F2B134`입니다. 그 위의 작은 영문 글자는 흑연 `#2B2B2B` 계열로 씁니다(노랑 바탕 위 `#7C580D`는 작은 글자에 대비가 낮음). 푸터 로고는 어두운 바탕(`#2B2B2B`)이라 푸터 글자색 규칙을 따릅니다.
- 공통 블록은 한 파일만 고칩니다. 헤더·푸터를 바꾸면 랜딩과 법적 레이아웃을 쓰는 모든 페이지(보관본 넷 포함)의 출력이 바뀝니다.
- include 공백 규칙: include 태그는 0열에 혼자 두고, include 파일은 끝 줄바꿈 없이 씁니다. `{%-`는 `if`/`endif`에만 씁니다.
- 사실값: `.size > 0`로만 판정합니다. 여러 값은 `or`로만 잇고 출력에 `| escape`를 붙입니다. 값 뒤에 조사를 붙이지 않습니다.

### Integration Points
- 랜딩 `index.html`과 `_layouts/legal.html`이 같은 `_includes/header.html`·`_includes/footer.html`을 부릅니다. 페이지 파일은 고치지 않습니다.
- `scripts/check-site.sh`는 `.githooks/pre-push`가 `main` 푸시마다 부릅니다.

</code_context>

<specifics>
## Specific Ideas

- 워드마크 미리보기(사용자가 고른 꼴):
  ```
  [타일] 러닝펜슬
         RunningPencil      즐기는 법 · 달려 보기 · …
  ```
- 푸터 사업자 줄 미리보기(사용자가 고른 꼴):
  ```
  상호 ○○(영문 이름) · 대표자 … · 사업자등록번호 …
  ```

</specifics>

<deferred>
## Deferred Ideas

- **Phase 10 체크리스트에 넣을 것:** Play 등록정보를 한국어 기본·제목 「러닝펜슬」로 만들었는지 확인합니다. 기본 언어를 영어로 바꾸게 되면 처리방침 본문에 이름을 더하는 개정이 필요합니다(D-02). Google 동의 화면 앱 이름 `RunningPencil`은 헤더 워드마크와 같은 글자여야 합니다. 출시 뒤 두 스토어 공개 페이지의 개발자·판매자 이름을 삭제 안내 소개 문단, 푸터의 영문 법인명과 대조합니다(STATE의 Phase 06 항목과 같은 일).
- **영문판(백로그 999.2, v2 I18N-01~04):** 그대로 미룹니다. 삭제 안내 「일부만 지우기」에 한 줄을 더할지도 그때 정합니다(08.1-REVIEW IN-07 `deferred`).

### Reviewed Todos (not folded)
- 「스토어 정식 공개 전에 정식 법률 검토 받기」(`.planning/todos/pending/2026-12-01-prelaunch-legal-review.md`) — 낱말(planning·requirements·phase)만 겹쳤고, 출시 전에 따로 할 일이라 이 단계에 넣지 않았습니다.

</deferred>

---

*Phase: 09-english-names-on-korean-pages*
*Context gathered: 2026-12-05*
