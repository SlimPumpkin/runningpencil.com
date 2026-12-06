# Phase 10: 제출 준비와 최종 점검 - Pattern Map

**Mapped:** 2026-12-06
**Files analyzed:** 새 파일 4(`scripts/check-live.sh`, 체크리스트, `10-verify.sh`, `10-EVIDENCE.md`) + 고칠 문서 12
**Analogs found:** 16 / 16 (체크리스트는 부분 일치)

공개 저장소이므로 `_data/company.yml` 값은 적지 않고 키 이름으로만 가리킨다. 콘솔 식별자·계정 이메일·릴레이 주소도 적지 않았다. 사이트 출력(페이지·include·CSS)은 이 단계에서 바뀌지 않는다.

## File Classification

| 새/고칠 파일 | 역할 | 데이터 흐름 | 가장 가까운 선례 | 일치 |
|---|---|---|---|---|
| `scripts/check-live.sh` (새) | test(배포 뒤 점검) | request-response(라이브 `curl`·`gh api`) | `scripts/check-site.sh`(머리 주석·기대값 블록·`fail`·끝 줄) + `09-verify.sh` `livemode`/`lvfetch`(575~608행) | role-match(둘을 합침) |
| `.planning/phases/10-submission-readiness/10-verify.sh` (새) | test(단계 판정) | batch(git·빌드·grep) | `.planning/phases/09-english-names-on-korean-pages/09-verify.sh` | exact |
| `.planning/phases/10-submission-readiness/10-EVIDENCE.md` (새) | 기록 | — | `09-EVIDENCE.md` | exact |
| `.planning/baseline/<체크리스트>.md` (새, 이름은 계획이 정함) | 기준 문서(표) | — | `.planning/baseline/URLS.md`(머리·인용 블록·표) | partial |
| `.planning/baseline/DATA-INVENTORY.md` (D-17·D-23) | 기준 문서 | — | 같은 파일 49행 「처리방침 첫 개정 반영」 문단 | exact |
| `.planning/baseline/USER-TASKS.md` (D-11·D-12·D-18) | 절차서 | — | 같은 파일 작업 6 레코드 표(217행), 작업 13 순서(370~400행) | exact |
| `.planning/baseline/DECISIONS.md` (U9·U13) | 결정 목록 | — | 같은 파일 U11 「결정」 줄, U12 「상태」 | exact |
| `.planning/baseline/NAMES.md` (D-06 결과) | 이름 표 | — | 같은 파일 「표시명 규칙」 29행 | exact |
| `.planning/phases/09-english-names-on-korean-pages/09-CONTEXT.md` D-01 (바로잡기) | 결정 기록 | — | 같은 파일 36행 | exact |
| `CLAUDE.md`, `.claude/CLAUDE.md` 방침 구간 「작업 규칙」 (D-14·D-15) | docs | — | 「작업 규칙」 두 번째 불릿(다섯 URL 확인) | exact |
| `CLAUDE.md` 「## Deploy」 (부르는 법) | docs | — | 같은 절 pre-push 문단 | exact |
| `.planning/ROADMAP.md` Ground Rules | docs(원본) | — | 12행 두 번째 불릿 | exact |
| `.planning/codebase/STACK.md`·`ARCHITECTURE.md`·`CONVENTIONS.md`·`STRUCTURE.md`·`TESTING.md` | docs(원본 맵) | — | 각 파일의 `scripts/check-site.sh` 줄 | exact |

## Pattern Assignments

### `scripts/check-live.sh` (test, request-response)

**선례 1:** `scripts/check-site.sh` — 머리 주석, 기대값의 한 곳 원칙, 메시지 꼴.

머리 주석 꼴 (1~20행 요약):
```bash
#!/usr/bin/env bash
# 푸시 전 점검. 운영(GitHub Pages)과 같은 Jekyll 3.10.0으로 빌드하고 열다섯 가지를 확인한다.
#   1. 빌드가 성공한다
#   ...
# 사용법: scripts/check-site.sh          작업 트리를 빌드해 점검한다
#         scripts/check-site.sh <커밋>   그 커밋의 추적 파일만 내보내 빌드해 점검한다 (pre-push 훅이 이렇게 부른다)
# macOS 기본 /bin/bash 3.2에서도 돌도록 연관 배열·mapfile을 쓰지 않는다.
set -u
```

