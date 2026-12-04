---
last_mapped_commit: c4cb26d754e9e666c957e31fa7e559f918b425bb
last_mapped_at: 2026-11-14
---
# Codebase Concerns

**Analysis Date:** 2026-11-14

범위: 저장소 전체 (`prepare/`, `.planning/` 제외). GitHub Pages 내장 Jekyll로 빌드하는 정적 사이트이며 `main` 푸시가 곧 배포입니다. 테스트 러너·린터는 없고, 푸시 전 점검 `scripts/check-site.sh`가 있습니다.

## Tech Debt

**공유 블록의 수동 복제 (해소됨):**
- Issue: 해소됨. 공통 블록 네 가지(`<head>` 글꼴·파비콘 링크, 「공통」 CSS, 헤더, 푸터)가 `_includes/` 한 벌(`head-links.html`, `css/common.css`, `header.html`, `footer.html`)에서 나오고, 법적 레이아웃을 쓰는 모든 페이지(법적 페이지 4종, 처리방침 보관본 `privacy-policy/<시행일>/`, 지원 페이지)는 `_layouts/legal.html`로 그린다. 전환 전후 출력이 같다는 확인은 Phase 2 검증 기록(`.planning/phases/02-jekyll-shared-shell-refactor/02-EVIDENCE.md`)에 있다.
- Files: `_includes/head-links.html`, `_includes/css/common.css`, `_includes/header.html`, `_includes/footer.html`, `_layouts/legal.html`
- Impact: 공통 블록을 고칠 곳이 한 곳뿐이다. 페이지에 복사본이 다시 생기는지는 `TESTING.md`의 「공통 블록 한 벌 확인」 명령으로 본다.
- Fix approach: 해결: Phase 2

**법적 페이지의 Tailwind 런타임 의존 (해소됨):**
- Issue: 해소됨. 법적 레이아웃을 쓰는 페이지(법적 페이지 4종, 처리방침 보관본 `privacy-policy/<시행일>/`, 지원 페이지)는 정적 CSS(`_includes/css/legal.css`)로 그리고 외부 스크립트가 없다. 예전에는 Tailwind Play CDN(Phase 3에서 제거)을 브라우저에서 JIT 컴파일했다. 전환 전후 픽셀 0(두 엔진 × 세 폭)과 라이브 확인은 Phase 3 검증 기록(`.planning/phases/03-tailwind-cdn-removal/03-EVIDENCE.md`)에 있다.
- Files: `_includes/css/legal.css` (토큰 `:root` `--rp-*`, Preflight 대체, `.rp-legal-*` 껍데기, `.rp-doc` 본문 규칙), `_layouts/legal.html:18`에서 include
- Impact: 첫 렌더를 막는 스크립트와 CDN 장애 시 본문 스타일 상실 위험이 없어졌다. 출력 HTML에 Tailwind가 다시 들어오면 `scripts/check-site.sh` 5번 항목이 막는다.
- Fix approach: 해결: Phase 3

**임시 히어로 그림:**
- Issue: 히어로의 쿼터뷰 지도 SVG는 애니메이션으로 교체할 자리의 임시 그림 (`CLAUDE.md` 기재).
- Files: `index.html`의 `id="rp-hero-art"`
- Impact: 교체 시 `id="rp-hero-art"`를 스크립트가 참조하므로 함께 수정 필요.
- Fix approach: 교체 작업 시 `id` 유지 또는 `index.html` `</body>` 앞 `<script>`(`'use strict'` IIFE) 동시 수정.

## Known Bugs

검증 가능한 기능 버그는 발견되지 않음. 관련 리스크:

