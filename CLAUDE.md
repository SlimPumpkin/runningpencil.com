# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 이번 마일스톤 방침 (2026-11 결정)

이번 마일스톤(티저 유지 + 심사 대응)에서 정한 방침입니다. 표의 방침은 「적용 단계」가 오기 전에는 사이트 코드에 반영하지 않습니다. 이 구간 아래의 설명은 지금 코드의 실제 모습입니다. 이 구간은 루트 `CLAUDE.md`와 `.claude/CLAUDE.md`에 같은 내용으로 둡니다.

| 방침 | 적용 단계 | 현재 상태 (2026-12 기준) | 이유 | 출처 |
|---|---|---|---|---|
| 영문 서비스명 RunningPencil | Phase 9 (국문 페이지 표기), 콘솔·스토어의 영어 표시명 | Phase 9에서 적용됨. 모든 페이지 헤더 워드마크와 푸터 로고 묶음에 「러닝펜슬」 아래 `RunningPencil`이 있습니다(`.rp-brand-text`·`.rp-brand-en`). 헤더 홈 링크의 접근 이름은 「러닝펜슬 RunningPencil 홈」입니다. `<title>`·메타·매니페스트·법적 본문은 한국어 이름 그대로입니다(Phase 9 D-08·D-09) | 콘솔·스토어와 같은 이름이 사이트에 보여야 합니다(Google 동의 화면의 앱 이름은 홈페이지에 보이는 이름과 같아야 하고, Play 등록정보의 앱 이름이나 개발자 이름은 처리방침과 삭제 안내에 있어야 합니다). 이전 방침을 뒤집음 | `.planning/baseline/NAMES.md`, `.planning/PROJECT.md` Key Decisions, `.planning/research/SITE-LANGUAGE-REQUIREMENTS.md` |
| 지원 이메일 공개 | Phase 5 이메일 게이트(외부 4곳 수신 시험 통과) 뒤. 푸터, `/support/`, 법적 문서 | Phase 5에서 적용됨 (이메일 게이트 2026-11-19 통과). 주소는 `_data/company.yml`의 `support_email` 한 곳에서 모든 페이지 푸터와 `/support/`로 나갑니다. 정본은 이름 표(`.planning/baseline/NAMES.md`)입니다. 삭제 안내에는 Phase 6에서 넣었습니다. 처리방침에는 Phase 7에서 넣었습니다(보호책임자·위치정보관리책임자 연락처). 위치약관과 이용약관에는 Phase 8에서 넣었습니다 | Google Play 웹 삭제 요청, App Store Support URL, 처리방침의 보호책임자 연락처에 연락 수단이 필요합니다. 이전 방침을 뒤집음 | `.planning/PROJECT.md` Key Decisions, `.planning/baseline/USER-TASKS.md` |
| 사업자 정보 표시 (상호·대표자·사업자등록번호·주소) | Phase 5 (푸터와 `_data` 슬롯), Phase 8·9 | Phase 5에서 적용됨. 모든 페이지 푸터에 있고 값은 `_data/company.yml` 한 곳에만 있습니다(보관본 본문과 시행한 개정 비교 표의 「변경 전」 값만 예외, Phase 10.1 D-22). 값이 없는 항목은 행을 숨깁니다 (render-if-present). 위치약관의 상호·주소·연락처(`#operator`)도 Phase 8부터 이 파일에서 읽습니다. 영문 법인명은 Phase 9부터 `_data/company.yml`의 `legal_name_en`에서 읽어 푸터 사업자 줄의 상호 바로 뒤 괄호에 그립니다(값이 없으면 그리지 않음) | 카카오 비즈앱 심사가 사업자와 서비스의 관계를 확인합니다 | `.planning/PROJECT.md` Key Decisions, `.planning/baseline/NAMES.md` |
| 한국어 + 영어 제공 → 영문판은 미룸 (2026-12-05) | 영문판은 v2 (I18N-01~04): 출시 뒤나 언어 때문에 반려됐을 때 | 2026-12-05 범위 축소로 미룸. 현재 페이지는 모두 한국어(`lang="ko"`)이고 `/en/`은 만들지 않습니다 | 공식 문서 조사(제공자 6곳·스토어 2곳)에서 웹페이지를 영어로 쓰라는 요구를 찾지 못했고, Google 동의 화면과 Play는 처리방침·삭제 URL을 하나만 받아 국문 URL이 들어갑니다. Phase 1의 「한국어 + 영어 제공」 방침을 줄임 | `.planning/research/SITE-LANGUAGE-REQUIREMENTS.md`, `.planning/PROJECT.md` Key Decisions |
| Jekyll 빌드 전환 | Phase 2 (공유 셸 `_layouts`·`_includes`), Phase 3 (Tailwind CDN을 정적 CSS로) | Phase 3까지 적용됨. 공통 블록(head 링크·「공통」 CSS·헤더·푸터)은 `_includes`와 `_layouts/legal.html`에 한 벌만 있고, 법적 페이지는 외부 스크립트 없이 정적 CSS(`_includes/css/legal.css`)로 그립니다. 로컬은 운영과 같은 Jekyll 3.10.0(`Gemfile`)으로 빌드합니다 | 페이지가 늘수록 복사한 공통 블록이 어긋날 위험이 커집니다. 이전 방침을 뒤집음 | `.planning/PROJECT.md` Key Decisions, `.planning/ROADMAP.md` Phase 2·3 |
| 포인트·굿즈·코스북 제거 | Phase 4 (랜딩), Phase 6·7·8 (법적 문서) | Phase 8까지 모두 제거됨 (U10). 랜딩은 Phase 4, 삭제 안내는 Phase 6, 처리방침은 Phase 7, 이용약관은 Phase 8에서 제거했고, 위치약관에는 처음부터 없습니다 | 출시 시점 앱에 없는 기능입니다. 심사는 사이트와 앱이 일치하는지 봅니다 | `.planning/PROJECT.md` Key Decisions |
| 법적 페이지 `noindex` 해제와 「임시 게시본」 문구 삭제 | Phase 6 (삭제 안내), Phase 7 (처리방침), Phase 8 (이용약관). 각 문서를 다시 쓰는 커밋에서 | Phase 8까지 모두 적용됨 (U14). 삭제 안내는 Phase 6, 처리방침은 Phase 7, 이용약관은 Phase 8 재작성 커밋에서 둘 다 지웠고, 위치약관에는 처음부터 없습니다. 처리방침 보관본의 `noindex`는 계속 둡니다 | 미완성 사이트로 보이면 심사에서 반려될 수 있습니다 | `.planning/PROJECT.md` Key Decisions, `.planning/ROADMAP.md` Phase 6·7·8 Notes |