기대값 블록 (24~33행) — 새 스크립트는 **사본을 두지 않고 awk로 읽는다**(`TESTING.md:15` 「기대 제목과 금지 경로는 `scripts/check-site.sh` 맨 위 한 곳」):
```bash
EXPECTED_TITLES='index.html|러닝펜슬 - 달리고 걷는 길이 아트가 됩니다
privacy-policy/index.html|개인정보처리방침 - 러닝펜슬
terms/index.html|서비스 이용약관 - 러닝펜슬
data-deletion/index.html|데이터 삭제 안내 - 러닝펜슬
support/index.html|고객 지원 - 러닝펜슬
location-terms/index.html|위치기반서비스 이용약관 - 러닝펜슬'
FORBIDDEN='CLAUDE.md README.md Gemfile Gemfile.lock vendor .planning prepare scripts .githooks _includes _layouts _config.yml'
```

실패·통과 꼴 (35행, 436~437행):
```bash
fail() { printf 'check-site: 실패 — %s\n' "$*" >&2; exit 1; }
...
[ "$errors" -eq 0 ] || fail "${errors}건 (${label})"
printf 'check-site: 통과 (%s, %s)\n' "$label" "$got"
```
→ `check-live: 실패 — …`(stderr) / `check-live: 통과 (커밋 앞 12자, N개 URL)`로 맞춘다. 문제를 모아 세는 `problem()`+`errors` 꼴도 `check-site.sh`와 같다.

**선례 2:** `09-verify.sh` `lvfetch`·`livemode` (575~608행) — Pages 빌드 대기, `?cb=`, 시간 초과 3.
```bash
lvc=$(curl -sS -o "$W/lv-l" -w '%{http_code}' "https://runningpencil.com/${lvp}?cb=${1}" 2> /dev/null); rc=$?
...
lvg=$(gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit' 2> /dev/null); rc=$?
case "$lvg" in
    "built ${lvS}") if lvfetch "$lvS"; then break; fi ;;
    errored|errored\ *) bad "Pages 빌드가 errored다: ${lvg}"; return 0 ;;
    *) lvwhy="Pages 빌드: ${lvg}" ;;
esac
if [ $((SECONDS + 30)) -ge 480 ]; then ... exit 3; fi
sleep 30
```
적용할 차이(10-RESEARCH 「권장 구조」):
- `-w '%{http_code} %{redirect_url}'`로 바꾸고 기대는 `200 `(리디렉션 빈 값). `-L`을 쓰지 않는다.
- 빌드 대기는 함수 하나 `wait_pages_build <커밋>`로 떼고 「호스팅을 옮기면 이것만 바꾼다」 주석(D-16). 예산 600초, 30초 간격.
- 빌드는 끝났는데 CDN 캐시로 페이지가 어긋나면 같은 예산 안에서 다시 본다(`livemode` 루프 구조).
- 대상 URL은 `.planning/baseline/URLS.md`에서 「현재 상태」가 `라이브`로 시작하는 행(10-RESEARCH 684~687행 awk). `/en/` 예약 행은 자동으로 빠진다.
- 404 대상은 `FORBIDDEN` 항목마다 첫 추적 파일(`git ls-files -- <항목> | head -n 1`, 없으면 건너뜀) + `_data/company.yml`.
- 대장 드리프트: `git ls-tree -r --name-only <커밋>`의 `index.html`·`*/index.html`과 대장 라이브 행이 서로 같다.
- 인자 없으면 `git ls-remote origin refs/heads/main`. 종료 코드 0/1/2/3. 본문·사실값은 찍지 않는다.
- 뼈대 전체는 10-RESEARCH 649~705행(이미 `bash -n`과 실제 실행 확인).

bash 안전 규칙(전역 `CLAUDE.md` Shell): 모든 확장은 `"${VAR}"`, `${T}[[:space:]]` 꼴. `.githooks/pre-push`는 고치지 않는다.

---

### `10-verify.sh` (test, batch)

**선례:** `09-verify.sh` — 공통부를 그대로 옮기고 모드만 바꾼다.

