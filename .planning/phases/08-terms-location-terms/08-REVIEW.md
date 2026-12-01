---
phase: 08-terms-location-terms
reviewed: 2026-12-01T14:47:20Z
depth: standard
files_reviewed: 8
files_reviewed_list:
  - .claude/CLAUDE.md
  - CLAUDE.md
  - README.md
  - _includes/css/common.css
  - _includes/footer.html
  - location-terms/index.html
  - scripts/check-site.sh
  - terms/index.html
findings:
  critical: 0
  warning: 5
  info: 6
  total: 11
  necessity: 1
status: issues_found
---

# Phase 8: Code Review Report

**Reviewed:** 2026-12-01T14:47:20Z
**Depth:** standard
**Files Reviewed:** 8
**Status:** issues_found

## Summary

리뷰 범위는 `diff_base` 이후 Phase 8에서 바뀐 파일 8개입니다. 위치약관 신설(`location-terms/index.html`), 이용약관 재작성(`terms/index.html`), 푸터 링크와 강조(`_includes/footer.html`, `_includes/css/common.css`), 푸시 전 점검 3번·6번 확장과 10번·11번 추가(`scripts/check-site.sh`), 문서 갱신(`CLAUDE.md`, `.claude/CLAUDE.md`, `README.md`)이 들어 있습니다.

Critical에 해당하는 결함은 찾지 못했습니다. 게시 커밋과 같은 파일을 로컬에서 빌드한 두 약관에서는 깨진 링크, 잘못된 마크업, 없는 앵커를 찾지 못했습니다(라이브는 보지 않음). Warning 다섯 건 가운데 네 건은 앞으로 파일이나 값을 바꿀 때 점검과 작업 규칙이 놓치는 것이고, 한 건(WR-05)은 중복된 점검입니다. 다섯 건의 수정 제안은 모두 두 약관의 파일과 출력을 바꾸지 않습니다.

직접 확인한 내용:

- HEAD(`14f2ff4`)와 게시 커밋(`b5aaaaa`)은 `.planning/`, 두 `CLAUDE.md`, `README.md`를 빼면 파일이 같습니다. 두 약관의 blob은 승인한 값(`9df8a9e6`, `b6f922e8`)과 같습니다.
- 작업 트리로 `scripts/check-site.sh`를 macOS bash 3.2에서 돌리면 통과합니다(로캘 `en_US.UTF-8`과 `C`).
- 빌드한 여덟 페이지를 HTML 파서로 읽었습니다. 중복 `id`, 짝이 맞지 않는 태그, 없는 페이지나 앵커를 가리키는 내부 링크가 모두 0건입니다.
- 두 약관의 목차는 글, 링크, 순서가 모두 조항과 같습니다. 앵커는 위치약관 16개, 이용약관 18개입니다.
- 검색 제외는 처리방침 보관본 두 개에만 있고, 「임시 게시본」은 어느 출력에도 없습니다.
- 두 약관의 사업자 값은 모두 `_data`에서 읽고 `| escape`를 거칩니다.
- 푸터는 이미 설치된 Chromium(headless shell)으로 보았습니다. 랜딩과 두 약관을 320·375·1280px에서 열었을 때 가로 넘침이 없고, 푸터 nav 링크의 높이는 모두 44px입니다. 처리방침과 위치약관 링크만 `#F2B134`와 굵기 800입니다.
- 375px의 랜딩과 위치약관에서 Tab 키로 푸터 링크 여섯 개(이메일 포함)를 옮겨 보았습니다. `:focus-visible`이 걸리고 테두리는 모두 `#F2B134`, 3px, 간격 3px입니다. 푸터 바탕과의 대비는 2.08:1에서 7.49:1이 되어, Phase 5 WR-02가 고쳐진 것을 확인했습니다.
- 두 `CLAUDE.md`의 방침 구간은 같습니다. 저장소 밖 임시 사본에서 `generate-claude-md`를 다시 돌린 결과도 커밋된 `.claude/CLAUDE.md`와 같습니다.

