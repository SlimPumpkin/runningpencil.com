---
phase: 07-privacy-policy-rewrite
reviewed: 2026-11-30T03:45:27Z
depth: standard
files_reviewed: 6
files_reviewed_list:
  - .claude/CLAUDE.md
  - CLAUDE.md
  - data-deletion/index.html
  - privacy-policy/index.html
  - README.md
  - scripts/check-site.sh
findings:
  critical: 0
  warning: 7
  info: 3
  total: 10
  necessity: 1
status: issues_found
---

# Phase 7: Code Review Report

**Reviewed:** 2026-11-30T03:45:27Z
**Depth:** standard
**Files Reviewed:** 6
**Status:** issues_found

## Summary

리뷰 범위는 `diff_base` 이후 Phase 7에서 바뀐 파일 6개입니다. 처리방침 재작성(`privacy-policy/index.html`), 삭제 안내 보정(`data-deletion/index.html`, D-35), 푸시 전 점검 6번 확장과 9번 추가(`scripts/check-site.sh`), 문서 갱신(`CLAUDE.md`, `.claude/CLAUDE.md`, `README.md`)이 들어 있습니다.

직접 확인한 내용:

- 작업 트리(= HEAD)로 `scripts/check-site.sh`를 돌리면 통과합니다 (Jekyll 3.10.0).
- 처리방침 목차 16줄의 링크 글이 각 조항의 `h2` 글과 모두 같습니다. `section id`는 17개이고, 본문 안 `href="#…"`가 가리키는 앵커는 모두 있습니다.
- 표 `figure` 4개에 모두 `tabindex="0"`과 `aria-label`이 있습니다. 템플릿 출력은 모두 `| escape`를 거칩니다.
- 루트 `CLAUDE.md`와 `.claude/CLAUDE.md`의 방침 구간은 내용이 같습니다. 비교 결과의 차이는 `.claude/CLAUDE.md`에 있는 GSD 구간 표식 줄 하나뿐입니다.
- 임시 사본에서 `generate-claude-md`를 다시 돌린 결과가 커밋된 `.claude/CLAUDE.md`와 바이트 단위로 같습니다.
- 처리방침 근거 조항(개인정보 보호법 제15조제1항제1·2·4·6호, 제28조의8제1항제3호 가목)의 호 번호는 조문 내용과 맞습니다.
- 임시 사본에서 `_data/company.yml` 키를 하나씩 비우고 빌드해 보았습니다. 대상 키는 `representative`, `support_email`, `trade_name`입니다. 결과는 WR-04와 WR-05에 적었습니다.

주요 우려:

1. 점검 9번은 Phase 6 점검 8번의 블록을 그대로 복사했습니다. 그래서 06-REVIEW WR-01(fail-open)과 WR-02(검사 범위가 넓음)가 9번에도 그대로 있습니다. 06-REVIEW WR-01~WR-04는 아직 `open`이고 이번 단계에서 고치지 않았습니다. 이 리뷰는 그 네 건을 다시 세지 않고, 9번에 새로 생긴 같은 꼴의 결함만 셉니다.
2. 처리방침에서 LINE 이메일은 「지금 받지 않음」입니다. 그런데 같은 단계에서 고친 삭제 안내 `#line`은 아직 「이메일을 받습니다」라고 씁니다. 두 문서는 모두 라이브입니다.
3. 이번 단계에서 「법적 문서를 개정하면 현행본을 보관한다」는 규칙을 `CLAUDE.md`에 넣었습니다. 그런데 같은 단계에서 라이브 삭제 안내(2026-11-27판)를 보관 없이 고쳤습니다. 규칙의 적용 범위와 실제 처리가 어긋납니다.

Critical에 해당하는 보안 결함이나 데이터 손실 경로는 찾지 못했습니다.

## Narrative Findings (AI reviewer)

## Warnings

### WR-01: 점검 9번 본문 추출이 종료 줄을 못 찾으면 푸터까지 읽어 거짓 통과함 (06 WR-01과 같은 결함을 복사)

