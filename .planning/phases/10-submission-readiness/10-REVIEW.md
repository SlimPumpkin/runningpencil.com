---
phase: 10-submission-readiness
reviewed: 2026-12-06T08:56:08Z
depth: standard
files_reviewed: 4
files_reviewed_list:
  - .claude/CLAUDE.md
  - CLAUDE.md
  - README.md
  - scripts/check-live.sh
findings:
  critical: 0
  warning: 8
  info: 5
  total: 13
  necessity: 1
status: issues_found
---

# Phase 10: Code Review Report

**Reviewed:** 2026-12-06T08:56:08Z
**Depth:** standard
**Files Reviewed:** 4
**Status:** issues_found

## Summary

`scripts/check-live.sh`(새 파일)와 두 `CLAUDE.md`·`README.md`의 이 단계 변경분(diff base `2866019`)을 봤습니다. 문서의 주장은 스크립트의 실제 동작(종료 코드 0·1·2·3, 「라이브」로 시작하는 대장 행, `FORBIDDEN` 항목마다 첫 추적 파일과 `_data/company.yml`의 404, 호스팅에 따른 부분 `wait_pages_build`)과 대체로 맞습니다. 루트 `CLAUDE.md`와 `.claude/CLAUDE.md`의 방침 구간은 기계적으로 비교해 같았고, `.claude/CLAUDE.md` 생성 구간에 새로 들어간 check-live 줄은 원본(`.planning/codebase/STACK.md`·`CONVENTIONS.md`·`ARCHITECTURE.md`)에도 있습니다.

문제는 아직 실제로 지나 보지 않은 경로에 몰려 있습니다. 가짜 `gh`를 `PATH` 앞에 두고 두 경로를 실제로 돌려 확인했습니다.

- 최신 빌드가 **다른 커밋**의 errored이면 바로 종료 코드 1로 끝납니다. 문서가 정한 복구 절차(고치는 커밋을 올리고 다시 확인)에서 거짓 실패가 납니다 (WR-01).
- `gh`가 인증 오류로 실패해도 420초를 기다린 뒤 종료 코드 3(「다시 돌림」)으로 끝납니다. 계약상 이 경우는 2(도구 오류)여야 합니다 (WR-02).

그 밖에 CDN 재확인 창이 같은 캐시 키(`?cb=${SHA}`)로만 다시 묻는 문제(WR-03), 시험용 환경 변수가 남아 있을 때 「통과」에 표시가 없는 문제(WR-05), D-14와 D-15 규칙의 충돌(WR-06), Deploy 절의 바이트 비교 절차에 빠진 점(WR-07)이 있습니다. 증명된 거짓 「통과」는 찾지 못해서 Critical은 0입니다.

## Narrative Findings (AI reviewer)

## Warnings

### WR-01: 다른 커밋의 errored 빌드도 바로 실패로 처리합니다 (복구 절차에서 거짓 실패)

**File:** `scripts/check-live.sh:116-119`
**Issue:** `case`가 `errored|errored\ *)`로 커밋을 비교하지 않고 실패(종료 코드 1)로 끝냅니다. `pages/builds/latest`는 확인할 커밋의 빌드가 아직 잡히지 않은 동안 **이전 커밋**의 빌드를 돌려줄 수 있습니다. L117이 `built ${1}`로 커밋을 비교하는 것 자체가 이 경우를 전제로 합니다(`built <이전 커밋>`이면 계속 기다림). errored만 그 비교가 빠져 있습니다. 문서(D-15)의 복구 절차대로 하면 이렇게 됩니다. 커밋 A의 빌드가 errored입니다. 고치는 커밋 B를 올리고 바로 `scripts/check-live.sh B`를 돌립니다. 그러면 B의 빌드를 기다리지 않고 「사이트 빌드가 errored입니다: errored A」로 종료 코드 1이 납니다. 가짜 `gh`가 `errored 0000…`을 돌려주게 하고 돌려서 이 경로를 확인했습니다(출력: `check-live: 실패 — 사이트 빌드가 errored입니다: errored 0000…`, `exit=1`). 문서는 1이면 「고치는 커밋을 다시 올린다」고 하므로, 쓸데없는 푸시를 부르거나 심사 중에는 D-14를 어기는 쪽으로 이끕니다.
**Fix:** errored는 확인할 커밋일 때만 실패로 보고, 다른 커밋이면 계속 기다립니다.
```bash
case "${wpb_got}" in
    "built ${1}") return 0 ;;
    "errored ${1}") fail "사이트 빌드가 errored입니다: ${wpb_got}" ;;
esac
```