### 작업 규칙

모든 단계에 적용하는 규칙입니다. GSD 밖에서 연 세션과 다른 도구도 지킵니다.

- `main` 푸시가 곧 배포입니다 (CI 없음). 모든 단계는 그대로 라이브에 올라가도 되는 상태로 끝냅니다.
- 법적 문서와 지원 페이지의 URL 다섯 개 `/privacy-policy/`, `/terms/`, `/data-deletion/`, `/location-terms/`, `/support/`는 경로를 바꾸지 않고 리디렉션도 걸지 않습니다. 배포할 때마다 다섯 URL이 200과 같은 문서 제목을 돌려주는지 확인합니다.
- 배포한 뒤(`main`에 푸시한 뒤)에는 `scripts/check-live.sh <푸시한 커밋>`을 돌립니다. 그 커밋의 사이트 빌드가 끝나기를 기다린 뒤, URL 대장(`.planning/baseline/URLS.md`)에서 「현재 상태」가 「라이브」인 주소가 모두 리디렉션 없이 200이고, 여섯 경로(`/`와 위 다섯 URL)의 문서 제목이 `scripts/check-site.sh`의 기대값과 같고, 사이트에 올리지 않는 파일이 404인지 봅니다. 실패(종료 코드 1)하면 고치는 커밋을 같은 절차로 다시 올리고, 빌드를 기다리다 시간이 다 되면(종료 코드 3) 다시 돌립니다 (Phase 10 D-15).
- 콘솔·스토어에 심사를 제출한 때부터 결과가 나올 때까지는 사이트 출력이 바뀌는 푸시를 하지 않습니다. 지금 열린 심사는 콘솔 제출 체크리스트(`.planning/baseline/CONSOLE-CHECKLIST.md`)의 「지금 열린 심사」에 적고, 제출할 때와 결과가 나올 때 고칩니다. 출력이 그대로인 푸시(`.planning`·문서·점검 스크립트)는 원격 `main`과 푸시할 커밋의 production 빌드 출력이 바이트까지 같은지 확인한 뒤 합니다(방법은 루트 `CLAUDE.md`의 「Deploy」). 반려에 대응하는 고침은 묶어서 한 번에 올리고, 올린 뒤 바로 `scripts/check-live.sh`를 돌립니다 (Phase 10 D-14).
- 리팩터, 시각 변경, 내용 변경을 한 단계나 한 커밋에 섞지 않습니다.
- 푸시 전에 로컬 Jekyll 3.10.0 빌드가 성공하는지 확인합니다.
- 사용자가 줄 사실값(사업자 정보, 지원 이메일, 보호책임자)은 추측해서 채우지 않습니다. 값이 없으면 행·문단을 숨깁니다 (render-if-present). 단, 빠지면 안 되는 조항이 있는 페이지는 값이 올 때까지 커밋을 보류합니다 (예: 처리방침의 보호책임자, 위치기반서비스 이용약관의 사업자 상호·주소·연락처).
- 「추후 기재」 같은 자리표시 값을 쓰지 않습니다.
- JS 언어 자동 리디렉션, `robots.txt` 차단, `.nojekyll`, Jekyll i18n 플러그인을 쓰지 않습니다.
- 방침이나 구조를 바꾸는 단계는 그 단계 안에서 `CLAUDE.md`도 함께 고칩니다. 이 방침 구간은 루트 `CLAUDE.md`와 `.claude/CLAUDE.md` 두 사본을 같은 커밋에서 똑같이 고칩니다. `.claude/CLAUDE.md`의 GSD 생성 구간 가운데 `project`·`stack`·`conventions`·`architecture` 구간은 직접 고치지 않고, 원본(`.planning/PROJECT.md`, `.planning/codebase/STACK.md`·`CONVENTIONS.md`·`ARCHITECTURE.md`)을 고친 뒤 `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md`로 다시 만듭니다. `skills`·`workflow`·`profile` 구간은 도구가 관리하므로 고치지 않습니다.
- 처리방침(`/privacy-policy/`)·이용약관(`/terms/`)·위치기반서비스 이용약관(`/location-terms/`)과 그 영문판을 개정할 때는 그때의 현행본을 `/<문서 경로>/<시행일 YYYY-MM-DD>/`(예: `/privacy-policy/<시행일>/`, `/privacy-policy/2026-12-01/`)에 복사해 보관하고 현행본은 원래 경로에 둡니다. 삭제 안내(`/data-deletion/`)와 지원 페이지(`/support/`)는 안내문이라 보관하지 않고, 이전 판은 공개 git 이력에 남습니다. 이 규칙의 근거인 표준 개인정보 보호지침 제21조와 작성지침 2026.4 §24가 처리방침 조항이기 때문입니다(07-UAT 5, 2026-11-30). 보관본은 `noindex`이고 맨 위에 「이 문서는 ○○부터 ○○까지 적용된 이전 버전입니다」와 현행본 링크를 둡니다(`robots.txt`로 막지 않음). 시행일은 게시(푸시)하는 날이고 front matter `updated`와 변경 이력 첫 줄에 같은 날짜를 씁니다. 다만 이용약관이나 위치기반서비스 이용약관을 개정할 때는 시행 7일 전(이용자에게 불리한 변경은 30일 전)부터 사이트에 공지합니다(Phase 8 D-10). 그 시행일은 공지가 라이브가 된 날(KST, 공지 커밋으로 `scripts/check-live.sh`가 통과한 날) + 8일이고, 금요일·토요일·공휴일 전날에는 공지 푸시를 하지 않으며, 자정을 넘겨 그날이 밀리면 공지의 날짜만 늦추는 고침을 같은 절차로 올립니다(Phase 10.1 D-05). 공지는 별도 사전 게시 URL 없이 그 약관 안에 둡니다. 카드 맨 앞(소개 문단 앞)에 공지 `<p>`를 두고, `#history`에 「(시행일) 개정 예정((공지일) 공지)」 줄, 변경 이유, 「(시행일) 개정 전·후 비교」 표를 둡니다. front matter `updated`는 공지 기간에 바꾸지 않고, 시행일에 공지 `<p>`를 지우고 이력 줄을 「개정·시행」으로 바꾸고 이전 판(제정판) 줄에 보관본 링크를 두며 `updated`를 시행일로 바꿉니다(Phase 10.1 D-06·D-25). 공지한 약관의 보관본 본문은 공지를 넣기 전 라이브 커밋의 빌드에서 옮깁니다(Phase 10.1 D-14). 공지가 라이브가 된 때부터 시행일 라이브 확인까지는 어느 콘솔에도 심사를 내지 않습니다(Phase 10.1 D-26). 공지 기간의 비교 표 값 칸은 「변경 전」이 지금 키를, 「변경 후」가 임시 키 `next_<키>`를 읽고, 시행일에 「변경 전」 칸만 게시할 때의 값을 글자로 바꿉니다(Phase 10.1 D-22). 위치기반서비스 이용약관을 개정하면 위치정보법 제12조①에 따라 변경 이유와 내용을 공개하고, 두 약관에 동의 간주 조항을 두지 않습니다(Phase 8 D-58). 개정하면 변경 전·후를 비교해 공개하고(표준 개인정보 보호지침 제21조), 처리 항목·목적·수탁자·국외 이전이 바뀌는 중대한 변경은 시행 전 또는 시행과 동시에 비교를 안내합니다(작성지침 2026.4 §24). 비교는 현행본 `#history`의 변경 이력 아래에 「항목」「변경 전」「변경 후」 세 열의 표로 싣고, 변경 이력에 이전 버전 링크를 둡니다(D-36, 2026-12-01 결정). 현행본에는 최근 개정의 비교 표만 두고, 이전 표는 그 개정으로 시행한 이전 버전에서 봅니다(2026-12-01 결정). 새로 넣은 항목의 「변경 전」에는 「없음(새로 넣음)」을 씁니다. 같은 날 다시 시행한 판은 두 번째부터 시행일 뒤에 `-2`, `-3`을 붙여 보관하고(예: `/privacy-policy/2026-12-01-2/`), 같은 날 두 번 이상 개정했을 때만 「첫 번째 개정」·「두 번째 개정」처럼 그날의 순번으로 구분합니다(2026-12-01 결정). 보관본 본문은 예외로 게시할 때의 값을 글자로 두고 Liquid를 쓰지 않으며, 푸터는 현재 값을 보입니다(2026-12-01 결정). 이용약관·위치기반서비스 이용약관은 Phase 8부터 이 꼴을 따르고, 영문판을 만들면(v2) `/en/…/<시행일>/`도 이 꼴을 따릅니다. 현행 처리방침의 첫 시행본 이전 임시 게시본과 이용약관의 2026-10-31 임시본은 보관하지 않습니다(D-18, Phase 8 D-09). 이용약관과 위치기반서비스 이용약관의 변경 이력은 첫 제정(2026-12-01)에서 시작합니다. `_data/company.yml`의 키 값을 바꾸기 전에는 그 키를 읽는 문서마다 게시 절차(보관 대상 문서는 개정, 두 약관은 시행 7일 전 공지)를 정하고 값을 바꾸기 전 커밋의 빌드를 보관본 본문의 기준으로 삼으며, 문서마다 본문에서 읽는 키는 푸터 `trade_name` `legal_name_en` `representative` `biz_reg_no` `address` `support_email` `phone`, 처리방침 `trade_name` `representative` `support_email` `phone`, 이용약관 `trade_name` `support_email`, 위치약관 `trade_name` `address` `representative` `support_email` `phone`, 삭제 안내 `store_developer_name` `support_email` `trade_name` `address` `phone`, 지원 페이지 `support_email` `phone` `trade_name`이고 랜딩과 보관본 본문은 푸터만 읽습니다(조항 앵커는 `.planning/codebase/CONVENTIONS.md` 「사실값 슬롯」, Phase 10.1 D-16).
- 처리방침 앵커 17개(`#contents` … `#history`)는 콘솔과 이후 영문판이 쓰므로 바꾸지 않습니다(D-22). 이용약관 앵커 18개와 위치기반서비스 이용약관 앵커 16개도 게시했으므로 바꾸지 않습니다(Phase 8 D-62·D-63).
- 법적 본문에는 데이터 목록(`.planning/baseline/DATA-INVENTORY.md`)에 있는 사실만 씁니다. 이 규칙의 출처는 `.planning/ROADMAP.md`의 Phase 6·7 성공 기준과 `.planning/PROJECT.md`의 Constraints(Legal drafts)입니다.