**File:** `scripts/check-site.sh:168-169`
**Issue:**
168행의 awk는 16칸 들여쓴 `</div>` 한 줄을 만나야 멈춥니다. 이 줄을 못 만나면 파일 끝까지 출력하고 종료 코드 0을 돌려줍니다. 169행은 종료 코드만 보므로 이 경우를 실패로 세지 않습니다. 그러면 `pp_body`에 공유 푸터의 `mailto:`가 들어갑니다. 결국 162행 주석이 막겠다고 적은 「푸터 때문에 거짓 통과」가 그대로 일어납니다.

재현: 실제 빌드 출력에서 본문 블록의 `href="mailto:`를 모두 지웠습니다. 그리고 `</div>` 들여쓰기를 12칸으로 바꿨습니다. 168행과 같은 awk를 돌리면 종료 코드는 0이고, 추출 결과에 `href="mailto:`가 1건(푸터) 남았습니다. 170행 검사는 이 상태를 통과시킵니다.

이 블록(141–142행과 168–169행)은 8번과 9번에 두 벌 있습니다. 한쪽만 고치면 다른 쪽이 남습니다.
**Fix:** 추출을 함수 하나로 모으고, 종료 줄을 못 보면 0이 아닌 코드로 끝냅니다 (bash 3.2 호환).
```bash
# 본문 블록(.rp-doc)만 뽑는다. 시작·종료 줄을 못 찾으면 3으로 끝낸다.
extract_doc_body() {
    awk '/<div class="rp-doc">/{f=1;next} f && /^[[:space:]]*<\/div>[[:space:]]*\r?$/{done=1;exit} f{print} END{if(!f||!done) exit 3}' "$1"
}
pp_body=$(extract_doc_body "$pp"); pp_rc=$?
[ "$pp_rc" -eq 0 ] || problem "점검 9번 본문 블록을 찾지 못했습니다 (종료 코드 ${pp_rc}): /privacy-policy/"
```
8번(141행)도 같은 함수를 쓰게 바꿉니다. D-04 허용 요소에 `div`가 없으므로, 들여쓰기를 느슨하게 맞춰도 본문 중간에서 끊기지 않습니다.

### WR-02: 점검 9번은 보호책임자 연락처가 아니라 본문 아무 곳의 mailto·문구로 통과함

**File:** `scripts/check-site.sh:170-181`, `privacy-policy/index.html:384`, `privacy-policy/index.html:436`, `privacy-policy/index.html:451`
**Issue:**
지금 빌드의 본문 블록에는 `href="mailto:`가 3건 있습니다. `#location`(384행), `#rights`(436행), `#officer`(451행)에 하나씩입니다. 파일 전체로 세면 푸터를 더해 4건입니다. 170행 검사는 이 가운데 1건만 있어도 통과합니다.

개인정보 보호법 제30조와 BIZ-06이 요구하는 것은 보호책임자의 연락처입니다. 그런데 `#officer`의 이메일 줄(450–452행)이 지워지거나 조건이 잘못 바뀌어도, `#rights`나 `#location`의 mailto가 남아 있으면 푸시가 그대로 나갑니다. 174행과 178행의 문구 검사도 본문 전체를 봅니다. 그래서 각 줄이 있어야 할 조항(`#officer`, `#location`) 안에 있는지는 확인하지 못합니다.
**Fix:** 조항 단위로 잘라서 봅니다.
```bash
# <section id="$2">부터 첫 </section>까지
section_of() { printf '%s\n' "$1" | awk -v id="$2" '$0 ~ "<section id=\""id"\">"{f=1} f{print} f && /<\/section>/{exit}'; }
pp_officer=$(section_of "$pp_body" officer)
printf '%s\n' "$pp_officer" | grep -qF 'href="mailto:' || problem '처리방침 #officer에 지원 이메일 경로(mailto)가 없습니다 (BIZ-06)'
printf '%s\n' "$pp_officer" | grep -qF '개인정보 보호책임자: ' || problem '처리방침 #officer에 보호책임자 줄이 없습니다 (PRIV-07)'
section_of "$pp_body" location | grep -qF '위치정보관리책임자: ' || problem '처리방침 #location에 위치정보관리책임자 줄이 없습니다 (D-30)'
```
(위 예시는 짧게 줄인 것입니다. 실제로는 기존 블록처럼 grep 종료 코드 2 이상을 실패로 셉니다.)

