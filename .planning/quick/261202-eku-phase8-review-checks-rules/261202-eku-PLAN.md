---
phase: quick-261202-eku
plan: 01
type: execute
wave: 1
depends_on: []
files_modified: [scripts/check-site.sh, README.md, CLAUDE.md, .claude/CLAUDE.md, .planning/codebase/STACK.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/STRUCTURE.md, .planning/codebase/TESTING.md, .planning/ROADMAP.md, .planning/baseline/URLS.md]
autonomous: true
requirements: [SITE-05, LOC-02, LOC-03, BIZ-07]

estimate:
  tokens: 140000
  raw_tokens: 140000
  tasks: 3
  confidence: low

must_haves:
  truths:
    - "macOS `/bin/bash` 3.2에서 `LC_ALL=en_US.UTF-8`과 `LC_ALL=C` 두 로캘 모두 지금 트리가 `scripts/check-site.sh`를 통과하고, 세 커밋 뒤의 production 빌드 출력은 작업 전 기준 빌드와 `diff -r`로 같다"
    - "`_data/company.yml`의 비어 있지 않은 값에 글자나 숫자가 하나도 없으면(U+0020·U+3000·U+00A0·U+200B) 두 로캘 모두 점검 12번이 실패하고, 메시지에는 키 이름만 나온다"
    - "다섯 문서의 고정 앵커 62개 가운데 하나라도 출력의 `<section id=\"…\">`에서 사라지면 점검 13번이 그 문서 경로와 앵커를 적고 실패한다"
    - "위치약관의 책임자 이메일 줄·권리 조항 지원 이메일 문단·「(이하 \"회사\")」 소개 문단이나 이용약관의 소개 문단을 지우면 10·11번이 실패하고, 이용약관의 위치약관 링크에 `#앵커`가 붙어도 11번은 통과한다"
    - "보관본(`privacy-policy/20*/`, `terms/20*/`, `location-terms/20*/`)에서 검색 제외를 지우면 점검 14번이 실패한다"
    - "`support/`나 `location-terms/`를 지운 빌드는 점검 3번 하나로만 실패한다(1건). 7번과 10번의 「링크→페이지」 중복 조건이 없다"
    - "ROADMAP Ground Rules와 두 `CLAUDE.md`의 방침 구간이 경로를 고정하는 URL 다섯 개를 똑같이 적고, 두 사본의 방침 구간은 서로 같다. 점검 목록을 설명하는 모든 문서가 열네 가지와 새 항목을 적는다"
    - "새 줄·커밋 메시지·하네스 출력에 `_data` 사업자 값이 없다"
  artifacts:
    - path: "scripts/check-site.sh"
      provides: "푸시 전 점검 열네 가지 (12 사실값 글자, 13 고정 앵커, 14 보관본 검색 제외 추가, 10·11 확장, 7·10 중복 조건 삭제)"
      contains: "고정 앵커가 없습니다"
    - path: ".planning/baseline/URLS.md"
      provides: "/support/ 경로 고정 상태와 결정 출처"
      contains: "quick 261202-eku"
    - path: "CLAUDE.md"
      provides: "경로 고정 URL 다섯 개 규칙, 고친 주석 규칙, 점검 열네 가지 설명"
      contains: "다섯 URL"
  key_links:
    - from: ".githooks/pre-push"
      to: "scripts/check-site.sh"
      via: "main 푸시마다 scripts/check-site.sh <커밋> 호출"
      pattern: "check-site.sh"
    - from: "scripts/check-site.sh"
      to: "_data/company.yml"
      via: "점검 12번이 \"$SRC/_data/company.yml\" 원본 값을 ruby YAML로 읽음"
      pattern: "company.yml"
    - from: ".planning/codebase/ARCHITECTURE.md"
      to: ".claude/CLAUDE.md"
      via: "node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md 재생성"
      pattern: "GSD:architecture-start"
---

<objective>
Phase 8 코드 리뷰(08-REVIEW.md) 후속 작업 세 묶음을 커밋 세 개로 끝낸다. 결정은 모두 사용자가 2026-12-02에 내렸고 잠겨 있다.

- Task A (WR-01·WR-02·IN-01·IN-03·IN-06): `scripts/check-site.sh`에 점검 12·13·14번을 더하고 10·11번을 넓힌다. 점검 목록을 설명하는 문서도 같은 커밋에서 맞춘다. 06-REVIEW WR-03과 07-REVIEW WR-03도 함께 닫는다.
- Task B (WR-05, 05-REVIEW WR-03): 7번과 10번의 「링크가 있으면 페이지가 있음」 조건을 지운다. 3번이 이미 잡는 중복 조건이다. 문서의 같은 설명도 지운다.
- Task C (WR-04 + 사용자 추가 결정, IN-04, IN-05; 07-REVIEW IN-01): 경로 고정 규칙을 URL 다섯 개로 넓힌다. Liquid 주석 규칙의 빈 줄 설명과 「법적 페이지 4종」 기준 시점을 고친다. 사이트 출력은 바뀌지 않는다.

목적: 앞으로 `_data` 값이나 약관 파일을 바꿀 때 점검과 작업 규칙이 결함을 놓치지 않게 한다. 사이트 출력은 세 커밋 모두 바이트까지 그대로다.
산출물: 커밋 세 개(푸시 안 함)와 `.planning/quick/261202-eku-phase8-review-checks-rules/261202-eku-SUMMARY.md`.

모양: 오케스트레이터가 정한 대로 `type="auto"` 작업 셋을 A → B → C 순서로 하고 작업마다 커밋 하나다. checkpoint는 없다. tracer-first는 적용하지 않는다(새 실행 경로가 없고, 작업마다 스크래치 변이 하네스로 양쪽을 증명한다). Task A는 파일이 다섯 개를 넘는다. 점검 목록 문서를 같은 커밋에서 맞춰야 하는 잠긴 결정 때문이다.
범위 밖: WR-03·IN-02(오케스트레이터가 deferred로 기록), REVIEW-DISPOSITION 파일, `.planning/STATE.md`, 푸시, 전체 내부 링크 점검(사용자가 거절함). `.planning/codebase/CONCERNS.md`는 고치지 않는다(STATE.md의 Phase 8 항목대로 다음 원본 맵 갱신 때 고친다). `.planning/research/`, `.planning/phases/`, 끝난 quick 폴더도 고치지 않는다.
</objective>

<execution_context>
@~/.claude/gsd-core/workflows/execute-plan.md
@~/.claude/gsd-core/templates/summary.md
</execution_context>

<context>
@.planning/STATE.md
@CLAUDE.md
@.claude/CLAUDE.md
@.planning/phases/08-terms-location-terms/08-REVIEW.md
@scripts/check-site.sh