마지막 규칙(데이터 목록)과 그 앞 두 규칙(법적 문서 개정·이전 버전 보관, 법적 문서 앵커)을 뺀 나머지 규칙의 원본은 `.planning/ROADMAP.md`의 Ground Rules입니다. 앞 두 규칙의 원본은 `.planning/codebase/CONVENTIONS.md`의 「법적 문서 개정과 이전 버전 보관 (Phase 7)」 절입니다. 기준 문서는 `.planning/baseline/`에 있습니다 (이름 표 `NAMES.md`, URL 대장 `URLS.md`, 데이터 목록 `DATA-INVENTORY.md`, 결정 목록 `DECISIONS.md`, 사용자 작업 절차서 `USER-TASKS.md`, 콘솔 제출 체크리스트 `CONSOLE-CHECKLIST.md`).

## Repository purpose

`runningpencil.com` 도메인으로 서비스되는 GitHub Pages 정적 사이트입니다. 모바일 앱 러닝펜슬(지도 위 GPS 아트 코스를 걷거나 달려 완주하면 코스 모양 뱃지를 모으고, 직접 그린 코스를 공개할 수 있는 앱)의 출시 전 티저 랜딩, 앱 스토어 심사용 법적 페이지, 고객 지원 페이지로 구성되어 있습니다.

