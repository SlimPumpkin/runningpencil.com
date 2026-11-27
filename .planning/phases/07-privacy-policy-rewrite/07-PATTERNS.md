# Phase 7: 개인정보처리방침 재작성 - Pattern Map

**Mapped:** 2026-11-27
**Files analyzed:** 11 (사이트 2, 점검 1, 문서 8)
**Analogs found:** 11 / 11

모든 경로는 `git ls-files`로 추적 파일임을 확인했습니다. 사업자 값은 적지 않고 `_data/company.yml` 키 이름으로만 가리킵니다.

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `privacy-policy/index.html` (전면 재작성) | 페이지 본문 (legal layout) | transform (front matter + Liquid → 정적 HTML) | `data-deletion/index.html` (Phase 6 재작성, 커밋 `e9d9443`) | exact |
| `scripts/check-site.sh` (6번 범위 확대, 9번 추가, 별도 build 커밋) | 점검 스크립트 | batch (빌드 출력 grep) | 같은 파일 6번(95-116행)·8번(133-158행), 커밋 `45f1958` | exact |
| `_includes/css/legal.css` (조건부: 목차 마크업에 최상위 `ul` 허용 안을 고를 때만) | config/CSS | transform | 같은 파일 1-4행 머리 주석 | exact |
| `.planning/baseline/DATA-INVENTORY.md` | 기준 문서 | 문서 편집 | 같은 파일 「### prod 전제 (Phase 6 D-42)」 338행, 「## B.」 198행 | exact |
| `.planning/baseline/DECISIONS.md` | 기준 문서 | 문서 편집 | 같은 파일 「한눈에 보기」 표 U3(18)·U5(19)·U7(22)·P1(28), N1·N4·N5·N6(209-214) | exact |
| `.planning/ROADMAP.md` | 계획 문서 | 문서 편집 (첫 문서 작업) | 같은 파일 Phase 7 「External gates」 358행, Phase 6 줄 341행 | exact |
| `CLAUDE.md` / `.claude/CLAUDE.md` (방침 표·Pages 표) | 프로젝트 지침 | 문서 편집 (두 사본 같은 커밋) | 커밋 `f58fb62` (Phase 6 삭제 안내 반영) | exact |
| `.planning/codebase/CONVENTIONS.md` | 원본 맵 | 문서 편집 → `generate-claude-md` | 같은 파일 52행(점검 목록)·79-84행(법적 본문 규칙) | exact |
| `.planning/PROJECT.md` | 계획 문서 | 문서 편집 | 같은 파일 「## Key Decisions」 95행 | exact |
| `07-EVIDENCE.md` (새 파일, 단계 기록) | 증거 기록 | append-only 로그 | `.planning/phases/06-data-deletion-rewrite/06-EVIDENCE.md` | exact |
| 스크래치 `lib.sh`·`pw/p7-privacy.mjs` (저장소 밖, 커밋 안 함) | 검증 도구 | request-response (Playwright) | `06-01-PLAN.md` `<scratch_contract>` 88-101행 | exact |

## Pattern Assignments

### `privacy-policy/index.html` (페이지 본문, transform)

**Analog:** `data-deletion/index.html`

**Front matter** (analog 1-8행). 처리방침은 `noindex: true`를 지우고(U14), `heading`은 필요할 때만:
```yaml
---
layout: legal
title: "데이터 삭제 안내"
description: "러닝펜슬 계정과 데이터를 지우는 방법, …"
eyebrow: "DATA DELETION"
heading: "러닝펜슬 계정·데이터 삭제 안내"
updated: "2026년 11월 27일"
---
```
- 현재 처리방침 1-8행: `title: "개인정보처리방침"`(고정, `EXPECTED_TITLES`), `eyebrow: "PRIVACY POLICY"`, `updated: "2026년 10월 31일"`, `noindex: true`. `title`은 바꾸지 않는다.
- `noindex`·`updated`는 `_layouts/legal.html` 10-12행·30-32행이 값이 있을 때만 출력하므로 front matter만 고치면 된다. 시행일(D-19)은 `updated`에 커밋 직전 값.

**소개 문단 + render-if-present** (analog 9-11행). `{%-`는 if/endif에만, 0열:
```html
{%- if site.data.company.store_developer_name.size > 0 %}
                    <p>러닝펜슬(개발자 {{ site.data.company.store_developer_name | escape }}) 앱의 …</p>
{%- endif %}
```
처리방침 서문은 `trade_name`을 쓰되 값 바로 뒤에 조사를 붙이지 않는다(RESEARCH 조항 구성안 서문 행은 「{{trade_name}}(이하 "회사")은」 꼴이므로 괄호 뒤 조사는 허용, 값 직후 조사는 금지).