점검 스크립트의 결함은 저장소 밖 임시 사본에서 입력을 하나씩 바꾸고 `scripts/check-site.sh` 전체를 돌려 확인했습니다. 항목마다 「재현함」인지 「추론만」인지 적었습니다.

이전 리뷰와의 관계:

- 06-REVIEW WR-01~04와, 07-REVIEW에서 아직 `open`인 항목은 다시 세지 않습니다. Phase 8의 새 파일이나 점검에 같은 종류의 결함이 있을 때만 적습니다.
- 점검 11번은 본문의 끝을 찾지 못하면 실패합니다. 본문 끝 `</div>`의 들여쓰기만 바꾼 빌드에서 11번이 실패하는 것을 재현했습니다. 점검 8번과 9번은 같은 상태를 실패로 세지 않습니다.
- 같은 빌드에서 삭제 안내 본문의 mailto까지 없애자 8번은 mailto가 없다고 실패했습니다. 지금 푸터에는 mailto보다 앞에 16칸 들여쓴 `</div>`가 있어, 8번이 본문의 끝을 놓쳐도 푸터의 mailto까지 읽지는 않기 때문입니다. 9번도 같은 추출식을 쓰지만 9번의 mailto는 시험하지 않았습니다.

확인하지 못한 것: 라이브 페이지(이번 리뷰 범위 밖), WebKit과 실제 기기, 화면 낭독기, 웹 글꼴(Pretendard)을 받은 상태의 화면입니다. 화면은 외부 링크를 빼고 대체 글꼴로 보았습니다.

## Narrative Findings (AI reviewer)

## Warnings

### WR-01: 점검 10·11번의 「공백뿐인 값도 막는다」가 로캘에 따라 달라지고, 폭 없는 공백은 늘 통과함

**File:** `scripts/check-site.sh:197`, `scripts/check-site.sh:201`, `scripts/check-site.sh:208`, `scripts/check-site.sh:214-217`, `scripts/check-site.sh:237`, `scripts/check-site.sh:259`
**Issue:**
197행과 237행의 주석은 공백뿐인 값도 막는다고 적습니다. 그런데 값의 첫 글자를 보는 정규식(`[^[:space:]<]` 등)은 로캘에 따라 결과가 다릅니다. 로캘이 `C`이면 전각 공백(U+3000)의 첫 바이트를 공백이 아닌 글자로 봅니다. 스크립트와 `.githooks/pre-push`는 로캘을 정하지 않습니다.

재현함: 임시 사본의 `_data/company.yml`에서 `trade_name`, `address`, `representative`, `support_email`의 값을 하나씩 아래 글자로 바꾸고, 스크립트 전체를 돌렸습니다. 네 키의 결과가 모두 같았습니다.

| 값 | `LC_ALL=en_US.UTF-8` | `LC_ALL=C` |
|---|---|---|
| 보통 공백(U+0020) | 막음 | 막음 |
| 전각 공백(U+3000) | 막음 | **통과** |
| 줄바꿈 없는 공백(U+00A0) | 막음 | **통과** |
| 폭 없는 공백(U+200B) | **통과** | **통과** |

`LANG`과 `LC_*`를 모두 없앤 환경에서 `address`를 전각 공백으로 바꾸었을 때도 통과했습니다. 훅에는 GUI git 클라이언트의 짧은 `PATH`를 보완하는 코드가 있습니다. 그런 환경에서 로캘 변수도 없다면 같은 일이 생길 수 있습니다(실제 GUI 클라이언트로는 시험하지 않음). 전각 공백은 한국어 입력기에서도 들어갈 수 있습니다.

