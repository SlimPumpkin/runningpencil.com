---
phase: 09-english-names-on-korean-pages
reviewed: 2026-12-06T00:30:00Z
depth: standard
files_reviewed: 8
files_reviewed_list:
  - .claude/CLAUDE.md
  - CLAUDE.md
  - README.md
  - _data/company.yml
  - _includes/css/common.css
  - _includes/footer.html
  - _includes/header.html
  - scripts/check-site.sh
findings:
  critical: 0
  warning: 1
  info: 4
  total: 5
  necessity: 0
status: issues_found
---

# Phase 09: Code Review Report

**Reviewed:** 2026-12-06T00:30:00Z
**Depth:** standard
**Files Reviewed:** 8
**Status:** issues_found

## Summary

범위는 `git diff ac87a93ecc9f HEAD`의 여덟 파일입니다. 바뀐 것은 공유 헤더·푸터의 두 줄 워드마크(`.rp-brand-text`·`.rp-brand-en`), 헤더 홈 링크의 `aria-label`, `_data/company.yml`의 새 키 `legal_name_en`과 푸터 사업자 줄의 괄호 출력, `scripts/check-site.sh` 점검 15번, 두 `CLAUDE.md`와 README의 문서 맞춤입니다. 그 밖의 줄은 맥락으로만 읽었습니다.

사이트 출력에서 Critical에 해당하는 결함은 찾지 못했습니다. 템플릿은 프로젝트 규칙(`.size > 0` 판정, `| escape`, `{%-`는 `if`/`endif`에만, CSS 한 줄 규칙)을 지킵니다. 헤더 링크의 접근 이름 「러닝펜슬 RunningPencil 홈」은 화면 글자를 그대로 담고 있어 WCAG 2.5.3(Label in Name)도 만족합니다. 두 이름 사이 공백은 flex 묶음 안이라 화면에 그려지지 않습니다.

Warning 하나는 점검 15번이 문서에 적은 것보다 약하다는 것입니다. 「숨기는 규칙이 없음」을 본다고 적었지만, `hidden` 속성·인라인 `style`·글자 크기 0으로 영문 줄을 숨기면 그대로 통과합니다(아래 WR-01, 저장소 밖 임시 폴더에서 재현함). Info 넷은 점검 15번의 앞으로의 위험과 범위에 관한 것입니다.

### 이 세션에서 직접 확인한 내용

- 점검 전체: `scripts/check-site.sh`가 작업 트리에서 통과했습니다. macOS `/bin/bash` 3.2.57로도, `LC_ALL=C`로도 통과했습니다.
- 점검 15번 ①의 양성 사례: 저장소 밖 임시 폴더에 production 빌드를 만들고 출력 한 장을 고쳐 15번의 awk·sed·grep을 그대로 돌렸습니다. 영문 `<span>`을 지우면(접근 이름은 남김) 실패하고, 대소문자가 다르면(`Runningpencil`) 실패하고, 860px 미디어 줄에 `.rp-brand-en { display: none; }`을 더하면 `EN_HIDE`가 잡습니다. 고치지 않은 출력은 통과합니다. 점검이 빈 껍데기는 아닙니다.
- 점검 15번 ②의 거짓 통과: 출력의 `.rp-foot-legal` 블록에서 괄호 조각 「(값)」을 지우면 escape한 `legal_name_en` 값이 블록에 더는 없습니다(다른 값의 부분 글자가 아님). 지금 값으로는 ②가 거짓 통과하지 않습니다.
- `legal_name_en` 값에는 `& < > " '`가 없고 앞뒤 공백도 없습니다(값은 출력하지 않고 참·거짓만 봄). `store_developer_name`과 글자가 같지만 09-CONTEXT.md D-03에서 두 사실을 따로 두기로 정했으므로 결함으로 세지 않습니다.
- 문서: 루트 `CLAUDE.md`와 `.claude/CLAUDE.md`의 방침 구간이 글자까지 같습니다. `.claude/CLAUDE.md`의 생성 구간은 저장소 밖 임시 폴더에서 `generate-claude-md`로 다시 만들어도 바뀌지 않습니다(원본과 맞음). `.planning/` 밖에 「열네」가 남은 곳이 없습니다.
- 푸터 영문 줄의 색은 `.rp-foot`의 `#D8D4CB`를 물려받습니다. 09-CONTEXT.md의 출발값과 09-UI-REVIEW.md가 정한 대로라 결함으로 세지 않습니다.

