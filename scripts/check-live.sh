#!/usr/bin/env bash
# 배포 뒤 라이브 확인. 사이트 빌드가 확인할 커밋으로 끝나기를 기다린 뒤, 그 커밋의 URL 대장(.planning/baseline/URLS.md)에서
# 「현재 상태」가 「라이브」로 시작하는 행의 주소가 모두 리디렉션 없이 200인지, 고정 여섯 경로(/와 법적 문서·지원 페이지 다섯)의
# <title>이 그 커밋 scripts/check-site.sh의 EXPECTED_TITLES와 같은지 본다. 페이지 본문과 받은 제목 글은 찍지 않는다.
# 사용법: scripts/check-live.sh          원격 main을 확인한다
#         scripts/check-live.sh <커밋>   그 커밋을 확인한다. 원격 main과 같은 커밋이어야 한다 (라이브는 원격 main만 확인한다)
# 시험용 환경 변수 (negative 시험에만 쓴다. 평소에는 두지 않는다):
#   CHECK_LIVE_LEDGER         URL 대장 대신 읽을 파일
#   CHECK_LIVE_CHECKSITE      scripts/check-site.sh 대신 기대값 블록(EXPECTED_TITLES)을 읽을 파일
#   CHECK_LIVE_RETRY_SECONDS  빌드가 끝난 뒤 문제가 있으면 다시 보는 창(초, 기본 120). CDN 캐시가 늦게 바뀌는 것을 기다린다
# 종료 코드: 0 통과, 1 점검 실패, 2 도구 오류, 3 빌드 대기 시간 초과 (다시 돌린다)
# 호스팅에 따른 부분은 wait_pages_build 함수 하나다. 호스팅을 옮기면 이 함수만 바꾸고 스크립트를 다시 돌린다.
# 리디렉션을 따라가지 않는다 (경로 고정·리디렉션 금지 규칙을 잡으려고). 모든 요청에 커밋을 ?cb=로 붙여 캐시를 피한다.
# macOS 기본 /bin/bash 3.2에서도 돌도록 연관 배열·mapfile을 쓰지 않는다.
set -u
export LC_ALL=C

SITE='https://runningpencil.com'
WAIT_MAX=420     # 빌드 대기 예산(초)
WAIT_STEP=30     # 다시 보는 간격(초)
RETRY=${CHECK_LIVE_RETRY_SECONDS:-120}

fail() { printf 'check-live: 실패 — %s\n' "$*" >&2; exit 1; }
tool() { printf 'check-live: 도구 오류 — %s\n' "$*" >&2; exit 2; }
problem() { printf '%s\n' "$*" >> "${PROBLEMS}"; }   # 문제를 모아 두고 끝에 한꺼번에 찍는다 (다시 볼 때 지운다)