통과하면 값이 보이지 않는 「주소: 」 줄이나, 누를 주소가 없는 이메일 링크가 게시됩니다. 10번은 이런 상태를 막으려고 만든 점검입니다.
**Fix:** 출력의 첫 글자 대신, 원본 값에 글자나 숫자가 하나라도 있는지 봅니다. 아래 코드는 키 이름만 찍고 값은 찍지 않습니다. 빈 값(`""`)은 지금처럼 10번과 11번이 봅니다. 임시 사본에 넣어 보니 지금 값은 통과하고, `address`를 U+3000이나 U+200B로 바꾸면 두 로캘에서 모두 막았습니다. 두 약관의 파일과 출력은 바뀌지 않습니다.
```bash
blank=$(ruby -ryaml -e 'd = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")); puts d.select { |_, v| v.to_s != "" && v.to_s !~ /[[:alnum:]]/ }.keys' "$SRC/_data/company.yml"); rc=$?
[ "$rc" -eq 0 ] || problem "사실값 점검이 실패했습니다 (종료 코드 ${rc})"
[ -z "$blank" ] || problem "글자가 없는 사실값: $(printf '%s ' $blank)"
```

### WR-02: 바꾸지 않기로 한 앵커 34개(위치약관 16개, 이용약관 18개)를 점검하지 않음

**File:** `scripts/check-site.sh:195-264`, `CLAUDE.md:32`, `.claude/CLAUDE.md:28`, `location-terms/index.html:12-167`, `terms/index.html:12-164`
**Issue:**
D-62와 D-63은 두 약관의 앵커를 게시한 뒤에는 바꾸지 않기로 정했고, 두 `CLAUDE.md`의 작업 규칙에도 이 내용이 있습니다. 그런데 점검 10번이 찾는 앵커는 `#operator`와 `#manager` 둘뿐이고, 11번은 앵커를 보지 않습니다. `08-page.sh`는 앵커를 확인하지만 이 단계의 원고 점검용이고, pre-push 훅이 부르지 않습니다.

재현함:

- 위치약관의 `id="rights"`를 `user-rights`로, 이용약관의 `id="map-data"`를 `map`으로, `id="courses"`를 `course`로 바꿨습니다. 목차와 본문의 링크는 그대로 두었습니다. 이 세 앵커로 가는 링크가 모두 끊겼지만 점검은 통과했습니다.
- 본문에서 다른 문서로 가는 링크를 없는 주소로 바꿔도 통과했습니다. 바꾼 것은 이용약관의 `/support/#report`와 `/privacy-policy/`, 위치약관의 `/data-deletion/#location`입니다. 지금 출력에는 끊긴 링크가 없습니다.

06-REVIEW WR-03, 07-REVIEW WR-03과 같은 종류의 문제가 새 두 문서에도 있습니다.
**Fix:** 문서마다 앵커 목록을 확인하는 함수를 더합니다(bash 3.2에서 동작). 임시 사본에서 시험했습니다. 지금 파일은 통과했고, `rights`와 `map-data`를 바꾸면 각각 실패로 잡았습니다. 처리방침과 삭제 안내에도 같은 함수를 쓰면 앞선 두 항목도 함께 닫을 수 있습니다. 두 약관의 파일과 출력은 바뀌지 않습니다.
```bash
check_anchors() {
    local f="$1" a rc; shift
    for a in "$@"; do
        grep -qF "<section id=\"${a}\">" "$DEST/$f"; rc=$?
        if [ "$rc" -gt 1 ]; then problem "고정 앵커 점검 grep이 실패했습니다 (종료 코드 ${rc}, /${f})"
        elif [ "$rc" -eq 1 ]; then problem "고정 앵커가 없습니다: /${f}#${a}"
        fi
    done
}
check_anchors location-terms/index.html contents purpose changes service fees retention records third-party rights children manager damages disclaimer disputes operator history
check_anchors terms/index.html contents purpose definitions changes service account withdrawal courses user-duties reports map-data location privacy safety service-changes disclaimer governing-law history
```
끊긴 내부 링크도 막으려면 빌드 출력의 모든 `href`에서 페이지와 앵커가 있는지 확인하는 점검을 따로 더합니다.