### WR-02: 실패 원인과 종료 코드 계약이 맞지 않습니다 (gh 오류는 3, 네트워크 오류는 1)

**File:** `scripts/check-live.sh:112-123`, `scripts/check-live.sh:132-133`, `scripts/check-live.sh:148-149`
**Issue:** 머리 주석과 문서는 「2 도구 오류, 3 빌드 대기 시간 초과(다시 돌림)」라고 정합니다. 그런데 L115는 `gh api`의 오류(로그인 안 됨, 토큰 만료, 권한 없음, 404)를 `2> /dev/null`로 버리고 `wpb_got='빌드 상태를 읽지 못했습니다'`로 바꿉니다. 그래서 420초를 다 기다린 뒤 3으로 끝납니다. `WAIT_MAX=2`·`WAIT_STEP=1`로 줄인 사본에 `HTTP 401`을 내는 가짜 `gh`를 주고 돌려서 확인했습니다(`check-live: 시간 초과 — 빌드 상태를 읽지 못했습니다`, `exit=3`). 설계 메모 `.planning/phases/10-submission-readiness/10-RESEARCH.md:735`는 「gh가 없거나 로그인 안 됨 → 대기 함수가 시간 초과(3), 수동으로 Pages 화면 확인」으로 이 동작을 정했습니다. 하지만 머리 주석(L13)과 문서(`CLAUDE.md:25`의 「시간이 다 되면(종료 코드 3) 다시 돌립니다」)에는 그 예외가 없습니다. 그래서 설계 메모와 운영 문서의 계약이 서로 다릅니다. 다시 돌려도 낫지 않는 오류에 「다시 돌림」을 안내하고, `gh`의 원래 메시지도 보이지 않습니다. (`gh` 자체가 없을 때는 L112가 2를 내서 메모와도 다릅니다.) 반대로 curl이 DNS·연결 실패로 0이 아닌 값을 돌려주는 것(L133, L149)은 `problem`으로 모여 종료 코드 1(점검 실패, 「고치는 커밋을 올린다」)이 됩니다. 사이트가 아니라 내 네트워크 문제인데도 그렇습니다.
**Fix:** `gh`의 stderr를 임시 파일에 받습니다. 첫 호출이 실패하면 `tool "gh api 실패: $(head -n 1 "${W}/gh.err")"`로 2를 냅니다. 또는 연속 N회 실패하면 2를 냅니다. curl 종료 코드 6·7·28처럼 접속 자체가 실패한 것은 따로 세고, 라이브 문제가 0건이고 접속 실패만 있으면 2로 끝냅니다.

### WR-03: CDN 재확인 창이 같은 캐시 키로만 다시 묻습니다