머리와 공통 도우미 (2, 25~53행):
```bash
# Phase 9 점검. 저장소 ref·index·작업 트리와 원격을 바꾸지 않는다... (macOS bash 3.2 가능).
# 종료 코드는 0 통과, 1 점검 실패, 2 도구 오류이고, live만 3(시간 안에 라이브가 맞지 않음)을 더 쓴다.
# 값은 실행할 때 _data/company.yml에서 읽고, 키 이름·파일·줄 수만 출력한다.
set -u; export LC_ALL=en_US.UTF-8
EVI=.planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md
ERR=0; R=; N=0; OUTN=0
LEAK=(. ':(exclude)_data' ':(exclude)privacy-policy/20*')
bad() { printf 'FAIL %s\n' "$*"; ERR=$((ERR + 1)); }; die() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
eq() { [ "$2" = "$3" ] || bad "$1"; }
build() { JEKYLL_ENV=production bundle exec jekyll build --safe -s "$1" -d "$2" > "$W/log" 2>&1 || die "빌드 실패: ${2##*/}"; }
unpack() { mkdir -p "$2"; git archive --format=tar "$1" > "$W/a.tar" && tar -xf "$W/a.tar" -C "$2" || die "git archive $1"; }
ev() { [ -f "$EVI" ] || return 0; awk -v k="$1=" 'index($0,k)==1{v=substr($0,length(k)+1)} END{printf "%s",v}' "$EVI" || die "EVIDENCE 읽기: $1"; }
```
`leaks()` (61~76행): 원격 main..HEAD 커밋별 diff + 커밋 안 한 변경·새 파일 + 커밋 메시지를 모아 `facts`(`_data` 값)와 `path`(로컬 경로)를 순증으로 센다. 시험 줄을 먼저 잡는지 본 뒤 실제 검사. 10에서는 `prepare/publish-deny.txt` 글을 세 번째 종류로 더한다(파일이 없으면 `die`).

모드 고르기와 끝 (614~653행):
```bash
R=$(git ls-remote origin refs/heads/main) || die ls-remote; R=${R%%[[:space:]]*}; [ "${#R}" = 40 ] || die '원격 main을 읽지 못했다'
leaks
case "$MODE" in ... esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "$SHA"
```
10의 모드(10-VALIDATION): `leaks`, `paths`(`3530c42` 대비 세 파일 경로·제목, `git log --diff-filter=DR 3530c42..HEAD -- <세 파일>` 0건), `livecheck`(대장 사본 음성 대조: 슬래시 없는 URL·틀린 제목·없는 경로에서 실패), `docs`(두 방침 구간 같음 — 09 `docsrun` 431행 이후 비교 꼴), `inventory`, `checklist`(grep 구조), `same <sha>`(원격 main 빌드와 후보 빌드 바이트 비교 — 09 `outdiff`/`build`/`unpack`), `final`(09 `finalmode` 507행), `live`(`scripts/check-live.sh` 호출). 「뒤 계획은 모드를 더하기만 하고 앞 계획이 만든 모드와 공통부는 고치지 않는다」 규칙도 머리 주석에 옮긴다.

---

### `10-EVIDENCE.md` (기록)

**선례:** `09-EVIDENCE.md` 1~3행.
```markdown
# Phase 9 확인 기록 (Evidence)

이 파일은 Phase 9 점검 스크립트(`09-verify.sh`)가 읽는 값과 확인 기록을 담는다. 스크립트가 읽는 값은 줄 머리에 이름과 값을 등호로 이어(`이름=값`) 적고, 같은 이름이 여러 번 나오면 마지막 값을 쓴다. 이름은 … 이다. 해시는 40자, 날짜는 `YYYY-MM-DD`(KST)로 적는다. `_data/company.yml`의 값과 로컬 경로는 이 파일에 적지 않고, 값은 키 이름으로만 가리킨다. 설명 글에서는 이름을 줄 머리에 두지 않는다.

## 09-01 워드마크
- 2026-12-05: `wordmark draft` 통과. …
STYLE_SHA=0d50c46662d6374ae000ecc36d3135756d4e8e65
```
10의 이름 후보: `MILESTONE_BASE`(D-25 `3530c42`의 40자), `PUSH_BASE`, `PUSH_SHA`, `PUSH_APPROVED`, `LIVE`. 사람 확인(콘솔 읽기, Apple 등록·릴레이, VoiceOver)은 계획별 절에 상태 문장만(D-10: Return-Path 도메인, SPF·DKIM 판정, `d=` 도메인 이름만; 릴레이 주소·헤더 원문·uid·DKIM 값 없음).

