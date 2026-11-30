# Phase 07 — UI Review

**Audited:** 2026-11-30
**Baseline:** abstract 6-pillar standards + 프로젝트 「법적 본문 작성 규칙」 D-01~D-12, D-20~D-23 (UI-SPEC.md 없음)
**Screenshots:** not captured (로컬 dev 서버 없음. 라이브 URL로 `npx playwright screenshot`을 시도했으나 npx가 받은 Playwright 버전과 설치된 브라우저 빌드가 맞지 않아 실패 — 코드 전용 감사. 아래 폭·화면 위치 수치는 CSS에서 계산한 추정)
**Interaction captures:** off (workflow.ui_interaction_capture is false)

대상: `privacy-policy/index.html` (`_layouts/legal.html` + `_includes/css/legal.css`, 이번 단계 CSS 변경 없음), `data-deletion/index.html`의 문구 5줄(07-11: `updated`, 「공개하지 않은 코스」, Google·Apple·Facebook 문단에 「회원번호」 추가). `_data/company.yml` 슬롯은 `trade_name`·`representative`·`support_email`·`phone` 키로만 가리킨다. 실기기 iOS Safari + VoiceOver 확인은 별도 사람 UAT 항목이며 여기서 하지 않았다.

---

## Pillar Scores

| Pillar | Score | Key Finding |
|--------|-------|-------------|
| 1. Copywriting | 3/4 | 평이하고 구체적인 문장, 목차·상호 참조 일관. 다만 「몇 주」 같은 모호한 기간, 이용 분석 칸 한 개에 100단어 넘는 나열, 제공자 표 「용도」 열 6행이 모두 같은 문장 |
| 2. Visuals | 2/4 | 목차가 생겨 Phase 6 지적은 풀렸지만, 6열 국외 이전 표가 모바일에서 카드 폭의 약 2.5배로 넘치고 표 5개 중 3개에 한 칸짜리 글 벽이 있다 |
| 3. Color | 3/4 | 토큰만 씀, 본문에 hex·class·style 0건. 다만 링크 43개가 모두 굵은 ink + 2px 금색 밑줄이라 목차 16줄이 밑줄 띠처럼 보여 강조가 흐려진다 |
| 4. Typography | 3/4 | h2 20 / h3 17 / 본문 / 표·aside 14 위계 준수. h3가 3개뿐이고 #location의 책임자 목록·#security 소제목 처리 방식이 서로 다르다 |
| 5. Spacing | 3/4 | D-02 간격 체계 그대로. 17개 앵커에 `scroll-margin` 없음, h3 앞 여백이 문단 간격(12px)과 같아 묶음 구분 약함, 표 뒤 문단 간격도 12px |
| 6. Experience Design | 3/4 | 앵커 17개 고정, render-if-present 조건부, figure 5개 모두 `tabindex="0"`+`aria-label`, 연락 경로 3곳. 단 「맨 위로/목차로」 복귀 수단 없음, `representative` 값이 비면 #officer가 h2만 남는 빈 조항이 된다 |

**Overall: 17/24**

---

## Top 3 Priority Fixes