**File:** `scripts/check-live.sh:132`, `scripts/check-live.sh:148`, `scripts/check-live.sh:162-163`
**Issue:** 재확인 창(기본 120초)은 「CDN 캐시가 늦게 바뀌는 것을 기다린다」(L12)고 하지만, 다시 볼 때도 처음과 같은 URL `?cb=${SHA}`를 씁니다. 리뷰 중 라이브 `/terms/`에 처음 쓰는 임의 `?cb=` 값으로 두 번 요청해 봤습니다. 두 응답 모두 `cache-control: max-age=600`이었고, 두 번째 응답은 `x-cache: HIT`, `age: 1`이었습니다. 쿼리 문자열이 캐시 키에 들어가고, 그 키의 응답이 최대 600초 캐시된다는 뜻입니다. 그래서 빌드 상태가 `built`가 된 직후 첫 요청이 아직 이전 배포를 받으면, 그 응답이 `?cb=${SHA}` 키로 캐시되어 120초 창 안의 재요청도 같은 낡은 응답을 받을 수 있습니다. 배포 때 CDN을 비우는지는 저장소에서 증명할 수 없어서 Critical로 올리지 않습니다. 이 창은 아직 실제로 지나 보지 않은 경로입니다.
**Fix:** 시도마다 다른 키를 씁니다. 예를 들어 루프에 `attempt=$((attempt + 1))`를 두고 `?cb=${SHA}-${attempt}`로 요청합니다. 두 함수가 같은 값을 쓰도록 전역 변수 하나로 둡니다.

### WR-04: 대장·페이지 대조 결과가 빌드 대기 실패 때 버려집니다

**File:** `scripts/check-live.sh:93-106`, `scripts/check-live.sh:118-122`, `scripts/check-live.sh:166-171`
**Issue:** 주석(L5, L93)은 대조를 「빌드를 기다리기 전에 한 번」 한다고 하고, 실제로 `drift`는 L106에서 계산됩니다. 하지만 찍는 곳은 L168뿐입니다. 그래서 `wait_pages_build`가 errored로 1을 내거나 시간 초과로 3을 내면 대조 문제가 한 줄도 나오지 않습니다. 종료 코드 3이면 문서대로 다시 돌리게 되고, 빌드가 끝나기 전에는 대장 문제를 알 길이 없습니다. 대조는 빌드와 무관한 그 커밋의 정적 사실인데도 그렇습니다.
**Fix:** `drift`가 0이 아니면 대기 전에 바로 찍고 `fail`로 끝냅니다(빌드와 무관하므로 기다릴 이유가 없습니다). 함께 보고 싶다면 적어도 대기 전에 경고로 먼저 찍습니다.

### WR-05: 시험용 환경 변수가 남아 있어도 「통과」에 표시가 없습니다

**File:** `scripts/check-live.sh:9-12`, `scripts/check-live.sh:54-63`, `scripts/check-live.sh:172`
**Issue:** `CHECK_LIVE_LEDGER`·`CHECK_LIVE_CHECKSITE`는 「negative 시험에만 쓴다」고 했지만, 셸에 남아 있으면 그 파일로 대장과 기대값을 바꾼 채 돌고 「check-live: 통과 (커밋 …)」를 그대로 찍습니다. 그 커밋의 실제 대장·`EXPECTED_TITLES`와 다른 기준으로 낸 거짓 통과가 배포 기록에 남을 수 있습니다. `CHECK_LIVE_RETRY_SECONDS=0`도 마찬가지로 CDN 재확인을 말없이 끕니다.
**Fix:** 덮어쓰기 변수가 하나라도 있으면 시작할 때 stderr에 `check-live: 시험 모드 — CHECK_LIVE_LEDGER=…`을 찍습니다. 통과 줄에도 `(시험 모드)`를 붙입니다. 또는 시험 모드에서는 통과해도 0이 아닌 값으로 끝냅니다.

### WR-06: D-14(심사 중 푸시 금지)와 D-15(실패하면 고치는 커밋을 올림)가 부딪힙니다