- 빌드는 GitHub Pages 내장 Jekyll(운영 3.10.0)이 배포할 때 `_layouts`·`_includes`로 페이지를 조립하는 것입니다. 로컬도 `Gemfile`로 Jekyll 3.10.0을 고정합니다 (Homebrew Ruby 4.x, gem은 저장소 안 `vendor/bundle`). `package.json`·번들러·린터·테스트는 없고, 푸시 전 점검은 `scripts/check-site.sh`입니다.
- front matter가 없는 파일은 Jekyll이 그대로 복사하고, front matter가 있는 파일(지금 열 페이지 모두)은 Liquid를 거쳐 나갑니다.
- `_config.yml`은 Jekyll 설정입니다. 사이트 정식 주소 `url`과 사이트에 올리지 않을 파일 목록 `exclude`를 둡니다. 사용자 `exclude`가 Jekyll 기본 제외 목록을 덮어쓰므로, 사이트에 올리지 않을 파일은 모두 적어야 합니다 (마크다운 문서, `Gemfile`·`Gemfile.lock`, `vendor/`, `prepare/`, `scripts/`, `.githooks/`). 점(`.`)이나 밑줄(`_`)로 시작하는 항목은 원래 출력되지 않습니다. 마크다운 문서나 새 루트 파일·폴더를 추가하면 `exclude`도 확인합니다.
- `_data/company.yml`은 사실값 슬롯입니다 (상호·대표자·사업자등록번호·주소·지원 이메일·전화·스토어 개발자 이름·영문 법인명). 사업자 정보·연락처는 이 파일 한 곳에서만 고치고, 값이 없는 키는 화면에 그리지 않습니다(`site.data.company.<키>.size > 0`로 판정). 보관본 본문과 시행한 개정 비교 표의 「변경 전」 값만 예외로, 게시할 때의 값을 글자로 두고 고치지 않습니다(Phase 10.1 D-22). 값은 `.planning/` 문서와 커밋 메시지에 적지 않습니다. 지원 이메일(`support_email`)은 이메일 게이트(Phase 5) 뒤에 채웠습니다. 스토어 개발자 이름(`store_developer_name`)은 삭제 안내 소개 문단이 쓰고 값은 커밋 직전에 대화로 받습니다(Phase 6). 영문 법인명(`legal_name_en`)은 푸터 사업자 줄이 쓰고 값은 커밋 직전에 대화로 받았습니다(Phase 9).
- `CNAME` 파일이 GitHub Pages의 사용자 지정 도메인(`runningpencil.com`) 매핑을 담당합니다 — 도메인 변경 시 이 파일을 수정해야 합니다.
- 이 저장소는 GitHub 조직 `SlimPumpkin` 아래의 **프로젝트 사이트**입니다 (조직 사이트 슬롯은 `slimpumpkin.github.io`가 이미 사용). 커스텀 도메인이 연결되지 않으면 `slimpumpkin.github.io/<repo>/` 하위 경로로 서빙되므로, 모든 절대 경로(`/favicon/...`, `/terms/`)는 커스텀 도메인 연결을 전제로 합니다.

## Pages

| 경로 | 용도 |
|---|---|
| `index.html` | 티저 랜딩 — 헤더, 히어로(쿼터뷰 지도 그림), 세 가지 이유(`#story`), 달려 보기(`#demo`), 실제 앱 화면(`#screens`), 출시 안내(`#get`), 푸터 |
| `privacy-policy/index.html` | 개인정보처리방침 (Phase 7 재작성, 2026-12-01 첫 번째 개정과 두 번째 개정, Phase 08.1 세 번째 개정과 네 번째 개정. `#history`에 판마다 글이 다른 이전 버전 링크와 최근 개정의 변경 전·후 비교 표. 앵커 `#contents`·`#purpose`·`#items`·`#providers`·`#children`·`#retention`·`#destruction`·`#third-party`·`#processors`·`#transfer`·`#location`·`#security`·`#auto-collection`·`#rights`·`#officer`·`#remedies`·`#history`(콘솔·영문판이 씀, 이름 고정). 보호책임자·위치정보관리책임자는 `representative`, 연락처는 `support_email`·`phone`. 검색 제외·임시 표시 없음) |
| `privacy-policy/<시행일>/index.html` | 처리방침 보관본 넷(`2026-11-30/`은 2026-11-30판, `2026-12-01/`은 2026-12-01 첫 번째 개정판, `2026-12-01-2/`은 2026-12-01 두 번째 개정판, `2026-12-04/`은 2026-12-04 개정판). 맨 앞에 이전 버전 안내와 현행본 링크가 있고, 본문의 값은 글자로 고정(Liquid 없음), 푸터는 현재 값. 법적 레이아웃, 검색 제외(`noindex`, 계속 둠), 콘솔 등록 없음 |
| `terms/index.html` | 서비스 이용약관 (Phase 8 재작성, 2026-12-01 제정·시행. 앵커 `#contents`·`#purpose`·`#definitions`·`#changes`·`#service`·`#account`·`#withdrawal`·`#courses`·`#user-duties`·`#reports`·`#map-data`·`#location`·`#privacy`·`#safety`·`#service-changes`·`#disclaimer`·`#governing-law`·`#history`(콘솔·영문판이 씀, 이름 고정). `#location`에서 위치약관으로 링크하고, `#reports`의 지원 이메일은 `support_email`. 검색 제외·임시 표시 없음) |
| `location-terms/index.html` | 위치기반서비스 이용약관 (Phase 8에서 새로 만듦, 2026-12-01 제정·시행. 앵커 `#contents`·`#purpose`·`#changes`·`#service`·`#fees`·`#retention`·`#records`·`#third-party`·`#rights`·`#children`·`#manager`·`#damages`·`#disclaimer`·`#disputes`·`#operator`·`#history`(이름 고정). 사업자 정보 `#operator`는 `trade_name`·`address`·`support_email`·`phone`, 위치정보관리책임자 `#manager`는 `representative`, 연락처는 `support_email`·`phone`, 권리 행사 `#rights`의 지원 이메일은 `support_email`. 경로 고정(리디렉션 금지). 법적 레이아웃, 검색 제외·임시 표시 없음. 푸터와 이용약관에서 링크하고 콘솔 등록 없음) |
| `data-deletion/index.html` | 계정·데이터 삭제 안내 (앱 스토어 심사용. Google Play 계정 삭제 URL·Facebook Data Deletion Instructions URL. 앵커 `#request`·`#location`·`#google`·`#apple`·`#facebook`·`#kakao`·`#naver`·`#line`(콘솔·이후 문서가 씀, 이름 고정). 검색 제외·임시 표시 없음, Phase 6) |
| `support/index.html` | 고객 지원 — 문의(지원 이메일·응답 안내), 공개 코스 신고, 자주 묻는 질문. 앵커 `#contact`·`#report`·`#faq`(앱·콘솔이 씀, 이름 고정). 경로 고정(리디렉션 금지). 법적 레이아웃, 검색 제외·임시 표시 없음 |

모든 페이지가 함께 쓰는 공통 블록 네 가지는 각각 한 파일에 한 벌씩 있습니다. 공통 블록을 바꿀 때는 그 파일 한 곳만 고칩니다.

- `_includes/head-links.html` — `<head>`의 글꼴 링크와 파비콘·매니페스트 링크
- `_includes/css/common.css` — `<style>` 맨 위의 「공통」 묶음 (바탕색, 글꼴, `.rp-wrap`, 헤더 `.rp-head`·`.rp-brand`·`.rp-nav`, 헤더와 푸터 로고 묶음이 함께 쓰는 두 줄 워드마크 `.rp-brand-text`·`.rp-brand-en`, 푸터 `.rp-foot-*` 스타일. 푸터의 강조 링크 `.rp-foot-key`와 푸터 링크의 포커스 테두리 색도 여기에 있습니다)
- `_includes/header.html` — 헤더 마크업. 홈 링크에 「러닝펜슬」 아래 작은 `RunningPencil`의 두 줄 워드마크가 있고(두 이름 사이 공백 하나), 홈 링크의 접근 이름은 「러닝펜슬 RunningPencil 홈」입니다. `home=true`를 주면 랜딩 링크(`#top`·`#story`·`#demo`·`#get`)를, 없으면 법적 페이지 링크(`/`·`/#story`·`/#demo`·`/#get`)를 냅니다. 두 경우 모두 끝에 「고객 지원」(`/support/`)이 있습니다
- `_includes/footer.html` — 푸터 마크업 (로고 묶음의 같은 두 줄 워드마크, 법적 문서 링크 네 개와 고객 지원 링크, nav 이름 「약관 및 지원」, 운영 안내, `_data/company.yml`의 사업자 줄(상호 바로 뒤 괄호에 영문 법인명)·주소 줄·이메일 행, 저작권, 출처)