**법적 페이지 최종 업데이트 날짜 고정:**
- Symptoms: "최종 업데이트" 날짜는 각 페이지 front matter `updated`에 손으로 적은 값이다. 법적 레이아웃을 쓰는 모든 페이지가 같다.
- Files: 값은 각 페이지 front matter의 `updated` (`privacy-policy/index.html:6`, `terms/index.html:6`, `location-terms/index.html:6`, `data-deletion/index.html:7`, `support/index.html:7`, 보관본 `privacy-policy/2026-11-30/index.html:7`·`privacy-policy/2026-12-01/index.html:7`), 출력 줄은 `_layouts/legal.html:31`
- Trigger: 처리방침·이용약관·위치약관을 개정하면서 `updated`와 변경 이력(`#history`) 첫 줄의 시행일을 함께 고치지 않거나, 삭제 안내·지원 페이지 본문을 고치고 날짜를 고치지 않을 때 (자동 갱신 장치 없음).
- Workaround: 처리방침·이용약관·위치약관은 `CONVENTIONS.md` 「법적 문서 개정과 이전 버전 보관 (Phase 7)」대로 시행일을 `updated`와 변경 이력 첫 줄에 같은 날짜로 적는다. 삭제 안내·지원 페이지는 본문을 고칠 때 손으로 고친다. 보관본의 `updated`는 게시할 때의 값으로 두고 고치지 않는다.

## Security Considerations

**서드파티 CDN에 SRI 없음:**
- Risk: jsDelivr(Pretendard CSS)를 `integrity` 속성 없이 로드. 외부 실행 스크립트는 없다 (Tailwind Play CDN은 Phase 3에서 제거).
- Files: Pretendard 링크 `_includes/head-links.html:2` (`index.html`의 `{% include head-links.html %}`, `_layouts/legal.html:14`에서 include)
- Current mitigation: Pretendard는 `@v1.3.9`로 버전 고정. 폼·쿠키·사용자 입력이 없어 영향 범위는 제한적.
- Recommendations: Pretendard에 `integrity` 추가 또는 self-host. CSP `<meta>` 도입 검토.

**개인정보처리방침 필수 항목 누락 가능성 (해소됨):**
- Risk: 해소됨. 처리방침은 Phase 7에서 다시 썼다. 개인정보 보호책임자(`#officer`)와 위치정보관리책임자(`#location`) 줄, 연락처(`support_email`·`phone`)가 본문에 있고, `scripts/check-site.sh` 9번 항목이 두 조항(`#officer`·`#location`)마다 책임자 줄과 이메일(mailto) 줄을 확인한다. 삭제 안내의 요청 경로(지원 이메일)는 Phase 6에서 넣었고 8번 항목이 요청 방법 조항(`#request`)에서 확인한다.
- Files: `privacy-policy/index.html` (`#officer`, `#location`), `data-deletion/index.html` (`#request`), `scripts/check-site.sh` (8·9·14번 항목)
- Current mitigation: 검색 제외(`noindex`)와 「임시 게시본」 표시는 재작성 커밋에서 지웠다(삭제 안내 Phase 6, 처리방침 Phase 7, 이용약관 Phase 8). 위치약관과 지원 페이지에는 처음부터 없다. 처리방침 보관본(`privacy-policy/<시행일>/`)은 `noindex`를 계속 두고 14번 항목이 확인한다.
- Recommendations: 해결: Phase 6·7·8. 스토어 정식 공개 전 법률 검토는 할 일 「스토어 정식 공개 전에 정식 법률 검토 받기」(`.planning/todos/pending/2026-12-01-prelaunch-legal-review.md`)에서 한다.

## Performance Bottlenecks

**단일 대형 `index.html`:**
- Problem: 원본 77,678바이트(약 76KB), 622줄(2026-12-02 기준)에 랜딩 전용 CSS·인라인 SVG·스크립트가 모두 포함 (「공통」 CSS·head 링크·헤더·푸터는 include로 들어옴).
- Files: `index.html`
- Cause: 페이지 전용 CSS·스크립트를 외부 파일로 빼지 않고 인라인으로 둠, 외부 이미지 대신 인라인 SVG 사용.
- Improvement path: 현재 수준은 수용 가능. GitHub Pages가 gzip 제공. 크기가 더 늘면 SVG `<defs>` 재사용 확대.