**File:** `CLAUDE.md:25-26`, `.claude/CLAUDE.md:21-22`
**Issue:** D-15 규칙은 「실패(종료 코드 1)하면 고치는 커밋을 같은 절차로 다시 올린다」고 합니다. 바로 다음 D-14 규칙은 「심사를 제출한 때부터 결과가 나올 때까지 사이트 출력이 바뀌는 푸시를 하지 않는다」고 합니다. 심사가 열려 있는 동안 check-live가 실패하는 경우(라이브 문서가 404, 제목이 다름)에 어느 규칙이 앞서는지 적혀 있지 않습니다. 두 사본 모두 같습니다. 게다가 WR-01·WR-02처럼 종료 코드 1이 사이트 문제가 아닌 이유로도 나므로, 「1이면 곧바로 출력이 바뀌는 커밋을 올린다」는 지시는 심사 중에 특히 위험합니다.
**Fix:** 두 사본과 원본(`.planning/ROADMAP.md` Ground Rules)에 우선순위를 한 줄 더합니다. 예: 「심사가 열려 있을 때 check-live가 실패하면, 먼저 다시 돌려 재현을 확인한다. 라이브에서 법적 URL이 깨진 경우에만 고치는 커밋을 올리고 `CONSOLE-CHECKLIST.md`에 적는다」.

### WR-07: Deploy 절의 「출력이 그대로인 푸시」 확인 절차에 빠진 단계가 있습니다

**File:** `CLAUDE.md:147`
**Issue:** 절차는 「`git archive`로 꺼내 `JEKYLL_ENV=production bundle exec jekyll build --safe -s <꺼낸 폴더> -d <출력 폴더>`로 빌드하고, 두 출력 폴더의 `diff -r`가 빈 출력인지」만 적습니다. 빠진 점이 둘 있습니다.
(1) `scripts/check-site.sh:55-56`은 macOS `mktemp` 폴더(`/var/folders` → `/private/var` 심볼릭 링크)를 `pwd -P`로 실제 경로로 바꿉니다. `--safe` 빌드가 원본 밖 실제 경로의 include를 거부하기 때문입니다. 절차에는 이 주의가 없습니다.
(2) 빌드 성공을 확인하라는 말이 없습니다. 출력 폴더를 미리 만들어 둔 채 두 빌드가 모두 실패하면, 빈 폴더 둘의 `diff -r`가 빈 출력이 되어 「출력 그대로」라는 거짓 판정이 납니다.
이 판정은 심사 중 푸시를 허용하는 유일한 근거(D-14)라서 거짓 「같음」의 비용이 큽니다.
**Fix:** 이 단계의 검증 스크립트 `.planning/phases/10-submission-readiness/10-verify.sh`의 `samemode`(L811 부근)가 이미 이 일을 바르게 합니다. 실제 경로로 바꾸고(L69), 빌드가 실패하면 멈추고(L70), 대상 출력에 `index.html`이 있는지 보고, 음성 대조까지 합니다. 다만 단계 폴더는 보관되는 계획 산출물입니다. 그래서 이 함수를 `scripts/`의 오래 둘 스크립트(예: `scripts/same-output.sh <커밋> [기준]`)로 옮기고, Deploy 절에는 손 절차 대신 그 스크립트를 적습니다.

### WR-08: Impossible-state guard — 커밋 해시 길이 재확인

**File:** `scripts/check-live.sh:46`
**Category:** necessity
**Issue:** L46의 `[ "${#SHA}" -eq 40 ] || tool …`이 막는 상태는 생길 수 없습니다. `SHA`는 L44에서 `REMOTE`를 그대로 받거나, L42에서 `REMOTE`와 같다고 확인된 값입니다. `REMOTE`의 길이는 L39에서 이미 40으로 확인했습니다. 어느 경로로 와도 L46에 닿을 때 `SHA`는 40자입니다.
**Fix:** L46을 지웁니다. 불변 조건을 남기고 싶다면 L39 옆 주석에 「SHA는 언제나 REMOTE와 같다」를 적습니다.

## Info

### IN-01: 「라이브」 판정이 접두어 일치라서, 문서의 「라이브인」과 어긋납니다