### WR-03: `_data/company.yml` 값을 바꾸면 게시한 약관 본문이 바뀌는데, 이때의 절차와 점검이 없음

**File:** `location-terms/index.html:8-9`, `location-terms/index.html:88-90`, `location-terms/index.html:110-120`, `location-terms/index.html:149-164`, `terms/index.html:8-9`, `terms/index.html:116-119`, `CLAUDE.md:31`, `CLAUDE.md:44`, `.claude/CLAUDE.md:207`, `.claude/CLAUDE.md:298`
**Issue:**
두 약관 본문의 일부는 빌드할 때 `_data/company.yml`에서 읽습니다.

| 문서 | 읽는 키 |
|---|---|
| 위치약관 | `trade_name`, `address`, `representative`, `support_email`, `phone`(지금 빈 값) |
| 이용약관 | `trade_name`, `support_email` |

작업 규칙은 값을 바꿀 때 이 파일 한 곳만 고치라고 합니다(`CLAUDE.md:44`, `.claude/CLAUDE.md:298`). 그대로 하면 약관 파일의 blob, `updated`, 변경 이력은 그대로인데 게시된 본문이 바뀝니다. 개정과 보관 규칙(`CLAUDE.md:31`)에는 이 경우에 할 일이 없습니다. 결정 목록 U1은 `phone`을 넣을 때 처리방침 개정으로 볼지만 정하도록 적었습니다. 두 약관과 다른 키에 관한 절차는 없습니다.

재현함: 임시 사본에서 `address`를 다른 가짜 값으로 바꾸고 빌드했습니다. 위치약관 본문은 한 줄이 바뀌었지만 `updated`는 같았고, `scripts/check-site.sh`도 통과했습니다.

추론만: 개정 없이 값을 바꾸고 나중에 약관을 개정하면, 보관본은 「개정 직전 라이브 커밋」의 빌드로 만듭니다(`.claude/CLAUDE.md:207`). 그러면 보관본에는 새 값만 남습니다. 예전 값이 게시되던 기간에도 새 값이 쓰인 것처럼 보입니다.
**Fix:** 값을 바꾸기 전에 할 일을 `.planning/codebase/CONVENTIONS.md`의 개정·보관 절과 「사실값 슬롯」 절에 적습니다. 두 `CLAUDE.md`의 개정·보관 규칙도 함께 고칩니다. 아래 내용이면 됩니다.

- 문서마다 본문에서 읽는 키를 적습니다.
- 이 키의 값을 바꾸기 전에는 바뀌는 문서마다 어떤 절차로 게시할지 사용자에게 묻습니다.
- 값을 바꾸기 전 커밋의 빌드를 이전 본문의 기준으로 남깁니다.

이 수정은 작업 규칙만 바꾸고, 두 약관의 파일과 출력은 바꾸지 않습니다.

### WR-04: `/location-terms/`의 경로를 바꾸지 않는다는 내용이 작업 규칙에 없음

**File:** `CLAUDE.md:24`, `CLAUDE.md:56`, `.claude/CLAUDE.md:20`, `.claude/CLAUDE.md:423`, `scripts/check-site.sh:19-21`
**Issue:**
`/location-terms/`는 게시했으므로 바꾸지 않기로 한 경로입니다(`.planning/baseline/URLS.md`의 「경로 고정(D-15)」, D-12의 one-way). 그런데 GSD 밖의 세션도 따르는 두 `CLAUDE.md`의 규칙에는 다음 문제가 있습니다.