### WR-03: 처리방침 고정 앵커 17개(D-22)를 점검하지 않음

**File:** `scripts/check-site.sh:161-190`, `privacy-policy/index.html:12-471`
**Issue:**
`CLAUDE.md`(작업 규칙, Pages 표)와 D-22는 처리방침 앵커 17개를 「콘솔과 영문판이 쓰므로 바꾸지 않는다」고 정했습니다. 앵커는 `#contents`부터 `#history`까지입니다. 그런데 점검 9번은 mailto, 두 책임자 줄, noindex, 임시 표시만 봅니다. `section id` 하나를 바꾸거나 지워도 빌드와 모든 점검이 통과합니다. 그러면 콘솔에 등록한 URL은 페이지 맨 위로 열립니다. 목차 링크도 조용히 끊깁니다.

06-REVIEW WR-03은 삭제 안내 앵커에 대해 같은 지적을 했고, 아직 `open`입니다. 이번에 처리방침용 게이트를 새로 만들었는데, 같은 불변식을 이번에도 잠그지 않았습니다.
**Fix:** 9번 블록 안에 앵커 검사를 더합니다 (배열 없이).
```bash
for a in contents purpose items providers children retention destruction third-party processors transfer location security auto-collection rights officer remedies history; do
    grep -qF "<section id=\"${a}\">" "$pp"; pp_rc=$?
    if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 grep이 실패했습니다 (종료 코드 ${pp_rc})"
    elif [ "$pp_rc" -eq 1 ]; then problem "처리방침에 고정 앵커가 없습니다: /privacy-policy/#${a} (D-22)"
    fi
done
```

### WR-04: `representative`·`support_email`이 비면 본문 참조가 어긋남 (빈 `#officer`, 없는 연락처를 가리키는 무조건 문장)

**File:** `privacy-policy/index.html:443-459`, `privacy-policy/index.html:439-440`, `privacy-policy/index.html:28`
**Issue:**
임시 사본에서 값을 하나씩 비우고 Jekyll 3.10.0으로 빌드해 확인했습니다.

- `representative`만 비운 경우: `#officer`에는 `h2` 하나와 빈 줄만 남습니다. 그래도 목차(28행)는 그 조항을 계속 가리킵니다. `#rights` 440행의 「열람 청구의 접수와 처리는 개인정보 보호책임자와 고충 처리의 연락처에서 맡습니다」도 조건 없이 남아, 페이지에 없는 연락처를 안내합니다.
- `support_email`만 비운 경우: 439행의 「이의는 지원 이메일로 제기할 수 있습니다」가 조건 없이 남습니다. 그런데 지원 이메일은 페이지 어디에도 없습니다.

지금은 점검 9번이 두 경우를 모두 막습니다(보호책임자 줄 없음, 또는 본문 mailto 0건). 하지만 훅은 클론마다 켜야 동작하고 `--no-verify`로 건너뛸 수 있습니다. 로컬 미리보기에서도 이 상태가 그대로 보입니다. 조건 분기를 둔 이상 분기 출력도 맞아야 합니다. 06-REVIEW WR-04와 같은 꼴입니다.
**Fix:** 무조건 문장을 같은 조건으로 감쌉니다. 값이 있을 때 나오는 글은 지금과 같게 둡니다. 그러면 라이브 출력이 바뀌지 않으므로 개정·보관 규칙에 걸리지 않습니다.
```liquid
<p>열람·정정·삭제·처리정지 요구는 요청을 받은 날부터 10일 안에 처리하고 결과를 알려 드립니다. 동의 철회는 지체 없이 처리합니다. 요구를 거절하거나 미룰 때는 그 사유와 이의를 제기하는 방법을 함께 알려 드립니다{%- if site.data.company.support_email.size > 0 %}며, 이의는 지원 이메일로 제기할 수 있습니다{%- endif %}.</p>
```
`#officer` 조항과 440행의 첫 문장도 `representative` 조건으로 감쌉니다. 다른 방법도 있습니다. 「처리방침은 보호책임자 없이 게시하지 않는다」(CLAUDE.md 작업 규칙의 커밋 보류 예외)를 정본으로 삼고, 이 파일에서 `representative`·`support_email` 분기를 걷어 내는 것입니다(IN-03). 두 방법 가운데 하나를 골라 `CLAUDE.md`에 적습니다.