**조항 + 앵커 + 조건 감싸기** (analog 13-32행): `section id` → 첫 자식 `h2` → `h3`/`p`/`ul`. mailto 출력:
```html
                    <section id="request">
                        <h2>삭제 요청 방법</h2>
…
{%- if site.data.company.support_email.size > 0 %}
                        <p><a href="mailto:{{ site.data.company.support_email | escape }}">{{ site.data.company.support_email | escape }}</a></p>
{%- endif %}
                    </section>
```
- 들여쓰기: 본문 최상위 20칸, section 자식 24칸, 표 내부는 4칸씩 더 (analog 그대로).
- 앵커는 RESEARCH 「조항 구성안」 표(`contents`·`purpose`·`items`·`providers`·`children`·`retention`·`destruction`·`third-party`·`processors`·`transfer`·`location`·`security`·`auto-collection`·`rights`·`officer`·`history`).
- 삭제 안내로 가는 링크 대상: `/data-deletion/#request`, `/data-deletion/#location` (analog의 section id).

**표** (analog 60-80행):
```html
                        <figure tabindex="0" aria-label="탈퇴 뒤 남는 데이터">
                            <table>
                                <thead>
                                    <tr>
                                        <th>데이터</th>
                                        …
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>공개한 코스</td>
```
- 행 머리도 `td`로 쓴다(`legal.css` 39행 `.rp-doc th { white-space: nowrap; }`, IN-01). 처리 위탁·국외 이전·제공자별 수신 항목(PRIV-10) 표에 모두 적용.

**보호책임자 조항:** RESEARCH 「Code Examples / 보호책임자 줄」(582-601행)을 그대로 쓴다. `representative`·`support_email`·`phone` 각각 `.size > 0`, 「{{ … | escape }} (대표)」처럼 구두점으로 끊음. 출력 확인 대상은 `footer.html` 32-33행의 이메일·전화 순서·모양과 맞춘다.

**목차 (D-21):** RESEARCH Pattern 1(462-466행) — `section id="contents"` > `h2` > `ul` > `li` > `a href="#…"`. CSS 변경 없음. `ol` 금지(번호 이중).

**지울 것:** 현재 파일 끝 `<footer>` 「본 방침은 임시 게시본이며…」, 「굿즈 배송」 문장(5조), 포인트·코스북·배송지 전부.

---

### `scripts/check-site.sh` (점검, batch) — 별도 `build:` 커밋, 재작성 라이브 확인 뒤

**Analog:** 같은 파일 6번·8번, Phase 6 커밋 `45f1958`

**6번 범위 확대** (105행): `for f in index.html data-deletion/index.html; do` → `privacy-policy/index.html` 추가. 97행 주석 「처리방침·약관은 Phase 7·8이 다시 쓴 뒤 더한다」와 머리 주석 8행도 함께 고친다.

**9번 신설은 8번(133-158행) 구조를 복사:**
```bash
dd="$DEST/data-deletion/index.html"
if [ -f "$dd" ]; then
    # 본문 블록: <div class="rp-doc"> 다음 줄부터 16칸 들여쓴 </div> 한 줄 앞까지
    dd_body=$(awk '/<div class="rp-doc">/{f=1;next} f && /^                <\/div>$/{exit} f' "$dd"); dd_rc=$?
    [ "$dd_rc" -eq 0 ] || problem "점검 8번 awk가 실패했습니다 (종료 코드 ${dd_rc})"
    printf '%s\n' "$dd_body" | grep -qF 'href="mailto:'; dd_rc=$?
    if [ "$dd_rc" -gt 1 ]; then problem "점검 8번 grep이 실패했습니다 (종료 코드 ${dd_rc})"
    elif [ "$dd_rc" -eq 1 ]; then problem '삭제 안내 본문에 지원 이메일 경로(mailto)가 없습니다: /data-deletion/ (D-20)'
    fi
    grep -qF 'name="robots"' "$dd"; dd_rc=$?
    …
    grep -qF '임시 게시본' "$dd"; dd_rc=$?
    …
fi
```
- 변수 접두사를 `pp`로 바꾼다. 본문 블록에서 mailto, 보호책임자 문구(예: 「개인정보 보호책임자: 」), 파일 전체에서 `name="robots"`·`임시 게시본` 부재. 푸터에 mailto가 있으므로 반드시 본문 블록만 본다(134행 주석).
- grep 종료 코드 2 이상은 실패(6·7·8번 공통 규칙). bash 3.2 호환(13행). 머리 주석 2행 「여덟 가지」 → 「아홉 가지」, 3-10행 목록에 9번 줄 추가.

---

### `_includes/css/legal.css` (조건부)

