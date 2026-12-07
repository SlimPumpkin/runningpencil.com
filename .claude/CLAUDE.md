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

<!-- GSD:project-start source:PROJECT.md -->

## Project

**러닝펜슬 웹사이트 (runningpencil.com)**

모바일 앱 러닝펜슬(지도 위 GPS 아트 코스를 걷거나 달려 완주하면 코스 모양 뱃지를 모으고, 직접 그린 코스를 공개할 수 있는 앱)의 공식 웹사이트입니다. GitHub Pages 정적 사이트이고, 운영사는 슬림펌킨입니다. 서비스가 오픈할 때까지는 티저 랜딩을 유지하면서, 소셜 로그인 제공자 6곳(카카오·네이버·Google·Apple·Facebook·LINE)의 비즈앱 등록과 프로덕션 심사, 양 스토어 등록에 필요한 홈페이지·개인정보처리방침·이용약관·데이터 삭제 안내·지원 URL을 제공합니다. 오픈 후에는 앱스토어 뱃지, 평점, 인기 코스, 명예의 전당, 사용자 리뷰 같은 실데이터를 보여 주는 데스크톱용 웹사이트로 키울 예정입니다. 이 확장은 다음 마일스톤에서 합니다.

**Core Value:** 소셜 로그인 제공자와 스토어 심사자가 이 사이트만 보고 러닝펜슬이 어떤 서비스인지, 누가 운영하는지, 어떤 개인정보를 어떻게 처리하는지, 어떻게 연락하고 데이터를 지울 수 있는지 확인할 수 있어야 합니다. 그래서 심사가 웹사이트 때문에 반려되지 않아야 합니다.

### Constraints

- **Hosting**: GitHub Pages 정적 호스팅이고 `main` 푸시가 곧 배포입니다 — 서버 처리·폼·DB가 없으므로, 깨진 HTML이 바로 라이브에 올라가지 않게 푸시 전 로컬 확인이 필요합니다
- **Domain**: `/favicon/...`, `/terms/` 같은 절대 경로는 커스텀 도메인 연결이 전제입니다 — 프로젝트 사이트라 도메인이 풀리면 하위 경로로 서빙되어 깨집니다
- **Same-domain legal URLs**: 처리방침·약관·삭제 안내·지원 페이지는 모두 `runningpencil.com` 아래에 둡니다 — Google 검증이 홈페이지와 같은 도메인을 요구합니다
- **User-supplied facts**: 사업자 정보(대표자·사업자등록번호·주소), 지원 메일 주소, 메일 라우팅·DNS, Search Console 인증은 사용자가 주거나 직접 합니다 — 추측해서 채우지 않습니다
- **Legal drafts**: 법적 본문은 앱 코드에서 확인한 사실에만 근거해 씁니다 — 정식 법률 검토는 받지 않으며(2026-12-07 사용자 결정), 확인 안 된 항목은 표시해 둡니다
- **Language**: 한국어로 제공하고, 영문판은 출시 뒤나 언어 때문에 반려됐을 때 만듭니다 — Google·Google Play가 콘솔·스토어의 영문 이름을 사이트와 대조하므로, 영문 서비스명(RunningPencil)과 영문 법인명은 같은 글자로 국문 페이지에 표기합니다 (Phase 9)
- **Visual language**: 기존 디자인(연필 노랑 `#F2B134`, 흑연 `#2B2B2B`, Pretendard, 모눈종이 법적 페이지)을 유지합니다 — 이번 범위는 심사 대응이지 리디자인이 아닙니다

<!-- GSD:project-end -->

<!-- GSD:stack-start source:codebase/STACK.md -->

## Technology Stack

## Languages
- HTML5 - 모든 페이지 열 개 (`index.html`, `privacy-policy/index.html`, 처리방침 보관본 넷 `privacy-policy/<시행일>/index.html`, `terms/index.html`, `location-terms/index.html`, `data-deletion/index.html`, `support/index.html`), `<html lang="ko">`
- CSS - 각 페이지 `<head>` 내 `<style>` 한 블록(「공통」 + 「랜딩 전용」/「법적 페이지 전용」) 및 인라인 `style`. 「공통」 묶음은 include(`_includes/css/common.css`)로 `<style>` 안에 인라인되고, 「법적 페이지 전용」은 `_includes/css/legal.css`에 있고 `_layouts/legal.html`의 `<style>` 안에 include로 인라인된다
- JavaScript (vanilla, 라이브러리 없음) - `index.html`의 `<head>` 짧은 스크립트(`rp-pin` 부여)와 `</body>` 앞 인라인 스크립트(스크롤 단계, 달려 보기 데모, `rp-ready`)
- SVG (인라인) - 로고·아이콘·지도 그림, `index.html` `<body>` 맨 위 숨은 `<svg><defs>` + `<use href="#…">`; `favicon/favicon.svg`
- WebP (래스터) - 랜딩 「실제 앱 화면」 캡처 `images/app/screen-{draw,run,badge}-{564,846}.webp` (sRGB, 메타데이터 없음, 564w·846w)
- YAML - `_config.yml` (Jekyll 설정), `_data/company.yml` (사실값 슬롯)과 페이지 front matter (랜딩 `layout: none`, 법적 페이지 4종과 보관본, 지원 페이지 `layout: legal` + 제목·설명 등)
- JSON - `favicon/site.webmanifest`