확인하지 못한 것: 라이브 페이지, 실제 브라우저에서 좁은 화면 줄바꿈(09-UI-REVIEW.md가 다룸), 상호를 비우고 `legal_name_en`만 남긴 사본의 빌드(스크립트 주석이 그때 ②가 푸시를 멈춘다고 적었고 코드로는 맞음).

## Narrative Findings (AI reviewer)

## Warnings

### WR-01: 점검 15번이 `hidden` 속성·인라인 `style`·글자 크기 0으로 숨긴 영문 줄을 통과시킴

**File:** `scripts/check-site.sh:381`, `scripts/check-site.sh:396`, `scripts/check-site.sh:401`; 문서 `CLAUDE.md:143`, `.claude/CLAUDE.md:127`, `.planning/codebase/CONVENTIONS.md:23`
**Issue:** 점검 머리 주석(17행)과 문서는 15번이 「헤더 홈 링크를 숨기는 규칙이 없음」을 보고, 영문 줄을 「어느 폭에서도 숨기지 않는다(860px 이하 포함, 점검 15번이 본다)」고 적었습니다. 실제로는 두 가지만 봅니다. ① 396행은 태그를 걷어낸 글자에 `RunningPencil`이 있는지 봅니다. 숨긴 요소의 글자도 태그만 걷으면 남으므로, 숨김 여부와 상관없이 통과합니다. ② 381행 `EN_HIDE`는 선택자에 `rp-brand`가 든 CSS 선언 블록(`{…}`) 안의 `display: none`·`visibility: hidden`만 찾습니다. 그래서 다음 셋은 모두 통과합니다. 출력 한 장을 고쳐 15번의 명령을 그대로 돌려 확인했습니다(셋 다 `text_rc=0 hide_rc=1`, 곧 통과).
- `_includes/header.html:6`의 영문 `<span>`에 `hidden` 속성을 붙임
- 같은 `<span>`에 `style="display:none"`을 붙임 (선언 블록 `{` 가 없어 `EN_HIDE`에 안 걸림)
- `_includes/css/common.css:14`의 `.rp-brand-en`을 `font-size: 0`으로 바꿈

`sr-only` 같은 시각 숨김 클래스를 덧붙이는 경우(규칙에 `rp-brand`가 없음)와 `opacity: 0`·`clip` 등도 같은 이유로 지나갑니다. 이 점검은 Phase 9의 요구(홈페이지에 `RunningPencil`이 보이는 글자로 있음, D-05·D-12)를 푸시 때 지키는 유일한 장치라, 문서가 약속한 것보다 좁게 막는 것은 회귀를 놓칠 위험입니다.
**Fix:** 이미 뽑은 홈 링크 블록(`en_a`)에서 영문 `<span>`을 정확한 모양으로 요구하고, `EN_HIDE`에 흔한 숨김 선언을 더합니다. 잡지 못하는 경우는 주석과 문서에 적어 범위를 좁힙니다.
```bash
# 396행 앞: 영문 span이 속성·클래스 없이 그대로 있는지 본다 (hidden 속성, 인라인 style, 덧붙인 클래스를 막음)
printf '%s\n' "$en_a" | grep -qF '<span class="rp-brand-en">RunningPencil</span>'; en_rc=$?
# 381행: 0 크기·투명도도 숨김으로 본다
EN_HIDE='rp-brand[^{}]*[{][^{}]*(display: *none|visibility: *hidden|font-size: *0[;} ]|opacity: *0[;} ])'
```
그리고 17행 주석과 세 문서의 「숨기는 규칙이 없음」을 「`rp-brand`를 선택자에 쓴 규칙의 `display: none`·`visibility: hidden`·0 크기·투명도와 영문 span의 속성·클래스 추가를 막는다」처럼 실제로 보는 것으로 바꿉니다(문서는 원본 맵을 고친 뒤 `generate-claude-md`로 다시 만듦).

## Info

### IN-01: 점검 15번이 Ruby 4.0에서 없어진 `cgi` 라이브러리를 `-rcgi`로 부름

