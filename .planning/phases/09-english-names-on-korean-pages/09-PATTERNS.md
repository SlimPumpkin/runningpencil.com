# Phase 9: 영문 이름 표기 - Pattern Map

**Mapped:** 2026-12-05
**Files analyzed:** 사이트 3 + 사실값 1 + 점검 스크립트 1 + 문서 다수
**Analogs found:** 5 / 5 (문서 묶음 포함)

공개 저장소이므로 `_data/company.yml` 값은 모두 `<값>`으로 바꿔 적었다. `prepare/`는 읽지 않았다.

## File Classification

| 새/고칠 파일 | 역할 | 데이터 흐름 | 가장 가까운 선례 | 일치 |
|---|---|---|---|---|
| `_includes/header.html` | include(공유 마크업) | 정적 마크업 | 같은 파일 `.rp-brand` + `_includes/footer.html` `.rp-foot-logo` | exact |
| `_includes/footer.html` (로고) | include | 정적 마크업 | `6d8a5a1` (style: 푸터 강조) | exact |
| `_includes/footer.html` (사업자 줄) | include | 빌드 시 사실값 읽기(render-if-present) | 같은 파일 24~26행, `bc934fb` | exact |
| `_includes/css/common.css` | config(CSS 「공통」) | — | 10~12행 `.rp-brand*`, 21~23행 `.rp-foot-logo*` | exact |
| `_data/company.yml` | config(사실값 슬롯) | — | `store_developer_name` 키 추가 선례(Phase 6) | exact |
| `scripts/check-site.sh` | test(푸시 전 점검) | 빌드 출력 검사 | 11·12번 항목, `aee69f0`·`2b98f65` | role-match |
| 문서(CLAUDE.md·원본 맵·README·NAMES·DECISIONS) | docs | — | `aee69f0 --stat`, `5221480`·`f881029` | exact |

## Pattern Assignments

### `_includes/header.html` (시각 변경 커밋, D-05·D-13)

**현재** (4~7행):
```html
            <a class="rp-brand" href="{% if include.home %}#top{% else %}/{% endif %}" aria-label="러닝펜슬 홈">
                <span class="rp-brand-tile"><svg …></svg></span>
                <span class="rp-brand-name">러닝펜슬</span>
            </a>
```
- 바꿀 것: `aria-label`을 「러닝펜슬 RunningPencil 홈」으로. `.rp-brand-name` 자리를 두 줄 묶음(`rp-` 접두사 새 클래스, 예: 바깥 `<span class="rp-brand-text">` 안에 기존 `.rp-brand-name` + `<span class="rp-brand-en">RunningPencil</span>`)으로 감싼다. 클래스 이름은 계획에서 확정.
- `<span>`만 쓴다(링크 안 인라인 요소). 끝 줄바꿈 없음(include 공백 규칙), 들여쓰기 4칸 원본 그대로.
- 기존 `.rp-brand-name`을 그대로 남기면 `.rp-foot-logo .rp-brand-name` 색 규칙(common.css 23행)이 재사용된다.

### `_includes/footer.html` 로고 (같은 시각 변경 커밋, D-06)

**현재** (6~9행):
```html
                    <div class="rp-foot-logo">
                        <span class="rp-brand-tile"><svg …></svg></span>
                        <span class="rp-brand-name">러닝펜슬</span>
                    </div>
```
- 헤더와 같은 두 줄 마크업을 넣는다. 링크가 아니므로 `aria-label` 없음(D-13).
- 커밋 선례 `6d8a5a1`: `style:` prefix, 제목 한국어, 본문 `-` 목록 3줄, 공유 include + `common.css`만 고친 단독 커밋.

### `_includes/footer.html` 사업자 줄 (내용 변경 커밋, D-10)

**현재** (22~27행, 값 없음):
```liquid
                {%- if site.data.company.trade_name.size > 0 or site.data.company.representative.size > 0 or site.data.company.biz_reg_no.size > 0 %}
                <p>
{%- if site.data.company.trade_name.size > 0 %}<span>상호 {{ site.data.company.trade_name | escape }}</span>{% endif %}
{%- if site.data.company.representative.size > 0 %}{% if site.data.company.trade_name.size > 0 %}&nbsp;· {% endif %}<span>대표자 {{ site.data.company.representative | escape }}</span>{% endif %}
```
- 24행의 상호 `<span>` 안, `trade_name` 출력 바로 뒤에 중첩 분기를 둔다(상호 없으면 영문명도 없음, Discretion):
  `…{{ site.data.company.trade_name | escape }}{% if site.data.company.legal_name_en.size > 0 %}({{ site.data.company.legal_name_en | escape }}){% endif %}</span>…`
