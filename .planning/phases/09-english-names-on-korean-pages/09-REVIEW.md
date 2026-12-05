---
phase: 09-english-names-on-korean-pages
reviewed: 2026-12-05T16:59:27Z
depth: standard
files_reviewed: 3
files_reviewed_list:
  - .claude/CLAUDE.md
  - CLAUDE.md
  - scripts/check-site.sh
findings:
  critical: 0
  warning: 1
  info: 1
  total: 2
  necessity: 0
status: issues_found
---

# Phase 09: Code Review Report (재리뷰, quick 261206-1mq 뒤)

**Reviewed:** 2026-12-05T16:59:27Z
**Depth:** standard
**Files Reviewed:** 3
**Status:** issues_found

## Summary

범위는 `git diff 5dbe780 HEAD`의 세 파일입니다. 바뀐 것은 quick 261206-1mq의 두 커밋입니다. `193a84c`는 `scripts/check-site.sh` 점검 15번을 고쳤습니다(영문 span 꼴 확인 `EN_SPAN`, `EN_HIDE`에 `font-size: 0`·`opacity: 0` 추가, `-rcgi/escape`, 푸터 ②를 `(값)</span>`으로 묶음, 머리 주석과 15번 주석). `def84a6`은 루트 `CLAUDE.md`의 점검 목록 한 줄과 `.claude/CLAUDE.md`의 생성 구간 네 줄을 고쳐, 점검 15번이 실제로 막는 범위를 적었습니다. 그 밖의 줄은 맥락으로만 읽었습니다.

### 이전 리뷰 항목의 처리

- **WR-01: 해결됨.** 407행이 홈 링크 블록에서 `<span class="rp-brand-en">RunningPencil</span>`을 글자 그대로 요구하므로 `hidden` 속성·인라인 `style`·덧붙인 클래스가 걸립니다. 387행 `EN_HIDE`가 단위 없는 `font-size: 0`·`opacity: 0`을 잡습니다. 출력 한 장을 고쳐 15번 구간을 그대로 돌려 확인했습니다(`hidden` 속성은 「정해진 꼴이 아닙니다」로, `.rp-brand-en`의 `font-size: 0`은 「숨기는 규칙이 있습니다」로 실패). 잡지 못하는 경우(부모 요소의 속성, `rp-brand`가 없는 선택자, `clip`, 단위를 붙인 0)는 17행·378행 주석과 두 `CLAUDE.md`에 적었습니다. 이 목록에 없는 빈틈 하나를 아래 WR-02로 새로 적습니다.
- **IN-01: 해결됨.** 389행이 `-rcgi/escape`를 부릅니다. 로컬 Ruby 4.0.10에서 `ruby -w -rcgi/escape`는 경고를 내지 않고, macOS 시스템 Ruby 2.6.10에서도 `CGI.escapeHTML`이 같은 결과를 냅니다.
- **IN-03: 해결됨(문서로 범위를 좁히는 쪽).** 푸터 로고 묶음의 영문 줄은 보지 않는다고 17행·379행 주석과 `.claude/CLAUDE.md:127`에 적었습니다. 이전 리뷰가 제시한 두 방법 가운데 하나입니다.
- **IN-04: 해결됨.** 422행이 `(값)</span>`을 찾습니다. 출력의 상호 뒤 괄호를 지우면 「푸터 사업자 줄(.rp-foot-legal)에 legal_name_en 값이 없습니다」로 실패하는 것을 확인했습니다.
- **IN-02:** 결정에 따라 미뤘습니다(09-REVIEW-DISPOSITION.md, 09-UAT.md 테스트 4). 이번 변경도 15번 범위를 「출력의 모든 HTML 파일」로 둡니다. 새 항목으로 세지 않습니다.

### 이 세션에서 직접 확인한 내용

- 점검 전체: `scripts/check-site.sh HEAD`가 통과했고, macOS `/bin/bash` 3.2.57과 `LC_ALL=C`로도 통과했습니다.
- 15번 변형 시험: 저장소 밖 임시 폴더에 production 빌드를 만들고, 15번 구간(371행부터 끝 판정 앞까지)을 떼어 고친 출력에 그대로 돌렸습니다. 결과는 위 항목별 확인과 아래 WR-02·IN-05에 적었습니다. 고치지 않은 출력은 0건입니다.
- 문서: 루트 `CLAUDE.md:143`의 15번 설명이 코드와 맞습니다. 두 `CLAUDE.md`의 방침 구간은 GSD 구간 표시 주석 한 줄 말고는 같습니다. `.claude/CLAUDE.md` 생성 구간은 재생성으로 맞는지 확인했습니다. 저장소 밖 사본에서 생성 구간의 한 줄을 지우고 `generate-claude-md`를 돌리면 HEAD 파일과 바이트까지 같게 되돌아옵니다. `CLAUDE.md`·`.claude/CLAUDE.md`·README·`.planning/codebase/`에 옛 문구 「숨기는 규칙이 없음」이 남은 곳은 없습니다.
- Necessity: `necessity-review.md`를 읽고 검토했습니다. 새 검사는 모두 생길 수 있는 회귀(마크업·CSS 수정)를 막는 것이라 해당 항목이 없습니다.

확인하지 못한 것: 라이브 페이지(이번 변경은 사이트 출력을 바꾸지 않음).

## Narrative Findings (AI reviewer)

## Warnings