**렌더 차단 외부 리소스 (해소됨):**
- Problem: 해소됨. 법적 페이지의 동기 Tailwind 스크립트(Tailwind Play CDN, Phase 3에서 제거)가 렌더를 막던 문제는 정적 CSS 전환으로 없어졌다. 남은 외부 리소스는 Pretendard 글꼴 CSS 하나다.
- Files: `_includes/css/legal.css`, `_layouts/legal.html:18` (법적 레이아웃을 쓰는 페이지 공통)
- Improvement path: 해결: Phase 3 (근거 `.planning/phases/03-tailwind-cdn-removal/03-EVIDENCE.md`)

## Fragile Areas

**랜딩 스크립트의 id·클래스 결합:**
- Files: `index.html`의 `</body>` 앞 `<script>`(`'use strict'` IIFE), `<section id="story"`(`#story`), `data-go="0"`~`data-go="2"` 버튼
- Why fragile: `byId('rp-run-dot')` 등 십수 개의 `id`, `data-step`/`data-go`, `is-on`/`is-s0~2` 클래스를 문자열로 찾음. `byId` 결과에 null 검사가 없어 한 요소만 지워도 스크립트 전체가 예외로 멈춤 (예: `story.querySelectorAll('[data-step]')`).
- Safe modification: 마크업 이름 변경 시 스크립트에서 같은 문자열 검색 후 동시 수정, 로컬 미리보기(`bundle exec jekyll serve --livereload`)에서 콘솔 확인.
- Test coverage: 없음.

**스크롤 고정(`rp-pin`) 레이아웃:**
- Files: `index.html`의 `<head>` 스크립트 `classList.add('rp-pin')` (활성화 조건), 「랜딩 전용」의 `.rp-pin .rp-scrolly { height: 340vh` 규칙과 `@media (max-height: …)` `zoom` 규칙 묶음(`@media (max-width: 860px)` 블록 안의 것 포함)
- Why fragile: 화면 높이별 `zoom` 단계 미디어 쿼리가 다수 겹쳐 있어 기기별 잘림이 생기기 쉬움. `zoom`은 비표준 역사가 있는 속성(Firefox는 최근 버전부터 지원).
- Safe modification: 다양한 창 높이(620/720/820px, 모바일)에서 수동 확인.

**절대 경로의 커스텀 도메인 의존:**
- Files: 모든 HTML의 `/favicon/...`, 법적 페이지 헤더 `/#story` 등 (`_includes/header.html:9-11`), `favicon/site.webmanifest`의 `"start_url": "/"`, `index.html`의 `<meta property="og:url"`·`og:image`, `CNAME`
- Why fragile: 프로젝트 사이트라 커스텀 도메인이 풀리면 `slimpumpkin.github.io/<repo>/`로 서빙되어 링크·파비콘·매니페스트가 전부 깨짐.
- Safe modification: `CNAME`과 GitHub Pages 도메인 설정을 함께 관리.

**커밋 = 배포:**
- Files: 저장소 전체
- Why fragile: CI, HTML 검증, 링크 검사가 없어 깨진 마크업이 즉시 라이브 반영. pre-push 훅의 `scripts/check-site.sh`는 빌드와 출력 내용 열네 가지를 본다(목록은 스크립트 머리 주석). HTML 유효성, 페이지 간 링크·앵커 링크가 가리키는 곳이 있는지, 화면 모양은 보지 않는다(고정 앵커 62개가 있는지는 13번 항목이 본다).
- Safe modification: 훅을 켜 두고(`git config core.hooksPath .githooks`) 푸시 전 로컬 미리보기로 화면 확인; 필요 시 GitHub Actions로 HTML validator/link checker 추가.

## Scaling Limits