- 한 줄 안 중첩 분기는 `{%`(대시 없음) — `{%-`는 줄 머리 `if`에만(25행 선례). 판정은 `.size > 0`만, `and` 쓰지 않음, 출력에 `| escape`, 값 뒤 조사 없음.
- 바깥 `<p>` 조건(22행)은 고치지 않는다(영문명은 상호에 딸림).

### `_includes/css/common.css`

**현재** (10~12, 21~23행):
```css
        .rp-brand { display: flex; align-items: center; gap: 10px; min-height: 44px; text-decoration: none; color: #2B2B2B; }
        .rp-brand-name { font-size: 22px; font-weight: 800; letter-spacing: -0.03em; }
        .rp-foot-logo { display: flex; align-items: center; gap: 10px; }
        .rp-foot-logo .rp-brand-name { color: #FAFAF7; }
```
- 규칙 하나 한 줄, 들여쓰기 8칸(`<style>` 안 인라인). 새 규칙은 `.rp-brand-name` 다음 줄(헤더)과 `.rp-foot-logo .rp-brand-name` 다음 줄(푸터 색 `#D8D4CB`)에 둔다.
- 출발값: 영문 12px·700·자간 0, 묶음 `display: flex; flex-direction: column; line-height: 1.15` 안팎. 헤더 색은 부모 `.rp-brand`의 `#2B2B2B` 상속. 860px 숨김 규칙 없음. 토큰 변수는 쓰지 않는다(「공통」은 hex 직접, 토큰은 legal.css 전용).
- 랜딩·법적 페이지 모두 출력이 바뀐다 — 넓은/좁은 화면 사용자 확인(D-05) 필요.

### `_data/company.yml`

**현재 꼴** (머리 주석 7행 + 키 줄, 값은 `<값>`):
```yaml
# - store_developer_name 은 삭제 안내 소개 문단이 쓴다. 값은 사용자가 커밋 직전에 대화로 준다 (Phase 6 D-18).
…
store_developer_name: "<값>"   # 스토어 개발자 이름 (Google Play 표기 그대로, DEL-02)
```
- 머리 주석 끝에 한 줄: `# - legal_name_en 은 …(영문 법인명, 푸터 사업자 줄 상호 뒤 괄호). 값은 커밋 직전에 대화로 받는다 (Phase 9 D-03·D-11).`
- 키 줄은 맨 끝에 `legal_name_en: "<값>"   # 영문 법인명 (…)` 꼴. 큰따옴표 필수. 값은 계획·SUMMARY·커밋 메시지에 적지 않는다.
- 12번 점검이 모든 키를 돌므로 새 키도 자동으로 빈 글자·자리표시 검사를 받는다.

### `scripts/check-site.sh` 15번 (`build:` 단독 커밋, D-12)

**고칠 곳 세 군데:**
1. 2행 「열네 가지」 → 「열다섯 가지」, 16행 뒤에 `#   15. …` 줄 추가.
2. 14번 블록 뒤, 마지막 `[ "$errors" -eq 0 ] || fail …` 앞에 `# ── 15. … ──` 블록.

**집계·오류 처리 패턴** (72행, 4번 94~98행):
```bash
problem() { printf 'check-site: %s\n' "$*" >&2; errors=$((errors + 1)); }
raw=$(grep -rlF -e '{%' -e '{{' --include='*.html' "$DEST"); raw_rc=$?
if [ "$raw_rc" -gt 1 ]; then problem "점검 4번 grep이 실패했습니다 (종료 코드 ${raw_rc})"
elif …
```
- 모든 grep·awk·ruby는 `rc=$?`를 받아 2 이상은 「점검 15번 grep이 실패했습니다 (종료 코드 …)」로 센다.

**페이지 순회 패턴** (14번):
```bash
for f in "$DEST"/privacy-policy/20*/index.html …; do
    [ -f "$f" ] || continue
    ar_path=${f#"$DEST"}; ar_path=${ar_path%index.html}
```
- 15번은 `find "$DEST" -name '*.html'` 또는 glob으로 모든 출력 HTML을 돈다(404 등 헤더 없는 파일이 있으면 범위를 계획에서 정함). bash 3.2 호환(연관 배열·mapfile 금지).

