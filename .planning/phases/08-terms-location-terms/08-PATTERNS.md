# Phase 8: 이용약관과 위치기반서비스 이용약관 - Pattern Map

**Mapped:** 2026-11-30
**Files analyzed:** 22 (사이트 5, 점검 1, 문서 15, 저장소 밖 검증 도구 1묶음. `CLAUDE.md` 두 사본은 둘로 셈)
**Analogs found:** 22 / 22 (exact 19, role-match 3)

- 아래 analog 경로는 모두 `git ls-files --error-unmatch`로 추적 파일임을 확인했습니다.
- 사업자 값은 적지 않고 `_data/company.yml`의 키 이름으로만 가리킵니다.
- **「복사」** 는 저장소에 있는 코드입니다. **「제안」** 은 저장소에 없는 새 코드나 RESEARCH 안이고, 사용자나 계획이 확정하기 전에는 패턴으로 쓰지 않습니다.
- 발췌 안의 `…`는 줄인 곳입니다. 줄 번호는 2026-11-30 기준이므로 고치기 전에 다시 확인합니다.

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `location-terms/index.html` (신설, 첫 푸시) | 페이지 본문 (legal layout) | transform | `privacy-policy/index.html` | exact |
| `terms/index.html` (전면 재작성, 둘째 푸시) | 페이지 본문 (legal layout) | transform | `privacy-policy/index.html` + `data-deletion/index.html`, 커밋 `54e3bc9` | exact |
| `_includes/footer.html` (첫 푸시, 시각 커밋) | component (공유 include) | transform | 같은 파일 12-17행, 커밋 `0700159` | exact |
| `_includes/css/common.css` (위와 같은 시각 커밋) | config (공통 CSS) | transform | 같은 파일 22-29행, 커밋 `b7e2dcd` | exact |
| `_data/company.yml` (조건부: R-1에서 번호를 받을 때 `phone`만) | config (사실값) | transform | 같은 파일의 `phone` 슬롯(13행) | exact |
| `scripts/check-site.sh` (첫 푸시용 build 커밋) | utility (점검) | batch | 같은 파일 3번·7번·9번 | exact |
| `scripts/check-site.sh` (둘째 푸시용 build 커밋, 위와 같은 파일) | utility (점검) | batch | 같은 파일 6번·9번, 커밋 `28520f6` | exact |
| `.planning/ROADMAP.md` | 계획 문서 | 문서 편집 | 같은 파일. 선례는 `07-02-PLAN.md`의 첫 문서 커밋 | exact |
| `.planning/REQUIREMENTS.md` (조건부, 매핑) | 계획 문서 | 문서 편집 | 같은 파일 85-88행, 208-211행 | exact |
| `.planning/PROJECT.md` | 계획 문서 | 문서 편집 | 같은 파일 112·129행 | exact |
| `.planning/baseline/DECISIONS.md` | 기준 문서 | 문서 편집 | 같은 파일 20-23행, 「### U8」 157행 | exact |
| `.planning/baseline/URLS.md` | 기준 문서 | 문서 편집 | 같은 파일 16·19행 | exact |
| `.planning/baseline/DATA-INVENTORY.md` | 기준 문서 | 문서 편집 | 같은 파일 242행, 「## 확인할 것」 409행 | exact |
| `.planning/codebase/CONVENTIONS.md` | 원본 맵 | 문서 편집 → 생성 | 커밋 `af11288` | exact |
| `.planning/codebase/ARCHITECTURE.md` | 원본 맵 | 문서 편집 → 생성 | 커밋 `af11288` | exact |
| `.planning/codebase/STACK.md` | 원본 맵 | 문서 편집 → 생성 | 커밋 `af11288` | exact |
| `.planning/codebase/STRUCTURE.md` | 원본 맵 | 문서 편집 (생성 대상 아님) | 같은 파일 15-21행, 커밋 `09bf805` | exact |
| `CLAUDE.md` | 프로젝트 지침 | 문서 편집 | 커밋 `890a39b` | exact |
| `.claude/CLAUDE.md` | 프로젝트 지침 | 문서 편집 + 생성 | 커밋 `890a39b` | exact |
| `README.md` (점검 설명, 10행) | 문서 | 문서 편집 | 커밋 `09bf805` | exact |
| `.planning/codebase/TESTING.md` (조건부) | 원본 맵 | 문서 편집 | 같은 파일 12·53·149행 | role-match |
| `08-EVIDENCE.md` (신설) | 증거 기록 | append-only | `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` | role-match |
| 저장소 밖 Phase 8 스크래치 도구 (커밋 안 함) | test | batch / request-response | `07-01-PLAN.md` `<scratch_contract>` (추적됨) | role-match |

점검 스크립트는 두 행이지만 한 파일로 셉니다.

### 고치지 않을 파일

| 파일 | 이유 |
|---|---|
| `privacy-policy/index.html` | analog로 읽기만 합니다. 위치약관 링크는 08.1에서 넣습니다(D-08) |
| `data-deletion/index.html`, `support/index.html` | 문장과 앵커를 맞출 대상이고, 이 단계의 수정 대상이 아닙니다 |
| `_includes/css/legal.css` | 목차와 본문이 기존 허용 요소로 끝납니다. 미뤄 둔 머리 주석도 출력을 바꾸므로 이 단계에 섞지 않습니다 |
| `_layouts/legal.html` | `noindex`와 `updated`를 이미 조건부로 출력합니다(10-12행, 30-32행) |
| `_config.yml` | 공개할 페이지라 `exclude`에 적지 않습니다 |

