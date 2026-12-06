---
last_mapped_commit: c4cb26d754e9e666c957e31fa7e559f918b425bb
last_mapped_at: 2026-11-14
---
# Technology Stack

**Analysis Date:** 2026-11-14

## Languages

**Primary:**
- HTML5 - 모든 페이지 열 개 (`index.html`, `privacy-policy/index.html`, 처리방침 보관본 넷 `privacy-policy/<시행일>/index.html`, `terms/index.html`, `location-terms/index.html`, `data-deletion/index.html`, `support/index.html`), `<html lang="ko">`
- CSS - 각 페이지 `<head>` 내 `<style>` 한 블록(「공통」 + 「랜딩 전용」/「법적 페이지 전용」) 및 인라인 `style`. 「공통」 묶음은 include(`_includes/css/common.css`)로 `<style>` 안에 인라인되고, 「법적 페이지 전용」은 `_includes/css/legal.css`에 있고 `_layouts/legal.html`의 `<style>` 안에 include로 인라인된다

**Secondary:**
- JavaScript (vanilla, 라이브러리 없음) - `index.html`의 `<head>` 짧은 스크립트(`rp-pin` 부여)와 `</body>` 앞 인라인 스크립트(스크롤 단계, 달려 보기 데모, `rp-ready`)
- SVG (인라인) - 로고·아이콘·지도 그림, `index.html` `<body>` 맨 위 숨은 `<svg><defs>` + `<use href="#…">`; `favicon/favicon.svg`
- WebP (래스터) - 랜딩 「실제 앱 화면」 캡처 `images/app/screen-{draw,run,badge}-{564,846}.webp` (sRGB, 메타데이터 없음, 564w·846w)
- YAML - `_config.yml` (Jekyll 설정), `_data/company.yml` (사실값 슬롯)과 페이지 front matter (랜딩 `layout: none`, 법적 페이지 4종과 보관본, 지원 페이지 `layout: legal` + 제목·설명 등)
- JSON - `favicon/site.webmanifest`

## Runtime