랜딩(`index.html`)은 레이아웃 없이(`layout: none`) 이 include 네 곳을 직접 씁니다. 헤더는 `{% include header.html home=true %}`로 부릅니다.

법적 페이지 4종(처리방침·이용약관·위치약관·삭제 안내)은 `_layouts/legal.html` 하나가 전체(모눈종이 바탕 + 흰 카드)를 그립니다. 처리방침 보관본(`privacy-policy/<시행일>/index.html`)과 지원 페이지(`support/index.html`)도 같은 레이아웃을 씁니다. 레이아웃의 `<style>` 안에는 「공통」(`_includes/css/common.css`) 다음에 「법적 페이지 전용」(`_includes/css/legal.css`)이 include로 들어옵니다. 페이지 파일에는 front matter와 카드 본문(조항 `<section>`들과 끝 안내 `<footer>`)만 있습니다. front matter 키는 `layout`, `title`, `description`, `eyebrow`, `heading`(h1이 `title`과 다를 때만), `updated`, `noindex`입니다. `noindex`와 「임시 게시본」 끝 안내(`<footer>`)는 삭제 안내에서는 Phase 6, 처리방침에서는 Phase 7, 이용약관에서는 Phase 8에 지웠고 (U14), 위치약관과 지원 페이지에는 원래 없습니다. 처리방침 보관본의 `noindex`는 지우지 않습니다.

**법적 본문 작성 규칙** — 법적 문서(처리방침·약관·삭제 안내), 지원 페이지, 이후 영문판의 본문을 쓸 때 지킵니다.

- 원본은 HTML입니다. Markdown(kramdown)으로 바꾸지 않습니다. kramdown은 곧은 따옴표를 굽은 따옴표로 바꾸고 제목에 자동 `id`를 붙입니다 (D-01).
- 문서 맨 앞 소개 문단은 `section` 밖 최상위 `<p>` 하나로 둘 수 있습니다(삭제 안내, Phase 6). 조항은 그 뒤에 `section`으로 씁니다. 보관본에서는 예외로 소개 문단 앞에 「이전 버전」 안내 `<p>`를 최상위로 하나 더 둘 수 있습니다. 이용약관·위치기반서비스 이용약관의 개정 공지 기간에도 예외로 소개 문단 앞에 공지 `<p>` 하나를 최상위로 둘 수 있습니다(`p`·`a`만 쓰고 시행일 커밋에서 지웁니다, Phase 10.1 D-06). `_includes/css/legal.css` 머리 주석에는 이 줄을 아직 넣지 않았고, 다음에 `legal.css` 출력을 바꾸는 단계에서 함께 더합니다 (주석이 법적 레이아웃을 쓰는 모든 페이지 출력에 인라인됩니다. 보관본 포함).
- 조항마다 `<section>` 하나를 두고 첫 자식은 `<h2>`입니다. 간격은 CSS가 주므로 본문에 간격 클래스나 `style`을 쓰지 않습니다 (D-02).
- 목차는 `section id="contents"` > `h2` 「목차」(번호 없음) > `ul` > `li` > `a`로 두고 CSS를 바꾸지 않습니다. 링크 글은 그 조항의 `h2` 글과 같습니다 (처리방침, Phase 7). 이용약관과 위치약관에도 같은 목차를 두고, 조항 제목은 「제N조 (제목)」 꼴로 씁니다 (Phase 8 D-07).
- 원본에 남길 설명 주석은 출력에 남지 않는 Liquid 주석(`{% comment %}…{% endcomment %}`)으로 0열에 두고, 바로 다음 줄을 `{%-`로 시작합니다. 주석 글은 출력에 나오지 않지만 그 자리에 빈 줄이 하나 남습니다. 화면에는 차이가 없으므로 이 빈 줄 때문에 원본을 고치지 않습니다 (처리방침, Phase 7).
- 문서 끝 안내는 `<footer>`, 조항 안 보충 설명(예: 표 아래 「※ …」)은 `<aside>`로 씁니다 (D-03).
- 본문에 쓸 수 있는 요소는 `section` `h2` `h3` `p` `ul` `ol` `li` `dl` `dt` `dd` `table` `thead` `tbody` `tr` `th` `td` `figure` `strong` `a` `aside` `footer`가 전부이고, 모두 클래스 없이 씁니다 (D-04).
- 표는 모두 `<figure tabindex="0" aria-label="표 이름">`으로 감쌉니다. 표가 본문 폭보다 넓으면 figure 안에서만 가로로 스크롤합니다. `<table>`에 `display: block`을 주지 않습니다 (D-07).
- 목록에 없는 요소가 필요하면 `_includes/css/legal.css`(규칙과 맨 위 주석), 이 규칙, 원본 맵 `.planning/codebase/CONVENTIONS.md`를 같은 단계에서 함께 고칩니다.
- 요소별 모양(링크·표·목록 번호·중첩 목록·`h3`·`dl`, D-05~D-12)은 `.planning/codebase/CONVENTIONS.md`의 「법적 본문 작성 규칙」 절에 있습니다.

- **raw 규칙**: front matter가 붙은 파일은 전체가 Liquid를 거칩니다. 인라인 JS·CSS에 이중 중괄호나 중괄호-퍼센트가 생기면 그 부분을 `{% raw %}`…`{% endraw %}`로 감쌉니다. `scripts/check-site.sh`의 4번 항목은 출력에 남은 이런 문자열을 잡으므로, raw로 일부러 내보내는 경우가 생기면 그 항목에 예외를 더합니다.
- **include 공백 규칙**: include 태그는 0열에 혼자 두고, include 파일은 원본 들여쓰기 그대로 끝 줄바꿈 없이 씁니다. `{%-`는 `if`/`endif`에만 씁니다.

## Local preview

운영과 같은 Jekyll 3.10.0으로 빌드해 미리 봅니다. 저장소 루트에서 실행합니다:

```bash
bundle config set --local path vendor/bundle   # 처음 한 번. gem을 저장소 안 vendor/bundle에 둔다 (.bundle/config에 기록)
bundle install                                 # Gemfile.lock대로 gem 설치
bundle exec jekyll serve --livereload          # 미리보기 → http://localhost:4000
git config core.hooksPath .githooks            # 클론마다 한 번. pre-push 훅을 켠다
scripts/check-site.sh                          # 푸시 전 점검. 커밋을 인자로 주면 그 커밋만 내보내 점검한다
```

- macOS 시스템 Ruby(2.6)가 아니라 Homebrew Ruby가 `PATH` 앞에 있어야 합니다 (`brew install ruby`).
- 미리보기 응답에는 livereload 스크립트가 끼므로 운영 출력과 바이트가 같지 않습니다. 운영과 같은 출력은 `scripts/check-site.sh`가 만듭니다.
- `/favicon/...`, `/terms/`, `/#story` 같은 절대 경로를 쓰므로 `file://`로 직접 열면 깨집니다. 글꼴은 CDN에서 받으므로 인터넷 연결도 필요합니다.

## Architecture / styling notes

- **랜딩(`index.html`)의 스타일**은 `<head>`의 `<style>` 한 블록(맨 위에 include로 들어오는 「공통」 묶음 + 「랜딩 전용」)과 각 요소의 인라인 `style`에 있습니다. 반응형 수치는 `clamp(28px, 4vw, 56px)`처럼 `vw`로 쓰고, 좁은 화면(860px 이하) 규칙은 `<style>` 끝의 `@media (max-width: 860px)` 블록에 모여 있습니다. 새 스타일은 「랜딩 전용」에 추가합니다.
- **법적 페이지 4종은 정적 CSS**로 그립니다 (2026-12 기준). CSS는 `_includes/css/legal.css` 한 곳에 있고, `_layouts/legal.html`의 `<style>` 안에서 「공통」 다음에 include로 인라인됩니다. 외부 `.css` 파일, 런타임 스크립트, 빌드 도구는 없습니다. Tailwind Play CDN은 Phase 3에서 제거했습니다. 법적 페이지에만 쓰는 새 스타일은 `_includes/css/legal.css`에 더합니다.
  - 토큰은 `:root`의 CSS 변수 다섯 개입니다 (법적 레이아웃을 쓰는 페이지 공통): `--rp-ink #2B2B2B` 글자·제목 · `--rp-accent #7C580D` 작은 제목·링크 밑줄 · `--rp-muted #4A463F`, `--rp-muted-2 #57534C` 보조 글자 · `--rp-line #E4E0D6` 카드 테두리·구분선. 이 색은 `var(--rp-…)`로만 씁니다.
  - Preflight 대체는 `html`(line-height 1.5, tab-size 4, `-webkit-tap-highlight-color: transparent`)과 `.rp-doc` 범위 규칙만 씁니다. 본문 요소(h2·p·ul·table 등) 규칙은 모두 `.rp-doc` 아래 선택자로 쓰고, 범위 없는 요소 선택자로 쓰지 않습니다 (헤더·푸터로 샙니다). 토큰과 초기화 규칙을 「공통」(`_includes/css/common.css`)에 넣지 않습니다 (랜딩 출력이 바뀝니다).
  - 카드 껍데기는 레이아웃이 그리는 `.rp-legal-*` 클래스(`.rp-legal-wrap`·`.rp-legal-card`·`.rp-legal-eyebrow`·`.rp-legal-title`·`.rp-legal-updated`)이고, 본문은 `<div class="rp-doc">` 안에 들어갑니다. `.rp-grid`(32px 모눈종이 바탕)도 `_includes/css/legal.css`에 있습니다.
  - 카드 안쪽 여백은 28px이고 768px 이상(`@media (min-width: 768px)`)에서 48px입니다. 랜딩의 860px(`max-width`) 규칙과는 별개입니다.
  - 헤더·푸터는 「공통」 묶음의 `.rp-*` 클래스로 그립니다.
- **색**: 연필 노랑 `#F2B134`(헤더·히어로·출시 안내 바탕, `theme-color`, 푸터의 강조 링크와 포커스 테두리) · 흑연 `#2B2B2B`(글자, 푸터 바탕) · 바탕 `#FAFAF7` · 진한 금색 `#7C580D`(작은 제목) · 칠판 초록 `#2E4A3B`(달려 보기 구간) · 모눈종이 `#F5F9FC`에 선 `#D3E2EF`. 노랑은 밝은 바탕 위 글자색으로 쓰기에는 대비가 낮으니 글자·밑줄에는 `#7C580D`를 씁니다.
- **글꼴은 Pretendard**(가변 글꼴)입니다. jsDelivr CDN의 다이나믹 서브셋 CSS(`orioncactus/pretendard@v1.3.9`)를 모든 페이지가 `_includes/head-links.html`의 같은 `<link>`로 불러옵니다.
- **랜딩의 동작**은 `</body>` 앞의 인라인 스크립트 하나로 돌아갑니다 (라이브러리 없음).
  - 세 가지 이유(`#story`): `<head>`의 짧은 스크립트가 첫 그리기 전에 `<html>`에 `rp-pin`을 붙이면 구간이 화면에 고정되고(높이 340vh, `position: sticky`) 스크롤에 따라 1·2·3단계가 넘어갑니다. 움직임 줄이기 설정이거나 창 높이가 2400px을 넘으면 `rp-pin`을 붙이지 않고 단계 버튼으로만 넘깁니다. 진행도는 `#story`의 CSS 변수 `--q0`·`--q1`·`--q2`(0~1)로 그림에 전달됩니다.
  - 달려 보기(`#demo`): 버튼을 누르면 7초 동안 강아지런 코스 선을 따라 달리고, 끝나면 뱃지를 보여 줍니다.
  - 다 열린 뒤에 `<html>`에 `rp-ready`가 붙으면서 페이지 안 이동이 부드러워집니다. `/#demo`처럼 구간이 붙은 주소로 처음 열 때는 바로 그 자리에 서야 해서 그 뒤부터 켭니다.
  - 스크립트는 `id`(`story`, `rp-panel`, `rp-run-*`, `rp-demo-*`, `rp-hero-art`, `rp-sketch`, `rp-c-dog`)와 `data-step`·`data-go` 속성으로 요소를 찾고, 상태는 클래스(`is-on`, `is-s0`~`is-s2`)로 바꿉니다. 이름을 바꾸면 스크립트도 함께 고쳐야 합니다.