- 「경로를 바꾸지 않고 리디렉션도 걸지 않습니다」와 「배포할 때마다 200과 제목을 확인합니다」에는 `/privacy-policy/`, `/terms/`, `/data-deletion/`만 있습니다. 이번에 고친 것은 앵커를 바꾸지 않는다는 규칙뿐입니다.
- 위치약관 설명에는 「콘솔 등록 없음」이라고만 있고(`CLAUDE.md:56`, `.claude/CLAUDE.md:423`), 경로를 바꿀 수 없다는 말이 없습니다.
- `check-site.sh`의 기대값 주석은 「이후 단계에서 바뀌면 여기만 고친다」고 하고, 제목을 고정하는 문서로 「법적 URL 3개」만 듭니다. 3번이 위치약관 파일이 없다고 실패해도, 주석만 보면 기대값의 경로를 바꿔도 되는 것처럼 읽힙니다.

문서를 대조해 확인했습니다. 실제로 경로를 바꿔 보지는 않았습니다(추론만). 3번은 지금 파일이 있는지와 제목만 봅니다. 파일을 옮기면서 기대값과 링크까지 함께 바꾸면 막지 못합니다.
**Fix:** 원본인 `.planning/ROADMAP.md`의 Ground Rules와 두 `CLAUDE.md`의 규칙에 `/location-terms/`를 더하고, 「세 URL」을 「네 URL」로 고칩니다. `check-site.sh:21`의 주석에도 위치약관의 경로를 바꾸지 않는다고 적습니다. 예: 「법적 URL 3개의 제목은 Ground Rule로, 위치약관의 경로는 D-12·D-15로 고정한다」. 앱과 콘솔이 여는 `/support/`도 여기에 넣을지 함께 정합니다. 두 약관의 파일과 출력은 바뀌지 않습니다.

### WR-05: Already-defended-elsewhere — 점검 10번의 「페이지 없이 링크가 있음」은 3번이 이미 잡음

**File:** `scripts/check-site.sh:227-233`, `scripts/check-site.sh:27`, `scripts/check-site.sh:80-87`
**Category:** necessity
**Issue:**
231행의 조건은 위치약관 페이지가 없을 때만 참입니다. 그런데 `EXPECTED_TITLES`에 `location-terms/index.html`이 있어서(27행), 이 파일이 없으면 링크가 있든 없든 82행이 먼저 실패로 셉니다. 따라서 이 조건 때문에 통과가 실패로 바뀌는 경우는 없습니다. 기대 제목과 이 조건은 같은 커밋(`9e572b8`)에서 들어갔으므로, 이 조건이 따로 필요했던 커밋도 없습니다.

재현함: 임시 사본에서 `location-terms/`를 지우자 3번의 「문서가 없습니다」와 10번의 「위치약관 페이지 없이 … 링크가 있습니다」가 함께 나왔고 「2건」으로 셌습니다. 05-REVIEW WR-03(점검 7번의 `/support/` 조건)과 같은 종류이며, 그 항목은 아직 `open`입니다.

이 조건이 더하는 것은 링크가 있는 파일의 목록뿐입니다. `href="/location-terms/`로 시작하는 링크만 보므로, 오타가 난 링크(`/location-term/`)는 잡지 못합니다.
**Fix:** 227-233행을 지우고, 머리 주석(12행)과 문서의 10번 설명에서 「링크가 있으면 그 페이지가 있음」을 뺍니다. 점검할 대상을 넓히려면 WR-02에 적은 내부 링크 점검으로 바꿉니다. 점검을 빼는 일이므로 사용자가 정합니다. 7번의 `/support/` 조건도 함께 정합니다.

## Info

### IN-01: 점검 10·11번은 권리 조항의 이메일, 책임자 이메일, 「회사」를 정의한 소개 문단을 보지 않음

**File:** `scripts/check-site.sh:213-217`, `scripts/check-site.sh:239-264`, `location-terms/index.html:9`, `location-terms/index.html:89`, `location-terms/index.html:114`, `terms/index.html:9`
**Issue:**
재현함: 아래 두 가지를 따로 바꿔 보았고, 두 경우 모두 점검이 통과했습니다.