case "${RETRY}" in ''|*[!0-9]*) tool 'CHECK_LIVE_RETRY_SECONDS는 0 이상의 정수여야 합니다.' ;; esac
[ $# -le 1 ] || tool '사용법: scripts/check-live.sh [커밋]'
command -v git > /dev/null 2>&1 || tool 'git이 없습니다.'
command -v curl > /dev/null 2>&1 || tool 'curl이 없습니다.'
TOP=$(git rev-parse --show-toplevel 2> /dev/null) || tool '저장소 안에서 실행하세요.'
cd "${TOP}" || tool "cd ${TOP}"

# ── 확인할 커밋: 원격 main ──
REMOTE=$(git ls-remote origin refs/heads/main) || tool '원격 main을 읽지 못했습니다 (git ls-remote).'
REMOTE=${REMOTE%%[[:space:]]*}
[ "${#REMOTE}" -eq 40 ] || tool '원격 main 해시가 40자가 아닙니다.'
if [ $# -eq 1 ]; then
    SHA=$(git rev-parse --verify --quiet "${1}^{commit}") || tool "커밋을 찾을 수 없습니다: ${1}"
    [ "${SHA}" = "${REMOTE}" ] || tool "라이브는 원격 main만 확인한다 (원격 main ${REMOTE:0:12}, 준 커밋 ${SHA:0:12})"
else
    SHA=${REMOTE}
fi
[ "${#SHA}" -eq 40 ] || tool '커밋 해시가 40자가 아닙니다.'
git cat-file -e "${SHA}^{commit}" 2> /dev/null || tool "원격 main 커밋이 로컬에 없습니다. git fetch 하세요: ${SHA:0:12}"

W=$(mktemp -d "${TMPDIR:-/tmp}/check-live.XXXXXX") || tool 'mktemp'
trap 'rm -rf "${W:?}"' EXIT
PROBLEMS="${W}/problems"

# ── 입력: URL 대장과 기대 제목 (사본을 두지 않고 그 커밋의 파일을 읽는다) ──
if [ -n "${CHECK_LIVE_LEDGER:-}" ]; then
    cp "${CHECK_LIVE_LEDGER}" "${W}/ledger" || tool "CHECK_LIVE_LEDGER 파일을 읽지 못했습니다: ${CHECK_LIVE_LEDGER}"
else
    git show "${SHA}:.planning/baseline/URLS.md" > "${W}/ledger" || tool '그 커밋에 .planning/baseline/URLS.md가 없습니다.'
fi
if [ -n "${CHECK_LIVE_CHECKSITE:-}" ]; then
    cp "${CHECK_LIVE_CHECKSITE}" "${W}/checksite" || tool "CHECK_LIVE_CHECKSITE 파일을 읽지 못했습니다: ${CHECK_LIVE_CHECKSITE}"
else
    git show "${SHA}:scripts/check-site.sh" > "${W}/checksite" || tool '그 커밋에 scripts/check-site.sh가 없습니다.'
fi
# 대장의 라이브 행: 첫 칸이 백틱으로 감싼 https://runningpencil.com/… 이고 셋째 칸(현재 상태)이 「라이브」로 시작한다. /en/ 예약 행은 빠진다
awk -F'|' 'index($2, "`https://runningpencil.com/") {
    u = $2; s = $4; gsub(/^[ `]+|[ `]+$/, "", u); gsub(/^ +| +$/, "", s)
    if (index(s, "라이브") == 1) print u }' "${W}/ledger" > "${W}/urls" || tool 'URL 대장 읽기 (awk)'
[ -s "${W}/urls" ] || tool 'URL 대장에서 라이브 행을 찾지 못했습니다.'
# 기대 제목: check-site.sh의 EXPECTED_TITLES 블록 (경로|제목, 여섯 줄)
awk -v q="'" 'index($0, "EXPECTED_TITLES=" q) == 1 { f = 1; $0 = substr($0, length("EXPECTED_TITLES=" q) + 1) }
    f { if (substr($0, length($0)) == q) { print substr($0, 1, length($0) - 1); exit } print }' \
    "${W}/checksite" > "${W}/titles" || tool 'EXPECTED_TITLES 읽기 (awk)'
[ "$(awk 'END { print NR }' "${W}/titles")" -eq 6 ] || tool 'EXPECTED_TITLES가 여섯 줄이 아닙니다.'

# ── 호스팅에 따른 부분 (지금은 GitHub Pages) ──
# wait_pages_build <커밋>: 사이트 빌드가 그 커밋으로 끝날 때까지 WAIT_STEP초마다 본다. 끝나면 0, 빌드가 errored면 실패(1),
# WAIT_MAX초 안에 끝나지 않으면 마지막 상태를 찍고 3으로 끝낸다. 호스팅을 옮기면 이 함수만 바꾼다.
wait_pages_build() {
    command -v gh > /dev/null 2>&1 || tool 'gh가 없습니다 (빌드 상태를 읽는 데 씁니다).'
    wpb_start=${SECONDS}
    while :; do
        wpb_got=$(gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit' 2> /dev/null) || wpb_got='빌드 상태를 읽지 못했습니다'
        case "${wpb_got}" in
            "built ${1}") return 0 ;;
            errored|errored\ *) fail "사이트 빌드가 errored입니다: ${wpb_got}" ;;
        esac
        if [ $((SECONDS - wpb_start + WAIT_STEP)) -gt "${WAIT_MAX}" ]; then
            printf 'check-live: 시간 초과 — %s\n' "${wpb_got}" >&2
            exit 3
        fi
        sleep "${WAIT_STEP}"
    done
}

# check_pages: 라이브 행마다 리디렉션 없이 200인지, 고정 여섯 경로면 <title>이 기대와 같은지 본다
check_pages() {
    while IFS= read -r url; do
        [ -n "${url}" ] || continue
        r=$(curl -sS --max-time 20 -o "${W}/page" -w '%{http_code} %{redirect_url}' "${url}?cb=${SHA}" 2> /dev/null); rc=$?
        if [ "${rc}" -ne 0 ]; then problem "${url}: curl 종료 코드 ${rc}"; continue; fi
        if [ "${r}" != '200 ' ]; then problem "${url}: ${r}"; continue; fi
        case "${url}" in "${SITE}/"*) ;; *) continue ;; esac
        path=${url#"${SITE}/"}
        want=$(awk -F'|' -v p="${path}index.html" '$1 == p { sub(/^[^|]*[|]/, ""); print; exit }' "${W}/titles")
        [ -n "${want}" ] || continue
        got=$(sed -n 's:.*<title>\(.*\)</title>.*:\1:p' "${W}/page" | head -n 1)
        [ "${got}" = "${want}" ] || problem "${url}: 제목이 다릅니다"
    done < "${W}/urls"
}

wait_pages_build "${SHA}"
built_at=${SECONDS}
while :; do
    : > "${PROBLEMS}"
    check_pages
    n=$(awk 'END { print NR }' "${PROBLEMS}")
    [ "${n}" -eq 0 ] && break
    # 빌드가 끝난 때부터 재확인 창 안이면 CDN 캐시를 기다려 다시 본다
    if [ $((SECONDS - built_at + WAIT_STEP)) -le "${RETRY}" ]; then sleep "${WAIT_STEP}"; continue; fi
    break
done
if [ "${n}" -ne 0 ]; then
    while IFS= read -r line; do printf 'check-live: %s\n' "${line}" >&2; done < "${PROBLEMS}"
    fail "${n}건 (커밋 ${SHA:0:12})"
fi
printf 'check-live: 통과 (커밋 %s, URL %s개)\n' "${SHA:0:12}" "$(awk 'END { print NR }' "${W}/urls")"