**File:** `scripts/check-site.sh:382`
**Issue:** 로컬 Ruby 4.0.10에서 `ruby -w -rcgi -e ''`는 「CGI library is removed from Ruby 4.0. Please use cgi/escape instead」 경고를 냅니다. 지금은 남은 껍데기가 `cgi/escape`를 불러 주므로 `CGI.escapeHTML`이 돌고, `-w` 없이 부르는 스크립트에는 경고도 나오지 않습니다. 다음 Ruby에서 껍데기마저 빠지면 ruby가 0이 아닌 코드로 끝나 「점검 15번 ruby가 실패했습니다」로 푸시가 멈춥니다(조용히 통과하지는 않음).
**Fix:** `ruby -rcgi/escape -ryaml -e '…'`로 바꿉니다. `cgi/escape`는 Ruby 2.3부터 있어 이전 Ruby에서도 같습니다.

### IN-02: 점검 15번 범위가 「출력의 모든 HTML 파일」이라 헤더가 없는 정적 HTML 파일을 더하면 푸시가 멈춤

**File:** `scripts/check-site.sh:384`, `scripts/check-site.sh:392-394`
**Issue:** 384행은 `find "$DEST" -type f -name '*.html'`로 출력의 모든 `.html`을 보고, 헤더 홈 링크가 없으면 393행에서 실패로 셉니다. 지금은 모든 출력 HTML이 헤더를 쓰므로 맞습니다. 그러나 소유권 확인용 HTML 파일(네이버 서치어드바이저, Facebook 도메인 인증 등이 HTML 파일 업로드 방식을 받음)처럼 front matter 없이 그대로 복사되는 파일을 하나 더하면 「헤더 홈 링크(.rp-brand)를 찾지 못했습니다」로 푸시가 막힙니다. Search Console은 DNS TXT로 정했지만(`USER-TASKS.md` 작업 2·7), Phase 10 콘솔 작업에서 다른 제공자가 파일 방식을 고를 수 있습니다. 실패는 시끄럽고 해롭지 않지만, 그때 점검을 고칠지 `--no-verify`로 건너뛸지 정해야 합니다. D-12가 「모든 HTML 페이지」로 정했으므로 지금 바꿀 일은 아닙니다.
**Fix:** 그런 파일을 더하는 단계에서 15번 앞에 예외 목록(예: `EN_SKIP='google*.html naver*.html'`)을 두거나, 15번 대상을 `<header class="rp-head">`가 있어야 하는 페이지(front matter가 있는 페이지)로 좁힙니다. 그때 주석과 문서의 「모든 HTML 페이지」도 함께 고칩니다.

### IN-03: 푸터 로고 묶음의 영문 줄은 있는지 보지 않음

**File:** `_includes/footer.html:9`, `scripts/check-site.sh:390-415`
**Issue:** D-06은 푸터 로고 묶음(`.rp-foot-logo`)에도 같은 두 줄 워드마크를 두기로 했고, 문서도 「헤더 워드마크와 푸터 로고 묶음에」 있다고 적었습니다. 15번 ①은 헤더 홈 링크만 봅니다. `EN_HIDE`는 `.rp-foot .rp-brand-en { display: none; }` 같은 규칙을 잡지만, 푸터의 영문 `<span>`을 지우면 아무 점검도 걸리지 않습니다. 요구(홈페이지에 보이는 이름)는 헤더로 채워지므로 Info로 둡니다.
**Fix:** 15번 루프에 `<div class="rp-foot-logo">`부터 첫 `</div>`까지를 뽑아 WR-01의 정확한 영문 `<span>`이 있는지 보는 줄을 더하거나, 푸터를 보지 않는다고 17행 주석에 적습니다.

### IN-04: 점검 15번 ②는 값이 상호 괄호 안에 있는지가 아니라 사업자 블록 어딘가에 있는지만 봄

**File:** `scripts/check-site.sh:406-410`, `_includes/footer.html:24`
**Issue:** 406행은 `.rp-foot-legal` 블록 전체(운영 안내·사업자 줄·주소·이메일·저작권·출처)를 뽑고, 410행은 그 안에 escape한 값이 부분 글자로 있는지만 봅니다. 주석과 문서는 「푸터 사업자 줄에 그 값이 있다」고 적었습니다. 지금 값은 괄호를 지우면 블록에 남지 않으므로 거짓 통과하지 않음을 확인했습니다. 다만 괄호 출력이 빠지고 다른 줄(예: 이후 영문 저작권 표기)에 같은 글자가 들어오면 통과합니다.
**Fix:** 410행을 상호 `<span>`의 끝 모양까지 묶어 찾습니다.
```bash
printf '%s\n' "$en_l" | grep -qF -- "(${en_legal})</span>"; en_rc=$?
```

---

_Reviewed: 2026-12-06T00:30:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