- 위치약관에서 `#rights`의 「지원 이메일」 문단과 `#manager`의 「이메일」 줄을 지웠습니다. `#rights`에는 「요구는 지원 이메일로 받습니다」가 그대로 있지만, 그 조항에 주소가 없습니다.
- 두 약관에서 「(이하 "회사")」가 있는 소개 문단을 지웠습니다. 본문에는 「회사는 …」이 남지만 「회사」의 정의가 없습니다.

`_data` 값을 비우면 10번이 `#operator`의 상호나 이메일이 없다고 실패하므로 푸시가 막힙니다. 그래서 이 결함은 약관 파일을 직접 고칠 때만 생깁니다. 10번은 머리 주석에 적힌 점검을 모두 하므로 Info로 둡니다.
**Fix:** `check_lt_row`의 정규식에서 `<li>`를 `<${5:-li}>`로 바꾸고, 함수 설명 주석에 다섯째 인수(줄의 요소, 기본 `li`)를 더합니다. 그리고 10번의 `check_lt_row` 네 줄 다음에 아래 두 줄을 더합니다. 임시 사본에서 시험했습니다. 지금 파일은 통과했고, 위의 이메일 두 줄을 지우면 둘 다 잡았습니다. 소개 문단은 두 약관의 본문에서 `(이하 "회사")`를 찾는 방법으로 확인할 수 있습니다(시험하지 않음). 두 약관의 파일과 출력은 바뀌지 않습니다.
```bash
check_lt_row manager '책임자 조항' '이메일: ' '<a href="mailto:[^[:space:]"]'
check_lt_row rights '권리 조항' '지원 이메일: ' '<a href="mailto:[^[:space:]"]' p
```

### IN-02: 값이 비면 위치약관에 빈 조항이 생기고, 본문에 없는 이메일을 안내함

**File:** `location-terms/index.html:88-100`, `location-terms/index.html:108-121`
**Issue:**
재현함: 임시 사본에서 `support_email`과 `representative`를 비우고 빌드했습니다.

- `#rights`에는 mailto가 하나도 없는데, 「지원 이메일」을 쓰라는 문장이 세 줄 남습니다.
- `#manager`에는 `h2`만 남고, 목차에는 그 조항의 링크가 그대로 있습니다.

`support_email`과 `representative`를 하나씩 비우면 점검이 실패합니다. 그래서 점검을 건너뛰거나(훅이 꺼진 클론, `--no-verify`) 로컬에서 미리 볼 때만 생깁니다. 지금 게시본에는 영향이 없습니다. 07-REVIEW WR-04와 같은 종류입니다.
**Fix:** 이것만 고치려고 승인한 파일을 바꾸지 않는 편이 좋습니다. 다음 개정 때 값이 필요한 문장을 같은 조건 안에 넣을지 정합니다. 값이 있을 때의 출력을 그대로 두면 게시된 문구는 바뀌지 않습니다. 그래도 파일의 blob은 바뀌므로 다시 승인받아야 합니다. 값이 있을 때의 출력까지 바꾸려면 개정 절차를 따릅니다.

### IN-03: 이용약관의 위치약관 링크에 앵커를 붙이면 점검 11번이 「링크가 없습니다」로 실패함

**File:** `scripts/check-site.sh:255-257`
**Issue:**
255행은 `<a href="/location-terms/"`까지 똑같은 글자를 찾습니다. 그래서 위치약관의 특정 조항으로 가는 올바른 링크도 없는 것으로 봅니다.

재현함: 이용약관의 링크를 `/location-terms/#service`로 바꾸자 「이용약관 본문에 위치약관 링크가 없습니다」로 실패했습니다. 잘못된 파일이 통과하는 것은 아니지만, 다음 개정에서 올바른 링크로 바꿔도 푸시가 막히고 메시지도 실제와 다릅니다.
**Fix:** 앵커가 있는 링크와 없는 링크를 모두 받습니다. 앵커가 실제로 있는지는 WR-02의 내부 링크 점검이 봅니다. 아래 정규식은 전체 점검에 넣어 시험하지 않았습니다. 두 약관의 파일과 출력은 바뀌지 않습니다.
```bash
printf '%s\n' "$tm_body" | grep -qE '<a href="/location-terms/(#[a-z0-9-]+)?"'; tm_rc=$?
```