---

### `.planning/baseline/<체크리스트>.md` (새 기준 문서)

**선례:** `.planning/baseline/URLS.md` 1~11행(머리 네 줄 + 인용 블록 + 표).
```markdown
# URL 대장 (URL Ledger)

**작성일:** 2026-11-15
**기준:** BASE-02 — 사이트의 공개 URL과 URL마다 등록할 콘솔 필드(범주)의 정본
**읽는 곳:** Phase 8 푸터 링크, Phase 9 이름 표기, Phase 10 콘솔 제출 체크리스트와 URL 점검

> - 모든 주소는 apex 호스트(`www` 없음), https 스킴, 끝 슬래시를 붙인 형식으로 씁니다. 콘솔에도 이 표의 문자열을 그대로 넣습니다 (D-16).
> - …

| URL | 언어 | 현재 상태 | 만드는 단계 | 등록할 콘솔 필드(범주) |
|---|---|---|---|---|
```
공개 경고 인용 블록은 `DATA-INVENTORY.md` 8행·`USER-TASKS.md` 7행 꼴(「이 저장소는 **PUBLIC**입니다 … 적지 않습니다」)을 따른다.
구성(10-CONTEXT D-01·D-04·D-05·D-07·D-21, 10-RESEARCH 「콘솔별 필드 이름」·「담당 이메일 칸의 종류」·「카카오·네이버 다시 낼 목록」):
- 콘솔 8곳마다 `###` 절과 표 `| 필드 | 지금 등록된 값 | 사이트 정본 | 같음/다름 |`. 「사이트 정본」은 URL 대장 문자열 그대로(끝 슬래시 포함), 이름 표, `_data/company.yml` 키 이름.
- 콘솔마다 「필수 사실값·이메일 게이트」 칸, 「담당 이메일」은 종류만(공개 = 지원 주소 / 비공개 = 운영자 계정).
- 절: 「남은 제출」(App Store 심사, Play 프로덕션, Google 브랜드 확인 = 선택·나중에(D-06 A)), 「켤 때 할 일」(Facebook), 「지금 열린 심사」 칸(D-14·D-26), D-21 항목, 「출시 뒤」 칸, 카카오·네이버 「낸 것」·「다시 낼 목록」, 스토어 설명 문구 초안, 개인정보 답안 대조(처리방침 앵커 + 데이터 목록 행만).
- 새 마크다운이지만 `.planning/`은 이미 `_config.yml` `exclude`에 있다.

---

### `DATA-INVENTORY.md` (D-17·D-23)

**선례:** 같은 파일 49행 변경 기록 문단.
```markdown
처리방침 첫 개정 반영 (quick 261201-b0w, 2026-12-01): 앱 `1f10449c`에서 확인한 … 적었다. 고친 자리는 「근거로 삼은 경로」, 구간 B의 LINE 행과 …이다. 기준 앱 커밋은 `f2c86631` 그대로이고 재기준은 Phase 08.1에서 한다. 새로 인용한 파일은 두 커밋에서 같고, …
```
→ 「탈퇴 정리 트리거 반영 (Phase 10 D-17, 2026-12-06): … 세 파일(`cleanup_user_data.ts`, `user_data_cleanup.ts`, `account_deletion_steps.ts`)의 인용은 앱 `699fb87c` 기준. 기준 앱 커밋은 `1bfa4795` 그대로」. 머리 6행 `**기준 앱 커밋:**`과 20행 재확인 규칙은 고치지 않는다(D-23).

삭제 방식 칸 현재 꼴(286·293행):
```
| 탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제 | `…`, `functions/src/auth/delete_user_account.ts:325-346` |
| 탈퇴 시 `deleteUserAccount`가 `firebaseUid`가 같은 문서를 모두 삭제 | `functions/src/auth/identity_index.ts:1095-1101`, `firestore.rules:317-319`, `functions/src/auth/delete_user_account.ts:325-346` |
```
→ 같은 칸에 두 번째 주체 문장을 잇고 근거 칸 끝에 새 인용(`cleanup_user_data.ts:84-86`, `:191-201`, `operator/account_deletion_steps.ts:145-172`)을 더한다. 고칠 줄과 줄 번호 이동표는 10-RESEARCH 469~497행. 앱 알림의 다른 내용은 적지 않는다.