## Pattern Assignments

### `location-terms/index.html` (페이지 본문, transform) — 첫 푸시, 내용 커밋

**Analog:** `privacy-policy/index.html`. 새 페이지를 만드는 순서는 `.planning/codebase/STRUCTURE.md` 124행에 있습니다.

**Front matter (복사, analog 1-7행):** `noindex` 키는 쓰지 않습니다.
```yaml
---
layout: legal
title: "개인정보처리방침"
description: "…"
eyebrow: "PRIVACY POLICY"
updated: "2026년 11월 30일"
---
```
- 레이아웃이 제목 뒤에 ` - 러닝펜슬`을 붙입니다(`_layouts/legal.html` 8행). 그래서 `title`에는 「위치기반서비스 이용약관」만 씁니다.
- `updated`에는 게시하는 날을 쓰고, `#history`의 날짜와 같게 합니다.

**소개 문단 조건 (복사, analog 8-10행):** `section` 밖 최상위 `<p>`는 하나만 둡니다.
```html
{%- if site.data.company.trade_name.size > 0 %}
                    <p>{{ site.data.company.trade_name | escape }}(이하 "회사")는 …</p>
{%- endif %}
```
- 값 바로 뒤에는 조사를 붙이지 않습니다. 「(이하 "회사")」 뒤의 조사는 괜찮습니다.

**목차와 조항 (복사, analog 12-15행과 34-36행):** 들여쓰기는 `section` 20칸, 그 자식 24칸입니다.
```html
                    <section id="contents">
                        <h2>목차</h2>
                        <ul>
                            <li><a href="#purpose">1. 개인정보의 처리 목적</a></li>
                            …
                        </ul>
                    </section>

                    <section id="purpose">
                        <h2>1. 개인정보의 처리 목적</h2>
                        <p>…</p>
```
- 제목 형식만 「제N조 (제목)」으로 바꿉니다(D-07). 현재 꼴은 `terms/index.html` 10행 `<h2>제1조 (목적)</h2>`입니다.
- 목차의 링크 글은 그 조항의 `h2` 글과 같게 씁니다. 목차 제목에는 조 번호를 붙이지 않고, `ol`도 쓰지 않습니다.
- 본문에서 다른 조를 가리킬 때는 조 번호 대신 앵커 링크를 씁니다.

**위치정보관리책임자 블록 (복사, analog 384-394행):**
```html
{%- if site.data.company.representative.size > 0 %}
                        <ul>
                            <li>위치정보관리책임자: {{ site.data.company.representative | escape }} (대표)</li>
{%- if site.data.company.support_email.size > 0 %}
                            <li>이메일: <a href="mailto:{{ site.data.company.support_email | escape }}">{{ site.data.company.support_email | escape }}</a></li>
{%- endif %}
{%- if site.data.company.phone.size > 0 %}
                            <li>전화: {{ site.data.company.phone | escape }}</li>
{%- endif %}
                        </ul>
{%- endif %}
```

**설명 주석 (복사, analog 449-450행):** 주석은 0열에 두고, 바로 다음 줄을 `{%-`로 시작합니다.
```liquid
{% comment %}보호책임자 = 대표자. 다른 사람을 지정하면 새 키를 더한다{% endcomment %}
{%- if site.data.company.representative.size > 0 %}
```

**사업자 정보 블록 (제안, RESEARCH Pattern 1):** 저장소에 같은 블록은 없습니다.
- 바로 위 책임자 블록의 `ul` 구조와 `_includes/footer.html` 27-29행의 `address` 조건을 합쳐 만듭니다.
- 키는 `trade_name`, `address`, `support_email`, `phone`입니다. 키마다 조건을 따로 둡니다.
- 바깥 조건을 둔다면 `or`로만 잇고 `and`와 섞지 않습니다.
- 줄 머리 「상호: 」와 「주소: 」는 아직 정해지지 않은 원고 낱말입니다. 점검 10번의 grep 문자열과 함께 확정합니다.
- 법정 연락처이므로 상호·주소·연락처가 비면 문서를 게시하지 않습니다. 줄을 숨기는 것만으로는 부족하고, 점검 10번이 푸시를 막아야 합니다.

**맞출 사실 (analog 문장):**

| 조항 | 맞출 곳 |
|---|---|
| 목적 셋, 보유 기간, 확인자료, 파기, 제3자 제공, 통보 | `privacy-policy/index.html` 374-381행 |
| 동의 철회 (지원 이메일 포함) | `data-deletion/index.html` 125-138행. `/data-deletion/#location`과 `#request`로 링크 |
| 본인 확인 | `data-deletion/index.html` 29행 |
| 분쟁 조정 기관 연락처 | `privacy-policy/index.html` 469행. 게시 직전에 기관 누리집에서 다시 확인 |