공통 약속 (세 작업 모두):
- 경로는 모두 저장소 루트 기준이고 명령은 cwd = 저장소 루트에서 실행한다.
- 스크래치 폴더: 실행자 세션의 scratchpad 아래 `eku` 폴더이다. 이 계획에서는 `S="${EKU_SCRATCH:?}"`로 쓴다. Bash 호출마다 셸 상태가 사라지므로, S를 쓰는 명령은 매번 `EKU_SCRATCH=<scratchpad 절대 경로>/eku bash -c '…'`처럼 앞에 붙여 실행한다. 공개 저장소에 들어가는 이 계획과 커밋에는 로컬 절대 경로를 적지 않는다. SUMMARY에도 `$S/…`로만 적는다. 사본, 하네스, 빌드는 모두 여기에 둔다. 저장소 안에서 변이 시험을 하지 않는다. 안전 훅이 `bash -c` 안의 `rm`을 막으니 우회하지 말고 남겨 둔다. 다시 만들 때는 이름에 `$(date +%s)`나 짧은 SHA를 붙인다.
- 빌드 명령은 점검 스크립트와 같다: `JEKYLL_ENV=production bundle exec jekyll build --safe -s <원본> -d <출력>`. 원본은 `git archive -o <tar> <커밋>`으로 묶은 뒤 `tar -x -C <폴더> -f <tar>`로 푼다(파이프로 이으면 git의 실패가 가려진다). 스크래치는 이미 실제 경로(`/private/tmp/...`)라 `--safe` include 문제가 없다.
- 하네스 사본 만드는 법(작업 A·B 공통, 이 계획을 쓸 때 시험해 통과함): `rsync -a --exclude=/vendor --exclude=/_site --exclude=/.jekyll-cache --exclude=/prepare "<저장소>/" "<사본>/"` 다음에 `ln -s "<저장소>/vendor" "<사본>/vendor"`. 사본의 `.bundle/config`가 symlink된 `vendor/bundle`을 찾는다. 실행은 `(cd "<사본>" && LC_ALL=<로캘> /bin/bash scripts/check-site.sh) > <로그> 2>&1`이다.
- 사본 복구는 경로를 지정해 `cp "<저장소>/<경로>" "<사본>/<경로>"`로 한다. 사본에서 `git checkout -- .`을 쓰면 시험할 수정본 `scripts/check-site.sh`까지 HEAD로 되돌아가므로 쓰지 않는다. 폴더를 빼는 시험(작업 B)은 `mv`로 스크래치의 다른 곳에 옮겼다가 되돌린다.
- 변이가 헛돌지 않게 한다. 파일을 바꾸는 경우마다 실행 전에 `cmp -s "<저장소>/<경로>" "<사본>/<경로>"`가 실패해야(달라야) 하고, 복구한 뒤에는 성공해야(같아야) 한다. 어긋나면 그 경우를 NG로 센다. 특히 IN-03의 통과 경우(`/location-terms/#service`)는 바꾸기가 헛돌면 정규식을 시험하지 않고도 OK가 나오므로 이 확인이 꼭 필요하다. 폴더를 옮기는 경우는 실행 전에 `[ ! -e "<사본>/<폴더>" ]`, 되돌린 뒤에 `[ -f "<사본>/<폴더>/index.html" ]`를 확인한다.
- 시험 값은 가짜 값만 쓴다. 보이지 않는 글자는 파일이나 명령에 그 글자로 넣지 않는다. YAML 큰따옴표 escape(`"\u3000"`, `"\u00A0"`, `"\u200B"`, 보통 공백은 `" "`)를 백슬래시와 u 두 글자로 써서 넣는다. 값 바꾸기는 `ruby -E UTF-8 -i -pe`에서 대체 글을 `%q(...)`로 쓰는 방법을 권한다(백슬래시가 그대로 남는다). BSD `sed`의 대체 글에서는 백슬래시를 두 번 써야 남으므로, sed를 쓰면 바꾼 뒤 그 줄에 `\u` 여섯 글자가 있는지 확인한다. 변이 명령은 시험 로캘과 상관없이 `LC_ALL=en_US.UTF-8`로 돌린다. 점검 스크립트 실행에만 시험 로캘을 쓴다.
- `_data/company.yml`의 실제 값은 출력하지 않는다(`cat`, 출력 줄 grep 결과 등). 하네스는 경우마다 `OK|NG <이름> <로캘> <건수>` 한 줄만 찍고 로그는 스크래치 파일에 둔다. 출력 줄을 보여야 하면 값이 나올 수 있는 줄은 빼고, 메시지 머리만 보인다.
- 하네스는 빌드를 수십 번 하므로 Bash 도구의 timeout을 600000ms로 주거나 `run_in_background`로 돌린다. 한국어가 많은 스크립트는 heredoc을 쓰지 말고 Write 도구로 스크래치 파일에 써서 `/bin/bash`로 돌린다. 변수 바로 뒤에 한국어가 오면 `${n}`처럼 중괄호를 쓴다.
- 커밋 전에 늘 다음을 한다. (1) `scripts/check-site.sh`와 `LC_ALL=C /bin/bash scripts/check-site.sh`가 통과한다. (2) `git diff --quiet -- .planning/STATE.md`이 아니면 `git checkout -- .planning/STATE.md`로 되돌리고 커밋에 넣지 않는다(훅이 `stopped_at`를 바꿀 수 있다). (3) 파일은 경로를 지정해 stage한다. `_data/`·페이지 파일·`_includes/`·`_layouts/`·`_config.yml`은 stage하지 않는다.
- 커밋 메시지는 Conventional Commits이다. prefix는 영어, 제목과 본문은 한국어로 쓰고, 끝 줄은 `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`이다. 점검 스크립트 커밋은 이 파일의 이전 커밋(`build: …`)을 따라 `build(quick-261202-eku): …`로 쓰고, 규칙 문서 커밋은 `docs(quick-261202-eku): …`로 쓴다. 푸시하지 않는다.
- `.claude/CLAUDE.md`의 GSD 생성 구간(project·stack·conventions·architecture)은 직접 고치지 않는다. 원본(`.planning/codebase/*.md`)을 고친 뒤 `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md`로 다시 만든다. HEAD에서 이 명령을 돌리면 파일이 바뀌지 않는 것을 계획할 때 확인했다. 방침 구간(파일 맨 위부터 `<!-- GSD:project-start` 앞까지)은 손으로 관리한다.

고정 앵커 62개 (계획할 때 원본 다섯 파일의 `<section id>`와 대조해 같음을 확인함):
- `terms/index.html` (18): contents purpose definitions changes service account withdrawal courses user-duties reports map-data location privacy safety service-changes disclaimer governing-law history
- `location-terms/index.html` (16): contents purpose changes service fees retention records third-party rights children manager damages disclaimer disputes operator history
- `privacy-policy/index.html` (17): contents purpose items providers children retention destruction third-party processors transfer location security auto-collection rights officer remedies history
- `data-deletion/index.html` (8): request location google apple facebook kakao naver line
- `support/index.html` (3): contact report faq
</context>

<tasks>

<!-- planner-discipline-allow: 공백뿐인 값도 막는다 -->
<!-- planner-discipline-allow: 링크가 있으면 -->
<!-- planner-discipline-allow: 페이지 없는 링크 -->
<!-- planner-discipline-allow: 그리로 가는 링크 -->

<task type="auto">
  <name>Task A: 점검 12·13·14번 추가, 10·11번 확장, 점검 목록 문서 동기화 (WR-01·WR-02·IN-01·IN-03·IN-06)</name>
  <files>scripts/check-site.sh, README.md, CLAUDE.md, .planning/codebase/STACK.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/STRUCTURE.md, .planning/codebase/TESTING.md, .claude/CLAUDE.md</files>
  <read_first>scripts/check-site.sh (전체), .planning/phases/08-terms-location-terms/08-REVIEW.md (WR-01·WR-02·IN-01·IN-03·IN-06의 재현과 수정 제안), CLAUDE.md의 Deploy 절, .planning/codebase/STACK.md·CONVENTIONS.md·ARCHITECTURE.md·STRUCTURE.md·TESTING.md에서 check-site를 설명하는 줄</read_first>
  <action>
0. 기준 만들기(수정 전): `BASE=$(git rev-parse HEAD)`를 `$S/base/SHA`에 적고, BASE를 `$S/base/src`에 git archive로 풀어 `$S/base/site`로 production 빌드한다. 이 빌드가 세 작업 모두의 「출력 동일」 기준이다. `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md`를 한 번 돌려 `git status --porcelain`이 비어 있는지 본다. 비어 있지 않으면 그 diff를 SUMMARY에 적고, 이후 재생성 diff에서 이번 수정과 상관없는 줄이 섞이지 않게 살핀다.