**File:** `scripts/check-live.sh:67`, `CLAUDE.md:25`, `.claude/CLAUDE.md:21`
**Issue:** `index(s, "라이브") == 1`은 「라이브 전」·「라이브 예정」처럼 그 낱말로 시작하는 다른 상태도 라이브로 셉니다. 작업 규칙(D-15)은 「현재 상태」가 「라이브인」 주소라고 적고, Deploy 절과 스크립트 머리 주석은 「라이브로 시작하는」이라고 적어 표현이 다릅니다. 지금 대장(`.planning/baseline/URLS.md`)의 상태 칸은 `라이브` 또는 `라이브, …`뿐이라 실제 오판은 없습니다.
**Fix:** 첫 쉼표 앞 낱말이 정확히 `라이브`인지 봅니다(`split(s, a, ","); if (a[1] == "라이브")` 뒤 공백 제거). 작업 규칙의 표현도 「라이브로 시작하는(첫 낱말이 라이브인)」으로 맞춥니다.

### IN-02: 고정 여섯 경로가 모두 확인됐는지는 보장하지 않습니다

**File:** `scripts/check-live.sh:130-141`, `scripts/check-live.sh:73`
**Issue:** 제목 확인은 대장의 라이브 행을 돌면서 `EXPECTED_TITLES`에 있는 경로만 봅니다. 그래서 한 커밋에서 고정 페이지 파일과 그 대장 행이 함께 빠지면 대조(drift)도 제목 확인도 걸리지 않고 「통과」가 납니다. 문서는 「여섯 경로의 제목이 같은지」 본다고 적었습니다. `scripts/check-site.sh:86`이 빠진 문서를 실패로 잡으므로 pre-push 훅이 켜져 있으면 막히지만, `git push --no-verify` 경로에서는 막히지 않습니다.
**Fix:** 제목을 확인한 경로 수를 세어, 6이 아니면 `problem '고정 경로 제목을 다 보지 못했습니다'`를 더합니다.

### IN-03: `FORBIDDEN` 낱말 나누기에 glob 확장이 함께 일어납니다

**File:** `scripts/check-live.sh:79`
**Issue:** `for item in ${FORBIDDEN}`은 의도한 낱말 나누기와 함께 경로 이름 확장도 합니다. 지금 항목에는 `*`·`?`·`[`가 없어 문제가 없지만, 나중에 `check-site.sh`의 `FORBIDDEN`에 패턴을 넣으면 저장소 루트의 실제 파일 이름으로 바뀝니다.
**Fix:** 루프 앞뒤에 `set -f` / `set +f`를 둡니다.

### IN-04: 사이트 주소가 두 곳에 따로 적혀 있습니다

**File:** `scripts/check-live.sh:20`, `scripts/check-live.sh:65`
**Issue:** `SITE='https://runningpencil.com'`과 대장 파싱 awk의 글자 `` "`https://runningpencil.com/" ``가 따로 있습니다. 도메인을 바꾸면 한쪽만 고칠 수 있습니다. 머리 주석은 「호스팅을 옮기면 `wait_pages_build`만 바꾼다」고 합니다. 이 두 곳은 도메인이 그대로면 바꿀 필요가 없지만, 한 값으로 묶어 두면 안전합니다.
**Fix:** awk에 `-v site="${SITE}"`를 넘기고 `` index($2, "`" site "/") ``로 씁니다.

### IN-05: README 한 줄 설명에 대장 대조와 종료 코드가 빠졌습니다

**File:** `README.md:11`
**Issue:** 「URL 대장의 라이브 행 200·리디렉션 없음, 제목, 올리지 않는 파일 404」만 적었습니다. 스크립트가 함께 하는 일(빌드 대기, 대장·페이지 대조)과 종료 코드 3이면 다시 돌린다는 점이 없습니다. 다른 문서(`.claude/CLAUDE.md`의 「네 가지」)와 범위가 다릅니다.
**Fix:** 「빌드 대기 뒤 … 대장·페이지 대조. 종료 3이면 다시 돌림」을 덧붙입니다.

---

_Reviewed: 2026-12-06T08:56:08Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