- **디자인 원본**은 Claude 디자인 캔버스 「러닝펜슬 랜딩 페이지」입니다 (저장소 밖). 캔버스는 컨테이너 쿼리 단위(`cqw`)로 쓰여 있고, `index.html`은 그 티저 상태를 `vw`와 미디어 쿼리로 옮긴 것입니다. 출시 후 구간(평점, 인기 코스, 명예의 전당, 리뷰, 스토어 뱃지·QR)은 캔버스에만 있고 사이트에는 넣지 않았습니다. 캔버스 메모대로 히어로의 쿼터뷰 지도 그림은 애니메이션으로 바꿀 자리에 둔 임시 그림입니다. `prepare/desgin/teaser html/`의 목업은 이전 디자인입니다.
- **다크 모드 없음.** 달려 보기 구간과 푸터만 의도적으로 어두운 바탕입니다.
- **로고·아이콘·지도 그림은 모두 인라인 SVG**입니다. 예외는 「실제 앱 화면」 구간의 앱 화면 캡처 WebP(`images/app/`)뿐입니다. 랜딩에서 여러 번 쓰는 도형(코스 선, 지도, 아이콘, 히어로 캐릭터)은 `<body>` 맨 위의 숨은 `<svg><defs>`에 모아 두고 `<use href="#…">`로 씁니다. 헤더·푸터의 로고는 법적 페이지에 `<defs>`가 없으므로 `<use>` 없이 `_includes/header.html`·`_includes/footer.html` 안에 그대로 넣습니다.
- **「실제 앱 화면」 구간**(id `screens`)은 `#demo`와 `#get` 사이에 있습니다. 제목 옆에 「출시 준비 중」 딱지가 있고, 앱 화면 캡처 세 장을 흑연 폰 테두리(`.rp-shot-frame`)에 담아 캡션과 함께 보여 줍니다. 「세 가지 이유」의 `.rp-phone`은 좁은 화면 `zoom` 규칙에 묶여 있어 이 구간에서 다시 쓰지 않습니다. 좁은 화면(860px 이하)에서는 스크립트 없이 CSS `scroll-snap`으로 미는 가로 띠가 됩니다. 구간에는 `z-index: 1`과 둥근 아래 모서리가 있고, 바로 아래 `.rp-get`이 음수 위 margin으로 그 모서리 밑으로 들어갑니다. 스크립트는 이 구간의 이름(`screens`, `rp-shots*`)을 쓰지 않습니다.
- **푸터**에는 로고 묶음(헤더와 같은 「러닝펜슬」·`RunningPencil` 두 줄 워드마크), 개인정보처리방침·이용약관·위치기반서비스 이용약관·데이터 삭제 안내·고객 지원 순서의 링크 다섯 개(nav 이름 「약관 및 지원」), 운영 안내 문장, 사업자 정보 줄(상호·대표자·사업자등록번호, 상호 바로 뒤 괄호에 영문 법인명(`legal_name_en` 값이 있을 때만), 좁은 화면에서는 항목 단위로 줄바꿈)과 주소 줄, 이메일 행(`_data/company.yml`의 `support_email` 값이 있을 때만, `mailto:` 링크), 저작권, 경로 데이터 출처 표기가 있습니다. 개인정보처리방침과 위치기반서비스 이용약관 링크는 글자색 `#F2B134`와 굵기 800(`.rp-foot-key`)으로 강조하고, 푸터의 모든 링크는 키보드 포커스 테두리 색이 `#F2B134`입니다(`.rp-foot a:focus-visible`, Phase 8 D-61). 「경로 데이터 © OpenStreetMap contributors」는 랜딩에 그린 강아지런 코스 선이 OpenStreetMap 기반 경로 데이터에서 나온 것이라 넣었습니다. 「실제 앱 화면」 구간의 캡처에 네이버 지도가 보이므로, 그 출처(「지도 © NAVER Corp.」)는 구간 바로 아래에 적고 법적 페이지와 함께 쓰는 공유 푸터에는 넣지 않습니다.
- **이메일 수집 폼 없음.** 정적 호스팅이라 서버 처리가 불가능해 의도적으로 뺐고, 앞으로도 만들지 않습니다. 지원 이메일은 이메일 게이트(Phase 5) 뒤 `_data/company.yml`의 `support_email`에서 푸터와 `/support/`로 나갑니다. 주소를 바꾸면 게이트를 다시 거칩니다. 삭제 안내에는 Phase 6에서 넣었고, 처리방침에는 Phase 7에서 넣었습니다(보호책임자·위치정보관리책임자 연락처). 위치약관과 이용약관에는 Phase 8에서 넣었습니다.

## Assets

- `favicon/`: `favicon.svg`(둥근 노랑 타일 + 로고), `favicon.ico`(16/32/48), `favicon-96x96.png`(둥근 타일, 모서리 투명), `apple-touch-icon.png`(180, 전면 불투명), `web-app-manifest-192x192.png`·`512x512.png`(전면 불투명, `purpose: maskable`), `site.webmanifest`(`theme_color`·`background_color`는 `#F2B134`).
- 로고는 앱 아이콘과 같은 그림(핀 모양 연필)이고, 원본 SVG는 앱 저장소의 `docs/brand/icon-1024.svg`입니다. `apple-touch-icon`과 매니페스트 아이콘은 앱 아이콘(전면 노랑, 로고 높이 66%)을 그대로 줄인 것이고, `favicon.svg`·`favicon.ico`·`favicon-96x96.png`는 둥근 타일(512 기준 모서리 반경 116)에 로고를 높이 400으로 얹은 것입니다. 작게 보이는 `favicon.svg`·`favicon.ico`와 헤더·푸터의 로고는 깎은 면의 선 두 개를 뺀 작은 판입니다.
- 재생성 시에는 SVG를 목표 크기의 8배로 그린 뒤(`rsvg-convert` 등) 8×8 평균으로 줄이면 가장자리가 깔끔합니다.
- `images/app/`: `screen-{draw,run,badge}-{564,846}.webp`(① 코스 그리기 ② 따라 달리기 ③ 완주하고 뱃지 받기, iPhone 한 기기 캡처). 한 장마다 564w·846w 두 파일이고, 랜딩 「실제 앱 화면」 구간이 `srcset`으로 씁니다.
- 캡처 재생성은 `sips --matchTo`(macOS 내장 sRGB 프로필)로 sRGB로 바꾸고 `sips --resampleWidth 564`·`846`으로 줄인 뒤 `cwebp -q 80 -m 6 -sharp_yuv`로 인코딩하고, `webpinfo`로 EXIF·XMP·ICCP 메타데이터 청크가 없는지 확인합니다. 캡처 원본은 저장소에 넣지 않습니다. 캡처 조건(출시 범위 기능만, 하단 탭 없음, NAVER 로고 유지 등)은 `.planning/baseline/USER-TASKS.md` 작업 10에 있습니다.
- `prepare/`는 `.gitignore`로 제외된 로컬 전용 폴더입니다 (이전 디자인의 목업, 옛 아이콘 원본 등).