### WR-02: 영문 줄을 HTML 주석으로 감싸면 점검 15번 ①을 모두 통과함

**File:** `scripts/check-site.sh:403`, `scripts/check-site.sh:407`; 설명 `scripts/check-site.sh:17`, `scripts/check-site.sh:372-373`, `CLAUDE.md:143`, `.claude/CLAUDE.md:96`
**Issue:** ①은 홈 링크 블록에서 「화면 글자」를 보려고 403행에서 `sed 's/<[^>]*>//g'`로 태그를 걷어냅니다. 이 sed는 HTML 주석을 지우지 않습니다. `<!--`부터 첫 `>`까지만 태그로 지우고, 주석 안의 `RunningPencil`과 ` -->`는 글자로 남깁니다. 그래서 영문 span을 주석으로 감싸도 403행이 통과합니다. 407행의 `EN_SPAN` 확인도 통과합니다. 주석 안에 정확한 span 글자가 그대로 있기 때문입니다. 브라우저는 주석을 그리지 않으므로 화면에서 영문 이름이 사라지는데도 푸시가 막히지 않습니다. 출력 한 장(`support/index.html`)으로 두 모양을 시험했고, 둘 다 15번이 0건이었습니다.
- 영문 span만 주석 처리: `… <!-- <span class="rp-brand-en">RunningPencil</span> --></span>`. 태그를 걷어낸 글자는 ` 러닝펜슬 RunningPencil -->`입니다.
- `.rp-brand-text` 묶음 전체를 주석 처리: `<!-- <span class="rp-brand-text">…</span> -->`

주석 처리는 「잠깐 숨겨 보자」 할 때 가장 흔히 쓰는 방법입니다. 17행과 두 `CLAUDE.md`가 「화면 글자 RunningPencil이 있음」이라고 적은 범위에 드는데도 막지 못합니다. 378행의 「잡지 못하는 것」 목록에도 없습니다. 이전 WR-01과 같은 종류(문서가 약속한 것보다 좁게 막음)이므로 Warning으로 둡니다.
**Fix:** 홈 링크 블록에 주석이 있으면 실패로 셉니다. 지금 출력 열 장의 홈 링크 블록에는 `<!--`가 없어 거짓 실패가 생기지 않는 것을 확인했고, 위 두 모양은 모두 걸립니다. 403행 앞(else 가지 맨 앞)에 넣습니다.
```bash
            printf '%s\n' "$en_a" | grep -qF '<!--'; en_rc=$?
            if [ "$en_rc" -gt 1 ]; then problem "점검 15번 grep이 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
            elif [ "$en_rc" -eq 0 ]; then problem "헤더 홈 링크(.rp-brand) 안에 HTML 주석이 있습니다: ${en_path}"
            else
                # (기존 403행부터의 화면 글자·EN_SPAN 확인)
            fi
```
그리고 372행 주석에 「홈 링크 블록 안의 HTML 주석은 막는다」를 더합니다. 문서는 원본 맵을 고친 뒤 `generate-claude-md`로 다시 만듭니다. sed로 주석을 걷어내는 방법은 주석 안에 `>`가 있어 줄 단위 sed로는 맞게 지우기 어렵습니다. 그래서 주석이 있는지만 보는 위 방법을 권합니다.

## Info

### IN-05: `EN_HIDE`가 주석에 적은 「단위 없는 0」 가운데 `!important`가 바로 붙은 꼴과 대문자 키워드를 놓침

**File:** `scripts/check-site.sh:387`, 주석 `scripts/check-site.sh:376`
**Issue:** 376행은 「0은 단위 없이 쓴 것만 본다」고 적었습니다. 그런데 387행은 0 뒤의 글자를 `[;} ]`로만 받습니다. 그래서 단위 없는 `font-size:0!important`는 걸리지 않습니다(`font-size: 0 !important`는 걸림). CSS 키워드는 대소문자를 가리지 않으므로 `display: NONE`도 같은 숨김인데 걸리지 않습니다. `opacity: .0`도 걸리지 않습니다. 셋 다 `.rp-brand-en` 규칙에 넣어 시험했고 모두 통과했습니다. 우연한 회귀로 생길 가능성은 낮고 주석과의 어긋남도 작으므로 Info로 둡니다.
**Fix:** 대소문자를 무시하고, 0 뒤에 `!`·줄 끝을 받고, 흔한 단위와 소수 꼴을 함께 받습니다. 아래 식은 지금 출력 열 장에서 거짓 실패가 없습니다. 위 세 꼴과 `font-size: 0px`를 잡고, `font-size: 0.75em`·`opacity: 0.5`·`letter-spacing: 0`은 통과시키는 것을 확인했습니다.
```bash
EN_HIDE='rp-brand[^{}]*[{][^{}]*(display: *none|visibility: *hidden|font-size: *0+(\.0*)?(px|em|rem|%)?([;} !]|$)|opacity: *0*\.?0+%?([;} !]|$))'
# 413행의 grep -qE를 grep -qiE로 바꾼다
```
단위를 붙인 0까지 잡게 되므로 378행 「잡지 못하는 것」의 「단위를 붙인 0(font-size: 0px 등)」을 지우고, 376행과 두 `CLAUDE.md`의 설명도 함께 맞춥니다. 범위를 넓히지 않으려면 376행 주석을 「0 바로 뒤가 `;`·`}`·공백인 것만 본다」로 고쳐도 됩니다.

---

_Reviewed: 2026-12-05T16:59:27Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