- 제3자 제공 문장은 그대로 복사하기 전에 R-2(지도 SDK의 위치 전송) 답을 받아야 합니다.
- 보호의무자 문장(analog 382행)은 D-04가 같은 사실로 쓰도록 정한 기준입니다. RESEARCH F8의 나눠 쓰기는 **제안**이므로 R-5에서 사용자에게 확인합니다.
- 철회 순서 1번(위치 권한 끄기)은 수집만 멈춥니다. 저장된 기록이 지워지는 것은 2~4번입니다(`data-deletion/index.html` 129·136행). 일시 중지와 철회를 섞어 쓰지 않습니다.

**변경 이력 (첫 시행본의 글. 지금 자리는 analog 475-483행):**
```html
                    <section id="history">
                        <h2>16. 개인정보처리방침의 변경</h2>
                        <p>이 개인정보처리방침은 2026년 11월 30일부터 시행합니다.</p>
                        <p>개인정보처리방침을 바꿀 때는 바뀌기 전 버전을 보관해 공개하고, 변경 전·후를 비교한 내용을 함께 공개합니다.</p>
                        <ul>
                            <li>2026년 11월 30일 제정·시행</li>
                        </ul>
                    </section>
```
- 문서 이름과 날짜를 바꿔 씁니다. 이력은 「○○ 제정·시행」 한 줄로 시작합니다(D-09).
- 7일/30일 공지(D-10)는 약관 변경 조항에 둡니다. 위치약관에는 변경 이유 공개(RESEARCH F3)도 필요합니다.
- 변경 이력 제목에 조 번호를 붙일지는 계획이 정하고, 판정 도구의 기대값과 맞춥니다.

**제안 (R-5, 사용자 확정 대상):** 조항 목록과 앵커는 RESEARCH 「위치약관 조항 구성안」을 따릅니다. 앵커는 게시한 뒤에 바꿀 수 없습니다.

**표:** 되도록 `ul`이나 `dl`을 씁니다. 표를 쓰면 `figure tabindex="0" aria-label`로 감쌉니다(analog 307-326행). `th`는 줄바꿈되지 않으므로(`_includes/css/legal.css` 38행) `thead`에만 쓰고 375px 화면에서 확인합니다.

---

### `terms/index.html` (페이지 본문, transform) — 둘째 푸시, 내용 커밋

**Analog:** 문서 구조는 위 `location-terms/index.html`과 같은 `privacy-policy/index.html` 발췌를 씁니다(목차, 앵커, 소개 문단 조건, 이력). 재작성 커밋의 범위는 `54e3bc9`를 따릅니다. 이 커밋은 본문 파일 하나만 바꿨습니다.

**유지:** `layout: legal`, `title: "서비스 이용약관"`, `eyebrow: "TERMS OF SERVICE"`와 경로 `/terms/`는 바꾸지 않습니다.

**지우거나 바꿀 줄 (현재 파일):**

| 줄 | 할 일 |
|---|---|
| 4 | `description`에서 출시 범위 밖 기능을 빼고 다시 씀 |
| 6 | `updated`를 게시일로 바꿈 |
| 7 | `noindex: true` 삭제 |
| 11 | 회사 이름이 본문에 직접 적혀 있음. `trade_name` 조건 블록으로 바꿈 |
| 21, 33, 46 | 출시 범위 밖 기능 표현 삭제 |
| 56 | 「홍보 목적」 이용허락과 「비식별」 통계 문장 삭제(D-05) |
| 59-62 | 포인트·굿즈 조항 전체 삭제 |
| 79-81 | 「임시 게시본」 끝 안내 `<footer>` 삭제 |

**링크 (복사 또는 변형):**
- 삭제 안내 링크는 현재 38행의 `<a href="/data-deletion/">데이터 삭제 안내</a>`를 다시 씁니다.
- 처리방침 링크는 현재 71행의 `<a href="/privacy-policy/">개인정보처리방침</a>`을 다시 씁니다.
- 신고는 `/support/#report`로 링크합니다. 신고 방법은 `support/index.html` 19-28행과 맞춥니다.
- 위치약관은 본문에서 `/location-terms/`로 링크합니다. 푸터 링크만으로는 성공 기준 3을 채우지 못합니다.

**지원 이메일을 본문에 직접 보일 때 (복사, `support/index.html` 9·13행. 조건을 닫는 꼴은 `data-deletion/index.html` 18-31행):**
```html
{%- if site.data.company.support_email.size > 0 %}
                        <p><a href="mailto:{{ site.data.company.support_email | escape }}">{{ site.data.company.support_email | escape }}</a></p>
{%- endif %}
```
- `support/index.html`의 조건은 `#contact`와 `#report`를 함께 감쌉니다(9-29행). `support_email`이 비면 `#report` 앵커도 사라집니다. 변형 빌드에서 빈 값을 볼 때 이 점을 감안합니다.
- 프로젝트 방침은 약관에도 지원 이메일을 넣도록 정했습니다. 링크만 둘지, 주소도 보일지는 원고에서 확정하고 점검 11번과 맞춥니다.

**맞출 사실:**
- 코스를 지우는 메뉴와 뱃지가 남는다는 내용: `data-deletion/index.html` 115행
- 회원탈퇴 경로: `data-deletion/index.html` 16행
- 탈퇴한 뒤 남는 공개 코스: `.planning/baseline/DATA-INVENTORY.md` 316행
- 네이버 지도 고지: `privacy-policy/index.html` 297-328행과 대조하고, R-2의 답을 받은 뒤에 씁니다.