**페이지 추가 비용:**
- Current capacity: 아홉 페이지 (랜딩, 법적 페이지 4종(처리방침·이용약관·위치약관·삭제 안내), 처리방침 보관본 셋, 고객 지원). 랜딩을 뺀 모든 페이지가 `layout: legal`을 쓴다.
- Limit: 공통 블록은 include 한 벌이라 페이지 수에 비례한 불일치 위험은 없어졌다. 새 페이지는 `scripts/check-site.sh` 맨 위 기대 제목 목록(`EXPECTED_TITLES`, 여섯 문서: 기존 URL 넷과 `/support/`, `/location-terms/`)에 자동으로 들어가지 않는다. 고정 앵커(13번)도 스크립트에 적은 문서별 목록만 보고, 보관본 검색 제외(14번)는 `privacy-policy/20*/`·`terms/20*/`·`location-terms/20*/` 경로만 본다.
- Scaling path: Jekyll layout/include 도입은 해결: Phase 2. 새 법적·안내 페이지는 `layout: legal`과 front matter로 만든다.

## Dependencies at Risk

**Pretendard via jsDelivr (`orioncactus/pretendard@v1.3.9`):**
- Risk: CDN 장애·차단 시 시스템 글꼴 폴백.
- Impact: 시각적 저하만 (기능 영향 없음).
- Migration plan: 필요 시 self-host.

## Missing Critical Features

**출시 정보:**
- Problem: 스토어 링크·뱃지가 없음 (의도된 티저 상태, `CLAUDE.md`).
- Blocks: 출시 시 `#get` 구간 개편 필요.

**문의 채널 (해소됨):**
- Problem: 해소됨. Phase 5 게이트(2026-11-19) 뒤 푸터와 `/support/`에 지원 이메일. 주소는 `_data/company.yml`의 `support_email` 한 곳에 있다. 이메일 수집 폼은 만들지 않는다(정적 호스팅).
- Blocks: 없음. 법적 문서 본문에도 지원 이메일이 있다. 삭제 안내 요청 경로는 Phase 6, 처리방침의 보호책임자·위치정보관리책임자 연락처는 Phase 7, 위치약관·이용약관은 Phase 8에서 넣었다. 해결: Phase 5~8

**법적 페이지 OG 메타 없음:**
- Problem: `index.html` `<head>`에는 `og:` meta가 있으나 법적 페이지에는 `description`만 있음 (`_layouts/legal.html:9`, 값은 각 페이지 front matter — `terms/index.html:4`).
- Blocks: 공유 미리보기 품질. 현행 법적 페이지와 지원 페이지는 검색에 노출된다(`noindex`는 처리방침 보관본에만 있다).

## Test Coverage Gaps

**전체:**
- What's not tested: 랜딩 스크립트(스크롤 단계, 7초 달리기 데모 `index.html`의 `function startRun()`), 페이지 간 링크, HTML 유효성. 공통 블록은 include 한 벌이고(한 벌 확인은 `TESTING.md`의 `git grep` 명령), 빌드와 출력 내용 열네 가지는 `scripts/check-site.sh`가 본다(목록은 스크립트 머리 주석).
- Files: `index.html`, 법적 레이아웃을 쓰는 모든 페이지
- Risk: 회귀가 배포 후에야 발견됨.
- Priority: Medium

**접근성:**
- What's not tested: `:focus-visible` 스타일(`_includes/css/common.css:6`)과 `prefers-reduced-motion` 처리(`index.html`의 `<head>` 스크립트 `classList.add('rp-pin')` 조건, 「랜딩 전용」의 `@media (prefers-reduced-motion: reduce)` 블록, 스크립트의 `reduced()`)는 있으나, 데모 완료·진행률 변화를 스크린 리더에 알리는 `aria-live`/`role="status"`가 없음 (grep 0건). 노랑 `#F2B134` 바탕 위 텍스트 대비는 수동 검증 필요.
- Files: `index.html` (`#demo`, `rp-demo-done`)
- Risk: 보조기기 사용자가 데모 결과를 인지하지 못함.
- Priority: Low

---

*Concerns audit: 2026-11-14*