1. **(WARNING) 6열 국외 이전 표(#transfer)가 모바일에서 크게 넘침** — 법정 필수 항목(국가·시기와 방법·이전받는 자·목적과 보유 기간)을 읽으려면 모바일 사용자가 figure 안에서 여러 번 가로로 밀어야 하고, 한 행의 내용이 한 화면에 함께 보이지 않는다. `th`가 `white-space: nowrap`이라 머리 행만으로 최소 폭이 약 650~700px(「이전받는 자(명칭·연락처)」 등 6개 + 칸마다 오른쪽 16px)인데, 375px 화면의 카드 본문 폭은 약 271px이다(바깥 24px×2, 카드 안쪽 28px×2, 테두리). 데스크톱 본문 폭(약 656px)에서도 넘칠 수 있다 — 표를 「구분」별 `dl`(dt=항목명, dd=값)로 바꾸거나, 이전 건 2개를 각각 `h3` + 2열 표(「항목 / 내용」)로 세로로 펼친다. 둘 다 허용 요소 안이고 CSS 변경이 필요 없다. 법정 항목명은 그대로 유지한다.
2. **(WARNING) 한 칸짜리 글 벽과 중복 칸** — #items 「이용 분석(Firebase Analytics)」 행의 「항목」 칸은 쉼표 나열이 약 50개 항목이라 14px 좁은 칸에서 아주 긴 세로 띠가 된다. #providers의 「용도」 열은 6행이 모두 「로그인과 계정 식별, 로그인 수단 연결, 계정 이메일 표시와 확인」으로 같다 — 이용 분석 상세 나열은 #auto-collection 아래 `ul`로 옮기고 표 칸에는 「앱이 보내는 이벤트와 SDK가 자동으로 모으는 정보(<a href="#auto-collection">…</a>)」로 줄인다. 제공자 표의 「용도」 열은 지우고 표 아래 문단 한 줄(「모든 제공자에게서 받은 정보는 … 에만 씁니다」)로 옮긴다. 4열 표가 3열이 되어 모바일 넘침도 줄어든다.
3. **(WARNING) 긴 문서에서 목차 복귀와 앵커 착지** — 16개 조항, 표 5개짜리 문서인데 목차에서 내려간 뒤 돌아올 링크가 없다. 콘솔·앱이 `#officer`·`#location`으로 바로 열 때 제목이 화면 맨 위에 딱 붙는다(`scroll-margin-top` 없음. 헤더가 고정이 아니라 가려지지는 않는다) — 각 조항 끝 또는 표가 있는 조항 끝에 `<p><a href="#contents">목차로</a></p>`를 두거나(허용 요소, 앵커 불변), 다음에 `legal.css`를 바꾸는 단계에서 `.rp-doc section { scroll-margin-top: 24px; }`를 더한다(법적 레이아웃 4페이지 출력이 함께 바뀌므로 별도 시각 변경 커밋으로).

---

## Detailed Findings

### Pillar 1: Copywriting (3/4)

잘된 점
- 목차 링크 글 16개가 각 `h2` 글과 정확히 같다(D-20). 본문 상호 참조는 번호 없이 조항 이름 + 앵커 링크로 쓴다(D-23, 예: `privacy-policy/index.html:39`, `:218`, `:291`).
- 소개 문단(`:9`)이 「무엇을 왜 처리하고 언제 지우는지」를 한 문장에 요약해 문서 목적이 바로 읽힌다.
- 앱 경로가 메뉴 이름 그대로 「설정 → 내 계정 → 회원탈퇴」처럼 꺾쇠·화살표로 일관되게 적혀 있다(`:432`~`:435`, `:367`, `:423`).
- 제3자 제공(`:297`~`:302`)이 「연결 해제는 제3자 제공이 아님」, 「Analytics 공유 설정 꺼 둠」을 근거와 함께 정직하게 설명한다.
- 「추후 기재」 같은 자리표시가 없다. 값이 없으면 줄째 숨는다.
- 07-11 삭제 안내 문구 5줄은 처리방침 #providers 표와 맞춘 것(회원번호 추가, 「공개하지 않은 코스」)이라 두 문서 사이 사실이 어긋나지 않는다.

문제
- WARNING: 보유 기간 표 「로그인할 때의 접속 IP 주소」 = 「몇 주」(`:261` 부근, #transfer 표에도 「몇 주 보관」). 다른 행은 모두 숫자(7일·30일·90일·180일·14개월)라 이 칸만 기간이 정해지지 않은 인상을 준다. 외부 서비스 문서에 숫자가 없어 생긴 표현이면 「Google이 정한 기간(공개 문서 기준 몇 주)」처럼 출처를 밝힌다.
- WARNING: #items 「이용 분석」 행 항목 칸(`:146`)이 한 칸에 SDK 자동 이벤트·속성 약 50개를 쉼표로 늘어놓는다. 사실 목록으로는 맞지만 읽을 수 있는 문장이 아니다(Top 3 #2).
- WARNING: #providers 「용도」 열 6행이 같은 문장(Top 3 #2). LINE 「필수/선택」 칸의 「이메일: 지금 받지 않음」은 「받는 항목」 칸의 「이메일」과 같은 행에서 서로 어긋나 보인다 — 「받는 항목」 칸에서 이메일을 빼거나 「이메일(지금 받지 않음)」으로 같은 칸에 적는다.
- 사소: #rights 마지막 문단 「이의는 지원 이메일로」는 `support_email` 값이 비면 가리킬 곳이 없는 문장이 남는다(조건부 밖, `:439`). 현재 값이 있어 라이브 영향 없음.

### Pillar 2: Visuals (2/4)

- 개선: Phase 6 지적(목차 없는 긴 문서)을 이번 문서는 `#contents` 목차로 해결했다. 17개 섹션 모두 `section` + 첫 자식 `h2`(D-02) 구조가 깨끗하다.
- WARNING: #transfer 6열 표(`:333`~`:363`) 모바일 넘침(Top 3 #1). 표 감싸개 스크롤 그림자(D-08)가 있어 「더 있다」는 신호는 주지만, 271px 창으로 약 700px 표를 보는 것은 법정 필수 표의 가독성을 크게 떨어뜨린다. 같은 행의 「국가」 칸도 14개국 나열이라 세로로도 길다.
- WARNING: 표 5개(`#items` 4열 13행, `#providers` 4열, `#retention` 2열 15행, `#processors` 2열, `#transfer` 6열)가 문서 앞쪽 절반을 차지해, 사용자가 가장 자주 찾는 연락처(#officer)·권리 행사(#rights)는 14·13번째 조항으로 아주 아래에 있다. 목차가 있어 막히지는 않지만 시각적 초점이 표에 쏠린다.
- WARNING: #location(`:370`~`:391`)은 처리 내용 `ul` 바로 뒤에 위치정보관리책임자 `ul`이 소개 문단 없이 붙는다. 같은 모양의 글머리 목록 두 개가 12px 간격으로 이어져 한 목록처럼 보인다. #officer(`:447`)는 같은 정보 앞에 소개 `p`가 있어 두 조항 처리가 다르다 — #location에도 「위치정보관리책임자는 아래와 같습니다.」 한 줄을 넣는다.
- 아이콘·이미지 없음(텍스트 문서), 아이콘 버튼 aria 문제 해당 없음.

### Pillar 3: Color (3/4)

- 본문 `class=`·`style=` 0건, hex 0건(grep). 색은 모두 `legal.css`의 토큰 5개와 기존 `#fff`·모눈종이 값뿐이다. 이번 단계 CSS 변경 없음.
- 분포: 바탕(모눈종이 + 흰 카드) / 본문 `--rp-muted` / 제목·링크 `--rp-ink` / 강조 `--rp-accent`(eyebrow, 링크 밑줄)로 60/30/10이 지켜진다.
- WARNING: `a` 43개가 모두 600 굵기 ink + 2px 금색 밑줄이다. 목차 16줄(`:15`~`:30`)이 연속 밑줄 띠가 되고, 본문 상호 참조 링크(약 20개)가 같은 굵기라 문단 안에서 본문보다 진하게 튄다. 링크가 많은 문서에서는 금색 밑줄(accent)이 「강조」가 아니라 바탕 무늬가 된다. 규칙(D-05) 그대로라 결함은 아니지만, 다음 `legal.css` 단계에서 목차 링크만 밑줄 두께를 1px로 줄이거나 굵기를 500으로 낮추는 안을 검토할 만하다.
- 대비: ink #2B2B2B, muted #4A463F, muted-2 #57534C 모두 흰 바탕에서 AA를 넘는다.

### Pillar 4: Typography (3/4)

- 크기 분포(CSS 기준): 제목 clamp(30–42px)/900, h2 20px/700, h3 17px/700, 본문 16px(상속)/400·line-height 1.7, 표·aside·footer 14px, eyebrow 14px/700, updated 13px. 굵기 400/600/700/900. 법적 문서 규칙대로이고 새 크기 없음.
- WARNING: 표 5개의 셀 글이 모두 14px/line-height 20px이고, 긴 셀(#items 이용 분석, #transfer 국가·목적 칸)이 많아 문서의 상당 부분을 작은 글씨로 읽게 된다. 본문(16px/1.7)과 표(14px/1.43)의 줄 간격 차이가 커서 표 안 긴 글은 빽빽하다.
- WARNING: h3 사용이 일관되지 않다. #security는 h3 「관리적·물리적 조치」·「기술적 조치」로 묶고, #transfer는 표 뒤에 h3 하나, #location은 같은 성격의 하위 묶음(책임자)을 h3 없이 목록으로만 둔다.
- 목차 링크 앞 번호 「1.」은 글자로 들어가 있고 `ul`의 disc 글머리도 함께 붙어 「• 1. …」 꼴이 된다. 번호와 글머리가 겹치는 것은 시각적으로 군더더기다 — D-20 규칙상 `ul`을 유지해야 하면 그대로 두되, 다음 규칙 개정 때 목차만 `list-style: none`을 검토.

### Pillar 5: Spacing (3/4)

- D-02 체계를 그대로 따른다: 최상위 자식 32px, section 안 12px, li 4px. 본문에 간격 클래스·`style` 없음. 카드 안쪽 28px/48px(768px+).
- WARNING: h3 앞 간격이 12px로 일반 문단 간격과 같아(`.rp-doc section > * + *`), #security의 두 묶음과 #transfer 표 → h3 전환이 약하다(Phase 6과 같은 지적이 그대로 남음).
- WARNING: 앵커 17개에 `scroll-margin-top`이 없어 앵커로 열면 h2가 화면 맨 위에 딱 붙는다(헤더는 고정이 아니라 가리지는 않음, `common.css`/`legal.css`에 sticky·fixed 없음 확인).
- 표 셀 패딩 `10px 16px 10px 0`은 첫 열이 카드 안쪽 경계에 붙고 마지막 열 오른쪽에 16px이 남는 비대칭이다. 의도된 기존 규칙이며 결함은 아님.

### Pillar 6: Experience Design (3/4)

상태·견고성
- figure 5개 모두 `tabindex="0"` + `aria-label` 있음(5/5, grep). 표 `display: block` 없음(D-07).
- 허용 요소만 사용: a, figure, h2, h3, li, p, section, table, tbody, td, th, thead, tr, ul. `ol`·`dl`·`aside`·`footer`는 쓰지 않았다.
- 앵커 17개가 모두 `section`에 있고 목차 링크 16개가 각 앵커와 1:1로 맞는다(D-22).
- render-if-present: 소개 문단(`trade_name`), 위치정보관리책임자 목록·보호책임자 블록(`representative`), 이메일 줄(`support_email`), 전화 줄(`phone`)이 각각 조건부이고 `.size > 0` 판정과 `| escape`를 쓴다. Liquid 주석 + `{%-`로 빈 줄 없음.
- 연락 경로: #location, #rights, #officer 세 곳에 `mailto:` + 삭제 안내 링크 3곳(`/data-deletion/#request`, `/data-deletion/#location`). 삭제 안내와 서로 이어진다.
- 법적 페이지라 로딩·오류·빈 상태·파괴적 동작은 해당 없음(스크립트 없음).

문제
- WARNING: `representative` 값이 비면 #officer는 `h2`만 남은 빈 조항이 되고, 목차 14번 링크가 빈 곳으로 간다(`:445`~`:459`). `check-site.sh`가 보호책임자 줄을 강제해 지금은 막히지만, 템플릿만 보면 실패 상태가 「빈 조항」이다. 「값이 올 때까지 커밋 보류」 규칙과 점검으로 지켜지는 것이므로 기록만 남긴다.
- WARNING: 목차로 돌아가는 수단이 없다(Top 3 #3).
- WARNING: 외부 링크(Firebase 지원 페이지, Google 데이터센터, kopico 등 6개)가 같은 탭에서 열리고 외부라는 표시가 없다. 법적 문서에서는 같은 탭 이동이 일반적이라 낮은 우선순위.
- 키보드: figure 5개가 탭 멈춤 자리로 추가되어 문서 탭 순서가 링크 43개 + figure 5개다. 넘치지 않는 2열 표(#processors 등)도 데스크톱에서 탭 멈춤이 된다 — 규칙(D-07)상 의도된 동작.

---

## Files Audited

- `privacy-policy/index.html`
- `data-deletion/index.html` (07-11 변경 5줄)
- `_layouts/legal.html` (렌더링 틀, 변경 없음)
- `_includes/css/legal.css` (변경 없음)
- `_includes/css/common.css` (sticky/fixed·scroll-margin 확인)
- `.planning/phases/06-data-deletion-rewrite/06-UI-REVIEW.md` (형식 선례)