운영자가 공개 코스를 지우는 조치(D-06)는 데이터 목록에 먼저 넣은 뒤에 씁니다.

**제안 (사용자 확정 대상):** 조항과 앵커는 RESEARCH 「이용약관 조항 구성안」을 따릅니다. 앵커는 게시한 뒤에 바꿀 수 없습니다.

---

### `_includes/footer.html` + `_includes/css/common.css` (공유 include와 공통 CSS) — 첫 푸시, 시각 커밋

**Analog:** 두 파일의 현재 코드와 다음 커밋 순서입니다.
1. `ebb6b1a`: `/support/` 페이지를 먼저 추가
2. `0700159`: 헤더와 푸터 링크를 따로 추가

푸터 모양만 바꾼 선례는 `b7e2dcd`입니다. Phase 8의 새 링크는 헤더에 넣지 않습니다.

**현재 nav (복사, `_includes/footer.html` 12-17행):**
```html
                <nav class="rp-foot-nav" aria-label="약관 및 지원">
                    <a href="/privacy-policy/">개인정보처리방침</a>
                    <a href="/terms/">이용약관</a>
                    <a href="/data-deletion/">데이터 삭제 안내</a>
                    <a href="/support/">고객 지원</a>
                </nav>
```
- `/terms/` 다음에 `<a href="/location-terms/">위치기반서비스 이용약관</a>`을 넣습니다(D-11). nav 이름은 바꾸지 않습니다.
- include 파일의 들여쓰기를 지키고, 끝에 줄바꿈을 넣지 않습니다.

**현재 CSS (복사, `_includes/css/common.css` 24-26행):**
```css
        .rp-foot-nav { display: flex; flex-wrap: wrap; gap: 4px 24px; font-size: 15px; font-weight: 600; }
        .rp-foot-nav a { display: inline-flex; align-items: center; min-height: 44px; color: #FAFAF7; text-decoration: none; }
        .rp-foot-nav a:hover { text-decoration: underline; }
```
- 모든 링크가 이미 600 굵기입니다. 600이나 700만으로는 구분이 약합니다.
- `.rp-foot-nav a`의 색이 클래스 하나짜리 선택자보다 우선합니다. 강조 색을 쓰려면 `.rp-foot-nav a.<강조 클래스>`처럼 더 구체적인 선택자가 필요합니다.
- 터치 높이 44px과 기존 줄바꿈은 유지합니다.

**제안 (계획 확정 대상, RESEARCH Pattern 2):** 클래스 이름 `rp-foot-key`, 색 `#F2B134`, 굵기 800. 바탕과 이 색의 대비는 RESEARCH에서 7.49:1로 계산했습니다.

**제안 (사용자 확정 대상):** 푸터 포커스 테두리의 색입니다(Phase 5 WR-02, 현재 대비 2.08:1).
- 답을 받기 전에는 규칙을 넣지 않습니다.
- 고치기로 하면 푸터의 모든 링크를 다룹니다. 현재 규칙은 `common.css` 6행의 `:focus-visible { outline: 3px solid #1E5AA8; outline-offset: 3px; }`입니다.

**영향 범위:** 새 위치약관까지 여섯 페이지의 출력이 바뀝니다. 랜딩 1곳과 법적 레이아웃 페이지 5곳입니다. CONTEXT·RESEARCH의 「법적 페이지 다섯 곳」에 랜딩을 더해 확인합니다. D-11은 이 변경을 시각 커밋으로 다룹니다(D-08은 처리방침 본문에 링크를 더하는 경우입니다).

---

### `_data/company.yml` (조건부, R-1)

**Analog:** 같은 파일의 `phone` 슬롯(13행). 번호를 받으면 이 키의 큰따옴표 안만 바꿉니다. 번호를 받지 않기로 하면 이 파일을 바꾸지 않습니다.

**확산 범위:** 번호를 넣으면 다음 본문에도 전화 줄이 나타납니다. 푸터 출력도 바뀝니다.
- `privacy-policy/index.html` 390-392행(위치정보관리책임자)과 457-459행(개인정보 보호책임자)
- `support/index.html` 14-16행

**주의 (R-1에서 함께 물을 것):** 이 변경은 라이브 처리방침의 **본문**도 바꿉니다. D-08은 처리방침에 링크 하나만 더해도 첫 개정으로 봤습니다. 같은 기준을 쓰면 번호를 넣는 것도 처리방침 개정일 수 있습니다. `privacy-policy/index.html`을 직접 고치지 않아도 마찬가지입니다. 번호를 커밋하기 전에 다음을 정합니다.
- 전화번호 추가를 처리방침 개정으로 볼지
- 개정으로 본다면 보관본, 비교, 시행일을 이 단계에서 처리할지, 08.1까지 어떻게 할지
- `support/index.html`의 `updated`를 바꿀지

이 파일의 실제 값은 EVIDENCE, 계획, 커밋 메시지에 적지 않습니다. `phone` 변경은 내용 커밋이고, 푸터 강조 커밋과 섞지 않습니다.

---

### `scripts/check-site.sh` — 첫 푸시용 build 커밋 (batch)