1. 점검 12번 (WR-01, 사실값에 글자가 있음): 11번 블록 뒤, 끝의 `errors` 판정 앞에 구획 머리 `# ── 12. 사실값 글자 (_data/company.yml 원본 값, 로캘과 무관, 08-REVIEW WR-01) ──`과 설명 주석을 두고 블록을 더한다. `ruby -ryaml -e`로 `"$SRC/_data/company.yml"`을 `File.read(ARGV[0], encoding: "UTF-8")`와 `YAML.safe_load`로 읽는다. 값이 빈 문자열이 아니면서 `[[:alnum:]]`이 하나도 없는 키 이름만 한 줄에 하나씩 찍는다(08-REVIEW WR-01의 Ruby 식 그대로). 값은 절대 찍지 않는다. ruby 종료 코드가 0이 아니면 problem 「점검 12번 ruby가 실패했습니다 (종료 코드 N)」를 낸다. 키가 하나라도 나오면 problem 「글자가 없는 사실값이 있습니다 (_data/company.yml): 키 키 」를 낸다. 키 목록은 따옴표 없는 확장의 단어 나누기에 기대지 말고 `printf '%s' "$blank" | tr '\n' ' '`로 만든다. 빈 값(`""`)은 지금처럼 10·11번이 맡는다는 것을 주석에 적는다. 점검 3번이 문서를 못 찾아도 이 항목은 원본만 보므로 늘 돈다.

2. 점검 10·11번 주석 바로잡기 (WR-01): 출력 쪽 첫 글자 점검은 그대로 둔다. 다만 주석 세 곳이 로캘과 상관없이 공백뿐인 값을 막는다고 말하므로 고친다. (a) 10번 머리 주석 줄의 「공백뿐인 값도 막는다.」, (b) `check_lt_row` 설명 주석 줄의 「정규식이 요구하는 값의 첫 글자가 공백이면 빈 값으로 본다.」, (c) 11번 머리 주석 줄의 「공백뿐인 값도 막는다.」. 세 곳 모두 다음 뜻으로 바꾼다. 「출력의 첫 글자가 공백이면 여기서도 막지만 로캘에 따라 다르다(`LC_ALL=C`에서는 전각 공백·줄바꿈 없는 공백을 놓치고, 폭 없는 공백은 늘 놓친다). 글자나 숫자가 없는 값은 12번이 원본 값으로 막는다.」 (b)는 함수 설명이므로 짧게 「첫 글자가 공백이면 빈 값으로 본다(로캘에 따라 다르다, 12번 참고)」로 쓴다. 고친 뒤 파일에 「공백뿐인 값도 막는다」가 남지 않아야 한다.

3. 점검 10번 확장 (IN-01): `check_lt_row`에 다섯째 인수(줄을 감싼 요소, 기본 `li`)를 더한다. grep 정규식의 `<li>`를 `<${5:-li}>`로 바꾸고 함수 설명 주석에 다섯째 인수를 적는다. 기존 네 호출 다음에 두 호출을 더한다. 하나는 `check_lt_row manager '책임자 조항' '이메일: ' '<a href="mailto:[^[:space:]"]'`이고, 다른 하나는 `check_lt_row rights '권리 조항' '지원 이메일: ' '<a href="mailto:[^[:space:]"]' p`이다. `<li>이메일: ` 줄은 `#manager`와 `#operator`에 똑같이 있지만, 함수가 조항 하나만 뽑으므로 섞이지 않는다. 본문 블록을 뽑는 함수 `extract_doc_body`(인수: 파일)를 10번 앞에 정의한다. 11번이 쓰는 awk(시작 `^ *<div class="rp-doc">$`, `</article>`·`</main>`에서 끝 못 찾음, 16칸 `</div>`에서 `ok`, `END{exit !ok}`)를 글자까지 그대로 옮긴다. 이 함수는 본문을 찍고 awk 종료 코드를 돌려준다. 11번은 인라인 awk 대신 이 함수를 쓴다. 11번의 메시지와 종료 코드 처리는 바꾸지 않는다(DRY). 10번의 `if [ -f "$lt" ]` 안에서 이 함수로 위치약관 본문을 뽑는다. 종료 코드가 2 이상이면 「점검 10번 awk가 실패했습니다 (종료 코드 N, 본문)」, 1이면 「위치약관 본문(.rp-doc)의 시작이나 끝을 찾지 못해 「(이하 "회사")」 소개 문단을 확인할 수 없습니다: /location-terms/」를 낸다. 0이면 `grep -qF '(이하 "회사")'`로 본다. 못 찾으면 「위치약관 본문에 「(이하 "회사")」 소개 문단이 없습니다: /location-terms/」, grep 종료 코드가 2 이상이면 「점검 10번 grep이 실패했습니다 (종료 코드 N, 소개 문단)」를 낸다. 소개 문단은 `section` 밖 최상위 `<p>`라서 `check_lt_row`로는 닿지 않는다.

4. 점검 11번 확장 (IN-01·IN-03): 11번의 본문 확인 `else` 안에 같은 모양으로 `(이하 "회사")` 확인을 더한다. 메시지는 「이용약관 본문에 「(이하 "회사")」 소개 문단이 없습니다: /terms/」와 「점검 11번 grep이 실패했습니다 (종료 코드 N, 소개 문단)」이다. 위치약관 링크 확인은 고정 문자열 grep 대신 `grep -qE '<a href="/location-terms/(#[a-z0-9-]+)?"'`로 바꿔 앵커가 있든 없든 받는다. 메시지는 그대로 둔다.

5. 점검 13번 (WR-02, 고정 앵커): 구획 머리 `# ── 13. 고정 앵커 62개 (콘솔·영문판·앱이 씀, D-22·Phase 5 D-13·Phase 8 D-62·D-63) ──`을 두고 함수 `check_anchors <파일> <앵커…>`를 더한다. 파일이 없으면 아무것도 하지 않고 돌아간다(`[ -f "$DEST/$f" ] || return`, 3번이 이미 셌다). 이 가드가 없으면 문서 하나가 없을 때 앵커마다 실패가 쌓여 작업 B의 증명이 흐려진다. 앵커마다 `grep -qF "<section id=\"${a}\">" "$DEST/$f"`를 돌린다. 종료 코드가 2 이상이면 「점검 13번 grep이 실패했습니다 (종료 코드 N, /문서/)」, 1이면 「고정 앵커가 없습니다: /문서/#앵커」를 낸다. 문서 표기는 `/${f%index.html}`로 만든다(예: `/terms/#map-data`). context의 목록 다섯 줄 그대로 다섯 번 부른다. 전체 내부 링크 점검은 더하지 않는다.

6. 점검 14번 (IN-06, 보관본 검색 제외): 구획 머리 `# ── 14. 보관본 검색 제외 (Phase 7 D-17) ──`을 둔다. `"$DEST"/privacy-policy/20*/index.html "$DEST"/terms/20*/index.html "$DEST"/location-terms/20*/index.html`을 for로 돈다. nullglob에 기대지 않고 `[ -f "$f" ] || continue`로 맞는 파일이 없는 패턴을 건너뛴다. 파일마다 `grep -qF 'name="robots" content="noindex"'`를 본다(출력 meta는 `<meta name="robots" content="noindex" />`). 종료 코드가 2 이상이면 「점검 14번 grep이 실패했습니다 (종료 코드 N, 경로)」, 1이면 「보관본에 검색 제외(noindex)가 없습니다: /privacy-policy/2026-11-30/」 꼴의 메시지를 낸다. 경로 표기는 `${f#"$DEST"}`에서 `index.html`을 뗀 것이다. 영문판 보관본이 생기면 패턴을 더한다는 주석을 둔다.