---

### `USER-TASKS.md` (D-11·D-12·D-18)

- **작업 6 `_dmarc` 줄(217행)** 현재:
  ```
  | `_dmarc` | TXT | 선택 항목. 넣는다면 정책 값은 Claude와 정한 뒤 넣습니다 | DMARC. 이번 단계에 필요한지는 확인하지 않았습니다 |
  ```
  → 표의 네 열 꼴 그대로 「지금은 넣지 않음(Phase 10 D-12). 릴레이 시험이 반송·스팸이면 `p=none` 검토」.
- **작업 13 9번(399행)**: 「대체 본인 확인 (D-30): … 확인 메일이 닿지 않는 계정은 3번 대신…」 — 시험이 통과하면 가리기 주소에도 확인 메일을 먼저 보내고 닿지 않으면 대체 확인으로 바꾼다(D-11). 실패하면 그대로.
- **D-18 한 줄**: 작업 13 순서 안, 4번(387행 「uid 찾기 … Firebase 콘솔에서 찾습니다」)은 그대로 두고 그 근처에 이유 없이 「Auth 계정은 콘솔에서 지우지 않고 앱 탈퇴나 운영자 삭제 도구로 지운다」.
- 머리말(9행) 「Claude는 DNS와 콘솔을 바꾸지 않습니다」 규칙은 Apple Email Sources 등록 절차를 적을 때도 따른다.

---

### `DECISIONS.md` (U9·U13)

- 한눈에 보기 표 24·27행의 「상태」 칸 `열림` → 다른 행 꼴 「결정됨 (2026-12-06, …)」(예: 20행 U3 「결정됨 (보호책임자: 대표자, 2026-11-27, Phase 7 D-01)」).
- 항목별 풀이 `### U9`(190행)·`### U13`(211행) 끝에 U11 꼴의 결정 줄:
  ```markdown
  - **결정 (2026-12-05, Phase 9):** 사용자가 대화로 준 영문 법인명을 … 값은 이 문서에 적지 않습니다(D-18).
  ```
  → U13: 「**결정 (2026-12-06, Phase 10 D-06):** 지금은 신청하지 않음. 동의 화면 앱 이름은 `러닝펜슬` …」. U9: D-02 콘솔 읽기 뒤 「지금은 필요 없음, 켤 때 다시 확인」.

### `NAMES.md` 「표시명 규칙」(29행)과 `09-CONTEXT.md` D-01(36행)

현재:
```
- 스토어와 로그인 동의 화면의 앱 표시명은 서비스명 그대로입니다. 한국어는 「러닝펜슬」, 영어는 「RunningPencil」입니다 (D-20).
- **D-01 (Google 동의 화면 앱 이름):** `RunningPencil`입니다. …
```
→ 「Google 동의 화면 = `러닝펜슬`(Phase 10 D-06)」로 바로잡는다. 표 11·12행의 「로그인 동의 화면」 문구도 함께 본다. 09-CONTEXT는 지우지 않고 바로잡은 사실을 덧붙이는 꼴.

---

### 두 `CLAUDE.md` 방침 구간 「작업 규칙」 (D-14·D-15)

**선례:** 두 번째 불릿.
```markdown
- 법적 문서와 지원 페이지의 URL 다섯 개 `/privacy-policy/`, `/terms/`, `/data-deletion/`, `/location-terms/`, `/support/`는 경로를 바꾸지 않고 리디렉션도 걸지 않습니다. 배포할 때마다 다섯 URL이 200과 같은 문서 제목을 돌려주는지 확인합니다.
```
- 새 불릿 둘(D-15 배포 뒤 `scripts/check-live.sh`, D-14 심사 중 출력 변경 푸시 금지)은 **이 불릿 바로 뒤**, 끝 세 불릿(법적 문서 개정·앵커·데이터 목록)보다 앞. 구간 끝 문장 「마지막 규칙(데이터 목록)과 그 앞 두 규칙…을 뺀 나머지 규칙의 원본은 ROADMAP Ground Rules」가 위치로 가리키기 때문.
- 두 사본은 같은 커밋에서 글자까지 같게. `10-verify.sh docs`가 두 구간을 비교.
- 호스팅 이름에 묶지 않는 문구(D-16).