## Content language

현재 모든 페이지는 본문이 한국어이고 `<html lang="ko">`입니다 (2026-12 기준). 영문판(`/en/`)은 출시 뒤나 언어 때문에 반려됐을 때 만들기로 미뤘습니다(2026-12-05, v2 I18N-01~04). 영문 서비스명은 헤더 워드마크와 푸터 로고 묶음에, 영문 법인명은 푸터 사업자 줄에 있습니다(Phase 9).

서비스(앱) 이름은 한국어 「러닝펜슬」, 영어 `RunningPencil`입니다. 정본은 이름 표(`.planning/baseline/NAMES.md`)입니다. 영문 이름 `RunningPencil`은 모든 페이지의 헤더 워드마크와 푸터 로고 묶음에 「러닝펜슬」 아래 작은 줄로 있고, 제목·메타·매니페스트·법적 본문에는 한국어 이름만 있습니다 (Phase 9). 콘솔·스토어의 영어 표시명도 같은 글자입니다. 운영 회사 이름은 "슬림펌킨"이며, 저작권 표기, 푸터의 운영 안내 문장, 법적 페이지의 `(이하 "회사")` 주체에 씁니다. `runningpencil.com`은 도메인 표기입니다.

## Deploy

`main` 브랜치에 푸시하면 GitHub Pages가 자동 배포합니다. CI가 없으므로 `main` 푸시가 곧 배포입니다. `main`으로 푸시할 때 pre-push 훅(`.githooks/pre-push`)이 `scripts/check-site.sh <푸시할 커밋>`을 돌려 열다섯 가지를 확인합니다: 빌드 성공, 빌드 결과에 내부 파일이 없음, 기존 URL 문서 4개와 지원 페이지, 위치약관의 제목, 처리되지 않은 Liquid가 없음, 출력 HTML에 `tailwind` 글자가 없음(대소문자 무관), 랜딩·삭제 안내·처리방침·위치약관·이용약관 출력에 포인트·굿즈·코스북·배송지·전자상거래 없음, 지원 페이지가 있으면 문의 구간(`#contact`)에 연락처(mailto)가 있음, 삭제 안내 요청 방법(`#request`)에 요청 경로(mailto)가, 본문에 개발자 이름 소개 문단이 있고 검색 제외·임시 표시가 없음, 처리방침 보호책임자 조항(`#officer`)에 개인정보 보호책임자 줄과 이메일(mailto) 줄, 개인위치정보 조항(`#location`)에 위치정보관리책임자 줄과 이메일(mailto) 줄, 본문에 「(이하 "회사")」 소개 문단이 있고 검색 제외·임시 표시가 없음, 위치약관의 사업자 정보 조항(`#operator`)에 상호·주소·이메일(mailto) 줄, 책임자 조항(`#manager`)에 위치정보관리책임자 줄과 이메일(mailto) 줄, 권리 조항(`#rights`)에 지원 이메일(mailto) 문단, 본문에 「(이하 "회사")」 소개 문단이 있고 검색 제외·임시 표시가 없음, 이용약관 본문에 「(이하 "회사")」 소개 문단, 위치약관 링크(`#앵커`가 붙어도 됨)와 지원 이메일(mailto)이 있고 검색 제외·임시 표시가 없음, `_data/company.yml`의 값이 비어 있지 않으면 글자나 숫자가 하나 이상 있고 자리표시 낱말(추후·기재·예시·TBD·TODO·placeholder·lorem·example, 대소문자 무관)이 없음(원본 값으로 판정해 로캘과 무관, 메시지에는 키 이름만), 고정 앵커 62개(이용약관 18·위치약관 16·처리방침 17·삭제 안내 8·지원 페이지 3)가 출력의 `<section id>`로 있음, 보관본(`privacy-policy/20*/`·`terms/20*/`·`location-terms/20*/`)마다 검색 제외(noindex)가 있음, 모든 출력 HTML 페이지의 헤더 홈 링크(`.rp-brand`)에 화면 글자 `RunningPencil`이 있고 영문 줄(`.rp-brand-en`)에 속성·클래스를 더하지 않음, 홈 링크 안에 HTML 주석이 없음, `rp-brand`를 선택자에 쓴 규칙에 숨김 선언(`display: none`·`visibility: hidden`·`font-size: 0`·`opacity: 0`, 대소문자 무관, 0은 단위 없이 쓰거나 `px`·`em`·`rem`·`%`를 붙인 것과 소수 꼴)이 없음(그 밖의 숨김은 잡지 못함), `legal_name_en` 값이 있으면 모든 페이지 푸터 사업자 줄의 상호 바로 뒤 괄호에 그 값이 있음. 하나라도 실패하면 푸시가 멈춥니다. 훅은 `git config core.hooksPath .githooks`로 켜야 동작하고, 급하면 `git push --no-verify`로 건너뛸 수 있습니다.

푸시한 뒤에는 `scripts/check-live.sh <푸시한 커밋>`으로 라이브를 확인합니다(커밋을 주지 않으면 원격 `main`을 보고, 원격 `main`이 아닌 커밋은 받지 않습니다). 대상은 URL 대장(`.planning/baseline/URLS.md`)에서 「현재 상태」가 「라이브」로 시작하는 행이고, 기대 제목과 사이트에 올리지 않는 파일 목록은 `scripts/check-site.sh` 맨 위의 `EXPECTED_TITLES`·`FORBIDDEN`을 그대로 읽습니다. 사이트 빌드가 그 커밋으로 끝나기를 기다린 뒤, 라이브 행이 모두 리디렉션 없이 200인지, 여섯 경로의 제목이 같은지, 올리지 않는 파일(`FORBIDDEN` 항목마다 첫 추적 파일과 `_data/company.yml`)이 404인지 봅니다. 대장의 라이브 행과 그 커밋의 페이지 파일(`index.html`)도 대조하므로, 페이지를 더하거나 빼면 같은 커밋에서 대장도 고칩니다. 종료 코드는 0 통과, 1 실패, 2 도구 오류, 3 빌드 대기 시간 초과(다시 돌림)입니다. 호스팅에 따른 부분은 `wait_pages_build` 함수 하나이고, 호스팅을 옮기면 이 함수만 바꾼 뒤 다시 돌립니다. 출력이 그대로인 푸시인지는 원격 `main`과 푸시할 커밋을 각각 `git archive`로 꺼내 `JEKYLL_ENV=production bundle exec jekyll build --safe -s <꺼낸 폴더> -d <출력 폴더>`로 빌드하고, 두 출력 폴더의 `diff -r`가 빈 출력인지로 확인합니다.