7. 머리 주석: 2행의 개수 낱말(지금 11)을 「열네 가지」로 바꾼다. 10번 줄에 「책임자 조항(#manager)에 이메일(mailto) 줄, 권리 조항(#rights)에 지원 이메일(mailto) 문단, 본문에 「(이하 "회사")」 소개 문단」을, 11번 줄에 「본문에 「(이하 "회사")」 소개 문단」과 「위치약관 링크는 `#앵커`가 붙어도 된다」를 더한다. 12·13·14번 줄을 새로 쓴다. 7번과 10번 줄의 링크 조건 문구는 작업 B가 지우므로 여기서는 그대로 둔다. 1~11번의 번호와 기존 메시지는 바꾸지 않는다. bash 3.2에서 돌아야 하므로 연관 배열과 mapfile을 쓰지 않는다. 모든 확장에 따옴표를 붙이고, grep·awk 종료 코드 2 이상을 실패로 세는 기존 모양을 따른다.

8. 증명 하네스 (스크래치, 커밋 안 함): Write 도구로 `$S/harness-a.sh`를 쓰고 저장소 루트에서 `/bin/bash "$S/harness-a.sh"`로 돌린다. 하네스는 context의 방법으로 사본 `$S/copy-a-<시각>`을 만든다. 각 경우는 변이 → 실행 → 판정 → `cp`로 복구 순서이다. 판정은 기대가 통과면 종료 코드 0이고, 아니면 0이 아니면서 로그에 기대 문자열이 있어야 한다. 건수를 정한 경우는 로그에 `실패 — N건`도 있어야 한다. 모든 경우를 `LC_ALL=en_US.UTF-8`과 `LC_ALL=C`에서 한 번씩 돌린다(약 42번 빌드).
   - 기준: 변이 없음 → 통과.
   - WR-01: `address`와 `support_email` 각각의 값을 `" "`, `"\u3000"`, `"\u00A0"`, `"\u200B"`로 바꾼다. 기대 문자열은 「글자가 없는 사실값이 있습니다」이고, 같은 줄에 그 키 이름이 있어야 한다. `"\u200B"`(두 로캘)와 C 로캘의 `"\u3000"`·`"\u00A0"`는 기존 10·11번이 놓치므로 `실패 — 1건`이어야 한다. 나머지는 기존 점검도 함께 걸리므로 기대 문자열만 본다.
   - WR-02: `location-terms/index.html`의 `<section id="rights">`를 `user-rights`로 바꾸면 「고정 앵커가 없습니다: /location-terms/#rights」와 2건이다(10번의 rights 줄도 조항을 못 찾음). `terms/index.html`의 `map-data`→`map`은 「/terms/#map-data」 1건, `privacy-policy/index.html`의 `officer`→`officers`는 「/privacy-policy/#officer」 1건, `data-deletion/index.html`의 `facebook`→`fb`는 「/data-deletion/#facebook」 1건, `support/index.html`의 `faq`→`faqs`는 「/support/#faq」 1건이다.
   - IN-01: `location-terms/index.html`에서 `<section id="manager">`~`</section>` 범위 안의 `<li>이메일: ` 줄을 지운다. 줄 번호는 그 범위로 좁힌 awk로 찾고, `#operator`의 같은 줄은 건드리지 않는다. 기대는 「책임자 조항(#manager)에 「이메일: 」」 1건이다. `<p>지원 이메일: ` 줄을 지우면 「권리 조항(#rights)에 「지원 이메일: 」」 1건이다. `(이하 "회사")` 줄을 지우면 「위치약관 본문에 「(이하 "회사")」 소개 문단이 없습니다」 1건이다. `terms/index.html`에서 `(이하 "회사")` 줄을 지우면 「이용약관 본문에 「(이하 "회사")」 소개 문단이 없습니다」 1건이다. 08-REVIEW는 이 「회사」 점검을 시험하지 않았으므로 여기서 처음 증명한다.
   - IN-03: `terms/index.html`의 `<a href="/location-terms/">`를 `<a href="/location-terms/#service">`로 바꾸면 통과해야 한다. `<a href="/location-term/">`로 바꾸면 「이용약관 본문에 위치약관 링크가 없습니다」 1건이다. 08-REVIEW는 이 정규식도 시험하지 않았다.
   - IN-06: `privacy-policy/2026-11-30/index.html`의 front matter 줄 `noindex: true`를 지우면 「보관본에 검색 제외(noindex)가 없습니다: /privacy-policy/2026-11-30/」 1건이다.
   NG가 하나라도 나오면 원인을 고치고 하네스 전체를 다시 돌린다. 기대 건수가 08-REVIEW의 로캘 표와 다르게 나오면 로그(값이 없는 메시지 줄만)를 보고 원인을 SUMMARY에 적는다. 하네스 결과 줄 전체를 SUMMARY에 옮긴다.

9. 문서 동기화 (같은 커밋): `bash -c 'grep -n -E "<지금 개수 낱말 두 가지>" …'`처럼 verify의 개수 낱말 grep을 문서 여덟 개에 돌려 위치를 찾는다. 기억에 기대지 말고 grep 결과를 따른다. 개수 낱말은 「열네 가지」, CONVENTIONS.md의 「점검 항목은 …다」 꼴은 「열넷」으로 바꾼다. 10·11번 설명에 3·4번의 새 조건을 더하고 12·13·14번 설명을 끝에 더한다. 문서마다 지금의 자세함과 말투를 따른다. 전체 목록을 적는 곳은 CLAUDE.md Deploy 절, STACK.md의 `scripts/check-site.sh` 줄, CONVENTIONS.md의 Linting 줄, TESTING.md의 자동 점검 줄, ARCHITECTURE.md의 「푸시 전 점검」 표 행이다. 짧은 목록을 적는 곳은 README.md의 `scripts/check-site.sh` 줄, ARCHITECTURE.md의 System Overview 줄, STRUCTURE.md의 트리 주석이다. 새 항목 설명은 이 뜻으로 쓴다. 12: `_data/company.yml`의 값이 비어 있지 않으면 글자나 숫자가 하나 이상 있다(원본 값으로 판정, 로캘과 무관, 메시지에는 키 이름만). 13: 고정 앵커 62개(이용약관 18·위치약관 16·처리방침 17·삭제 안내 8·지원 페이지 3)가 출력의 `<section id>`로 있다. 14: 보관본(`privacy-policy/20*/`·`terms/20*/`·`location-terms/20*/`)마다 검색 제외(noindex)가 있다. 7번·10번의 링크 조건 문구는 작업 B가 지우므로 그대로 둔다. CONCERNS.md는 고치지 않는다. 문서를 고친 뒤 `generate-claude-md`로 `.claude/CLAUDE.md`를 다시 만들고, `git diff .claude/CLAUDE.md`가 stack·conventions·architecture 구간의 해당 줄만 바꾸는지 확인한다.

10. 커밋: context의 「커밋 전」 세 단계를 하고 이 작업의 `<files>`만 stage한다. 메시지 예는 「build(quick-261202-eku): 푸시 전 점검에 사실값 글자·고정 앵커·보관본 검색 제외를 더하고 위치약관·이용약관 점검을 넓힘」이다. 본문에 WR-01·WR-02·IN-01·IN-03·IN-06과 함께 닫는 06-REVIEW WR-03·07-REVIEW WR-03을 적고, 값은 적지 않는다. 커밋 뒤 verify의 출력 동일 확인과 값 유출 확인을 돌린다.
  </action>
  <verify>
    <automated>bash -c 'scripts/check-site.sh && LC_ALL=C /bin/bash scripts/check-site.sh && LC_ALL=en_US.UTF-8 /bin/bash scripts/check-site.sh'</automated>
    <automated>bash -c '/bin/bash "${EKU_SCRATCH:?}/harness-a.sh"'   # 모든 줄이 OK, 종료 코드 0 (긴 timeout 또는 background)</automated>
    <automated>bash -c 'grep -c "열네 가지" scripts/check-site.sh'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "고정 앵커가 없습니다" scripts/check-site.sh'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "글자가 없는 사실값이 있습니다" scripts/check-site.sh'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "name=\"robots\" content=\"noindex\"" scripts/check-site.sh'   # [HEAD=0 EXPECT>=1 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "(이하 \"회사\")" scripts/check-site.sh'   # [HEAD=0 EXPECT>=2 @335eabb]</automated>
    <automated>bash -c 'grep -c -E "check_lt_row (manager|rights) .*mailto" scripts/check-site.sh'   # [HEAD=0 EXPECT==2 @335eabb]</automated>
    <automated>bash -c 'grep -c "공백뿐인 값도 막는다" scripts/check-site.sh'   # [HEAD=2 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'cat README.md CLAUDE.md .claude/CLAUDE.md .planning/codebase/STACK.md .planning/codebase/CONVENTIONS.md .planning/codebase/ARCHITECTURE.md .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md | grep -c -E "열한 가지|열하나"'   # [HEAD=12 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'cat README.md CLAUDE.md .claude/CLAUDE.md .planning/codebase/STACK.md .planning/codebase/CONVENTIONS.md .planning/codebase/ARCHITECTURE.md .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md | grep -c -E "열네 가지|열넷"'   # [HEAD=0 EXPECT==12 @335eabb]</automated>
    <automated>bash -c 'diff <(awk "/^## Repository purpose/{exit} f||/^## 이번 마일스톤 방침/{f=1;print}" CLAUDE.md | grep -v "^\$") <(awk "/^<!-- GSD:project-start/{exit} {print}" .claude/CLAUDE.md | grep -v "^\$") && echo POLICY-SAME'   # 방침 구간이 그대로 (이 작업은 방침 구간을 바꾸지 않음)</automated>
    <automated>bash -c 'S="${EKU_SCRATCH:?}"; T="$S/after-$(git rev-parse --short HEAD)"; mkdir -p "$T/src" && git archive -o "$T/src.tar" HEAD && tar -x -C "$T/src" -f "$T/src.tar" && JEKYLL_ENV=production bundle exec jekyll build --safe -s "$T/src" -d "$T/site" >"$T/build.log" 2>&1 && diff -r "$S/base/site" "$T/site" && echo SITE-IDENTICAL'   # 커밋 뒤</automated>
    <automated>bash -c 'S="${EKU_SCRATCH:?}"; F="$S/show-$(git rev-parse --short HEAD).txt"; git show -U0 --format=%B HEAD > "$F" && ruby -ryaml -e "d=YAML.safe_load(File.read(%q(_data/company.yml),encoding:%q(UTF-8))); s=File.read(ARGV[0],encoding:%q(UTF-8)); t=s.each_line.reject{ _1.start_with?(%q(-)) }.join; bad=d.select{ !%w[trade_name store_developer_name].include?(_1) && _2.to_s.size>0 && t.include?(_2.to_s) }.keys; lp=%w[/Users/ /private/tmp/ /private/var/ /var/folders/].select{ t.include?(_1) }; puts bad, lp; exit((bad+lp).empty? ? 0 : 1)" "$F"'   # 커밋 뒤, 종료 코드 0 (키 이름만 출력)</automated>
  </verify>
  <done>점검이 열네 가지가 되었다. 지금 트리는 두 로캘의 bash 3.2에서 통과하고, 하네스의 모든 변이가 기대 메시지와 건수로 실패한다(IN-03 앵커 링크는 통과). 문서 여덟 개와 재생성한 `.claude/CLAUDE.md`가 열네 가지와 새 조건을 적는다. 커밋 하나가 있고, 출력은 기준 빌드와 같으며, 새 줄과 메시지에 사업자 값이 없다.</done>
</task>

<task type="auto">
  <name>Task B: 점검 7·10번의 중복 「링크→페이지」 조건 삭제 (WR-05, 05-REVIEW WR-03)</name>
  <files>scripts/check-site.sh, CLAUDE.md, .planning/codebase/STACK.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/TESTING.md, .claude/CLAUDE.md</files>
  <read_first>scripts/check-site.sh (작업 A 커밋 뒤, 7번과 10번 블록과 머리 주석), 08-REVIEW.md WR-05</read_first>
  <action>
1. RED 증명(수정 전, 스크래치): Write 도구로 `$S/harness-b.sh`를 쓴다. context의 방법으로 사본 `$S/copy-b-<시각>`을 만든다. 경우는 셋이다. (1) 변이 없음 → 통과. (2) 사본의 `location-terms/`를 `$S/off-<시각>-lt`로 `mv` → 실패, 로그에 「문서가 없습니다: /location-terms/index.html」, 그리고 「실패 — 1건」이 있어야 한다. 끝나면 `mv`로 되돌린다. (3) `support/`도 같은 방법이고 「문서가 없습니다: /support/index.html」과 1건을 기대한다. 두 로캘에서 돌린다. 수정 전 스크립트로 먼저 돌리면 (2)와 (3)이 2건으로 NG가 된다. 그 결과를 SUMMARY에 적는다. 3번과 중복 조건이 함께 세는 것을 보여 주는 증거다.

2. 7번 블록: 「6번과 같은 이유로 grep 종료 코드 2 이상은…」 주석부터 `href="/support/` 링크를 모으는 `grep -rlF`, 그 결과로 페이지가 있는지 따지는 `if/elif/fi`까지 지운다. `support/index.html`의 mailto 확인 `if`는 남긴다. 7번 머리 주석 두 줄을 고친다. 「게이트 전에는 /support/ 문서도 그리로 가는 링크도 없으므로…」는 「게이트 전에는 /support/ 문서가 없으므로 이 항목은 그냥 지나간다. 지원 페이지가 없으면 3번이 실패로 센다.」로 바꾼다. 「(연락처 없는 지원 페이지, 페이지 없는 링크)」는 「(연락처 없는 지원 페이지)」로 줄인다. 이 줄들은 작업 A로 줄 번호가 밀렸으므로 줄 번호가 아니라 글로 찾는다.

3. 10번 블록 뒤: 「7번의 /support/ 링크 점검과 같다…」 주석 줄부터 `href="/location-terms/` 링크를 모으는 블록 전체(그 변수 대입과 `if/elif/fi`)를 지운다. 10번 구획 머리의 「페이지 없는 링크 없음, 」을 지운다.

4. 머리 주석: 7번 줄에서 「, /support/ 링크가 있으면 그 페이지가 있다」를, 10번 줄에서 「/location-terms/ 링크가 있으면 그 페이지가 있다」 문장을 지운다. 개수는 열네 가지 그대로다(조건만 지우고 항목은 남는다).

5. 문서: `bash -c 'grep -n "링크가 있으면" …'`을 작업 A의 문서 여덟 개에 돌려 위치를 찾고, 7번·10번 설명에서 그 조건 구절을 지운다. 예를 들어 「지원 페이지가 있으면 연락처(mailto)가 있고 `/support/` 링크가 있으면 그 페이지가 있음」은 「지원 페이지가 있으면 연락처(mailto)가 있음」으로, 「…검색 제외·임시 표시가 없으며 `/location-terms/` 링크가 있으면 그 페이지가 있음」은 「…검색 제외·임시 표시가 없음」으로 쓴다. 앞뒤 쉼표와 조사를 다듬는다. 원본(`.planning/codebase/*.md`)을 고치고 루트 `CLAUDE.md` Deploy 절은 손으로 고친 뒤 `generate-claude-md`로 `.claude/CLAUDE.md`를 다시 만든다.

6. GREEN 증명: 하네스를 다시 돌린다. 두 로캘 모두 (1)은 통과, (2)와 (3)은 정확히 1건이어야 한다. 결과 줄을 SUMMARY에 적는다.

7. 커밋: context의 「커밋 전」 세 단계를 한다. 메시지 예는 「build(quick-261202-eku): 점검 3번과 겹치는 7·10번의 링크→페이지 조건 삭제」이고, 본문에 WR-05와 05-REVIEW WR-03을 적는다. 커밋 뒤 출력 동일 확인과 값 유출 확인을 돌린다.
  </action>
  <verify>
    <automated>bash -c 'scripts/check-site.sh && LC_ALL=C /bin/bash scripts/check-site.sh && LC_ALL=en_US.UTF-8 /bin/bash scripts/check-site.sh'</automated>
    <automated>bash -c '/bin/bash "${EKU_SCRATCH:?}/harness-b.sh"'   # 수정 뒤 모든 줄 OK, (2)(3)은 1건</automated>
    <automated>bash -c 'grep -c sup_links scripts/check-site.sh'   # [HEAD=3 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'grep -c lt_links scripts/check-site.sh'   # [HEAD=3 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'grep -c -E "페이지 없는 링크|그리로 가는 링크|링크가 있으면" scripts/check-site.sh'   # [HEAD=5 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'cat README.md CLAUDE.md .claude/CLAUDE.md .planning/codebase/STACK.md .planning/codebase/CONVENTIONS.md .planning/codebase/ARCHITECTURE.md .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md | grep -c -E "페이지 없는 링크|링크가 있으면"'   # [HEAD=8 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'grep -c "열네 가지" scripts/check-site.sh'   # [HEAD=0 EXPECT==1 @335eabb] 작업 A가 1로 만들고 작업 B 뒤에도 1</automated>
    <automated>bash -c 'diff <(awk "/^## Repository purpose/{exit} f||/^## 이번 마일스톤 방침/{f=1;print}" CLAUDE.md | grep -v "^\$") <(awk "/^<!-- GSD:project-start/{exit} {print}" .claude/CLAUDE.md | grep -v "^\$") && echo POLICY-SAME'</automated>
    <automated>bash -c 'S="${EKU_SCRATCH:?}"; T="$S/after-$(git rev-parse --short HEAD)"; mkdir -p "$T/src" && git archive -o "$T/src.tar" HEAD && tar -x -C "$T/src" -f "$T/src.tar" && JEKYLL_ENV=production bundle exec jekyll build --safe -s "$T/src" -d "$T/site" >"$T/build.log" 2>&1 && diff -r "$S/base/site" "$T/site" && echo SITE-IDENTICAL'   # 커밋 뒤</automated>
    <automated>bash -c 'S="${EKU_SCRATCH:?}"; F="$S/show-$(git rev-parse --short HEAD).txt"; git show -U0 --format=%B HEAD > "$F" && ruby -ryaml -e "d=YAML.safe_load(File.read(%q(_data/company.yml),encoding:%q(UTF-8))); s=File.read(ARGV[0],encoding:%q(UTF-8)); t=s.each_line.reject{ _1.start_with?(%q(-)) }.join; bad=d.select{ !%w[trade_name store_developer_name].include?(_1) && _2.to_s.size>0 && t.include?(_2.to_s) }.keys; lp=%w[/Users/ /private/tmp/ /private/var/ /var/folders/].select{ t.include?(_1) }; puts bad, lp; exit((bad+lp).empty? ? 0 : 1)" "$F"'   # 커밋 뒤, 종료 코드 0</automated>
  </verify>
  <done>7번과 10번에 링크→페이지 조건이 없다. 지원 페이지나 위치약관이 빠진 빌드는 3번 하나로만 실패한다(수정 전 2건, 수정 뒤 1건을 두 로캘에서 기록함). 스크립트 머리 주석과 문서에 그 조건 설명이 없다. 커밋 하나가 있고, 출력은 기준 빌드와 같으며, 값 유출이 없다.</done>
</task>

<task type="auto">
  <name>Task C: 경로 고정 URL 다섯 개, Liquid 주석 빈 줄 설명, 기준 시점 바로잡기 (WR-04·IN-04·IN-05)</name>
  <files>.planning/ROADMAP.md, CLAUDE.md, .claude/CLAUDE.md, .planning/baseline/URLS.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/STACK.md, scripts/check-site.sh</files>
  <read_first>.planning/ROADMAP.md 맨 위 Ground Rules, CLAUDE.md의 방침 구간·Pages 표·법적 본문 작성 규칙·Architecture / styling notes, .claude/CLAUDE.md 방침 구간, .planning/baseline/URLS.md 표, .planning/codebase/ARCHITECTURE.md Entry Points, .planning/codebase/CONVENTIONS.md 법적 본문 작성 규칙, .planning/codebase/STACK.md Frameworks 줄</read_first>
  <action>
1. 경로 고정 규칙 (WR-04 + 사용자 결정 2026-12-02): 루트 `CLAUDE.md`와 `.claude/CLAUDE.md` 방침 구간의 작업 규칙 첫 줄 다음 줄, 곧 「- 기존 URL `/privacy-policy/`, …」로 시작하는 줄을 두 파일에서 바이트까지 같은 아래 한 줄로 바꾼다. 방침 구간은 생성 구간이 아니므로 `.claude/CLAUDE.md`도 손으로 고친다.
   「- 법적 문서와 지원 페이지의 URL 다섯 개 `/privacy-policy/`, `/terms/`, `/data-deletion/`, `/location-terms/`, `/support/`는 경로를 바꾸지 않고 리디렉션도 걸지 않습니다. 배포할 때마다 다섯 URL이 200과 같은 문서 제목을 돌려주는지 확인합니다.」
   원본 `.planning/ROADMAP.md` Ground Rules의 같은 줄(「- 기존 URL `/privacy-policy/`, …」로 시작)은 아래 한 줄로 바꾼다.
   「- 법적 문서와 지원 페이지의 URL 다섯 개 `/privacy-policy/`, `/terms/`, `/data-deletion/`, `/location-terms/`, `/support/`는 경로를 바꾸지 않고 리디렉션(redirect)도 걸지 않습니다. 배포할 때마다 다섯 URL이 200과 같은 문서 제목을 돌려주는지 확인합니다. `/location-terms/`와 `/support/`는 2026-12-02 사용자 결정으로 더했습니다(quick 261202-eku). 마일스톤 전체 URL 확인은 Phase 10에서 합니다.」

2. URL 대장: `.planning/baseline/URLS.md`의 `https://runningpencil.com/support/` 행에서 「현재 상태」 칸을 「라이브, 경로 고정(리디렉션 금지, 사용자 결정 2026-12-02, quick 261202-eku)」로 바꾼다. 다른 칸과 다른 행은 그대로 둔다.

3. Pages 표와 Entry Points: 루트 `CLAUDE.md` Pages 표의 `location-terms/index.html` 행과 `support/index.html` 행에서 「법적 레이아웃」 바로 앞에 「경로 고정(리디렉션 금지). 」를 넣는다. 생성 구간에 나오는 같은 사실은 원본 `.planning/codebase/ARCHITECTURE.md` Entry Points의 `location-terms/index.html` 줄과 `support/index.html` 줄 끝에 「경로를 바꾸지 않고 리디렉션도 걸지 않는다(Ground Rule, quick 261202-eku).」로 더한다.

4. 점검 스크립트 주석(주석만 바꿈): `scripts/check-site.sh`에서 `EXPECTED_TITLES=` 바로 위 주석 줄을 다음으로 바꾼다. 「# 처리방침·이용약관·삭제 안내·위치약관·지원 페이지 다섯 URL은 Ground Rule로 경로와 제목을 고정한다(경로를 바꾸지 않고 리디렉션도 걸지 않는다). 랜딩 제목을 바꾸는 단계가 이 값도 고친다.」 코드는 바꾸지 않는다.

5. 다른 문서 훑기: `bash -c 'grep -n -E "세 URL|기존 URL 3|URL 3개" CLAUDE.md README.md .planning/PROJECT.md .planning/codebase/*.md'`로 같은 종류의 문장이 더 있는지 본다. 계획할 때는 1번의 세 줄 말고는 없었다. 새로 나오면 같은 뜻으로 고치고 SUMMARY에 적는다. `.planning/phases/`, 끝난 quick 폴더, `.planning/research/`는 고치지 않는다.

6. Liquid 주석 빈 줄 (IN-04, 07-REVIEW IN-01): 먼저 빌드로 사실을 확인한다. 작업 B 커밋 빌드(`$S/after-<SHA>/site`)에서 `privacy-policy/index.html`의 `<section id="officer">` 다음 세 줄과 `location-terms/index.html`의 `<section id="operator">` 다음 세 줄을 본다. 둘 다 `h2` 다음에 빈 줄이 하나 있어야 한다(계획할 때 두 곳 모두 확인함). 값이 나오는 줄은 보이지 않는다. 그다음 「원본에 남길 설명 주석은」으로 시작하는 줄을 고친다. `.planning/codebase/CONVENTIONS.md`는 「- 원본에 남길 설명 주석은 출력에 남지 않는 Liquid 주석(`{% comment %}…{% endcomment %}`)으로 0열에 두고, 바로 다음 줄을 `{%- if`로 시작한다. 주석 글은 출력에 나오지 않지만 그 자리에 빈 줄이 하나 남는다. 화면에는 차이가 없으므로 이 빈 줄 때문에 원본을 고치지 않는다 (처리방침, Phase 7. 빈 줄은 quick 261202-eku에서 처리방침 `#officer`와 위치약관 `#operator`의 빌드로 확인).」로 쓴다. 루트 `CLAUDE.md` 법적 본문 작성 규칙은 「- 원본에 남길 설명 주석은 출력에 남지 않는 Liquid 주석(`{% comment %}…{% endcomment %}`)으로 0열에 두고, 바로 다음 줄을 `{%-`로 시작합니다. 주석 글은 출력에 나오지 않지만 그 자리에 빈 줄이 하나 남습니다. 화면에는 차이가 없으므로 이 빈 줄 때문에 원본을 고치지 않습니다 (처리방침, Phase 7).」로 쓴다. `_includes/css/legal.css`와 페이지 파일은 건드리지 않는다.

7. 기준 시점 (IN-05): 루트 `CLAUDE.md` Architecture / styling notes에서 「**법적 페이지 4종은 정적 CSS**로 그립니다」 바로 뒤의 날짜 괄호를 「(2026-12 기준)」으로 바꾼다. `.planning/codebase/STACK.md` Frameworks의 「…지원 페이지) 모두 프레임워크 없이 직접 쓴 CSS다」 바로 뒤 날짜 괄호도 「(2026-12 기준)」으로 바꾼다. 다른 「2026-11 기준」 줄(언어 `lang="ko"`, 이름 표기, CONVENTIONS.md의 「법적 페이지 CSS는 … 한 곳에 있다」)은 지금도 맞으므로 그대로 둔다.

8. `generate-claude-md`로 `.claude/CLAUDE.md`를 다시 만든다. 방침 구간은 1번에서 손으로 고친 그대로 남아야 하고, 생성 구간에서는 CONVENTIONS·STACK·ARCHITECTURE를 고친 줄만 바뀌어야 한다.

9. 커밋: context의 「커밋 전」 세 단계를 한다. 사이트 출력이 바뀌지 않는 문서 커밋이다. 메시지 예는 「docs(quick-261202-eku): 경로 고정 URL을 다섯 개로 넓히고 Liquid 주석·기준 시점 설명을 바로잡음」이고, 본문에 WR-04, 사용자 결정(2026-12-02), IN-04(07-REVIEW IN-01), IN-05를 적는다. 커밋 뒤 출력 동일 확인과 값 유출 확인을 돌린다.
  </action>
  <verify>
    <automated>bash -c 'scripts/check-site.sh && LC_ALL=C /bin/bash scripts/check-site.sh'</automated>
    <automated>bash -c 'cat CLAUDE.md .claude/CLAUDE.md .planning/ROADMAP.md | grep -c "세 URL"'   # [HEAD=3 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'cat CLAUDE.md .claude/CLAUDE.md .planning/ROADMAP.md | grep -c "다섯 URL"'   # [HEAD=1 EXPECT==4 @335eabb] HEAD의 1은 ROADMAP의 05-12 계획 줄</automated>
    <automated>bash -c 'diff <(awk "/^## Repository purpose/{exit} f||/^## 이번 마일스톤 방침/{f=1;print}" CLAUDE.md | grep -v "^\$") <(awk "/^<!-- GSD:project-start/{exit} {print}" .claude/CLAUDE.md | grep -v "^\$") && echo POLICY-SAME'</automated>
    <automated>bash -c 'grep -c "법적 URL 3" scripts/check-site.sh'   # [HEAD=1 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'grep -c "다섯 URL은 Ground Rule로" scripts/check-site.sh'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "라이브, 경로 고정(리디렉션 금지, 사용자 결정 2026-12-02, quick 261202-eku)" .planning/baseline/URLS.md'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c -E "^\| .(location-terms|support)/index\.html. \|.*경로 고정\(리디렉션 금지\)\. 법적 레이아웃" CLAUDE.md'   # [HEAD=0 EXPECT==2 @335eabb]</automated>
    <automated>bash -c 'grep -c "리디렉션" .planning/codebase/ARCHITECTURE.md'   # [HEAD=0 EXPECT==2 @335eabb]</automated>
    <automated>bash -c 'cat CLAUDE.md .claude/CLAUDE.md .planning/codebase/CONVENTIONS.md | grep -c "빈 줄이 생기지 않"'   # [HEAD=3 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'cat CLAUDE.md .claude/CLAUDE.md .planning/codebase/CONVENTIONS.md | grep -c "그 자리에 빈 줄이 하나 남"'   # [HEAD=0 EXPECT==3 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "**법적 페이지 4종은 정적 CSS**로 그립니다 (2026-12 기준)" CLAUDE.md'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "지원 페이지) 모두 프레임워크 없이 직접 쓴 CSS다 (2026-12 기준)" .planning/codebase/STACK.md'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c -F "지원 페이지) 모두 프레임워크 없이 직접 쓴 CSS다 (2026-12 기준)" .claude/CLAUDE.md'   # [HEAD=0 EXPECT==1 @335eabb]</automated>
    <automated>bash -c 'grep -c "2026-11 기준" CLAUDE.md'   # [HEAD=3 EXPECT==2 @335eabb]</automated>
    <automated>bash -c 'grep -c "2026-11 기준" .claude/CLAUDE.md'   # [HEAD=4 EXPECT==3 @335eabb]</automated>
    <automated>bash -c 'grep -c "2026-11 기준" .planning/codebase/STACK.md'   # [HEAD=1 EXPECT==0 @335eabb]</automated>
    <automated>bash -c 'grep -c "2026-11 기준" .planning/codebase/CONVENTIONS.md'   # [HEAD=3 EXPECT==3 @335eabb GUARD MUTATION: CONVENTIONS.md의 「법적 페이지 CSS는」 줄 날짜를 바꾸면 2가 된다]</automated>
    <automated>bash -c 'C=$(git rev-parse HEAD) && git diff --quiet "${C}^" "${C}" -- _data _includes _layouts _config.yml index.html privacy-policy terms location-terms data-deletion support && echo NO-SITE-SOURCE-CHANGE'   # 커밋 뒤</automated>
    <automated>bash -c 'S="${EKU_SCRATCH:?}"; T="$S/after-$(git rev-parse --short HEAD)"; mkdir -p "$T/src" && git archive -o "$T/src.tar" HEAD && tar -x -C "$T/src" -f "$T/src.tar" && JEKYLL_ENV=production bundle exec jekyll build --safe -s "$T/src" -d "$T/site" >"$T/build.log" 2>&1 && diff -r "$S/base/site" "$T/site" && echo SITE-IDENTICAL'   # 커밋 뒤</automated>
    <automated>bash -c 'S="${EKU_SCRATCH:?}"; F="$S/show-$(git rev-parse --short HEAD).txt"; git show -U0 --format=%B HEAD > "$F" && ruby -ryaml -e "d=YAML.safe_load(File.read(%q(_data/company.yml),encoding:%q(UTF-8))); s=File.read(ARGV[0],encoding:%q(UTF-8)); t=s.each_line.reject{ _1.start_with?(%q(-)) }.join; bad=d.select{ !%w[trade_name store_developer_name].include?(_1) && _2.to_s.size>0 && t.include?(_2.to_s) }.keys; lp=%w[/Users/ /private/tmp/ /private/var/ /var/folders/].select{ t.include?(_1) }; puts bad, lp; exit((bad+lp).empty? ? 0 : 1)" "$F"'   # 커밋 뒤, 종료 코드 0</automated>
  </verify>
  <done>ROADMAP Ground Rules와 두 CLAUDE.md(방침 구간은 서로 같음)가 경로 고정 URL 다섯 개를 적는다. URL 대장의 `/support/` 행, Pages 표 두 행, ARCHITECTURE Entry Points 두 줄, 점검 스크립트의 기대값 주석이 이를 반영한다. Liquid 주석 규칙은 빌드로 확인한 빈 줄 한 줄을 사실대로 적고, 「법적 페이지 4종」 두 문장은 2026-12 기준이다. 커밋 하나가 있고, 사이트 원본과 출력은 그대로이며, 값 유출이 없다.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

| Boundary | Description |
|----------|-------------|
| 로컬 작업 → 공개 저장소 | 커밋 diff·메시지는 공개 저장소에 올라간다(푸시는 이번 범위 밖이지만 커밋은 그대로 공개됨) |
| `_data/company.yml` → 점검 출력·하네스 로그 | 사업자 값이 메시지나 로그로 새어 나갈 수 있는 지점 |
| 점검 스크립트 → `main` 푸시(배포) | 점검이 거짓 통과하면 깨진 법적 페이지가 그대로 라이브가 되고, 거짓 실패하면 정상 배포가 막힌다 |

## STRIDE Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation Plan |
|-----------|----------|-----------|----------|-------------|-----------------|
| T-eku-01 | Information Disclosure | 점검 12번 메시지, 하네스 로그, 커밋 diff·메시지 | high | mitigate | 12번은 키 이름만 찍는다(ruby가 `.keys`만 출력). 하네스는 YAML escape로 만든 가짜 공백 값만 쓰고 `OK/NG` 줄만 출력한다. 커밋마다 그 커밋의 diff와 메시지를 스크래치 파일로 받아 다섯 키(representative·biz_reg_no·address·support_email·phone)의 값이 나오지 않는지 ruby로 보고 키 이름만 찍는다. trade_name·store_developer_name은 뺀다. 계획할 때 키 이름만 찍어 확인해 보니 두 값은 HEAD의 CLAUDE.md·README.md·PROJECT.md에 이미 나온다. 넣으면 거짓 경보가 난다. 같은 검사에서 `-`로 시작하지 않는 줄에 로컬 경로(`/Users/`, `/private/tmp/`, `/private/var/`, `/var/folders/`)가 없는지도 본다 |
| T-eku-02 | Tampering | `scripts/check-site.sh` (거짓 통과·거짓 실패) | medium | mitigate | 두 로캘의 `/bin/bash` 3.2에서 지금 트리가 통과하고, 리뷰의 재현 변이마다 기대 메시지와 건수로 실패하는지 스크래치 사본에서 증명한다. 리뷰가 시험하지 않은 「회사」 점검과 IN-03 정규식도 양쪽으로 증명한다. grep·awk 종료 코드 2 이상은 실패로 센다 |
| T-eku-03 | Tampering | 사이트 출력 | high | mitigate | 작업 전 HEAD의 production 빌드를 기준으로 두고, 커밋마다 `diff -r`로 같은지 본다. 페이지·`_includes`·`_layouts`·`_data`·`_config.yml`은 stage하지 않는다 |
| T-eku-04 | Repudiation | 두 CLAUDE.md 방침 구간, 생성 구간 | medium | mitigate | 방침 구간 두 사본을 diff로 비교한다(POLICY-SAME). 생성 구간은 원본을 고친 뒤 `generate-claude-md`로만 바꾸고, 재생성 diff가 고친 줄만 바꾸는지 본다 |
| T-eku-05 | Denial of Service | 경로 고정 URL 다섯 개와 고정 앵커 62개 | medium | mitigate | 규칙 문서에 다섯 URL을 적는다. 점검 3번(문서·제목)과 13번(앵커)이 문서가 없거나 앵커가 바뀐 빌드의 푸시를 막는다 |
| T-eku-SC | Tampering | npm/pip/cargo installs | low | accept | 패키지를 설치하지 않는다. 12번은 Ruby 표준 라이브러리 `yaml`만 쓰고 `Gemfile.lock`은 바꾸지 않는다 |
</threat_model>

<verification>
- 세 커밋 각각 뒤에: `scripts/check-site.sh` 통과(두 로캘), 출력 `diff -r` 동일(SITE-IDENTICAL), 값 유출 검사 종료 코드 0, 두 CLAUDE.md 방침 구간 동일(POLICY-SAME).
- 하네스 A의 모든 경우가 OK이다(약 42번 빌드, 두 로캘). 하네스 B는 수정 전 (2)(3)이 2건, 수정 뒤 1건이다.
- `.planning/STATE.md`는 커밋에 들어가지 않았다. 푸시하지 않았다.
</verification>

<success_criteria>
- `scripts/check-site.sh`가 열네 가지를 확인한다. 12번은 글자나 숫자가 없는 사실값, 13번은 고정 앵커 62개, 14번은 보관본 검색 제외를 본다. 10번은 책임자 이메일·권리 조항 지원 이메일·「회사」 소개 문단을, 11번은 「회사」 소개 문단과 앵커가 붙은 위치약관 링크를 함께 본다. 7·10번의 중복 링크 조건은 없다.
- 점검 목록을 설명하는 문서 여덟 개(재생성한 `.claude/CLAUDE.md` 포함)가 스크립트와 일치한다.
- 경로 고정 규칙이 URL 다섯 개를 다루고 원본(ROADMAP)과 두 CLAUDE.md 사본이 서로 맞는다. Liquid 주석 규칙과 기준 시점이 사실과 맞는다.
- 커밋 세 개(A → B → C)가 있고, 사이트 출력은 바이트까지 그대로이다.
</success_criteria>

<output>
Create `.planning/quick/261202-eku-phase8-review-checks-rules/261202-eku-SUMMARY.md` when done. 담을 것: 세 커밋의 SHA와 제목, 하네스 A·B 결과 줄 전체(값 없음), 출력 동일 확인 결과, 재생성 diff 요약, 08-REVIEW 항목별 처리(WR-01·WR-02·WR-04·WR-05·IN-01·IN-03·IN-04·IN-05·IN-06)와 함께 닫힌 이전 리뷰 항목(05-REVIEW WR-03, 06-REVIEW WR-03, 07-REVIEW WR-03·IN-01). 오케스트레이터가 이 SHA로 REVIEW-DISPOSITION을 갱신한다.
</output>