**순서 (제안, RESEARCH 안):** 위치약관 내용 커밋 → 이 build 커밋 → 푸터 시각 커밋. D-12는 build 커밋의 위치를 계획에 맡겼습니다. 다만 내용 커밋보다 앞에 두면 그 커밋의 점검이 페이지가 없어 실패합니다.

**제목 (현재 20-24행):** `EXPECTED_TITLES`에 다음 한 줄을 더합니다.
```text
location-terms/index.html|위치기반서비스 이용약관 - 러닝펜슬
```
- 머리 주석 2행의 「아홉 가지」를 「열 가지」로 고칩니다.
- 5행의 문서 목록과 11행 다음의 10번 설명도 고칩니다.
- 목록의 닫는 작은따옴표는 현재 `support/index.html` 줄 끝에 있습니다. 줄을 더할 때 위치를 맞춥니다.

**링크가 있으면 페이지도 있어야 함 (복사, 7번 127-132행):** 같은 꼴로 `/location-terms/`를 확인합니다. 변수 이름은 따로 씁니다.
```bash
sup_links=$(grep -rlF 'href="/support/' --include='*.html' "$DEST"); sup_rc=$?
if [ "$sup_rc" -gt 1 ]; then
    problem "점검 7번 grep이 실패했습니다 (종료 코드 ${sup_rc})"
elif [ -n "$sup_links" ] && [ ! -f "$DEST/support/index.html" ]; then
    problem "지원 페이지 없이 /support/ 링크가 있습니다: $(printf '%s ' ${sup_links//$DEST/})"
fi
```

**10번 본문 점검 (복사해서 변형, 9번 165-190행):** 있어야 하는 문자열과 없어야 하는 문자열은 종료 코드를 반대로 판정합니다.
```bash
    printf '%s\n' "$pp_body" | grep -qF '위치정보관리책임자: '; pp_rc=$?
    if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 grep이 실패했습니다 (종료 코드 ${pp_rc})"
    elif [ "$pp_rc" -eq 1 ]; then problem '처리방침 본문에 위치정보관리책임자 줄이 없습니다: /privacy-policy/ (D-30)'
    fi
    grep -qF 'name="robots"' "$pp"; pp_rc=$?
    if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 grep이 실패했습니다 (종료 코드 ${pp_rc})"
    elif [ "$pp_rc" -eq 0 ]; then problem '처리방침에 검색 제외(noindex)가 남아 있습니다: /privacy-policy/ (U14)'
    fi
```
- 본문 블록에는 mailto, 위치정보관리책임자, 상호, 주소가 **있어야** 합니다.
- 파일 전체에는 `name="robots"`와 「임시 게시본」이 **없어야** 합니다.
- 푸터에도 mailto, 상호, 주소가 있습니다. 필수 문자열은 본문에서만 찾습니다.
- 본문에 책임자의 mailto가 하나 있으면 사업자 연락처가 빠져도 통과합니다(Phase 7 WR-02와 같은 문제). 사업자 조항의 앵커가 정해지면 그 `section` 안에서 상호·주소·연락처를 확인하는 방법을 권합니다.
- R-1에서 전화번호를 반드시 싣기로 하면 10번에도 「전화: 」를 넣습니다. 이메일만 쓰기로 하면 넣지 않습니다.

**본문 추출 (제안, 새 코드):** 8번과 9번의 awk를 그대로 복사하지 않습니다. 종료 줄을 찾지 못하면 푸터까지 읽고도 성공하기 때문입니다(Phase 7 WR-01). 아래 식은 이번 세션에 작은 입력 두 개로 확인했습니다. 종료 줄이 있으면 0, 없으면 1을 돌려줬습니다.
```bash
lt_body=$(awk '/<div class="rp-doc">/{f=1;next} f && /^                <\/div>$/{ok=1;exit} f{print} END{exit !ok}' "$lt"); lt_rc=$?
[ "$lt_rc" -eq 0 ] || problem "점검 10번 awk가 실패했습니다 (종료 코드 ${lt_rc})"
```

**넣지 않을 것:** 이 커밋에서는 6번의 대상에 `terms/index.html`을 더하지 않고, 11번도 만들지 않습니다. 지금 이용약관이 두 점검에 걸립니다.

---

### `scripts/check-site.sh` — 둘째 푸시용 build 커밋 (batch)

**순서:** 이용약관 재작성 커밋 → 이 build 커밋. 범위는 `28520f6`을 따릅니다. 이 커밋은 점검 스크립트 하나만 바꿨습니다.

**6번 대상 (현재 106행):**
```bash
for f in index.html data-deletion/index.html privacy-policy/index.html; do
```
- 여기에 `terms/index.html`과 `location-terms/index.html`을 더합니다.
- 머리 주석 8행과 구간 주석 96-98행도 고칩니다. 98행의 「약관은 Phase 8이 다시 쓴 뒤 더한다」를 현재 상태에 맞춥니다.
- 낱말을 세는 식과 종료 코드 처리(109-116행)는 바꾸지 않습니다.

**11번 신설:** 10번의 엄격한 본문 추출과 9번의 종료 코드 판정을 다시 씁니다.
- 파일 전체에 `name="robots"`와 「임시 게시본」이 없어야 합니다.
- 본문에 `href="/location-terms/"`가 있어야 합니다. 파일 전체를 보면 푸터 링크 때문에 잘못 통과합니다.
- 머리 주석 2행의 「열 가지」를 「열한 가지」로 고치고 11번 설명을 더합니다.