## Runtime
- 브라우저만 (서버 측 런타임 없음). GitHub Pages가 배포할 때 Jekyll로 한 번 빌드한 정적 파일을 서빙
- 로컬 빌드·미리보기: `bundle exec jekyll serve --livereload` (http://localhost:4000). 운영과 같은 Jekyll 3.10.0을 `Gemfile`로 고정하고, gem은 저장소 안 `vendor/bundle`에 둔다 (`bundle config set --local path vendor/bundle`, `.bundle/config`에 기록). `file://`로 직접 열면 절대 경로 때문에 깨진다
- 이 미리보기는 응답에 livereload 스크립트를 끼우므로 운영 출력과 같지 않다. 운영 출력과 비교하거나 푸시 전에 점검할 때는 `scripts/check-site.sh`(production·`--safe` 빌드)를 쓴다
- Bundler (로컬 빌드 전용 Ruby gem). `package.json`은 없다
- Lockfile: `Gemfile.lock` (커밋함, `CHECKSUMS` 포함). 운영(GitHub Pages)은 이 lock을 쓰지 않고 자체 github-pages gem 세트로 빌드한다
## Frameworks
- 없음 - 랜딩(`index.html`)과 법적 레이아웃을 쓰는 페이지(처리방침·이용약관·위치약관·삭제 안내 4종과 보관본, 지원 페이지) 모두 프레임워크 없이 직접 쓴 CSS다 (2026-12 기준)
- 직접 쓴 정적 CSS `_includes/css/legal.css` - 법적 페이지 4종과 보관본, 지원 페이지. 레이아웃 `<style>`에 include로 인라인한다 (외부 `.css` 파일 없음). 토큰은 `:root`의 `--rp-ink #2B2B2B`·`--rp-accent #7C580D`·`--rp-muted #4A463F`·`--rp-muted-2 #57534C`·`--rp-line #E4E0D6`. Tailwind Play CDN은 Phase 3에서 제거했다
- Not detected
- Jekyll (GitHub Pages 내장, 운영 3.10.0, Liquid 4.0.4) - 배포할 때 `_layouts/legal.html`과 `_includes/`로 페이지를 조립한다. 로컬도 `Gemfile`로 같은 버전을 쓴다
- 린터·포매터·테스트 러너는 없다 (no linter, no formatter, no test runner)
- 푸시 전 점검: `scripts/check-site.sh`. `.githooks/pre-push`가 `main`으로 가는 푸시마다 부른다
- 배포 뒤 라이브 확인: `scripts/check-live.sh`. 푸시한 뒤 손으로 부른다 (pre-push 훅과 따로 둔다)

## Key Dependencies
- Pretendard Variable `v1.3.9` (dynamic subset) - 모든 페이지 공통 글꼴
- `jekyll = 3.10.0` - 운영과 같은 버전 고정. github-pages gem은 로컬 Ruby 4.x에 설치되지 않아 쓰지 않는다
- `kramdown-parser-gfm`
- `webrick` - `jekyll serve`용 서버
- `csv`, `base64`, `bigdecimal`, `logger` - Ruby 4에서 기본 gem이 아니게 된 표준 라이브러리
- GitHub Pages + 사용자 지정 도메인(`CNAME`: `runningpencil.com`)

## Configuration

- 환경변수·`.env` 없음 (서버 처리 없음)
- 메타: `theme-color #F2B134`, Open Graph(`og:url https://runningpencil.com/`, `og:image .../favicon/web-app-manifest-512x512.png`) - `index.html`; `<meta name="robots" content="noindex">`는 처리방침 보관본(계속 둠)에만 있음. 현행 처리방침(Phase 7에서 지움)·이용약관(Phase 8에서 지움)·위치약관·삭제 안내·지원 페이지는 없음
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
- Homebrew Ruby 4.x + Bundler (`bundle install`), 텍스트 에디터, 인터넷(CDN 글꼴). macOS 시스템 Ruby 2.6은 쓰지 않는다
- 아이콘 재생성 시 `rsvg-convert` 등 (8배 렌더 후 8×8 평균 축소)
- 앱 화면 캡처 재생성 시 macOS `sips`(sRGB 변환·축소)와 Homebrew `cwebp`·`webpinfo`(libwebp)
- GitHub Pages (조직 `SlimPumpkin` 프로젝트 사이트), `main` 푸시 = 배포. 절대 경로(`/favicon/...`, `/terms/`)는 커스텀 도메인 연결을 전제

<!-- GSD:stack-end -->

<!-- GSD:conventions-start source:CONVENTIONS.md -->

## Conventions

## Naming Patterns

### Files
- 페이지마다 디렉터리 하나에 `index.html` 하나를 둔다 (pretty URL): `privacy-policy/index.html`, `terms/index.html`, `location-terms/index.html`(위치기반서비스 이용약관), `data-deletion/index.html`, `support/index.html`(고객 지원). 디렉터리 이름은 kebab-case 영어로 쓴다. 처리방침 보관본은 시행일을 폴더 이름으로 쓴다: `privacy-policy/<시행일>/index.html` (같은 날 다시 시행한 판의 이름은 아래 「법적 문서 개정과 이전 버전 보관 (Phase 7)」을 따른다).
- 에셋은 `favicon/` 아래에 kebab-case와 크기 접미사로 둔다: `favicon-96x96.png`, `web-app-manifest-192x192.png`, `web-app-manifest-512x512.png`.
- include는 `_includes/` 아래 kebab-case `.html`로 두고 (`head-links.html`, `header.html`, `footer.html`), CSS 조각은 `_includes/css/*.css`로 둔다 (`_includes/css/common.css`, `_includes/css/legal.css`). 레이아웃은 `_layouts/legal.html` 하나다. 레이아웃 이름에 `default`·`page`·`home`·`post`를 쓰지 않는다 (운영 테마의 레이아웃과 충돌한다).
- 사실값 슬롯은 `_data/company.yml` 한 파일이다 (사업자 정보·연락처 값). `_`로 시작하는 폴더라 사이트에 출력되지 않으므로 `_config.yml`의 `exclude`에 적지 않는다.

### CSS classes

- 직접 만든 클래스에는 모두 `rp-` 접두사를 붙이고 kebab-case로 쓴다: `.rp-wrap`, `.rp-head-in`, `.rp-brand-tile`, `.rp-foot-legal`, `.rp-scrolly`, `.rp-phone`, `.rp-grid`.
- 랜딩 「실제 앱 화면」 구간(`#screens`)의 클래스는 `.rp-shots-sec`(구간)·`.rp-shots`(띠)·`.rp-shot`(한 장)·`.rp-shot-frame`(흑연 폰 테두리)·`.rp-shot-cap`(캡션)·`.rp-shots-credit`(지도 출처)이다. 스크립트가 쓰지 않는 이름이다. 이 구간의 폰 테두리는 `.rp-phone`을 다시 쓰지 않는다 (`.rp-phone`은 좁은 화면과 낮은 창 높이의 `zoom` 규칙에 묶여 있다).
- 부모-자식 관계는 접미사로 나타낸다 (BEM과 비슷하지만 `__`/`--`는 쓰지 않는다): `.rp-foot` → `.rp-foot-in` → `.rp-foot-top` / `.rp-foot-brand` / `.rp-foot-nav`.
- 워드마크는 두 줄이다. `.rp-brand-text`(두 줄 묶음, 세로 flex)가 `.rp-brand-name`(「러닝펜슬」)과 `.rp-brand-en`(영문 줄 `RunningPencil`)을 감싸고, 헤더 홈 링크와 푸터 로고 묶음(`.rp-foot-logo`)이 같은 마크업을 쓴다. 규칙은 「공통」에 있다. 두 이름 사이에는 공백 하나를 둔다. flex 묶음이라 화면에는 그려지지 않고, 글자로 읽을 때 두 이름이 붙지 않게 한다. 영문 줄은 어느 폭에서도 숨기지 않는다(860px 이하 포함) (Phase 9 D-05·D-06). 점검 15번은 헤더 홈 링크의 영문 줄에 속성·클래스를 더하는 것, 홈 링크 안의 HTML 주석, `rp-brand`를 선택자에 쓴 규칙의 숨김 선언 넷(`display: none`·`visibility: hidden`·`font-size: 0`·`opacity: 0`, 대소문자 무관, 0은 단위 없이 쓰거나 `px`·`em`·`rem`·`%`를 붙인 것과 소수 꼴)만 막는다. 그 밖의 숨김(`rp-brand`가 없는 선택자의 규칙, 부모 요소의 속성, 링크 앞 줄에서 시작해 링크 전체를 감싸는 주석, px·em·rem·% 밖의 단위를 붙인 0, `clip` 등)은 잡지 못하고, 푸터 로고 묶음의 영문 줄은 보지 않는다 (09-REVIEW WR-01·WR-02·IN-03·IN-05).
- 푸터 사업자 줄의 항목은 `.rp-foot-legal` 안 `<span>` 하나씩이다. `.rp-foot-legal span`(`display: inline-block`)이 좁은 화면에서 항목 단위로 줄을 바꾸고, `.rp-foot-legal a`(글자색 `#FAFAF7`, 밑줄)가 푸터 안 링크 모양이다. 둘 다 「공통」(`_includes/css/common.css`)에 있다.
- 푸터 nav에서 처리방침과 위치기반서비스 이용약관 링크에만 `.rp-foot-key`를 붙여 강조한다. 규칙은 `.rp-foot-nav a.rp-foot-key`(글자색 `#F2B134`, 굵기 800)다. 푸터의 모든 링크(이메일 포함)는 `.rp-foot a:focus-visible`로 포커스 테두리의 색만 `#F2B134`로 바꾼다. 둘 다 「공통」에 있다 (Phase 8 D-11·D-61).
- 상태 클래스는 `is-` 접두사를 쓰고 JS에서만 바꾼다: `is-on` (보임/켜짐), `is-s0`·`is-s1`·`is-s2` (세 가지 이유의 단계).
- 문서 전체 모드 클래스는 `<html>`에 `rp-` 접두사로 붙인다: `rp-pin` (스크롤 고정 모드, `<head>` 스크립트가 첫 그리기 전에 붙임), `rp-ready` (`load` 뒤 부드러운 스크롤 켜기).

### IDs and data attributes (JS 연결점)
- 스크립트가 찾는 요소의 id는 `rp-` + 영역 + 역할로 쓴다: `rp-run-dot`, `rp-run-pct`, `rp-demo-prog`, `rp-demo-done`, `rp-run-btn`, `rp-hero-art`, `rp-sketch`, `rp-c-dog`. 예외로 구간 앵커 id는 짧은 영어 단어로 쓴다: `story`, `demo`, `screens`, `get`, `top`. `screens`(「실제 앱 화면」)는 스크립트가 쓰지 않는다.
- SVG `<defs>` 심볼 id: 아이콘은 `rp-i-*` (`#rp-i-play`, `#rp-i-replay`), 코스 선은 `rp-c-*` (`#rp-c-dog`).
- 반복 요소에는 인덱스 data 속성을 쓴다: 내용은 `data-step="0..2"`, 버튼은 `data-go="0..2"`.
- id·class·data 속성 이름을 바꾸면 `index.html` 끝(`</body>` 앞 `<script>`)의 인라인 스크립트도 반드시 같이 고친다.
### JS functions / variables

- 함수와 변수는 camelCase로 쓰고 함수 이름은 동사로 시작한다: `setStep`, `goStep`, `paintStory`, `paintDemo`, `setRun`, `startRun`, `syncLive`, `moveTo`, `setText`, `settle`. 작은 순수 유틸은 명사형도 쓴다: `clamp01`, `twoDigits`, `clock`, `reduced`.
- 상수는 UPPER_CASE로 쓴다: `var KM = 7.84;`.
- DOM 참조 변수는 영역 + 역할 + `El`/`Btn`/`Dot`으로 쓴다: `runBtn`, `demoDot`, `stepEls`.
- 애니메이션 프레임 핸들은 `*Frame`으로 쓰고 0으로 초기화한다: `storyFrame`, `runFrame`.

## Code Style

### Formatting

- 포매터가 없다 (Prettier 설정 없음). 기존 코드의 모양을 그대로 따른다.
- HTML·CSS·JS 모두 공백 4칸 들여쓰기를 쓴다.
- CSS는 규칙 하나를 **한 줄**에 쓴다: `.rp-brand { display: flex; align-items: center; gap: 10px; ... }`. 미디어 쿼리 안에 규칙이 하나뿐이면 그것도 한 줄에 쓴다.
- JS 문자열은 작은따옴표, HTML 속성은 큰따옴표로 쓴다.

### Linting
- 린터 없음. 전역 규칙의 "커밋 전 린터 실행"은 이 저장소에서 `scripts/check-site.sh`로 갈음한다. 점검 항목은 열다섯이다: 빌드 성공, `_site`에 내부 파일 없음, 문서 6개(기존 URL 4개 `index.html`, `privacy-policy/index.html`, `terms/index.html`, `data-deletion/index.html`와 `support/index.html`, `location-terms/index.html`)의 `<title>`, 처리되지 않은 Liquid 없음, 출력 HTML에 `tailwind` 글자 없음(대소문자 무관), 랜딩·삭제 안내·처리방침·위치약관·이용약관 출력(`index.html`, `data-deletion/index.html`, `privacy-policy/index.html`, `location-terms/index.html`, `terms/index.html`)에 포인트·굿즈·코스북·배송지·전자상거래 없음(U10), 지원 페이지(`/support/`)가 있으면 문의 구간(`#contact`)에 연락처(`mailto:`)가 있음(이메일 게이트), 삭제 안내(`/data-deletion/`)가 있으면 요청 방법(`#request`)에 요청 경로(mailto)가, 본문 블록에 「러닝펜슬(개발자 」 소개 문단이 있고 검색 제외·임시 표시 없음, 처리방침(`/privacy-policy/`)이 있으면 보호책임자 조항(`#officer`)에 「개인정보 보호책임자: 」 줄과 이메일(mailto) 줄, 개인위치정보 조항(`#location`)에 「위치정보관리책임자: 」 줄과 이메일(mailto) 줄, 본문 블록에 「(이하 "회사")」 소개 문단이 있고 파일 전체에 검색 제외·임시 표시 없음(Phase 7), 위치약관(`/location-terms/`)이 있으면 사업자 정보 조항(`#operator`)에 값이 있는 상호·주소·이메일(mailto) 줄이, 책임자 조항(`#manager`)에 값이 있는 「위치정보관리책임자: 」 줄과 이메일(mailto) 줄이, 권리 조항(`#rights`)에 지원 이메일(mailto) 문단이, 본문 블록에 「(이하 "회사")」 소개 문단이 있고 파일 전체에 검색 제외·임시 표시가 없음(Phase 8), 이용약관(`/terms/`)이 있으면 본문 블록에 「(이하 "회사")」 소개 문단, 위치약관 링크(`/location-terms/`, `#앵커`가 붙어도 됨)와 지원 이메일(mailto)이 있고 파일 전체에 검색 제외·임시 표시 없음(Phase 8), `_data/company.yml`의 값이 비어 있지 않으면 글자나 숫자가 하나 이상 있고 자리표시 낱말(추후·기재·예시·TBD·TODO·placeholder·lorem·example, 대소문자 무관)이 없음(원본 값으로 판정해 로캘과 무관, 메시지에는 키 이름만, 08-REVIEW WR-01), 고정 앵커 62개(이용약관 18·위치약관 16·처리방침 17·삭제 안내 8·지원 페이지 3)가 출력의 `<section id>`로 있음(D-22·Phase 5 D-13·Phase 8 D-62·D-63), 보관본(`privacy-policy/20*/`·`terms/20*/`·`location-terms/20*/`)마다 검색 제외(noindex)가 있음(Phase 7 D-17), 모든 출력 HTML 페이지의 헤더 홈 링크(`.rp-brand`)에 화면 글자 `RunningPencil`이 있고 영문 줄(`.rp-brand-en`)에 속성·클래스를 더하지 않음, 홈 링크 안에 HTML 주석이 없음, `rp-brand`를 선택자에 쓴 규칙에 숨김 선언(`display: none`·`visibility: hidden`·`font-size: 0`·`opacity: 0`, 대소문자 무관, 0은 단위 없이 쓰거나 `px`·`em`·`rem`·`%`를 붙인 것과 소수 꼴)이 없음(그 밖의 숨김은 잡지 못함), `legal_name_en` 값이 있으면 모든 페이지 푸터 사업자 줄(`.rp-foot-legal`)의 상호 바로 뒤 괄호에 그 값이 있음(Phase 9 D-12). `.githooks/pre-push` 훅이 `main` 푸시마다 자동으로 돌린다 (훅 켜기: `git config core.hooksPath .githooks`, 클론마다 한 번).
## CSS / Styling Patterns

### `<style>` 블록 구획 (주석 머리 `/* ── 이름 ── */`)
- 「공통」 — 모든 페이지가 함께 쓰는 묶음 (`html`, `body`, `.rp-wrap`, `.rp-head*`, `.rp-brand*`, `.rp-nav`, `.rp-foot*`, `@media (max-width: 860px) { .rp-nav { display: none; } }`). 이 묶음은 `_includes/css/common.css` 한 곳에 있고, 랜딩(`index.html`)과 legal 레이아웃(`_layouts/legal.html`)의 `<style>` 안에서 `{% include css/common.css %}`로 인라인된다. 고칠 때는 그 파일만 고친다.
- 「랜딩 전용」 — `index.html`에만 있다. 새 랜딩 스타일은 여기에 넣는다.
- 「법적 페이지 전용」 — `_includes/css/legal.css` 한 곳에 있고, `_layouts/legal.html`의 `<style>` 안에서 「공통」 다음에 `{% include css/legal.css %}`로 인라인된다. 법적 레이아웃을 쓰는 페이지가 함께 쓴다 (토큰, Preflight 대체, `.rp-grid` 모눈종이 바탕, `.rp-legal-*` 카드 껍데기, `.rp-doc` 본문 규칙).
### 반응형

- 고정 breakpoint 대신 유동 수치를 먼저 쓴다: `padding-left: clamp(20px, 5vw, 64px)`, `padding: clamp(40px, 5vw, 64px) 0`.
- 좁은 화면 규칙은 `index.html` `<style>` 끝의 `@media (max-width: 860px) { ... }` 블록 하나에 모은다. 랜딩의 폭 breakpoint는 860px(`max-width`) 하나다. 법적 카드는 768px(`min-width`)에서 안쪽 여백만 28px에서 48px로 바뀐다 (`_includes/css/legal.css`). 둘은 별개다.
- 「실제 앱 화면」 띠(`.rp-shots`)는 넓은 화면에서 한 줄 세 장(grid)이고, 860px 이하에서는 `.rp-wrap` 좌우 여백과 같은 음수 margin(`calc(-1 * clamp(20px, 5vw, 64px))`)으로 화면 끝까지 닿는 가로 띠가 되어 CSS `scroll-snap`으로 밀린다 (스크립트 없음). 띠 `<ul>`에는 키보드로 밀 수 있게 `tabindex="0"`, 목록으로 읽히게 `role="list"`, 이름으로 `aria-label`을 준다. 넓은 화면(860px 초과)에서는 밀 것이 없어도 띠가 탭 멈춤 자리로 하나 남는다. 「실제 앱 화면」 구간은 스크립트를 쓰지 않는 방침이라 그대로 둔다.
- 창 높이에 따른 축소는 `@media (max-height: ...)`에서 `zoom`으로 한다 (`.rp-pin .rp-scrolly .rp-phone { zoom: .84; }`).
- 움직임은 `@media (prefers-reduced-motion: reduce)` 블록과 JS의 `reduced()` 확인 둘 다로 막는다.

### 법적 페이지 (정적 CSS `_includes/css/legal.css`)

- 법적 페이지 CSS는 `_includes/css/legal.css` 한 곳에 있다 (2026-11 기준). `_layouts/legal.html`의 `<style>` 안에서 「공통」(`common.css`) 다음에 include한다. 외부 `.css` 파일이나 런타임 스크립트는 없다. Tailwind Play CDN은 Phase 3에서 제거했다.
- 토큰은 `:root`의 CSS 변수 다섯 개다: `--rp-ink #2B2B2B`, `--rp-accent #7C580D`, `--rp-muted #4A463F`, `--rp-muted-2 #57534C`, `--rp-line #E4E0D6`. 이 다섯 색은 `var(--rp-…)`로만 쓰고, 새 hex를 늘리지 않는다. 카드 바탕 `#fff`와 모눈종이 `#F5F9FC`·`#D3E2EF`는 원래 있던 값이라 hex 그대로 있다.
- 카드 껍데기는 레이아웃이 그리는 클래스 `.rp-legal-wrap`·`.rp-legal-card`·`.rp-legal-eyebrow`·`.rp-legal-title`·`.rp-legal-updated`로 쓴다. 본문은 `<div class="rp-doc">` 안에 들어가고, 본문 규칙은 모두 `.rp-doc` 범위로 쓴다.
- Preflight 대체는 `html`(line-height 1.5, tab-size 4, `-webkit-tap-highlight-color: transparent`)과 `.rp-doc` 범위 규칙만 쓴다. 레이아웃 규칙(`body` 세로 flex, `main` 늘리기, `.rp-grid`)은 법적 페이지에서만 불리므로 그대로 둔다. 본문 요소(h2·p·ul·table 등)의 규칙은 범위 없는 요소 선택자로 쓰지 않는다. 사이트 머리말·바닥글로 샌다.
- 토큰과 초기화 규칙을 「공통」(`common.css`)에 넣지 않는다. 넣으면 랜딩 출력이 바뀐다.
- 헤더·푸터는 「공통」 `.rp-*` 클래스로 그린다. 헤더 메뉴 끝에 「고객 지원」 링크(`/support/`, 절대 경로)가 있다. 푸터 nav(`aria-label` 「약관 및 지원」)에는 절대 경로 링크 다섯 개가 개인정보처리방침·이용약관·위치기반서비스 이용약관·데이터 삭제 안내·고객 지원 순서로 있고, 개인정보처리방침과 위치기반서비스 이용약관을 강조한다(`.rp-foot-key`, Phase 8 D-11·D-61).
### 법적 본문 작성 규칙 (Phase 6~9가 따름)
- 법적 문서(처리방침·약관·삭제 안내), 지원 페이지, 이후 영문판의 본문을 쓸 때 지킨다. `_includes/css/legal.css` 맨 위 주석에도 허용 요소 목록이 짧게 있다.
- 원본은 HTML이다 (`privacy-policy/index.html`, 보관본 `privacy-policy/<시행일>/index.html`, `terms/index.html`, `location-terms/index.html`, `data-deletion/index.html`, `support/index.html`). Markdown(kramdown)으로 바꾸지 않는다. kramdown은 곧은 따옴표를 굽은 따옴표로 바꾸고 제목에 자동 `id`를 붙인다 (D-01).
- 문서 맨 앞 소개 문단은 `section` 밖 최상위 `<p>` 하나로 둘 수 있다(삭제 안내, Phase 6). 조항은 그 뒤에 `section`으로 쓴다. 보관본에서는 예외로 소개 문단 앞에 「이전 버전」 안내 `<p>`를 최상위로 하나 더 둘 수 있다(quick 261201-b0w). 이용약관·위치기반서비스 이용약관의 개정 공지 기간에도 예외로 소개 문단 앞에 공지 `<p>` 하나를 최상위로 둘 수 있다. 공지 `<p>`에는 `p`·`a`만 쓰고 시행일 커밋에서 지운다 (Phase 10.1 D-06). `_includes/css/legal.css` 머리 주석은 이 단계에서 고치지 않는다(출력이 바뀐다).
- `_includes/css/legal.css` 머리 주석에는 이 소개 문단 줄을 아직 넣지 않았다. 주석이 법적 레이아웃을 쓰는 모든 페이지(보관본 포함) 출력에 인라인되어 고치면 다른 문서 출력이 바뀌기 때문이다(Phase 6은 출력을 삭제 안내 하나로 한정). 다음에 `legal.css` 출력을 바꾸는 단계에서 함께 더한다.
- 조항마다 `<section>` 하나를 두고 첫 자식은 `<h2>`다. 간격은 본문 최상위 자식 사이 32px(`section`끼리, 마지막 `footer` 앞), `section` 안 자식 사이 12px, 목록 항목(`li`) 사이 4px다 (D-02).
- 앵커 `id`는 `section`에 둔다(예: `/support/`의 `#contact`·`#report`·`#faq`, Phase 6의 `#facebook`). 앱과 콘솔이 이 앵커로 열므로 이름을 바꾸지 않는다 (Phase 5 D-13).
- 처리방침 앵커는 17개다: `#contents`·`#purpose`·`#items`·`#providers`·`#children`·`#retention`·`#destruction`·`#third-party`·`#processors`·`#transfer`·`#location`·`#security`·`#auto-collection`·`#rights`·`#officer`·`#remedies`·`#history`. 콘솔과 이후 영문판이 쓰므로 바꾸지 않는다 (Phase 7 D-22).
- 이용약관 앵커는 18개다: `#contents`·`#purpose`·`#definitions`·`#changes`·`#service`·`#account`·`#withdrawal`·`#courses`·`#user-duties`·`#reports`·`#map-data`·`#location`·`#privacy`·`#safety`·`#service-changes`·`#disclaimer`·`#governing-law`·`#history`. 게시한 뒤에는 바꾸지 않는다. 콘솔 체크리스트(Phase 10)와 이후 영문판도 이 이름을 쓴다 (Phase 8 D-07·D-63).
- 위치약관 앵커는 16개다: `#contents`·`#purpose`·`#changes`·`#service`·`#fees`·`#retention`·`#records`·`#third-party`·`#rights`·`#children`·`#manager`·`#damages`·`#disclaimer`·`#disputes`·`#operator`·`#history`. 게시한 뒤에는 바꾸지 않는다 (Phase 8 D-07·D-62).
- 목차는 `section id="contents"` > `h2` 「목차」(번호 없음) > `ul` > `li` > `a href="#<id>"`로 두고 CSS를 바꾸지 않는다. 링크 글은 그 조항의 `h2` 글과 같고, 본문 안에서 다른 조항을 가리킬 때는 번호 대신 앵커 링크를 쓴다 (처리방침, Phase 7 D-20·D-23). 이용약관과 위치약관에도 같은 목차를 두고, 조항 제목은 「제N조 (제목)」 꼴로 쓴다 (Phase 8 D-07).
- 원본에 남길 설명 주석은 출력에 남지 않는 Liquid 주석(`{% comment %}…{% endcomment %}`)으로 0열에 두고, 바로 다음 줄을 `{%- if`로 시작한다. 주석 글은 출력에 나오지 않지만 그 자리에 빈 줄이 하나 남는다. 화면에는 차이가 없으므로 이 빈 줄 때문에 원본을 고치지 않는다 (처리방침, Phase 7. 빈 줄은 quick 261202-eku에서 처리방침 `#officer`와 위치약관 `#operator`의 빌드로 확인).
- 문서 끝 안내는 `<footer>`(위 1px `line` 선, 위 여백 16px, 14px, `muted-2`), 조항 안 보충 설명(예: 표 아래 「※ …」)은 `<aside>`(14px, `muted-2`, 구분선 없음)로 쓴다. 둘 다 클래스가 없다 (D-03).
- 본문에 쓸 수 있는 요소는 `section` `h2` `h3` `p` `ul` `ol` `li` `dl` `dt` `dd` `table` `thead` `tbody` `tr` `th` `td` `figure` `strong` `a` `aside` `footer`가 전부이고, 모두 클래스 없이 쓴다 (D-04).
- `strong`과 `a`는 클래스 없이 기본 모양을 받는다. `strong`은 600·`ink`, `a`는 600·`ink`에 2px `accent` 밑줄(offset 4px), hover 때 글자색 `accent` (D-05).
- 표는 가로줄만 쓴다. 바깥 테두리와 바탕색이 없고 행 사이를 1px `line` 선으로 나눈다. 머리 행(`th`)은 굵은 `ink`, 표 안 글씨는 14px, 정렬은 왼쪽·위다 (D-06). 표 머리 행은 줄바꿈하지 않고 한 줄로 둔다 (`th`에 `white-space: nowrap`, Phase 3에서 사용자가 고름).
- 표는 모두 `<figure tabindex="0" aria-label="표 이름">`으로 감싼다. 표가 본문 폭보다 넓으면 figure 안에서만 가로로 스크롤하고 페이지는 밀리지 않는다. `tabindex="0"`은 키보드 스크롤, `aria-label`은 화면 낭독기가 읽을 이름이다. 표 자체를 블록 상자로 바꾸지 않는다 (`<table>`에 `display: block` 금지, 일부 화면 낭독기가 표로 읽지 못함) (D-07).
- 표가 넘칠 때만 더 밀 수 있는 쪽 가장자리에 옅은 그림자가 보인다. CSS만으로 만들고(JS 없음) 그림자는 figure의 배경이라, 표 칸에 바탕색을 주지 않는다 (D-08).
- `<ol>`은 1. 2. 3.(decimal)이고 들여쓰기 20px·항목 간격 4px는 `ul`과 같다. 약관의 항 번호(①)가 필요하면 본문 글에 직접 쓴다 (D-09).
- 중첩 목록은 바깥 목록 안에서 20px을 한 번 더 들여쓴다. 바깥이 `ul`이든 `ol`이든 안쪽 `ul`은 ○(circle), 안쪽 `ol`은 가. 나. 다.(`hangul`)이고, 영문판(`lang="en"`)의 안쪽 `ol`은 a. b. c.(`lower-alpha`)다 (D-10).
- `<h3>`는 17px·700·`ink`다. h2(20px·700·`ink`)에서 크기만 한 단계 줄인 모양이다 (D-11).
- `<dl>`은 `dt`를 굵은 `ink`로 한 줄에 두고 `dd`를 그 아래 본문 글씨로 쓴다. `dd`는 들여쓰지 않는다 (D-12).
- 목록에 없는 요소가 필요하면 `_includes/css/legal.css`(규칙과 맨 위 주석)와 이 목록을 같은 단계에서 함께 고친다.
- 표가 처음 들어가는 단계(예: Phase 7 처리 위탁 표)는 검증에서 본문의 모든 `<figure`에 `tabindex="0"`과 `aria-label`이 있는지 grep으로 확인한다. CSS는 속성이 없어도 스크롤을 주므로, 두 속성은 검증으로만 지켜진다.

### 법적 문서 개정과 이전 버전 보관 (Phase 7)
- 보관 대상은 처리방침(`/privacy-policy/`)·이용약관(`/terms/`)·위치기반서비스 이용약관(`/location-terms/`)과 그 영문판이다. 삭제 안내(`/data-deletion/`)와 지원 페이지(`/support/`)는 안내문이라 보관하지 않고, 이전 판은 공개 git 이력에 남는다. 이 규칙의 근거인 표준 개인정보 보호지침 제21조와 작성지침 2026.4 §24가 처리방침 조항이기 때문이다 (07-UAT 5, 2026-11-30, 07-REVIEW WR-07).
- 보관 대상 문서를 개정할 때는 그때의 현행본을 `/<문서 경로>/<시행일 YYYY-MM-DD>/`(예: `/privacy-policy/<시행일>/`, `/privacy-policy/2026-12-01/`)에 복사해 보관하고, 현행본은 원래 경로에 둔다 (Phase 7 D-16).
- 같은 날 다시 시행한 판은 두 번째부터 시행일 뒤에 `-2`, `-3`을 붙여 보관하고(예: `/privacy-policy/2026-12-01-2/`), 같은 날 두 번 이상 개정했을 때만 「첫 번째 개정」·「두 번째 개정」처럼 그날의 순번으로 구분한다. 다른 날 하는 다음 개정에는 순번을 쓰지 않는다. 이용약관·위치기반서비스 이용약관과 영문판에도 같은 규칙을 쓴다 (quick 261201-i2q 결정 13, 2026-12-01).
- 보관본은 `noindex`이고 맨 위에 「이 문서는 ○○부터 ○○까지 적용된 이전 버전입니다」와 현행본 링크를 둔다. `robots.txt`로 막지 않는다 (D-17). 검색 제외 해제(U14)는 현행본에만 적용한다.
- 보관본 본문에는 게시할 때의 값을 글자로 두고 Liquid를 쓰지 않는다. `_data/company.yml`이 바뀌어도 보관한 글이 바뀌지 않게 하기 위해서다. 개정 직전 라이브 커밋(첫 보관본은 `428812b`, 두 번째 보관본은 `9d951ee`, 세 번째 보관본은 `73b094d`, 네 번째 보관본은 `bb357f4`)의 production 빌드에서 `.rp-doc` 본문을 바이트까지 그대로 옮기고, 맨 앞에 안내 `<p>`만 더한다. 푸터는 공통 블록이므로 현재 값을 보인다 (quick 261201-b0w 결정 6).
- 시행일은 게시(푸시)하는 날이다. front matter `updated`와 변경 이력(`#history`) 첫 줄에 같은 날짜를 쓴다 (D-19). 순번을 쓸 때는 날짜 뒤에 붙인다(예: 「2026년 12월 1일 두 번째 개정·시행」).
- 이용약관이나 위치약관을 개정할 때는 시행 7일 전(이용자에게 불리한 변경은 30일 전)부터 사이트에 공지한다. 두 약관의 `#changes`에도 그렇게 적었다. 이전 버전의 보관, 비교 표의 모양, 같은 날 개정의 순번은 이 절에 정한 대로 한다. 두 약관의 첫 제정본은 게시한 날(2026-12-01)에 시행했다 (Phase 8 D-10).
- 약관 개정 공지의 날짜: 시행일은 공지가 라이브가 된 날(KST, 공지 커밋으로 `scripts/check-live.sh`가 통과한 날) + 8일이다. 금요일·토요일·공휴일 전날에는 공지 푸시를 하지 않는다. 자정을 넘겨 라이브가 된 날이 밀리면 공지의 날짜만 늦추는 고침 커밋을 같은 절차(승인, 푸시, 라이브 확인)로 올린다. 바뀌는 내용이 같으면 시행일만 늦추는 고침에는 새로 7일을 기다리지 않는다 (Phase 10.1 D-05).
- 약관 개정 공지의 자리와 모양: 별도 사전 게시 URL을 만들지 않고 그 약관 페이지 안에 공지한다. 공지 기간에는 카드 맨 앞(소개 문단 앞)에 공지 `<p>` 하나(「이 약관은 (시행일)부터 바뀝니다」와 `#history` 링크)를 두고, `#history`의 이력 목록 맨 위에 「(시행일) 개정 예정((공지일) 공지)」 줄, 그 아래에 변경 이유 `<p>`, `h3` 「(시행일) 개정 전·후 비교」와 비교 표를 둔다. front matter `updated`는 공지 기간에 바꾸지 않는다. 시행일 커밋에서 공지 `<p>`를 지우고, 이력 줄을 「(시행일) 개정·시행」으로 바꾸고, 이전 판(제정판) 줄에 보관본 링크를 두고, 시행 문장과 `updated`를 시행일로 바꾼다. 비교 표는 그대로 둔다. 공지는 약관 페이지에만 하고 랜딩·푸터에는 하지 않는다 (Phase 10.1 D-06·D-07·D-25).
- 공지한 약관의 보관본 본문은 공지를 넣기 전 라이브 커밋의 production 빌드에서 옮긴다. 공지 문단과 공지 기간의 `#history`는 약관의 일부가 아니라서 보관본에 넣지 않는다 (Phase 10.1 D-14).
- 약관 개정 공지가 라이브가 된 때부터 시행일 라이브 확인까지는 어느 콘솔에도 심사를 내지 않는다. 체크리스트 「지금 열린 심사」에 행이 생기면 시행일 푸시가 막히기 때문이다 (Phase 10.1 D-26).
- 비교 표의 값 칸: 공지 기간에는 「변경 전」 칸이 지금 키(예: `support_email`)를, 「변경 후」 칸이 임시 키 `next_<키>`를 읽는다. 시행일 커밋에서는 「변경 전」 칸만 게시할 때의 값을 글자로 바꾸고, 「변경 후」 칸은 값을 바꾼 키를 읽는다. 그래서 공지한 비교 표는 시행 전과 뒤의 출력이 같다. 공지 없이 시행일에 처음 비교 표를 싣는 처리방침은 「변경 전」 칸을 처음부터 글자로 쓴다 (Phase 10.1 D-22).
- `_data/company.yml`의 키 값을 바꾸기 전에는 그 키를 읽는 문서마다 게시 절차(보관 대상 문서는 개정, 두 약관은 시행 7일 전 공지)를 정하고, 값을 바꾸기 전 커밋의 빌드를 보관본 본문의 기준으로 삼는다. 문서마다 읽는 키는 아래 「사실값 슬롯」에 있다 (Phase 10.1 D-16).
- 위치약관을 개정하면 위치정보법 제12조①에 따라 변경 이유와 내용을 공개한다 (08-RESEARCH F3). 두 약관에 동의 간주 조항을 두지 않는다 (Phase 8 D-58).
- 개정하면 변경 전·후를 비교해 공개한다 (표준 개인정보 보호지침 제21조). 처리 항목·목적·수탁자·국외 이전이 바뀌는 중대한 변경은 시행 전 또는 시행과 동시에 비교를 안내한다 (작성지침 2026.4 §24). 비교의 모양(D-36)은 2026-12-01 처리방침 첫 개정 때 정했다(quick 261201-b0w 결정 3). 현행본 `#history`의 변경 이력 아래에 `h3` 「○○ 개정 전·후 비교」와 표를 두고, 열은 「항목」「변경 전」「변경 후」로 한다. 「항목」에는 조항 앵커 링크와 자리 이름을 쓰고, 나머지 두 칸에는 글을 줄이지 않고 그대로 쓴다(「항목」에 있는 앞 이름은 뺀다). 표는 `figure tabindex="0" aria-label="○○ 개정 전·후 비교"`로 감싼다. 변경 이력은 새 것부터 적고, 이전 판 줄에 이전 버전 링크를 둔다. 08.1에서도 이 모양을 쓴다.
- 현행본에는 최근 개정의 비교 표만 두고, 이전 표는 그 개정으로 시행한 이전 버전에서 본다. 다음 개정에도 이렇게 한다 (quick 261201-i2q 결정 5, 2026-12-01). 새로 넣은 항목의 「변경 전」에는 「없음(새로 넣음)」을 쓴다. 한 항목을 여러 항목으로 나누면 이전 글을 문장 단위로 나눠 「변경 전」에 옮긴다.
- 이용약관·위치기반서비스 이용약관은 Phase 8부터 이 꼴을 따르고, 영문판을 만들면(v2) `/en/…/<시행일>/`도 이 꼴을 따른다.
- 현행 처리방침의 첫 시행본 이전 임시 게시본과 이용약관의 2026-10-31 임시본은 보관하지 않는다 (D-18, Phase 8 D-09). 변경 이력은 「○○ 제정·시행」 한 줄로 시작한다. 이용약관과 위치약관의 이력도 첫 제정(2026-12-01)에서 시작하고, 두 약관의 보관본은 아직 없다.
- 처리방침의 첫 보관본은 2026-11-30판 `privacy-policy/2026-11-30/index.html`이고, 2026-12-01 첫 번째 개정에서 만들었다. 안내 문단의 적용 기간 끝은 「(다음 시행일) 개정 전까지」로 적었다. 이 안내와 변경 이력에 적은 「2026년 12월 1일 개정」은 첫 번째 개정을 뜻하며 고치지 않는다. 두 번째 보관본은 2026-12-01 첫 번째 개정판 `privacy-policy/2026-12-01/index.html`이고, 같은 날 두 번째 개정에서 `9d951ee` 빌드로 만들었다. 적용 기간 끝은 「같은 날 두 번째 개정 전까지」로 적었다 (quick 261201-i2q). 세 번째 보관본은 2026-12-01 두 번째 개정판 `privacy-policy/2026-12-01-2/index.html`이고, 다른 날 한 세 번째 개정에서 `73b094d` 빌드로 만들었다. 안내 문단의 적용 기간은 「2026년 12월 1일 두 번째 개정부터 (다음 시행일) 개정 전까지」로 적었고, 세 번째 개정은 다른 날 한 개정이라 순번 없이 「(시행일) 개정·시행」으로 적었다 (Phase 08.1). 네 번째 보관본은 2026년 12월 4일 개정판 `privacy-policy/2026-12-04/index.html`이고, 다른 날 한 네 번째 개정에서 `bb357f4` 빌드로 만들었다. 안내 문단의 적용 기간은 「2026년 12월 4일 개정부터 (다음 시행일) 개정 전까지」로 적었다 (Phase 08.1).
- 현행본 변경 이력의 이전 버전 링크 글은 판마다 다르게 쓴다(예: 「2026년 12월 1일 두 번째 개정판 보기」). 보관본 본문 안의 링크 글은 보관한 글이라 고치지 않는다 (Phase 08.1 D-34).
- 처리방침 앵커 17개(`#contents` … `#history`, 위 「법적 본문 작성 규칙」의 목록)는 콘솔과 이후 영문판이 쓰므로 바꾸지 않는다 (D-22). 이용약관 앵커 18개와 위치약관 앵커 16개(같은 절의 목록)도 게시했으므로 바꾸지 않는다 (Phase 8 D-62·D-63).
### 색 토큰 (랜딩은 hex를 바로 씀)

| 용도 | 값 |
|---|---|
| 연필 노랑 (헤더·히어로·출시 안내 바탕, `theme-color`, 푸터의 강조 링크와 포커스 테두리) | `#F2B134` |
| 흑연 (글자, 푸터 바탕) / 법적 페이지 `--rp-ink` | `#2B2B2B` |
| 페이지 바탕 | `#FAFAF7` |
| 진한 금색 (작은 제목·링크 밑줄) / `--rp-accent` | `#7C580D` |
| 보조 글자 `--rp-muted` / `--rp-muted-2` | `#4A463F` / `#57534C` |
| 테두리·구분선 `--rp-line` | `#E4E0D6` |
| 칠판 초록 (달려 보기) | `#2E4A3B` |
| 모눈종이 바탕 / 선 | `#F5F9FC` / `#D3E2EF` |
| 포커스 테두리 (푸터 링크는 연필 노랑) | `#1E5AA8` |
- 노랑 `#F2B134`는 밝은 바탕 위 글자·밑줄에 쓰지 않는다 (대비 부족). 대신 `#7C580D`를 쓴다.
- 다크 모드 규칙을 추가하지 않는다.

### 접근성 기본값

- 클릭 대상은 `min-height: 44px` 이상으로 둔다 (`.rp-brand`, `.rp-foot-nav a`).
- 포커스는 `:focus-visible { outline: 3px solid #1E5AA8; }`로 보여 준다. 어두운 푸터의 링크는 테두리 색만 `#F2B134`다(`.rp-foot a:focus-visible`).
## Import Organization

### Order (`<head>`)
- meta (charset, viewport, title, description, `theme-color`, `robots noindex`는 처리방침 보관본(계속 둠)에만 있음. 현행 처리방침·이용약관·위치약관·삭제 안내·지원 페이지는 없음)
- `{% include head-links.html %}` (Pretendard 글꼴 `<link>`와 파비콘·매니페스트 링크 8줄. jsDelivr `orioncactus/pretendard@v1.3.9`, `/favicon/...`)
- 첫 그리기 전 실행 스크립트 (`index.html`만: `rp-pin` 판정)
- `<style>` — 맨 위에 「공통」(`{% include css/common.css %}`)이 들어오고, 법적 페이지는 그 다음에 `{% include css/legal.css %}`가 들어온다 (`_layouts/legal.html`). 랜딩은 「공통」 다음에 「랜딩 전용」을 바로 쓴다
### Path Aliases

- 없음. 모든 내부 경로는 루트 기준 절대 경로로 쓴다: `/favicon/favicon.svg`, `/terms/`, `/#story`. 커스텀 도메인 연결을 전제로 한다.

## Error Handling

### Patterns

- 브라우저 기능은 존재 여부를 먼저 확인한다: `window.matchMedia && ...`, `document.fonts && document.fonts.ready`, `performance.getEntriesByType ? ... : null`, `hero.pauseAnimations && ...`.
- 실패할 수 있는 DOM/SVG API는 `try { } catch (e) { /* 이유 주석 */ }`로 감싸고 조용히 대체 동작을 한다. 예는 아래 두 줄이다.
- 예: `try { if (location.hash.length > 1 && ...) target = byId(decodeURIComponent(location.hash.slice(1))); } catch (e) { /* 깨진 주소는 무시 */ }`
- 예: `try { target.scrollIntoView({ behavior: 'instant', block: 'start' }); } catch (e) { target.scrollIntoView(true); }`
- 빈 `catch`에도 왜 무시하는지 한국어 주석을 남긴다.
- 사용자에게 오류를 보여 주거나 `console`에 찍지 않는다.

## Logging
- 로깅 프레임워크 없음 (`console` 호출 없음). 디버깅용 로그를 남긴 채 커밋하지 않는다.
## Comments

### When to Comment

- 주석은 한국어 평서문으로, 구어체에 가깝게 쓴다 ("…맞춰 선다", "…세워 둔다").
- 스크립트 맨 위에 하는 일을 한 줄로 적는다: `// 「세 가지 이유」의 스크롤 연동과 「달려 보기」 체험. 라이브러리 없이 이 파일 안에서만 돈다.`
- 구획 머리 주석: JS `// ── 연결 ──`, CSS `/* ── 랜딩 전용 ── */`.
- 변수 옆에 의미와 범위를 적는다: `var stepEls = ...;   // 단계 글 3개 + 폰 화면 3개`, 상태 객체의 각 필드 설명.
- 화면 구간 이름은 「」로 감싸 쓴다: 「세 가지 이유」, 「달려 보기」, 「공통」.
- JSDoc/TSDoc은 쓰지 않는다. 함수 위에 한 줄 한국어 주석이면 충분하다 (`// 코스 선의 q(0~1) 지점으로 점을 옮긴다`).
## Function Design

### JS 구조 (`index.html` 끝 인라인 스크립트)

- 전체를 IIFE + `'use strict'`로 감싼다. 전역에 아무것도 내놓지 않는다.
- ES5 문법을 쓴다: `var`, `function`, 클로저 루프 `(function (n) { ... })(i)`. `let`/`const`/화살표 함수/모듈/라이브러리를 들이지 않는다 (`forEach`, `requestAnimationFrame`, `performance.now()`는 쓴다).
- 상태는 객체 하나에 모은다: `var state = { step: 0, live: ..., run: 'idle' };`, 상태 바꾸기는 `setStep`/`setRun` 같은 setter에서만 하고 DOM 클래스(`classList.toggle('is-on', ...)`)로 반영한다.
- 그리기 함수는 진행도 `q`(0~1)를 받는다: `paintDemo(q)`, `moveTo(el, q)`. CSS 쪽에는 `#story`의 변수 `--q0`·`--q1`·`--q2`로 넘긴다.
- 쓸데없는 DOM 쓰기를 피한다: `setText`는 값이 다를 때만 `textContent`를 바꾼다.
- scroll 처리는 `{ passive: true }` + `requestAnimationFrame` 하나로 묶는다.
- 함수는 짧게 (대부분 10줄 안팎), 한 줄 함수는 한 줄로 쓴다.

## Module Design
- **Exports:** 없음. 페이지마다 스크립트·스타일은 그 HTML 안에만 있다 (외부 `.js`/`.css` 파일 없음).
- **Shared code:** Jekyll 공유 셸(Phase 2 적용됨). 공통 블록은 include 네 개(`_includes/head-links.html`, `_includes/css/common.css`, `_includes/header.html`, `_includes/footer.html`)와 레이아웃 `_layouts/legal.html`에 한 벌씩 있다. 랜딩은 front matter `layout: none`에 include 네 줄을 쓰고, 법적 페이지 4종(처리방침·이용약관·위치약관·삭제 안내)과 처리방침 보관본, 지원 페이지는 `layout: legal`과 front matter로 그려진다. 법적 페이지 전용 CSS는 include 하나(`_includes/css/legal.css`)에 있고 레이아웃만 부른다. 법적 페이지 front matter 키는 `layout`·`title`·`description`·`eyebrow`·`heading`·`updated`·`noindex`다 (`heading`이 없으면 `title`을 쓰고, `updated`·`noindex`는 값이 있을 때만 출력한다).
- **SVG:** 그림(로고·아이콘·지도 그림·코스 선)은 모두 인라인 SVG다. 랜딩에서 두 번 이상 쓰는 도형은 `<body>` 맨 위 숨은 `<svg><defs>`에 두고 `<use href="#rp-...">`로 쓴다. 법적 페이지에는 `<defs>`가 없으므로 로고를 그 자리에 그대로 넣는다. 예외는 랜딩 「실제 앱 화면」 구간의 앱 화면 캡처뿐이고, 이 캡처는 `images/app/screen-{draw,run,badge}-{564,846}.webp`에 둔다.
- **이미지 (앱 화면 캡처, `images/app/`):** 캡처는 sRGB로 바꿔 WebP로 인코딩하고 메타데이터(EXIF·XMP·ICC)를 넣지 않는다. 한 장마다 564w·846w 두 파일을 `srcset`·`sizes`로 쓰고, `src`는 564w, `width`·`height`는 846w 파일의 실제 크기(846×1837)로 적는다. `loading="lazy"`·`decoding="async"`를 준다. `alt`에는 화면에 보이는 것만 쓴다. 캡처 원본(PNG)은 저장소에 넣지 않는다. 캡처 위에 웹페이지 요소를 겹치지 않고, 캡처 속 NAVER 로고를 원본보다 더 자르거나 덮지 않는다.
## Content & Naming Rules
- 현재 페이지는 모두 `<html lang="ko">`이고 본문은 한국어다 (2026-12 기준). 영문판(`/en/`)은 출시 뒤나 언어 때문에 반려됐을 때로 미뤘고(2026-12-05, v2 I18N-01~04), 영문 서비스명(헤더 워드마크·푸터 로고 묶음)과 영문 법인명(푸터 사업자 줄)은 국문 페이지에 표기했다 (Phase 9).
- 서비스 이름은 한국어 **러닝펜슬**, 영어 `RunningPencil`이다. 정본은 이름 표(`.planning/baseline/NAMES.md`)이고 사이트·콘솔·스토어에서 같은 값을 쓴다. 영문 이름 `RunningPencil`은 모든 페이지의 헤더 워드마크와 푸터 로고 묶음에 「러닝펜슬」 아래 작은 줄로 있고(헤더 홈 링크의 접근 이름은 「러닝펜슬 RunningPencil 홈」, Phase 9 D-05·D-06·D-13), 제목·meta·매니페스트·법적 본문에는 한국어 이름만 쓴다 (Phase 9 D-08·D-09). 콘솔·스토어의 영어 표시명도 같은 글자다. `runningpencil.com`은 도메인 표기다.
- 운영 회사는 **슬림펌킨**: 저작권 표기, 푸터 운영 안내 문장, 법적 페이지의 `(이하 "회사")` 주체.
- 모든 페이지 푸터에 사업자 정보 줄(상호·대표자·사업자등록번호. 상호 바로 뒤 괄호에 영문 법인명 `legal_name_en`, 값이 있을 때만, Phase 9), 주소 줄, 이메일 행(`mailto:` 링크)이 있고 값은 `_data/company.yml`에 있다 (Phase 5). 푸터 nav(이름 「약관 및 지원」)에는 개인정보처리방침·이용약관·위치기반서비스 이용약관·데이터 삭제 안내·고객 지원 링크가 이 순서로 있고, 개인정보처리방침과 위치기반서비스 이용약관을 강조한다 (Phase 8). 운영 안내·저작권 문장은 그대로다.
- 이메일 수집 폼과 서버 처리는 만들지 않는다 (정적 호스팅, `.planning/REQUIREMENTS.md` Out of Scope). 연락 수단은 지원 이메일 하나다. 주소는 `_data/company.yml`의 `support_email` 한 곳에 있고(보관본 본문과 시행한 개정 비교 표의 「변경 전」 값만 예외, 아래 「사실값 슬롯」, Phase 10.1 D-22) 모든 페이지 푸터와 `/support/`에 나온다(Phase 5, 게이트 2026-11-19). 정본은 이름 표(`.planning/baseline/NAMES.md`)다. 주소를 바꾸면 이메일 게이트(외부 4곳 수신 시험)를 다시 거친다. 삭제 안내에는 Phase 6에서 넣었고, 처리방침에는 Phase 7에서 넣었고(보호책임자·위치정보관리책임자 연락처) 이용약관과 위치약관에는 Phase 8에서 넣었다. 문서(`CLAUDE.md`·README·원본 맵)에는 주소를 글자로 적지 않고 `support_email` 키와 이름 표로 가리킨다.
- 현재 검색 제외는 처리방침 보관본(`/privacy-policy/<시행일>/`)에만 있고, 임시 표시는 어느 페이지에도 없다 (2026-12 기준). 보관본의 검색 제외는 계속 둔다. 세 법적 문서는 재작성 커밋에서 둘 다 지웠다(삭제 안내 Phase 6, 처리방침 Phase 7, 이용약관 Phase 8, U14). 위치약관과 지원 페이지에는 원래 없다.
- 새 마크다운 문서를 추가하면 `_config.yml`의 `exclude`에 적는다. 마크다운 문서뿐 아니라 사이트에 올리지 않을 새 루트 파일·폴더도 `exclude`에 적는다. 사용자 `exclude`가 Jekyll 기본 제외 목록을 덮어쓰기 때문이다.

### 사실값 슬롯 (_data/company.yml)
- 사업자 정보·연락처 값(키 `trade_name`·`representative`·`biz_reg_no`·`address`·`support_email`·`phone`·`store_developer_name`·`legal_name_en`. `store_developer_name`은 스토어 개발자 이름이고 삭제 안내 소개 문단이 쓴다, DEL-02. `legal_name_en`은 영문 법인명이고 푸터 사업자 줄의 상호 바로 뒤 괄호가 쓴다, 상호가 없으면 그리지 않는다, Phase 9 D-11)은 `_data/company.yml` 한 곳에만 두고, 바꿀 때도 이 파일만 고친다. 템플릿(푸터, 지원 페이지, 법적 문서)은 `site.data.company.<키>`로 읽고 값을 문자열로 다시 쓰지 않는다. 보관본 본문과 시행한 개정 비교 표의 「변경 전」 값만 예외로, 게시할 때의 값을 글자로 두고 `_data`가 바뀌어도 고치지 않는다(위 「법적 문서 개정과 이전 버전 보관 (Phase 7)」, 비교 표는 Phase 10.1 D-22).
- 문서마다 본문에서 읽는 키: 푸터(`_includes/footer.html`, 모든 페이지) `trade_name` `legal_name_en` `representative` `biz_reg_no` `address` `support_email` `phone` / 처리방침 `trade_name`(소개 문단), `representative` `support_email` `phone`(`#location`·`#rights`·`#officer`) / 이용약관 `trade_name`(소개 문단), `support_email`(`#reports`) / 위치약관 `trade_name`(소개 문단·`#operator`), `address`(`#operator`), `representative`(`#manager`), `support_email` `phone`(`#rights`·`#manager`·`#operator`) / 삭제 안내 `store_developer_name`(소개 문단), `support_email`(`#request`·`#location`·제공자 여섯·id 없는 조항들), `trade_name` `address` `phone`(끝의 문의처) / 지원 페이지 `support_email` `phone`(`#contact`·`#report`), `trade_name`(`#faq`) / 랜딩과 처리방침 보관본 본문은 읽지 않는다(푸터만). 줄 번호는 개정으로 밀리므로 문서와 조항 앵커로 가리킨다 (Phase 10.1 D-16).
- 키 값을 바꾸기 전에는 그 키를 읽는 문서마다 게시 절차(보관 대상 문서는 개정, 두 약관은 시행 7일 전 공지)를 정하고, 값을 바꾸기 전 커밋의 빌드를 보관본 본문의 기준으로 삼는다 (Phase 10.1 D-16).
- 임시 키 `next_<키>`는 약관 개정 공지 기간에만 두고, 두 약관 비교 표의 「변경 후」 칸만 읽으며, 시행일 커밋에서 지운다 (Phase 10.1 D-03).
- `representative` 값이 비면 위치약관 `#manager`와 처리방침 `#officer` 조항과 목차 줄이 그려지지 않아 `scripts/check-site.sh` 13번(고정 앵커)이 푸시를 막는다. `support_email` 값이 비면 그 주소를 가리키는 문장도 그리지 않는다 (Phase 10.1 리팩터, D-17·D-20).
- 판정은 `site.data.company.<키>.size > 0`만 쓴다. blank·empty 비교는 로컬 Jekyll 3.10.0(Liquid 4.0.4)에서 값이 없어도 늘 참이라 쓰지 않는다. 값이 없는 키는 행·항목째 그리지 않는다 (render-if-present). 「추후 기재」 같은 자리표시는 쓰지 않는다.
- 여러 값을 함께 볼 때는 `or`로만 잇는다. 한 조건에 `and`와 섞지 않는다 (Liquid는 괄호 없이 오른쪽부터 묶는다).
- 출력은 모두 `| escape`를 붙인다. 값 바로 뒤에 조사를 붙이지 않는다 (값에 따라 조사가 달라진다).
- 값은 모두 큰따옴표로 감싸고, 값이 없으면 `""`로 둔다. 공백만 넣지 않는다 (공백도 `.size > 0`이 참이다).
- 사업자 값은 `.planning/` 문서와 커밋 메시지에 적지 않는다 (저장소 공개, Phase 5 D-02). 문서에서는 키 이름으로만 가리킨다.

## Commit Messages
- Conventional Commits, prefix는 영어, 제목은 한국어 (`git log`). 예는 아래 두 줄이다.
- 예: `feat: 티저 랜딩 새 디자인 적용, 법적 페이지·파비콘 개편`
- 예: `feat: RunningPencil 티저 사이트 초기 구성`
- `main` 푸시가 곧 배포이므로 푸시 전에 `scripts/check-site.sh`가 통과해야 한다 (pre-push 훅이 자동 실행).
- 푸시한 뒤에는 `scripts/check-live.sh`를 돌린다. 심사가 열려 있으면 사이트 출력이 바뀌는 푸시를 하지 않는다 (Phase 10 D-14·D-15).

<!-- GSD:conventions-end -->

<!-- GSD:architecture-start source:ARCHITECTURE.md -->

## Architecture

## System Overview
- 호스팅: GitHub Pages 내장 Jekyll(3.10.0)이 배포할 때 `_layouts`·`_includes`로 페이지를 조립해 정적 파일로 서빙한다. `_config.yml`은 `url`과 `exclude`를 둔다. 커스텀 도메인은 `CNAME` → runningpencil.com.
- 페이지 10개: 티저 랜딩 `index.html` (vanilla CSS + inline JS), 개인정보처리방침 `privacy-policy/index.html`, 처리방침 보관본 넷 `privacy-policy/<시행일>/index.html`(2026-11-30판, 2026-12-01 첫 번째 개정판, 2026-12-01 두 번째 개정판, 2026-12-04 개정판), 이용약관 `terms/index.html`, 위치기반서비스 이용약관 `location-terms/index.html`, 데이터 삭제 안내 `data-deletion/index.html`, 고객 지원 `support/index.html`. 법적 페이지 4종(처리방침·이용약관·위치약관·삭제 안내)과 보관본, 지원 페이지는 같은 법적 레이아웃(`_layouts/legal.html`)으로 그리고, 정적 CSS(`_includes/css/legal.css`) + 「공통」 `.rp-*` CSS를 쓴다.
- include로 공유: 모든 페이지가 `_includes/head-links.html`(글꼴·파비콘 링크), `_includes/css/common.css`(「공통」 CSS), `_includes/header.html`(랜딩은 `home=true`), `_includes/footer.html`을 부른다. 법적 페이지 4종과 보관본, 지원 페이지는 `_layouts/legal.html` + front matter로 그려지고, 랜딩은 `layout: none`에 include 네 줄을 쓴다.
- 푸시 전 점검: `scripts/check-site.sh`(열다섯 가지: 빌드·내부 파일·제목·Liquid 잔여·Tailwind 없음·랜딩과 법적 페이지 4종에 출시 범위 밖 기능 이름 없음·지원 페이지 연락처·삭제 안내 본문·처리방침 본문·위치약관의 사업자 정보·책임자·권리 조항 이메일·「회사」 소개 문단·이용약관 본문·사실값 글자·자리표시·고정 앵커·보관본 검색 제외·헤더 RunningPencil·푸터 영문 법인명)를 `.githooks/pre-push`가 `main` 푸시마다 부른다.
- 배포 뒤 라이브 확인: `scripts/check-live.sh [커밋]`(커밋은 원격 `main`). 사이트 빌드가 그 커밋으로 끝나기를 기다린 뒤 URL 대장의 라이브 행이 리디렉션 없이 200인지, 고정 여섯 경로의 제목, 올리지 않는 파일 404, 대장의 라이브 행과 페이지 파일 대조를 본다. 호스팅에 따른 부분은 `wait_pages_build` 하나다.
- 외부 CDN: Pretendard (jsDelivr)만. 모든 페이지의 CSS는 Tailwind 없이 직접 쓴 CSS를 `<style>`에 인라인한다 (Tailwind Play CDN은 Phase 3에서 제거).
- 로컬 정적 자산: `favicon/` (svg/ico/png, `site.webmanifest`), `images/app/` (랜딩 「실제 앱 화면」 구간의 앱 화면 캡처 WebP).
- 위치 표기: `index.html` 안의 위치는 줄 번호 대신 고정점(그 파일에 한 번만 나오는 문자열: include 태그, 구획 머리 주석, 함수 이름 등)으로 적는다. 줄이 밀려도 `grep -n -F '고정점' index.html`로 찾는다. 다른 파일(`_layouts/legal.html`, `_includes/…`)의 줄 번호는 그대로 둔다.

## Component Responsibilities

| Component | Responsibility | File |
|-----------|----------------|------|
| 랜딩 페이지 | 히어로·세 가지 이유(`#story`)·달려 보기(`#demo`)·실제 앱 화면(`#screens`)·출시 안내(`#get`). 구간 순서는 `#demo` → `#screens` → `#get`이고, `.rp-get`의 음수 위 margin이 `#screens`(`z-index: 1`)의 둥근 아래 모서리 밑으로 들어간다 | `index.html` |
| Pre-paint 스크립트 | 첫 그리기 전에 `<html>`에 `rp-pin` 부여 | `index.html` `<head>`의 `<script>` (`{% include head-links.html %}` 다음) |
| head 링크 | Pretendard 글꼴 `<link>`, 파비콘·매니페스트 링크 (모든 페이지 공통) | `_includes/head-links.html` (`index.html`의 `{% include head-links.html %}`, `_layouts/legal.html:14`에서 include) |
| 「공통」 CSS 묶음 | 바탕·글꼴·`.rp-wrap`·헤더(`.rp-head`,`.rp-brand`,`.rp-nav`)·두 줄 워드마크(`.rp-brand-text`,`.rp-brand-en`, 헤더와 푸터 로고 묶음이 함께 씀)·푸터(`.rp-foot-*`, 강조 링크 `.rp-foot-key`, 푸터 링크의 포커스 테두리 색) | `_includes/css/common.css` (`index.html`의 `{% include css/common.css %}`, `_layouts/legal.html:16`의 `<style>` 안에서 include) |
| 헤더 | 로고·두 줄 워드마크(「러닝펜슬」 아래 작은 `RunningPencil`, `.rp-brand-text`·`.rp-brand-en`, 두 이름 사이 공백 하나, 어느 폭에서도 숨기지 않음)·주요 메뉴. 홈 링크의 접근 이름은 「러닝펜슬 RunningPencil 홈」. `include.home`이 참이면 랜딩 링크(`#top`·`#story`·`#demo`·`#get`), 아니면 법적 페이지 링크(`/`·`/#story`·`/#demo`·`/#get`). 두 경우 모두 메뉴 끝에 「고객 지원」(`/support/`, 두 경우 모두 절대 경로) | `_includes/header.html` (`index.html`의 `{% include header.html home=true %}`, `_layouts/legal.html:23`) |
| 푸터 | 로고 묶음(`.rp-foot-logo`, 헤더와 같은 두 줄 워드마크 `.rp-brand-text`·`.rp-brand-en`, 링크가 아니라 접근 이름 없음), 링크 다섯 개(개인정보처리방침·이용약관·위치기반서비스 이용약관·데이터 삭제 안내·고객 지원 순서, nav 이름 「약관 및 지원」. 개인정보처리방침과 위치기반서비스 이용약관은 `.rp-foot-key`로 강조), 운영 안내, 사업자 정보 줄(상호·대표자·사업자등록번호. 상호 바로 뒤 괄호에 영문 법인명, `legal_name_en` 값이 있을 때만)·주소 줄·이메일 행(`_data/company.yml`. 이메일 행은 `support_email` 값이 있을 때만 `mailto:` 링크로, `phone` 값이 있으면 같은 줄에 전화), 저작권, 경로 데이터 출처 | `_includes/footer.html` (`index.html`의 `{% include footer.html %}`, `_layouts/legal.html:40`) |
| 법적 레이아웃 | 법적 페이지 4종과 보관본, 지원 페이지의 `<head>`·카드 머리(eyebrow·제목)·본문 틀(`.rp-doc`). `<style>`에 「공통」과 법적 페이지 CSS를 include. `noindex`·`updated`는 값이 있을 때만 출력, 제목은 `heading`이 없으면 `title` | `_layouts/legal.html` (`:18`에서 `_includes/css/legal.css` include) |
| 삭제 안내 페이지 | 소개 문단(개발자 이름, `store_developer_name` 값이 있을 때만)·요청 방법(`#request`, 앱 회원탈퇴와 지원 이메일)·처리 기간·지워지는/남는 데이터(표)·일부 삭제·위치정보 동의 철회(`#location`)·제공자 섹션 여섯(`#google`·`#apple`·`#facebook`·`#kakao`·`#naver`·`#line`)·문의처. 검색 제외·임시 표시 없음 | `data-deletion/index.html` (layout: legal) |
| 처리방침 페이지 | Phase 7 재작성, 2026-12-01 첫 번째 개정과 두 번째 개정, Phase 08.1 세 번째 개정과 네 번째 개정(`#history`에 판마다 글이 다른 이전 버전 링크와 최근 개정의 변경 전·후 비교 표). 소개 문단(`trade_name` 값이 있을 때만)·목차(`#contents`)·조항 16개. 앵커 17개 `#contents`·`#purpose`·`#items`·`#providers`·`#children`·`#retention`·`#destruction`·`#third-party`·`#processors`·`#transfer`·`#location`·`#security`·`#auto-collection`·`#rights`·`#officer`·`#remedies`·`#history`는 `section`에 있고 콘솔·영문판이 쓰므로 바꾸지 않음. `#officer`의 개인정보 보호책임자와 `#location`의 위치정보관리책임자는 `representative`, 연락처는 `support_email`·`phone`에서 Liquid로 읽음(값이 있을 때만). 표는 모두 `figure`로 감쌈. 검색 제외·임시 표시 없음 | `privacy-policy/index.html` (layout: legal) |
| 처리방침 보관본 | 넷. 2026-11-30판은 `428812b` 빌드, 2026-12-01 첫 번째 개정판은 `9d951ee` 빌드, 2026-12-01 두 번째 개정판은 `73b094d` 빌드, 2026-12-04 개정판은 `bb357f4` 빌드로 만듦. 맨 앞의 안내 문단(적용 기간, 현행본 링크) 뒤에 그 빌드의 본문을 그대로 둠. 본문의 사업자 값·연락처는 글자로 고정하고 Liquid를 쓰지 않음. 푸터는 현재 값을 보임. 검색 제외 있음(계속 둠), 임시 표시 없음 | `privacy-policy/<시행일>/index.html` (layout: legal) |
| 이용약관 페이지 | Phase 8 재작성, 2026-12-01 제정·시행. 소개 문단(`trade_name` 값이 있을 때만)·목차(`#contents`)·제1조~제16조·변경 이력(`#history`). 앵커 18개 `#contents`·`#purpose`·`#definitions`·`#changes`·`#service`·`#account`·`#withdrawal`·`#courses`·`#user-duties`·`#reports`·`#map-data`·`#location`·`#privacy`·`#safety`·`#service-changes`·`#disclaimer`·`#governing-law`·`#history`는 `section`에 있고 게시했으므로 바꾸지 않음. `#location`에서 위치약관으로 링크하고, `#reports`의 지원 이메일은 `support_email`에서 Liquid로 읽음(값이 있을 때만). 검색 제외·임시 표시 없음 | `terms/index.html` (layout: legal) |
| 위치약관 페이지 | Phase 8에서 새로 만듦, 2026-12-01 제정·시행. 소개 문단(`trade_name` 값이 있을 때만)·목차(`#contents`)·제1조~제14조·변경 이력(`#history`). 앵커 16개 `#contents`·`#purpose`·`#changes`·`#service`·`#fees`·`#retention`·`#records`·`#third-party`·`#rights`·`#children`·`#manager`·`#damages`·`#disclaimer`·`#disputes`·`#operator`·`#history`는 `section`에 있고 게시했으므로 바꾸지 않음. `#operator`의 상호·주소·연락처는 `trade_name`·`address`·`support_email`·`phone`, `#manager`의 위치정보관리책임자는 `representative`, 연락처는 `support_email`·`phone`에서 Liquid로 읽음(값이 있을 때만). `#rights`의 지원 이메일도 `support_email`에서 읽음. 검색 제외·임시 표시 없음 | `location-terms/index.html` (layout: legal) |
| 지원 페이지 | 문의(지원 이메일·응답 안내)·공개 코스 신고·FAQ. 앵커 `#contact`·`#report`·`#faq`는 `section`에 있고 앱·콘솔이 이 앵커로 연다. 연락처·신고 구간과 FAQ 신고 쌍은 support_email 값이 있을 때만, FAQ 운영 주체 쌍은 trade_name 값이 있을 때만. 검색 제외·임시 표시 없음 | `support/index.html` (layout: legal) |
| 「랜딩 전용」 CSS | 스크롤리(scrollytelling), 폰 목업, 뱃지, 앱 화면 띠, 반응형 | `index.html` `<style>`의 `/* ── 랜딩 전용 ── */`부터 `</style>`까지 |
| 실제 앱 화면 구간 | 제목·「출시 준비 중」 딱지·캡처 세 장(흑연 폰 테두리 `.rp-shot-frame`)·캡션·지도 출처(「지도 © NAVER Corp.」), 좁은 화면 가로 밀기(`scroll-snap`, 스크립트 없음) | `index.html` `#screens`, `images/app/*.webp` |
| SVG 심볼 라이브러리 | 코스 path(`rp-c-*`), 지도(`rp-map-seoul`), 로고(`rp-logo`), 아이콘(`rp-i-*`), 히어로 캐릭터(`rp-t-*`) | `index.html` `<!-- Shapes: courses, map, logo, icons, hero characters -->` 아래 숨은 `<svg><defs>` |
| 랜딩 동작 스크립트 | story 단계/진행도, demo 런 애니메이션, 해시 정착, `rp-ready` | `index.html` `</body>` 앞 `<script>` (`'use strict'` IIFE) |
| 법적 페이지 토큰 | `--rp-ink`/`--rp-accent`/`--rp-muted`/`--rp-muted-2`/`--rp-line` | `_includes/css/legal.css:5` (`:root`, 법적 레이아웃을 쓰는 페이지 공통) |
| 법적 페이지 CSS | Preflight 대체(`html`)·레이아웃(`body`·`main`)·`.rp-legal-*` 카드 껍데기·`.rp-doc` 본문 규칙(클래스 없는 요소)·표 감싸개 스크롤 그림자, 768px(`min-width`) 카드 안쪽 여백 | `_includes/css/legal.css` (「법적 페이지 전용」) |
| 모눈종이 바탕 | `.rp-grid` 32px 그리드 | `_includes/css/legal.css:9` |
| Jekyll 설정 | 사이트 정식 주소 `url`, 저장소 문서·빌드 파일이 사이트에 공개되지 않게 하는 열 항목 `exclude` | `_config.yml` |
| 사실값 슬롯 | 사업자 정보·연락처 값 한 곳(보관본 본문만 예외로 글자로 고정). 값이 없는 키는 그리지 않음 (`.size > 0`) | `_data/company.yml` |
| 푸시 전 점검 | 빌드 성공, `_site`에 내부 파일 없음, 문서 6개(기존 URL 4개와 `/support/`, `/location-terms/`)의 제목, 처리되지 않은 Liquid 없음, 출력 HTML에 `tailwind` 글자 없음(대소문자 무관), 랜딩·삭제 안내·처리방침·위치약관·이용약관 출력에 포인트·굿즈·코스북·배송지·전자상거래 없음, 지원 페이지가 있으면 문의 구간(`#contact`)에 연락처(mailto)가 있음, 삭제 안내가 있으면 요청 방법(`#request`)에 요청 경로(mailto)가, 본문에 개발자 이름 소개 문단이 있고 검색 제외·임시 표시 없음, 처리방침이 있으면 보호책임자 조항(`#officer`)에 개인정보 보호책임자 줄과 이메일(mailto) 줄, 개인위치정보 조항(`#location`)에 위치정보관리책임자 줄과 이메일(mailto) 줄, 본문에 「(이하 "회사")」 소개 문단이 있고 검색 제외·임시 표시 없음, 위치약관이 있으면 사업자 정보 조항(`#operator`)에 상호·주소·이메일(mailto) 줄, 책임자 조항(`#manager`)에 위치정보관리책임자 줄과 이메일(mailto) 줄, 권리 조항(`#rights`)에 지원 이메일(mailto) 문단, 본문에 「(이하 "회사")」 소개 문단이 있고 검색 제외·임시 표시가 없음, 이용약관이 있으면 본문에 「(이하 "회사")」 소개 문단, 위치약관 링크(`#앵커`가 붙어도 됨)와 지원 이메일(mailto)이 있고 검색 제외·임시 표시 없음, `_data/company.yml`의 값이 비어 있지 않으면 글자나 숫자가 하나 이상 있고 자리표시 낱말(추후·기재·예시·TBD·TODO·placeholder·lorem·example, 대소문자 무관)이 없음(원본 값으로 판정해 로캘과 무관, 메시지에는 키 이름만), 고정 앵커 62개(이용약관 18·위치약관 16·처리방침 17·삭제 안내 8·지원 페이지 3)가 출력의 `<section id>`로 있음, 보관본(`privacy-policy/20*/`·`terms/20*/`·`location-terms/20*/`)마다 검색 제외(noindex)가 있음, 모든 출력 HTML 페이지의 헤더 홈 링크(`.rp-brand`)에 화면 글자 `RunningPencil`이 있고 영문 줄(`.rp-brand-en`)에 속성·클래스를 더하지 않음, 홈 링크 안에 HTML 주석이 없음, `rp-brand`를 선택자에 쓴 규칙에 숨김 선언(`display: none`·`visibility: hidden`·`font-size: 0`·`opacity: 0`, 대소문자 무관, 0은 단위 없이 쓰거나 `px`·`em`·`rem`·`%`를 붙인 것과 소수 꼴)이 없음(그 밖의 숨김은 잡지 못함), `legal_name_en` 값이 있으면 모든 페이지 푸터 사업자 줄(`.rp-foot-legal`)의 상호 바로 뒤 괄호에 그 값이 있음 (열다섯 가지) | `scripts/check-site.sh` + `.githooks/pre-push` |
| 배포 뒤 라이브 확인 | 사이트 빌드 대기(`wait_pages_build`, 호스팅에 따른 유일한 부분), URL 대장(`.planning/baseline/URLS.md`)의 라이브 행이 리디렉션 없이 200, 고정 여섯 경로의 제목(`scripts/check-site.sh`의 `EXPECTED_TITLES`), 사이트에 올리지 않는 파일(`FORBIDDEN` 항목마다 첫 추적 파일과 `_data/company.yml`) 404, 대장의 라이브 행과 그 커밋의 페이지 파일 대조. 종료 코드 0 통과·1 실패·2 도구 오류·3 빌드 대기 시간 초과 | `scripts/check-live.sh` |

## Pattern Overview
- **Overall:** 빌드 시점 조립(Jekyll include·레이아웃) 정적 멀티 페이지 사이트. 런타임 서버 없음. 페이지별 스크립트·스타일은 여전히 그 HTML 안에 인라인이다
### Key Characteristics
- 공통 블록(head 링크, 「공통」 CSS, 헤더, 푸터)은 include 네 개에 한 벌씩 있고, 법적 페이지 4종과 보관본, 지원 페이지의 틀은 `_layouts/legal.html` 하나에 있다. 페이지 파일에는 그 페이지만의 내용(랜딩 마크업·CSS·JS, 법적 문서 본문과 front matter)만 있다.
- 랜딩은 라이브러리 없는 vanilla JS IIFE 하나, 상태는 클래스 토글과 CSS custom property로 DOM에 반영.
- 로고·아이콘·지도 그림·코스 선은 인라인 SVG. 반복 도형은 숨은 `<svg><defs>` + `<use href="#…">`. 예외: 「실제 앱 화면」 구간의 캡처 WebP(`images/app/`).
- 진행형 애니메이션은 JS가 CSS 변수(`--q0..2`)만 쓰고, 그림은 `calc()`/`clamp()`로 스스로 반응(선언적 렌더링).

## Layers

### Markup (구조)

- Purpose: 섹션·폰 목업·SVG 그림
- Location: `index.html`의 `<body id="top">`부터 `{% include footer.html %}`까지, 각 법적 페이지 본문(`_layouts/legal.html`의 `content` 자리). 헤더·푸터 마크업과 그 안의 로고는 `_includes/header.html`·`_includes/footer.html`
- Depends on: `<defs>` 심볼, CSS 클래스
- Used by: 스크립트(id/data 속성 계약)

### Style (표현)

- Purpose: 「공통」 → 「랜딩 전용」 또는 「법적 페이지 전용」 + 인라인 `style`
- Location: 「공통」은 `_includes/css/common.css`, 「랜딩 전용」은 `index.html`의 `<style>`, 「법적 페이지 전용」은 `_includes/css/legal.css`(레이아웃 `<style>`에 include). 법적 본문은 클래스 없는 요소에 `.rp-doc` 범위 규칙
- Depends on: `<html>` 상태 클래스(`rp-pin`, `rp-ready`), `#story`의 `--q*` 변수, `is-on`/`is-s*`

### Behavior (동작, 랜딩만)

- Purpose: 스크롤 → 단계/진행도, demo 버튼 → 7초 rAF 애니메이션
- Location: `index.html` `</body>` 앞 `<script>` (`'use strict'` IIFE)
- Depends on: id·속성 계약 (아래 참고)

## Data Flow

### Story 스크롤 고정 (`#story`)
- `<head>` 스크립트가 reduced-motion 아님 && `innerHeight <= 2400`이면 `rp-pin` 추가 (`<head>`의 `<script>`) → CSS가 `.rp-scrolly`를 340vh, `.rp-stage`를 `position: sticky`로 바꿈 (「랜딩 전용」의 `.rp-pin .rp-scrolly` 규칙)
- `scroll` 이벤트(passive) → rAF 스로틀 → `paintStory()` (`// ── 연결 ──` 아래 `window.addEventListener('scroll'`)
- `paintStory()`가 `#story`의 `getBoundingClientRect()`로 f∈[0,3) 계산, `step = floor(f)`, 단계별 진행도 q 산출 (`function paintStory()`)
- `story.style.setProperty('--q0'|'--q1'|'--q2')` (`paintStory()` 안) → `stroke-dashoffset: calc(1000px * (1 - var(--q0)))`, 번호 점 `opacity: clamp(...)`, 진행 바 `width: calc(var(--q1) * 100%)` 등이 반응 (`<section id="story"` 폰 목업의 인라인 `style`)
- `--q1`로 `#rp-run-dot`을 `getPointAtLength`로 이동, `#rp-run-pct/-dist/-time` 텍스트 갱신
- 단계 변경 시 `setStep(i)` → `[data-step]`에 `is-on`, `[data-go]`에 `is-on`+`aria-pressed`, `#rp-panel.className = 'rp-panel is-s' + i` (`function setStep(i)`)
- 단계 버튼 클릭 → `goStep(i)`: pin 상태면 해당 위치로 smooth scroll, 아니면 바로 `setStep` (`function goStep(i)`)
- `resize` → `syncLive()`가 `rp-pin`을 재판정·토글 (`function syncLive()`)
### Demo 런 (`#demo`)
- `#rp-run-btn` 클릭 → `startRun()` (`function startRun()`)
- 7000ms rAF 루프에서 `paintDemo(t)`: `#rp-demo-prog`의 `stroke-dashoffset`, `#rp-demo-dot` 위치, 퍼센트/거리(KM=7.84)/시간 텍스트
- 상태 `idle → running → done`; `setRun()`이 `#rp-run-label` 문구, `#rp-run-icon`의 `href`(`#rp-i-play`↔`#rp-i-replay`), `#rp-demo-done`의 `is-on` 토글 (`function setRun(run)`)
### 초기 정착 & `rp-ready`
- 첫 navigate이고 `location.hash`가 있으면 대상 요소를 기억 (`// ── 연결 ──` 아래 `var target`와 `decodeURIComponent` 줄)
- `load`와 `document.fonts.ready`에서 `settle()` → 사용자 입력(wheel/touch/key/mouse) 전까지 대상으로 `scrollIntoView({behavior:'instant'})` (`function settle()`)
- `load` 후 `<html>`에 `rp-ready` → `scroll-behavior: smooth` 활성 (「랜딩 전용」의 `html.rp-ready { scroll-behavior: smooth; }`, `window.addEventListener('load'`)
- reduced-motion이면 `#rp-hero-art` SMIL 정지, `#rp-sketch`는 6.6s 지점에서 정지 (스크립트 끝 `// 움직임 줄이기 설정이면` 주석 아래 `pauseAnimations()`)
### State Management
- JS 내부 `state = { step, live, run }` (`var state =`) 하나. DOM 측 상태는 클래스(`rp-pin`, `rp-ready`, `is-on`, `is-s0..2`)와 CSS 변수(`--q0..2`). 영속 저장 없음.
## Key Abstractions

### SVG 심볼 + `<use>`

- Purpose: 코스 선·아이콘·지도를 한 번 정의, 여러 곳에서 다른 stroke로 재사용
- Examples: `<defs>` 안의 `<path id="rp-c-dog" pathLength="1000"`, 사용처는 `<use href="#rp-c-dog">` (`grep -n -F 'href="#rp-c-dog"' index.html`)
- Pattern: 코스 path는 `pathLength="1000"`으로 정규화 → `stroke-dasharray: 1000px`로 진행도 표현. `#rp-c-dog`는 JS의 `getPointAtLength` 기준 경로이기도 함.

### 진행도 CSS 변수

- Purpose: JS→그림 단방향 데이터 전달
- Examples: `#story` 초기값 `style="--q0: 1; --q1: 0.62; --q2: 1"` (`<section id="story"`) — JS 비활성 시 정지 장면
### 공유 헤더/푸터
- Purpose: 모든 페이지 동일 브랜딩. 헤더는 `_includes/header.html`, 푸터는 `_includes/footer.html` 한 벌을 모든 페이지가 부른다. 헤더 링크 변형은 include 매개변수(`{% include header.html home=true %}`)로 한다
- 로고는 법적 페이지에 `<defs>`가 없어 `<use>` 없이 인라인 path로 직접 넣는다 (`_includes/header.html:5`, `_includes/footer.html:7`)
## Entry Points
- **`index.html`:** 루트 `/`. 티저 랜딩. `<body id="top">`. front matter `layout: none`.
- **`privacy-policy/index.html`:** `/privacy-policy/`. 개인정보처리방침(Phase 7 재작성, 앵커 `#contents`·`#purpose`·`#items`·`#providers`·`#children`·`#retention`·`#destruction`·`#third-party`·`#processors`·`#transfer`·`#location`·`#security`·`#auto-collection`·`#rights`·`#officer`·`#remedies`·`#history`). front matter `layout: legal`, `noindex` 없음. 앱·콘솔·스토어의 개인정보처리방침 URL. 개정하면 이전 버전을 `/privacy-policy/<시행일>/`에 보관한다(`CONVENTIONS.md` 「법적 문서 개정과 이전 버전 보관 (Phase 7)」).
- **`privacy-policy/<시행일>/index.html`:** `/privacy-policy/<시행일>/`. 처리방침 보관본(`2026-11-30/`은 2026-11-30판, `2026-12-01/`은 2026-12-01 첫 번째 개정판, `2026-12-01-2/`은 2026-12-01 두 번째 개정판, `2026-12-04/`은 2026-12-04 개정판). front matter `layout: legal`, `noindex: true`. 현행 처리방침 `#history`에서 링크하고 콘솔에는 등록하지 않는다.
- **`terms/index.html`:** `/terms/`. 이용약관(Phase 8 재작성, 앵커 18개). front matter `layout: legal`, `noindex` 없음. 앱 스토어 심사용.
- **`location-terms/index.html`:** `/location-terms/`. 위치기반서비스 이용약관(Phase 8에서 새로 만듦, 앵커 16개). front matter `layout: legal`, `noindex` 없음. 모든 페이지의 푸터와 이용약관 `#location`에서 링크하고 콘솔에는 등록하지 않는다. 경로를 바꾸지 않고 리디렉션도 걸지 않는다(Ground Rule, quick 261202-eku).
- **`data-deletion/index.html`:** `/data-deletion/`. 계정·데이터 삭제 안내(Google Play 계정 삭제 URL, Facebook Data Deletion Instructions URL `#facebook`). front matter `layout: legal`, `noindex` 없음.
- **`support/index.html`:** `/support/`. 고객 지원(문의·공개 코스 신고·FAQ, 앵커 `#contact`·`#report`·`#faq`). front matter `layout: legal`, `noindex` 없음. 앱·콘솔·스토어의 지원 URL. 경로를 바꾸지 않고 리디렉션도 걸지 않는다(Ground Rule, quick 261202-eku).
- **`favicon/site.webmanifest`:** PWA 매니페스트 (theme `#F2B134`).
## Architectural Constraints

- **Threading:** 브라우저 메인 스레드 단일. 스크롤 핸들러는 rAF 1프레임 1회로 스로틀.
- **Global state:** 전역 오염 없음 — 스크립트 전체가 `'use strict'` IIFE (`</body>` 앞 `<script>`). 법적 페이지와 지원 페이지에는 스크립트가 없다.
- **Circular imports:** 해당 없음 (모듈 시스템 없음).
- **절대 경로 의존:** `/favicon/...`, `/terms/`, `/#story`는 커스텀 도메인 루트 전제. `file://` 또는 `slimpumpkin.github.io/<repo>/` 하위 경로에서는 깨짐.
- **Markup–Script 계약:** 스크립트는 id `story`, `rp-panel`, `rp-run-dot|pct|time|dist|btn|icon|label`, `rp-demo-prog|dot|pct|dist|time|done`, `rp-c-dog`, `rp-hero-art`, `rp-sketch`와 속성 `data-step`(0~2, 글 3 + 폰 화면 3), `data-go`(버튼 3)에 의존. null 체크 없음(`rp-hero-art`/`rp-sketch` 제외) → 하나라도 빠지면 스크립트 전체가 예외로 중단.
- **Liquid 처리:** front matter가 붙은 페이지는 전체가 Liquid를 거친다. 인라인 JS·CSS에 이중 중괄호나 중괄호-퍼센트가 생기면 `{% raw %}`로 감싼다 (`scripts/check-site.sh` 4번 항목이 출력에 남은 것을 잡는다).
- **CDN 의존:** 글꼴(Pretendard)만 런타임 로드. 오프라인이면 「공통」 `font-family`의 대체 글꼴(시스템 글꼴)로 보이고 레이아웃은 그대로다.
## Anti-Patterns

### 공통 블록을 페이지 파일에 다시 써 넣음

- **What happens:** 「공통」 CSS/헤더/푸터/`<head>` 링크를 include로 부르지 않고 `index.html`이나 법적 페이지 파일에 마크업째 복사함
- **Why it's wrong:** 사본이 생겨 include와 페이지 사이에 드리프트 발생
- **Do this instead:** 해당 include(`_includes/head-links.html`, `_includes/css/common.css`, `_includes/header.html`, `_includes/footer.html`) 한 곳을 고침. 법적 페이지의 틀은 `_layouts/legal.html` 한 곳을 고침. 헤더 링크 차이는 `home=true` 매개변수로 냄.
### include 공백 규칙 어김

- **What happens:** include 태그를 들여쓴 자리에 두거나, include 파일 끝에 줄바꿈을 남기거나, 내용을 내보내는 태그에 `{%-`를 씀
- **Why it's wrong:** 출력의 들여쓰기·줄바꿈이 원본과 달라짐
- **Do this instead:** include 태그는 0열에 혼자 두고, include 파일은 원본 들여쓰기 그대로 끝 줄바꿈 없이 씀. `{%-`는 `if`/`endif`에만 씀.
### 법적 본문에 클래스나 범위 없는 선택자 추가

- **What happens:** 법적 본문 요소에 `class`를 붙이거나, `_includes/css/legal.css`에 `.rp-doc` 없이 본문 요소 선택자(`h2`, `p`, `ul`, `table` 등)를 씀. 또는 유틸리티 클래스를 씀
- **Why it's wrong:** 법적 본문 작성 규칙(`CONVENTIONS.md` 「법적 본문 작성 규칙」) 위반. 범위 없는 요소 규칙은 사이트 머리말·바닥글로 새고, `common.css`에 넣으면 랜딩까지 바뀜. 모든 페이지가 Tailwind 없이 직접 쓴 CSS라 유틸리티 클래스는 효과가 없음
- **Do this instead:** 본문은 클래스 없는 허용 요소만 씀. 새 모양은 `_includes/css/legal.css`에 `.rp-doc` 아래 규칙으로 더하고, 허용 요소 목록(legal.css 맨 위 주석, `CONVENTIONS.md`)도 함께 고침. 랜딩 스타일은 「랜딩 전용」 블록(`/* ── 랜딩 전용 ── */` 이후)에 `.rp-*` 클래스로, 좁은 화면 규칙은 `@media (max-width: 860px)` (「랜딩 전용」 끝)에.
### JS에서 그림 속성 직접 조작
- **What happens:** story 그림 요소의 style을 스크립트가 개별 설정
- **Why it's wrong:** 기존 패턴은 `--q*` 변수만 쓰고 CSS가 반응; 분산되면 무-JS 기본 장면도 깨짐
- **Do this instead:** 새 진행형 효과는 `var(--q0..2)` 기반 `calc()`로 인라인 style에 선언.
## Error Handling

- **Strategy:** 방어적 try/catch로 조용히 폴백 (기능 저하 허용)

### Patterns
- `moveTo()`의 `getPointAtLength` 실패 시 점을 출발점에 둠 (`function moveTo(el, q)`)
- 깨진 해시 `decodeURIComponent` 실패 무시 (`// ── 연결 ──` 아래 `var target` 다음 `try` 줄)
- `scrollIntoView({behavior:'instant'})` 미지원 시 `scrollIntoView(true)` 폴백
- `window.matchMedia`, `document.fonts`, `performance.getEntriesByType`, `pauseAnimations` 존재 여부 확인 후 사용

## Cross-Cutting Concerns
- **Logging:** 없음 (console 사용 없음)
- **Validation:** 해당 없음 (폼·입력 없음; 이메일 수집 폼 의도적으로 없음)
- **Authentication:** 해당 없음
- **Accessibility:** `prefers-reduced-motion` 존중(pin 비활성, SMIL 정지, smooth scroll 끔), `aria-pressed` 동기화, `aria-labelledby` 섹션, `:focus-visible` 아웃라인(푸터 링크는 `#F2B134`), 장식 SVG `aria-hidden`.
<!-- GSD:architecture-end -->

<!-- GSD:skills-start source:skills/ -->

## Project Skills

No project skills found. Add skills to any of: `.claude/skills/`, `.agents/skills/`, `.cursor/skills/`, `.github/skills/`, or `.codex/skills/` with a `SKILL.md` index file.
<!-- GSD:skills-end -->

<!-- GSD:workflow-start source:GSD defaults -->

## GSD Workflow Enforcement

Before using Edit, Write, or other file-changing tools, start work through a GSD command so planning artifacts and execution context stay in sync.

Use these entry points:
- `/gsd-fast` for a trivial task inline, with no subagents and no PLAN.md
- `/gsd-quick` for small fixes, doc updates, and ad-hoc tasks
- `/gsd-debug` for investigation and bug fixing
- `/gsd-execute-phase` for planned phase work

Do not make direct repo edits outside a GSD workflow unless the user explicitly asks to bypass it.
<!-- GSD:workflow-end -->

<!-- GSD:profile-start -->

## Developer Profile

> Profile not yet configured. Run `/gsd-profile-user` to generate your developer profile.
> This section is managed by `generate-claude-profile` -- do not edit manually.
<!-- GSD:profile-end -->