### WR-05: `trade_name`이 비면 「회사」 정의와 처리자 이름이 사라지는데 점검 9번이 막지 않음

**File:** `privacy-policy/index.html:8-10`, `scripts/check-site.sh:161-190`
**Issue:**
`(이하 "회사")`와 `(이하 "서비스")` 정의, 그리고 개인정보처리자의 이름은 8–10행의 소개 문단 한 곳에만 있습니다. 이 문단은 `trade_name` 값이 있을 때만 나옵니다. `trade_name`만 비우고 빌드하면 소개 문단이 사라집니다. 그런데 본문의 「회사는 …」 문장은 그대로 남습니다(출력에 「회사」 12곳, `"회사"` 정의 0곳). 독자는 「회사」가 누구인지 알 수 없고, 처리방침 본문 어디에도 처리자 이름이 없습니다.

점검 9번은 이 상태를 막지 않습니다. 삭제 안내는 8번(147–150행)이 자기 소개 문단을 지키는데, 처리방침에는 그런 검사가 없습니다. 푸터의 상호 표시도 같은 키에 기대므로, 두 곳에서 함께 사라집니다.
**Fix:** 9번에 소개 문단 검사를 더합니다 (WR-01의 `pp_body` 사용).
```bash
printf '%s\n' "$pp_body" | grep -qF '(이하 "회사")'; pp_rc=$?
if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 grep이 실패했습니다 (종료 코드 ${pp_rc})"
elif [ "$pp_rc" -eq 1 ]; then problem '처리방침 본문에 처리자(회사) 소개 문단이 없습니다: /privacy-policy/'
fi
```
또는 CLAUDE.md의 「빠지면 안 되는 조항이 있는 페이지」 예외에 처리방침의 `trade_name`을 더하고, 8–10행의 조건을 걷어 냅니다.

### WR-06: LINE 이메일이 처리방침(「지금 받지 않음」)과 삭제 안내(「받습니다」)에서 서로 다름

**File:** `data-deletion/index.html:177`, `privacy-policy/index.html:197-202`
**Issue:**
처리방침 제공자 표의 LINE 행(200행)은 「이메일: 지금 받지 않음」입니다. 이 값은 데이터 목록 구간 B와 07-EVIDENCE `## 07-05 콘솔 답`의 결정(D-28 ②)을 따릅니다. 이메일 권한이 미신청 상태라는 것이 근거입니다.

그런데 같은 단계에서 제공자 섹션을 고친 삭제 안내(D-35)의 `#line`(177행)은 아직 「LINE 계정의 회원번호, 이름, 프로필 사진, 이메일을 받습니다(제공에 동의한 경우)」라고 씁니다. D-35의 범위는 Google·Apple·Facebook의 회원번호 추가뿐이었고, LINE 이메일은 다루지 않았습니다. 데이터 목록 구간 B 글머리는 이 표가 「처리방침 PRIV-10 표와 삭제 안내 제공자 섹션의 원본」이라고 적습니다.