**순서 함정:** pre-push 훅은 푸시할 커밋의 스크립트가 아니라 **작업 트리의** `$TOP/scripts/check-site.sh`를 실행합니다(`.githooks/pre-push`). 커밋 SHA는 인자로만 넘깁니다. 첫 푸시가 끝나기 전에 작업 트리에 둘째 푸시용 점검을 넣지 않습니다. 로컬 커밋만 해도 첫 푸시가 막힐 수 있습니다.

---

### 문서 (문서 편집) — 사이트 커밋과 분리

**먼저 할 일:** ROADMAP을 D-08에 맞게 고칩니다. 본문에 새로 쓸 사실은 본문보다 먼저 데이터 목록에 넣습니다. 결과를 기록하는 문서는 해당 푸시를 라이브에서 확인한 뒤에 고칩니다.

**둘째 푸시 뒤 마무리 순서 (Phase 7 선례):** 원본 맵 `af11288` → 두 `CLAUDE.md` `890a39b` → PROJECT·STRUCTURE·README `09bf805`. `.planning/PROJECT.md`의 Project·Constraints 구간을 고친다면 생성 원본이므로 `generate-claude-md`보다 먼저 고칩니다.

첫 푸시에서도 페이지, 점검, 푸터 구조가 바뀝니다. 첫 푸시를 확인한 뒤 관련 문서를 먼저 맞추고, 이용약관이 아직 임시본이라는 설명은 유지합니다. 둘째 푸시를 확인한 뒤 나머지를 마무리합니다. 중간 상태를 완료로 적지 않습니다.

| 파일 | 고칠 자리 | 따를 패턴과 주의 |
|---|---|---|
| `.planning/ROADMAP.md` | 406-421행(Phase 8 성공 기준 3, 게이트), 423-434행(08.1 성공 기준과 Notes), 404행(처리방침 링크를 Phase 8에서 넣는다는 Phase 7 메모), 482·488·489행(U6·U7·U8) | 첫 문서 커밋에서 D-08의 범위를 고침. U6·U7·U8은 결과가 나온 뒤에 고침. 404행은 과거 기록이므로 지우지 않고 08.1로 옮겼다는 메모를 덧붙일지 계획이 정함 |
| `.planning/REQUIREMENTS.md` | 85-88행, 208-211행 | 처리방침 링크를 가리키는 요구가 있는지 먼저 확인. 없으면 D-08 때문에 매핑을 바꾸지 않음 |
| `.planning/baseline/DECISIONS.md` | 20-23행, 「### U6-가」(115), 「### U6-나」(126), 「### U7」(141), 「### U8」(157), U1 참고 문장(51) | U8은 Phase 7 확인 줄을 남기고 Phase 8 결과를 덧붙임. U1에는 따로 된 항목이 없고 51행에 「이번에 공개하지 않음」이라고만 있으므로 R-1의 답과 맞춤. 번호는 적지 않음 |
| `.planning/baseline/URLS.md` | 16행(`/terms/`), 19행(`/location-terms/`) | 각각의 라이브 확인 뒤 「현재 상태」를 고침. 경로는 바꾸지 않음 |
| `.planning/baseline/DATA-INVENTORY.md` | 242행(`courses`), 316행(탈퇴 뒤 공개 코스), 「## 확인할 것」(409) | D-06의 사실은 이용약관 커밋 전에 넣음. 문서로 확인한 것과 실제로 해 본 것을 구분. 전체 재기준은 범위 밖 |
| `.planning/codebase/CONVENTIONS.md` | 13행(페이지), 52행(점검), 77·205행(푸터), 82행(원본 HTML), 104-112행 부근(보관·시행일·D-18), 207행(임시 표시) | D-09의 범위와 D-10의 첫 개정 메모를 더함. 새 앵커도 고정 앵커로 기록 |
| `.planning/codebase/ARCHITECTURE.md` | 13행(페이지), 29행(푸터), 31-33행 부근(법적 페이지), 43행(점검), 129행 부근(진입점) | 위치약관 행과 진입점을 더함. 페이지 수를 여섯으로 고침 |
| `.planning/codebase/STACK.md` | 12행(페이지), 73행(점검), 메타 설명의 이용약관 `noindex` | 점검 수와 설명을 스크립트에 맞춤 |
| `.planning/codebase/STRUCTURE.md` | 15-21행(디렉터리), 19행(삭제 안내의 낡은 `noindex`), 60-62행, 82행, 124행, 126행(제목을 확인하는 문서 수) | 위치약관을 더하고 `.planning/phases/07-privacy-policy-rewrite/deferred-items.md`의 항목을 처리. 과거 문서의 상태를 바꿀지는 계획이 정함 |
| `.planning/codebase/TESTING.md` | 12행(점검 수가 「일곱」으로 남음), 42행 부근, 53행(푸터 링크), 149행(확인 경로) | CONTEXT 목록에 없는 파일. 이 단계가 바꾸는 사실만 고칠지 계획이 정함 |
| `.planning/PROJECT.md` | 112행(`noindex`), 114행(임시 게시본), 115행(위치약관), 129행(보관), Key Decisions 표 끝 | D-05·D-07~D-11을 기존 표 형식으로 더함. 71행의 「정적 4페이지」는 이미 낡음 |
| `README.md` | 10행(점검 설명) | 점검 수와 범위만 고침. `09bf805`를 따름 |