RESEARCH 권고안(목차를 `section`으로)이면 **고치지 않는다**. 최상위 `ul` 안을 고르면 1-4행 머리 주석과 함께 Phase 6이 미룬 「소개 문단」 줄(CONVENTIONS 84행)을 더하고, 레이아웃 네 페이지 출력이 바뀌므로 내용 커밋과 분리한다.

---

### 문서 편집 (D-29) — 사이트 커밋과 분리, 순서: ROADMAP → 데이터 목록·결정 목록 → (사이트) → CLAUDE·CONVENTIONS·PROJECT

| 파일 | 고칠 자리 | 패턴 |
|---|---|---|
| `.planning/ROADMAP.md` | 358행 Phase 7 External gates 줄, External Gates 표 U3·U5·U7 행, 새 「Phase 7 앱 작업 묶음 (D-07 ①②③)」 행 | 341행 Phase 6 줄 문체(「…한 뒤에 커밋합니다」) |
| `DATA-INVENTORY.md` | 「## B.」(198), 「### prod 전제 (Phase 6 D-42)」(338)에 D-11 한 줄, 「## 확인할 것」(358), 안전성 확보 조치 새 구간, 「## 재확인 규칙」 기준 커밋 | Phase 6 「06-02 목록 정정」(06-EVIDENCE 178행) |
| `DECISIONS.md` | 18·19·22·28행 상태 열, 209-214행 N1·N4·N5·N6 | 「결정됨 (날짜, 요지)」 꼴 |
| `CLAUDE.md` + `.claude/CLAUDE.md` | 방침 표의 지원 이메일·포인트 제거·noindex 행 「현재 상태」, Pages 표 `privacy-policy/index.html` 행(51행), Deploy 절 점검 목록 | 커밋 `f58fb62` (`git show f58fb62`로 diff 모양 확인) |
| `CONVENTIONS.md` | 52행 점검 목록(9번), 79-84행(목차 결정 반영 시) | 수정 뒤 `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md` |
| `PROJECT.md` | 95행 Key Decisions | 기존 표 행 형식 |

---

### `07-EVIDENCE.md` + 스크래치 도구

**Analog:** `06-EVIDENCE.md`(계획별 `## 06-NN …` 머리), `06-01-PLAN.md` 72-101행(「모든 task에 적용하는 규칙」, 값 누출 점검 `vals`, `<scratch_contract>`).
- 스크래치 경로 식은 Phase 6 식에서 `-p6-scratch` → `-p7-scratch`. Phase 6 스크래치는 읽기만.
- Playwright `p7-privacy.mjs`는 `p6-deletion.mjs` 사양(97행)을 복사: Chromium·WebKit × 375·1280, title/h1/`meta[name=robots]` 0개, `.rp-doc > section[id]` 집합, 앵커별 위 끝 0±2px(`ok`/`ok-end`), figure의 `tabindex`·`aria-label` 수, `table` display≠block, overflow, 콘솔 error. 본문 값은 찍지 않는다.

## Shared Patterns

### render-if-present + escape
**Source:** `_includes/footer.html` 21-33행, `support/index.html` 9행
```liquid
{%- if site.data.company.support_email.size > 0 or site.data.company.phone.size > 0 %}
{%- if site.data.company.support_email.size > 0 %}<span>이메일 <a href="mailto:{{ site.data.company.support_email | escape }}">{{ site.data.company.support_email | escape }}</a></span>{% endif %}
```
**Apply to:** 처리방침의 모든 사실값(`trade_name`, `representative`, `support_email`, `phone`). `or`만, `and`와 섞지 않음.

### 본문 블록 추출
**Source:** `scripts/check-site.sh` 140행 awk. 점검 9번과 스크래치 grep 검증 모두 이 식(RESEARCH 608-611행)으로 푸터를 뺀다.

### 커밋 순서
**Source:** Phase 6 커밋 `e9d9443`(feat 내용) → 라이브 확인 → `45f1958`(build 점검) → `f58fb62`(docs CLAUDE). 푸시는 SHA마다 사용자 승인, `"${FULL}:refs/heads/main"` 꼴.

## No Analog Found

없음. 다만 처리방침 고유 조항(국외 이전 다섯 항목 표, 안전성 확보 조치, 자동 수집 장치)의 **내용**은 코드 analog가 아니라 RESEARCH 「조항 구성안」·「처리 근거 제안 표」·「D-27 확인 목록 초안」과 재기준한 데이터 목록을 따른다.

## Metadata

**Analog search scope:** 사이트 루트 추적 파일 전체, `scripts/`, `_includes/`, `_layouts/`, `.planning/phases/06-data-deletion-rewrite/`, `.planning/baseline/`
**Files scanned:** 약 20
**Pattern extraction date:** 2026-11-27