두 페이지는 모두 라이브입니다. 심사자는 사이트 문서끼리, 그리고 문서와 앱이 맞는지 봅니다. 처리방침 안에서도 「받는 항목」 칸(199행)에는 이메일이 있고 「필수/선택」 칸(200행)에는 「지금 받지 않음」이 있습니다. 표 앞 문장(155행)은 「아래 정보를 받습니다」이므로, 읽는 사람은 두 칸을 맞추기 어렵습니다.
**Fix:** 삭제 안내 `#line` 문장을 처리방침과 같은 사실로 맞춥니다. 예: 「LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.」 이 수정은 라이브 삭제 안내의 출력을 바꿉니다. 그러므로 WR-07의 규칙 범위를 먼저 정한 뒤, 그 결정에 따라 보관본을 만들지 정합니다. 처리방침 199행은 「이메일(지금 받지 않음)」처럼 한 칸 안에서 읽히게 고칠 수 있습니다. 다만 그러면 라이브 처리방침 출력이 바뀌어 개정·보관·비교 공개 절차에 걸리므로, 다음 개정 때 함께 합니다.

### WR-07: 「법적 문서 개정 때 현행본 보관」 규칙의 범위와 이번 삭제 안내 개정이 어긋남

**File:** `CLAUDE.md:31`, `CLAUDE.md:69`, `.claude/CLAUDE.md:27`, `.claude/CLAUDE.md:201`, `data-deletion/index.html:7`
**Issue:**
이번 단계에서 작업 규칙(`CLAUDE.md:31`, `.claude/CLAUDE.md:27`)을 더했습니다. 규칙은 「법적 문서를 개정할 때는 그때의 현행본을 `/<문서 경로>/<시행일>/`에 복사해 보관」한다는 것입니다. 같은 파일 69행은 「법적 문서(처리방침·약관·삭제 안내)」라고 정의합니다. 이 정의대로 읽으면 삭제 안내도 이 규칙의 대상입니다.

그런데 이번 단계에서 라이브 삭제 안내(2026-11-27판, `origin/main`에 게시됨)의 내용을 고쳤습니다. 고친 것은 공개하지 않은 코스 문구와 회원번호 추가이고, `updated`도 2026-11-30으로 바꿨습니다. 그런데 `/data-deletion/2026-11-27/` 보관본은 만들지 않았습니다. D-18의 예외는 처리방침의 첫 시행 전 임시 게시본에만 해당하고, 삭제 안내에는 적용되지 않습니다.

규칙을 넓게 쓴 것인지, 보관을 빠뜨린 것인지 둘 중 하나입니다. 지금 상태로는 다음 단계(Phase 8 약관, Phase 9 영문판, WR-06 수정)가 이 규칙을 어떻게 적용할지 정할 수 없습니다.
**Fix:** 둘 중 하나를 골라 두 사본(`CLAUDE.md`, `.claude/CLAUDE.md`)과 원본(`.planning/codebase/CONVENTIONS.md`)을 함께 고칩니다.
- 규칙의 대상을 「처리방침·약관(과 그 영문판)」으로 좁힙니다. 규칙의 근거인 표준 개인정보 보호지침 제21조는 처리방침에 관한 조항입니다. 삭제 안내는 보관하지 않는다고 적습니다.
- 또는 규칙대로 2026-11-27판을 `/data-deletion/2026-11-27/`에 보관합니다(`noindex`, 「이 문서는 … 적용된 이전 버전입니다」, 현행본 링크).

## Info

### IN-01: Liquid 주석 뒤에 빈 줄이 남아 문서화된 규칙의 설명과 다름

**File:** `privacy-policy/index.html:444-446`, `CLAUDE.md:75`, `.claude/CLAUDE.md:185`
**Issue:**
`CLAUDE.md:75`는 Liquid 주석을 0열에 두고 다음 줄을 `{%-`로 시작하면 「출력에 빈 줄이 생기지 않게」 된다고 적습니다. 실제 빌드 출력에서는 `#officer`의 `</h2>` 다음에 빈 줄이 하나 생깁니다. 이유는 이렇습니다. `{%- if`는 주석 **뒤**의 줄바꿈만 지웁니다. 주석 **앞**의 줄바꿈(444행 끝)은 그대로 남고, `if` 본문도 줄바꿈으로 시작합니다. 화면에는 영향이 없습니다. 다만 Phase 8·9가 이 규칙을 그대로 따라 하면 같은 결과가 나옵니다.