### 루트 `CLAUDE.md` 「## Deploy」
pre-push 문단 뒤에 한두 줄: 푸시한 뒤 `scripts/check-live.sh [커밋]`, 빌드 대기 최대 10분, 종료 코드 3은 시간 초과. 루트 `CLAUDE.md`는 생성 구간 없는 수동 문서.

### `.planning/ROADMAP.md` Ground Rules (12행)
현재 끝 문장 「… 마일스톤 전체 URL 확인은 Phase 10에서 합니다.」 → 스크립트 이름으로 바로잡고, D-14 뜻의 불릿을 같은 목록에 더한다(방침 구간과 같은 뜻).

### `.planning/codebase/*.md` → `generate-claude-md`
각 파일의 `check-site.sh` 줄 옆에 `check-live.sh` 줄을 같은 꼴로:
- `STACK.md:73-74` (`- \`scripts/check-site.sh\` - 푸시 전 점검 …` / `- \`.githooks/pre-push\` - …`)
- `ARCHITECTURE.md:15`(System Overview 「푸시 전 점검」 불릿), `:46`(Component 표 「푸시 전 점검」 행)
- `CONVENTIONS.md:235` (「`main` 푸시가 곧 배포이므로 푸시 전에 `scripts/check-site.sh`가 통과해야 한다」)
- `STRUCTURE.md:40-41` (`scripts/` 트리), `TESTING.md:12-23` (점검 명령 블록)
그 뒤 `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md`. `.claude/CLAUDE.md`의 생성 구간은 직접 고치지 않는다.

## Shared Patterns

### bash 3.2 + 따옴표 규칙
**Source:** `scripts/check-site.sh:20-21`, 전역 Shell 규칙. **Apply to:** `check-live.sh`, `10-verify.sh`, PLAN의 verify 명령.
연관 배열·`mapfile` 금지, `set -u`, `"${VAR}"`, `bash -c '…'`로 실행.

### 종료 코드·출력 꼴
**Source:** `09-verify.sh:24, 652-653`, `check-site.sh:35, 437`. 0 통과 / 1 실패 / 2 도구 오류 / 3 시간 초과. 재사용 스크립트는 `check-live: 통과|실패 — …`, 단계 스크립트는 `RESULT pass|fail <모드>`.

### 공개 범위(D-13)
**Source:** `09-verify.sh` `leaks()`(61~76행), `DATA-INVENTORY.md`·`USER-TASKS.md` 머리 인용 블록. **Apply to:** 모든 새 문서·커밋 메시지. 값은 키 이름으로만, 출력은 키 이름·파일·줄 수만, 푸시 전 `prepare/publish-deny.txt` 0건.

### 한 곳 원칙
기대 제목·금지 경로 = `check-site.sh` 맨 위, 라이브 대상 = URL 대장, 사실값 = `_data/company.yml`. 새 파일은 사본을 두지 않고 읽는다.

### 커밋 나누기
문서·스크립트·`CLAUDE.md`를 사이트 내용 변경과 섞지 않는다. 사이트 쪽 수정이 생기면(D-03, D-21 확인 파일) 따로 커밋하고 D-14를 따른다. Conventional Commits(prefix 영어, 제목 한국어), trailer `Co-Authored-By` 한 줄(09 `trailer()`가 검사).

## No Analog Found

| 파일 | 역할 | 이유 |
|---|---|---|
| 체크리스트의 콘솔 대조 내용 | 기준 문서 | 콘솔 8곳 대조표는 처음이다. 틀은 URLS.md, 필드는 10-RESEARCH 「콘솔별 필드 이름」을 쓴다 |
| `check-live.sh`의 404 점검·대장 드리프트 점검 | test | 기존 스크립트에 없다. 10-RESEARCH 446·443행 설계를 따른다 |

## Metadata

**Analog search scope:** `scripts/`, `.planning/baseline/`, `.planning/phases/09-english-names-on-korean-pages/`, `.planning/codebase/`, `.planning/ROADMAP.md`, `CLAUDE.md`
**Files scanned:** 14
**Pattern extraction date:** 2026-12-06