### IN-04: 위치약관의 Liquid 주석 때문에 출력에 빈 줄이 남아 작성 규칙의 설명과 다름

**File:** `location-terms/index.html:147-149`, `CLAUDE.md:77`, `.claude/CLAUDE.md:188`
**Issue:**
`CLAUDE.md:77`은 주석을 0열에 두고 다음 줄을 `{%-`로 시작하면 출력에 빈 줄이 생기지 않는다고 설명합니다. 위치약관은 이 규칙대로 썼지만, 빌드한 `#operator`의 `h2` 다음에 빈 줄이 하나 있습니다(재현함). 화면에는 차이가 없습니다. 07-REVIEW IN-01과 원인이 같으며, 규칙을 고치지 않아 새 문서에서도 같은 일이 생겼습니다.
**Fix:** 약관은 그대로 두고 규칙의 설명을 고칩니다. 예: 「빈 줄이 하나 남을 수 있지만 화면에는 차이가 없다」. 원본 `.planning/codebase/CONVENTIONS.md`와 루트 `CLAUDE.md`를 고치고 `.claude/CLAUDE.md`를 다시 만듭니다. 약관의 주석을 고치면 문구는 바뀌지 않지만, 출력의 빈 줄과 승인한 blob이 바뀝니다.

### IN-05: 「법적 페이지 4종」 설명의 기준 시점이 위치약관을 만들기 전인 2026-11로 남아 있음

**File:** `CLAUDE.md:106`, `.claude/CLAUDE.md:75`
**Issue:**
두 문장은 위치약관을 넣어 「4종」으로 고쳤지만 「(2026-11 기준)」은 그대로입니다. 위치약관은 2026-12-01에 만들고 게시했으므로, 2026-11에는 이 페이지가 없었습니다. 방침 표의 머리글은 이번에 「2026-12 기준」으로 바꿨지만 이 두 곳은 바꾸지 않았습니다. 문서를 대조해 확인했습니다.
**Fix:** `CLAUDE.md:106`과 `.planning/codebase/STACK.md`의 해당 줄을 「2026-12 기준」으로 고치고, `.claude/CLAUDE.md`를 다시 만듭니다. 두 약관의 파일과 출력은 바뀌지 않습니다.

### IN-06: 보관본에 검색 제외를 계속 둔다는 규칙을 점검하지 않음

**File:** `scripts/check-site.sh:164-264`, `CLAUDE.md:31`, `.claude/CLAUDE.md:206`
**Issue:**
현행 문서에 `noindex`가 없는지는 점검하지만, 보관본에 `noindex`가 있는지는 점검하지 않습니다.

재현함: 임시 사본에서 처리방침 보관본 두 개의 front matter에 있는 `noindex`를 지워도 점검이 통과했습니다. 보관본은 현행본을 바탕으로 만들고 현행본에는 `noindex`가 없으므로, 보관본을 만들 때 빠뜨릴 수 있습니다. 앞으로 두 약관도 같은 방식으로 보관합니다. 이 규칙은 Phase 7에서 정했고, 지금 보관본 두 개에는 `noindex`가 있으므로 Info로 둡니다.
**Fix:** 보관본 경로(`privacy-policy/20*/index.html`, `terms/20*/index.html`, `location-terms/20*/index.html`)마다 `name="robots" content="noindex"`가 있는지 확인합니다. 맞는 파일이 없는 경로는 건너뜁니다. 영문판을 만들면 그 보관본 경로도 더합니다. 두 약관의 파일과 출력은 바뀌지 않습니다.

---

_Reviewed: 2026-12-01T14:47:20Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