`CONCERNS.md` 37·52·116행에도 낡은 법적 페이지 설명이 있습니다. 이번 문서 범위 밖이므로, 고치려면 계획에서 범위를 정합니다.

**두 `CLAUDE.md`:** Analog는 커밋 `890a39b`입니다. 이 커밋에서 두 파일을 함께 고쳤습니다.
- 방침 표와 작업 규칙은 두 파일에서 똑같이 고칩니다. D-18 문장은 루트 31행, `.claude/CLAUDE.md` 27행에 있습니다.
- 루트에서는 Pages 표(53-56행), 공통 푸터(63행), 레이아웃 설명(67행), 푸터 설명(121행), Deploy(141행)를 함께 확인합니다. 지원 이메일과 이용약관 상태를 적은 다른 문장도 찾습니다.
- `.claude/CLAUDE.md`의 생성 구간은 직접 고치지 않습니다. 원본을 고친 뒤 실행합니다.

```bash
bash -c 'node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md'
```
- 실행한 뒤 두 방침 구간이 같은지, `skills`·`workflow`·`profile` 구간이 바뀌지 않았는지 diff로 확인합니다.

---

### `08-EVIDENCE.md`와 저장소 밖 검증 도구 (test, batch / request-response)

**Analog (모두 추적됨):**

| 쓸 것 | 출처 |
|---|---|
| 스크래치 경로, 함수, 도구 사양 | `.planning/phases/07-privacy-policy-rewrite/07-01-PLAN.md` `<scratch_contract>` 98-133행 |
| `lib.sh` 함수 | 같은 파일 100-105행 |
| Playwright 사양 | 같은 파일 106-107행 |
| 출력 판정 사양 | 같은 파일 108-130행 |
| 원고를 커밋하지 않고 후보 만들기 | 같은 파일 131행 |
| 라이브 실패 때 되돌리기 | 같은 파일 136행부터 `<rollback_procedure>` |
| 가짜 값 빌드 여섯 가지 | `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` `## 07-09 변형` |
| 구간 이름과 OK/FAIL 기록 | 같은 `07-EVIDENCE.md` |

**경로 (복사, 접미사만 `-p8-scratch`로 변경):**
```bash
W="$(cd "$(git rev-parse --path-format=absolute --git-common-dir)/.." && pwd -P)-p8-scratch"
```
- Phase 6·7의 스크래치는 읽어서 복사만 합니다. 추적되지 않는 실행 파일은 analog로 쓰지 않습니다. 스크래치가 없으면 07-01의 사양으로 다시 만듭니다.
- Playwright 1.59.1은 CONTEXT에 적힌 Phase 6 승인 사본을 복사합니다. 사본이 없으면 설치하지 말고 사용자에게 묻습니다.
- 임시 ref는 `refs/p8-scratch/*` 아래에 두고 푸시하지 않습니다.
- EVIDENCE에는 로컬 절대 경로와 사업자 값을 적지 않습니다.

**Phase 7에서 바꿀 것:**

| 항목 | Phase 7 | Phase 8 |
|---|---|---|
| 대상 | 처리방침 한 문서 | 위치약관과 이용약관. 문서마다 id·제목·필수 낱말을 따로 둠 |
| id | 17개 고정 | 사용자가 승인한 문서별 목록과 순서 |
| `h2` | `1. `~`16. ` | 목차는 「목차」, 조항은 `제N조 (`. 이력 제목은 확정한 원고를 따름 |
| 목차 | 링크 16개, 대상 id 확인 | 문서별 링크 수와 대상 id. **링크 글과 `h2` 글도 비교** |
| 제목과 h1 | 처리방침 | 각 front matter와 레이아웃 출력 |
| 필수 낱말 | 처리방침 요구사항 | 법정 항목, 권리, 시행일과 이력, 공개 코스, 신고, 지도 출처. R-1~R-6의 답을 반영 |
| 금지 낱말 | U10 낱말, 임시 표시, 자리표시 값 | 같은 검사를 두 문서에 적용. 게시할 원고에 게이트·날짜 표식이 남으면 실패 |
| 표 | 초안·최종 판정에서 표 3개 이상 | 표가 없어도 통과. 표가 있으면 모두 `figure` 속성 확인 |
| 원본의 사실값 참조 | `site.data.company.` 5개 이상 | 문서별 최솟값을 정하고, 원본에 실제 값이 없는지 확인 |
| 화면 | 처리방침 | 두 문서, 여섯 페이지 푸터, 강조, 375px 줄바꿈, 키보드 포커스 |

- 처리방침의 `#location`은 본문 구간이지만 이용약관의 `#location`은 위치약관을 안내하는 구간입니다. Phase 7의 D-30 검사를 이용약관의 `#location`에 그대로 쓰지 않습니다.
- 도구는 기준 출력이나 규칙 위반 시험에서 FAIL, 올바른 시험 원고에서 PASS를 내야 합니다. 위치약관은 기준 커밋에 없으므로 파일이 없을 때의 실패도 확인합니다.