**Environment:**
- 브라우저만 (서버 측 런타임 없음). GitHub Pages가 배포할 때 Jekyll로 한 번 빌드한 정적 파일을 서빙
- 로컬 빌드·미리보기: `bundle exec jekyll serve --livereload` (http://localhost:4000). 운영과 같은 Jekyll 3.10.0을 `Gemfile`로 고정하고, gem은 저장소 안 `vendor/bundle`에 둔다 (`bundle config set --local path vendor/bundle`, `.bundle/config`에 기록). `file://`로 직접 열면 절대 경로 때문에 깨진다
- 이 미리보기는 응답에 livereload 스크립트를 끼우므로 운영 출력과 같지 않다. 운영 출력과 비교하거나 푸시 전에 점검할 때는 `scripts/check-site.sh`(production·`--safe` 빌드)를 쓴다

**Package Manager:**
- Bundler (로컬 빌드 전용 Ruby gem). `package.json`은 없다
- Lockfile: `Gemfile.lock` (커밋함, `CHECKSUMS` 포함). 운영(GitHub Pages)은 이 lock을 쓰지 않고 자체 github-pages gem 세트로 빌드한다

## Frameworks

**Core:**
- 없음 - 랜딩(`index.html`)과 법적 레이아웃을 쓰는 페이지(처리방침·이용약관·위치약관·삭제 안내 4종과 보관본, 지원 페이지) 모두 프레임워크 없이 직접 쓴 CSS다 (2026-12 기준)
- 직접 쓴 정적 CSS `_includes/css/legal.css` - 법적 페이지 4종과 보관본, 지원 페이지. 레이아웃 `<style>`에 include로 인라인한다 (외부 `.css` 파일 없음). 토큰은 `:root`의 `--rp-ink #2B2B2B`·`--rp-accent #7C580D`·`--rp-muted #4A463F`·`--rp-muted-2 #57534C`·`--rp-line #E4E0D6`. Tailwind Play CDN은 Phase 3에서 제거했다

**Testing:**
- Not detected

**Build/Dev:**
- Jekyll (GitHub Pages 내장, 운영 3.10.0, Liquid 4.0.4) - 배포할 때 `_layouts/legal.html`과 `_includes/`로 페이지를 조립한다. 로컬도 `Gemfile`로 같은 버전을 쓴다
- 린터·포매터·테스트 러너는 없다 (no linter, no formatter, no test runner)
- 푸시 전 점검: `scripts/check-site.sh`. `.githooks/pre-push`가 `main`으로 가는 푸시마다 부른다
- 배포 뒤 라이브 확인: `scripts/check-live.sh`. 푸시한 뒤 손으로 부른다 (pre-push 훅과 따로 둔다)

## Key Dependencies

**Critical (외부 CDN):**
- Pretendard Variable `v1.3.9` (dynamic subset) - 모든 페이지 공통 글꼴
  - `https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css`
  - `<link rel="preconnect" href="https://cdn.jsdelivr.net">` 동반

**로컬 빌드 전용 gem (`Gemfile`):**
- `jekyll = 3.10.0` - 운영과 같은 버전 고정. github-pages gem은 로컬 Ruby 4.x에 설치되지 않아 쓰지 않는다
- `kramdown-parser-gfm`
- `webrick` - `jekyll serve`용 서버
- `csv`, `base64`, `bigdecimal`, `logger` - Ruby 4에서 기본 gem이 아니게 된 표준 라이브러리

**Infrastructure:**
- GitHub Pages + 사용자 지정 도메인(`CNAME`: `runningpencil.com`)

## Configuration

**Environment:**
- 환경변수·`.env` 없음 (서버 처리 없음)
- 메타: `theme-color #F2B134`, Open Graph(`og:url https://runningpencil.com/`, `og:image .../favicon/web-app-manifest-512x512.png`) - `index.html`; `<meta name="robots" content="noindex">`는 처리방침 보관본(계속 둠)에만 있음. 현행 처리방침(Phase 7에서 지움)·이용약관(Phase 8에서 지움)·위치약관·삭제 안내·지원 페이지는 없음

**Build:**
- `_config.yml` - `url: "https://runningpencil.com"`과 열 항목 `exclude`(`CNAME`, `CLAUDE.md`, `README.md`, `.planning/`, `Gemfile`, `Gemfile.lock`, `vendor/`, `prepare/`, `scripts/`, `.githooks/`). 사용자 `exclude`는 Jekyll 기본 제외 목록을 덮어쓰므로, 사이트에 올리지 않을 새 마크다운 문서나 루트 파일·폴더는 여기에 모두 적는다
- `_data/company.yml` - 사실값 슬롯 (상호·대표자·사업자등록번호·주소·지원 이메일·전화·스토어 개발자 이름·영문 법인명, 키 `trade_name`·`representative`·`biz_reg_no`·`address`·`support_email`·`phone`·`store_developer_name`·`legal_name_en`). 사이트의 사업자 정보·연락처는 이 파일 한 곳에서만 고친다. 보관본 본문만 예외로, 게시할 때의 값을 글자로 두고 고치지 않는다. 값이 없는 키는 그리지 않는다 (`.size > 0`). 지원 이메일은 이메일 게이트(2026-11-19 통과) 뒤 채웠다. 영문 법인명(`legal_name_en`)은 푸터 사업자 줄의 상호 바로 뒤 괄호가 쓰고, 값은 커밋 직전에 대화로 받았다 (Phase 9)
- `Gemfile` / `Gemfile.lock` - 로컬 빌드용 gem 고정 (위 「로컬 빌드 전용 gem」)
- `scripts/check-site.sh` - 푸시 전 점검 열다섯 가지 (빌드 성공, `_site`에 내부 파일 없음, 문서 6개(기존 URL 4개와 `/support/`, `/location-terms/`)의 제목, 처리되지 않은 Liquid 없음, 출력 HTML에 `tailwind` 글자 없음(대소문자 무관), 랜딩·삭제 안내·처리방침·위치약관·이용약관 출력(`index.html`, `data-deletion/index.html`, `privacy-policy/index.html`, `location-terms/index.html`, `terms/index.html`)에 포인트·굿즈·코스북·배송지·전자상거래 없음, 지원 페이지가 있으면 문의 구간(`#contact`)에 연락처(mailto)가 있음, 삭제 안내(`/data-deletion/`)가 있으면 요청 방법(`#request`)에 요청 경로(mailto)가, 본문에 개발자 이름 소개 문단이 있고 검색 제외·임시 표시 없음, 처리방침(`/privacy-policy/`)이 있으면 보호책임자 조항(`#officer`)에 개인정보 보호책임자 줄과 이메일(mailto) 줄, 개인위치정보 조항(`#location`)에 위치정보관리책임자 줄과 이메일(mailto) 줄, 본문에 「(이하 "회사")」 소개 문단이 있고 검색 제외·임시 표시 없음, 위치약관(`/location-terms/`)이 있으면 사업자 정보 조항(`#operator`)에 상호·주소·이메일(mailto) 줄, 책임자 조항(`#manager`)에 위치정보관리책임자 줄과 이메일(mailto) 줄, 권리 조항(`#rights`)에 지원 이메일(mailto) 문단, 본문에 「(이하 "회사")」 소개 문단이 있고 검색 제외·임시 표시가 없음, 이용약관(`/terms/`)이 있으면 본문에 「(이하 "회사")」 소개 문단, 위치약관 링크(`/location-terms/`, `#앵커`가 붙어도 됨)와 지원 이메일(mailto)이 있고 검색 제외·임시 표시 없음, `_data/company.yml`의 값이 비어 있지 않으면 글자나 숫자가 하나 이상 있고 자리표시 낱말(추후·기재·예시·TBD·TODO·placeholder·lorem·example, 대소문자 무관)이 없음(원본 값으로 판정해 로캘과 무관, 메시지에는 키 이름만), 고정 앵커 62개(이용약관 18·위치약관 16·처리방침 17·삭제 안내 8·지원 페이지 3)가 출력의 `<section id>`로 있음, 보관본(`privacy-policy/20*/`·`terms/20*/`·`location-terms/20*/`)마다 검색 제외(noindex)가 있음, 모든 출력 HTML 페이지의 헤더 홈 링크(`.rp-brand`)에 화면 글자 `RunningPencil`이 있고 영문 줄(`.rp-brand-en`)에 속성·클래스를 더하지 않음, 홈 링크 안에 HTML 주석이 없음, `rp-brand`를 선택자에 쓴 규칙에 숨김 선언(`display: none`·`visibility: hidden`·`font-size: 0`·`opacity: 0`, 대소문자 무관, 0은 단위 없이 쓰거나 `px`·`em`·`rem`·`%`를 붙인 것과 소수 꼴)이 없음(그 밖의 숨김은 잡지 못함), `legal_name_en` 값이 있으면 모든 페이지 푸터 사업자 줄(`.rp-foot-legal`)의 상호 바로 뒤 괄호에 그 값이 있음)
- `.githooks/pre-push` - `main` 푸시마다 `scripts/check-site.sh`를 부른다. 켜기: `git config core.hooksPath .githooks` (클론마다 한 번)
- `scripts/check-live.sh` - 배포 뒤 라이브 확인 네 가지 (사이트 빌드가 그 커밋으로 끝나기를 기다린 뒤 URL 대장(`.planning/baseline/URLS.md`)의 라이브 행이 리디렉션 없이 200, 고정 여섯 경로의 제목, 사이트에 올리지 않는 파일 404, 대장의 라이브 행과 그 커밋의 페이지 파일 대조). 대장은 그 커밋의 것을, 기대 제목과 올리지 않는 파일 목록은 같은 커밋 `scripts/check-site.sh`의 `EXPECTED_TITLES`·`FORBIDDEN`을 읽는다(사본 없음). 호스팅에 따른 부분은 `wait_pages_build` 함수 하나다. 종료 코드 0 통과·1 실패·2 도구 오류·3 빌드 대기 시간 초과
- `CNAME` - `runningpencil.com`
- `.gitignore` - `prepare/`, `.DS_Store`, `.playwright-mcp/`, `.planning/research/.cache/`(GSD 연구 캐시), `.planning/state.json`·`.planning/ui-reviews/`(GSD 상태 요약·UI 감사 캡처), Jekyll 로컬 빌드 산출물과 gem 위치 `_site/`, `.jekyll-cache/`, `vendor/`, `.bundle/`
- `favicon/site.webmanifest` - name/short_name `러닝펜슬`, `display: standalone`, `theme_color`/`background_color` `#F2B134`, maskable 192/512 아이콘

## Platform Requirements

**Development:**
- Homebrew Ruby 4.x + Bundler (`bundle install`), 텍스트 에디터, 인터넷(CDN 글꼴). macOS 시스템 Ruby 2.6은 쓰지 않는다
- 아이콘 재생성 시 `rsvg-convert` 등 (8배 렌더 후 8×8 평균 축소)
- 앱 화면 캡처 재생성 시 macOS `sips`(sRGB 변환·축소)와 Homebrew `cwebp`·`webpinfo`(libwebp)

**Production:**
- GitHub Pages (조직 `SlimPumpkin` 프로젝트 사이트), `main` 푸시 = 배포. 절대 경로(`/favicon/...`, `/terms/`)는 커스텀 도메인 연결을 전제

---

*Stack analysis: 2026-11-14*