**블록 추출**: `.rp-brand` 링크는 `<a class="rp-brand"` 줄부터 `</a>`까지 awk로(=`extract_section` 144~146행의 `index($0,start){f=1} … END{exit !ok}` 꼴 재사용). `.rp-foot-legal`도 `<div class="rp-foot-legal">`부터 다음 `</div>`까지 같은 꼴. 찾지 못하면 1 → problem.

**값 읽기 패턴** (12번, 값은 찍지 않음):
```bash
facts=$(ruby -ryaml -e 'd = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")); …' "$SRC/_data/company.yml"); facts_rc=$?
```
- `legal_name_en` 값을 같은 방식으로 `$SRC/_data/company.yml`에서 읽어 변수에만 둔다. 출력은 Liquid `| escape`를 거치므로 비교값도 HTML escape 형태로 만든다(`&`→`&amp;` 등; ruby `CGI.escapeHTML`은 `'`를 `&#39;`로 바꿔 Liquid escape와 같음 — 계획에서 확인). `grep -qF -- "$v"`로 비교.
- 메시지 예: `"푸터 사업자 줄에 legal_name_en 값이 없습니다: ${path}"`, `"헤더 홈 링크에 RunningPencil이 없습니다: ${path}"`. 값 금지.
- ①은 `aria-label`에도 RunningPencil이 들어가므로(D-13) 속성만으로 통과하지 않게, 태그를 걷어낸 화면 글자에서 찾는다(예: `sed 's/<[^>]*>//g'` 뒤 grep).

**커밋 선례**: `aee69f0`(quick-261202-jr6, 점검 넓힘 + 같은 커밋에 문서 동기화), `2b98f65`. 이번은 D-12대로 스크립트 `build:` 커밋을 사이트 커밋과 분리.

### 문서 (docs 커밋)

「열네 가지/열넷」이 있는 현행 문서(grep 결과, 과거 phase·quick 기록은 고치지 않음):
- `README.md:10`, `CLAUDE.md:143`(Deploy), `.planning/codebase/STRUCTURE.md:41`, `CONCERNS.md:88`, `STACK.md:73`, `ARCHITECTURE.md:15·46`, `CONVENTIONS.md:53`, `TESTING.md:12`
- `.claude/CLAUDE.md:96·154·321·352`는 생성 구간 → 원본 고친 뒤 `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md`. 방침 표(영문 서비스명 행)·Pages/Architecture 헤더·푸터 설명은 두 CLAUDE.md 같은 커밋에서 손으로 동일하게.
- 사실값 키 목록(`trade_name`·…·`store_developer_name`)을 나열한 곳: 두 CLAUDE.md, `CONVENTIONS.md` 「사실값 슬롯」, `STACK.md` `_data/company.yml` 항목 → `legal_name_en` 추가.
- `.planning/baseline/NAMES.md:20` 영문 법인명 행 「들어갈 곳」, `.planning/baseline/DECISIONS.md:25·200~208` U11 상태 — 값 없이 키 이름만.
- 검증: `bash -c 'grep -rn -E "열네 가지|열넷" README.md CLAUDE.md .claude/CLAUDE.md .planning/codebase/'`가 0줄.

## Shared Patterns

- **render-if-present:** `site.data.company.<키>.size > 0`, `or`만, `| escape`, 조사 없음 (footer.html 22~34행).
- **include 공백:** 끝 줄바꿈 없음, `{%-`는 줄 머리 `if`/`endif`만.
- **커밋 분리:** 시각(`style:` 헤더·푸터 로고·CSS·aria-label) / 내용(`feat:` 등 사업자 줄 + yml 키) / 점검(`build:`) / 문서(`docs:`). 값은 커밋 메시지에 없음.
- **점검 메시지:** 키 이름만, `problem`으로 누적, 종료 코드 2 이상은 실패.

## No Analog Found

없음. 두 줄 워드마크 모양 자체는 처음이지만 마크업·CSS 꼴은 기존 `.rp-brand*`를 따른다.

## Metadata

**Search scope:** `_includes/`, `_data/`, `scripts/check-site.sh`, 현행 문서(grep), git `6d8a5a1`
**Pattern extraction date:** 2026-12-05