**BIZ-07 변형 빌드:** 값이 바뀌면 동작하지 않는 `sed` 한 줄보다, Phase 7처럼 가짜 YAML 파일 전체로 `variant`를 실행합니다. `phone`에 값이 생긴 뒤에도 쓸 수 있습니다.
- `full`, `nophone`, `noemail`, `norep`, `empty`, `escape`를 다시 씁니다. `noname`과 `noaddress`를 더합니다.
- `escape`에서는 `representative`뿐 아니라 새로 쓰는 `trade_name`과 `address`도 확인합니다.
- 위치약관에는 전화 줄이 책임자와 사업자 정보 두 곳에 있을 수 있습니다. 각 `section` 안에서 따로 셉니다.
- 상호·주소·책임자·이메일을 비운 빌드는 **빌드되지만 점검 10번에서는 실패해야** 합니다. `phone`만 비운 빌드는 R-1의 답에 맞게 판정합니다.
- 빈 `_data`와 이스케이프 시험은 `_data/company.yml`이 바뀐 시험 커밋으로도 점검합니다. `variant`의 빌드 성공만으로는 pre-push가 막는지 알 수 없습니다.

## Shared Patterns

### 사실값과 이스케이프
**Source:** `_includes/footer.html` 27-34행, `privacy-policy/index.html` 384-394행
**Apply to:** 두 약관
```liquid
                {%- if site.data.company.address.size > 0 %}
                <p>주소 {{ site.data.company.address | escape }}</p>
                {%- endif %}
```
- 위는 푸터 27-29행 발췌입니다. 약관 본문에서는 조건을 0열에 두고 책임자 블록의 들여쓰기를 따릅니다.
- 값이 있는지는 `.size > 0`으로 확인합니다. 출력과 `mailto:` 속성에는 모두 `| escape`를 붙입니다.

### 법적 본문
**Source:** `_includes/css/legal.css` 1-4행, `.planning/codebase/CONVENTIONS.md` 「법적 본문 작성 규칙」
**Apply to:** 두 약관
- 클래스와 `style`을 쓰지 않습니다. `section`의 첫 자식은 `h2`입니다.
- 맨 앞 소개 문단만 `section` 밖에 둘 수 있습니다.
- 내용은 HTML로 쓰고, 앵커는 `section`에 둡니다.

### 점검 오류 처리
**Source:** `scripts/check-site.sh` 164-190행
**Apply to:** 10번과 11번, 스크래치 판정 도구
- grep의 종료 코드는 0(찾음), 1(못 찾음), 2 이상(오류)을 구분합니다.
- 본문의 필수 항목은 본문에서만, `name="robots"`와 「임시 게시본」은 파일 전체에서 찾습니다.
- macOS bash 3.2에서 돌아야 합니다. 연관 배열과 `mapfile`을 쓰지 않습니다. PLAN의 명령은 `bash -c`나 bash 스크립트로 실행하고, 변수는 따옴표로 감쌉니다.

### 커밋과 푸시
**Source:** `54e3bc9`(내용), `28520f6`(점검), `ebb6b1a` → `0700159`(페이지 다음 링크)
**Apply to:** 모든 사이트 커밋

| 푸시 | 커밋 순서 | 끝난 뒤 |
|---|---|---|
| 첫 푸시 | 위치약관(내용) → 첫 점검(build, 위치는 제안) → 푸터(시각) | 여섯 페이지의 200·제목과 푸터 확인. 사용자가 앱 세션에 주소 전달 |
| 둘째 푸시 | 이용약관(내용) → 둘째 점검(build) | 여섯 페이지의 200·제목, 본문 링크, `noindex`와 임시 표시 확인 |

- 원고 승인과 푸시 승인은 따로 받습니다. 푸시는 승인받은 SHA만 `"${FULL}:refs/heads/main"` 꼴로 합니다.
- 푸시 범위에 있는 문서 커밋도 승인할 때 함께 보입니다.
- R-1에서 `phone`을 바꾸기로 하면 위 표에 별도 내용 커밋을 넣습니다. 순서는 처리방침 개정 처리를 정한 뒤 확정합니다.
- 두 점검 커밋을 합치지 않습니다. 둘째 점검은 첫 푸시가 끝난 뒤에 만듭니다.

## No Analog Found

모든 파일에 analog가 있습니다. 다만 아래 내용에는 복사할 저장소 코드가 없습니다.

| 내용 | 따를 것 |
|---|---|
| 위치약관의 법정 조항과 문장 | RESEARCH의 법령 원문, R-1~R-6의 사용자 답, 데이터 목록 |
| 공개 코스 이용허락과 운영자 삭제 | D-05·D-06과 데이터 목록 |
| 푸터의 두 링크 강조와 포커스 색 | D-11, RESEARCH Pattern 2, WR-02에 대한 사용자 답 |
| 약관을 개정할 때의 보관본과 비교 화면 | 이번 약관 게시에는 만들지 않음. 처리방침 개정 여부는 위 `_data/company.yml` 주의를 따름 |

## Metadata

**Analog search scope:** 사이트의 추적 파일, `.githooks/`, `scripts/`, `.planning/baseline/`, `.planning/codebase/`, Phase 5·7 기록과 관련 커밋
**Files scanned:** 약 30
**Pattern extraction date:** 2026-11-30
**Project skills:** 없음