445행을 `{%- comment %}`로 바꾸고 빌드하면 빈 줄이 사라지는 것을 확인했습니다. 그러나 `CLAUDE.md:83`(그리고 `.planning/codebase/CONVENTIONS.md:192`)은 「`{%-`는 `if`/`endif`에만」이라고 정해 두었습니다. 그래서 이 수정은 지금 규칙을 어깁니다.
**Fix:** 둘 중 하나를 고릅니다. (가) 공백 규칙을 「`{%-`는 `if`/`endif`와 `comment`에만」으로 고치고, 주석 규칙을 「`{%- comment %}`로 0열에 둔다」로 바꿉니다. 원본(`CONVENTIONS.md`)을 고치고 `generate-claude-md`로 `.claude/CLAUDE.md`를 다시 만듭니다. (나) 규칙을 그대로 두고, 75행의 설명을 「빈 줄이 하나 생길 수 있다」로 고칩니다. 어느 쪽이든 출력 차이는 빈 줄 하나라서 글 내용은 바뀌지 않습니다.

### IN-02: 보유 기간 일부가 확정되지 않은 표현으로 적힘

**File:** `privacy-policy/index.html:264`, `privacy-policy/index.html:272`, `privacy-policy/index.html:352`, `privacy-policy/index.html:360`
**Issue:**
「로그인할 때의 접속 IP 주소: 몇 주」, 「오류 기록: 90일이 지나면 지우기 시작합니다」는 Google 공식 문서의 표현(「a few weeks」 등)을 그대로 옮긴 것입니다(데이터 목록 근거 있음). 그러나 개인정보 보호법 제30조와 작성지침은 보유 기간을 구체적으로 쓰라고 요구합니다. 상한이 없는 표현은 심사나 민원에서 「기간 불명확」으로 지적받을 수 있습니다. 이 판단은 법률 검토의 몫이므로 Info로 둡니다.
**Fix:** 다음 개정 때 상한을 확인할 수 있으면 「최대 ○일」로 바꿉니다. 확인할 수 없으면 「Google이 정한 기간(공식 문서상 수 주)」처럼 기간을 정하는 주체를 밝혀 둡니다. 라이브 출력이 바뀌므로 개정 절차를 따릅니다.

### IN-03: Impossible-state guard — 처리방침의 `representative`·`support_email` render-if-present 분기

**File:** `privacy-policy/index.html:380-390`, `privacy-policy/index.html:435-437`, `privacy-policy/index.html:446-458`
**Category:** necessity
**Issue:**
이 분기들이 대비하는 상태는 「보호책임자나 지원 이메일 값 없이 게시된 처리방침」입니다. 그런데 점검 9번(`scripts/check-site.sh:170-181`)은 이 상태의 푸시를 막습니다. CLAUDE.md 작업 규칙도 「처리방침의 보호책임자」를 값이 올 때까지 커밋을 보류하는 예외로 정했습니다. 그러니 분기의 빈 값 쪽 출력은 게시되면 안 되는 출력입니다. 그리고 WR-04에서 보듯 그 출력은 맞지도 않습니다.

다만 훅은 클론마다 켜야 하고 `--no-verify`로 건너뛸 수 있습니다. 그래서 이 상태가 저장소만으로 불가능하다고 증명되지는 않습니다. 이 때문에 Info로 둡니다.
**Fix:** WR-04의 두 번째 방법(분기를 걷어 내고 게시 조건을 점검 9번에만 둠)을 고르면 이 항목도 함께 해소됩니다. 분기를 남기기로 하면 WR-04의 첫 번째 방법으로 분기 출력을 맞춥니다.

---

_Reviewed: 2026-11-30T03:45:27Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
