#!/usr/bin/env bash
# Phase 8 푸시 점검. 푸시 번호 1은 위치약관, 2는 이용약관이다. 사업자 값은 출력하지 않는다. macOS bash 3.2에서 돈다.
# 08-push.sh footer <커밋>  푸터 링크 순서, 강조, 포커스 색
# 08-push.sh same <1|2>     승인한 원고 blob과 푸시 후보의 페이지 비교
# 08-push.sh gate <1|2>     승인을 묻기 직전 점검 (same 포함, 푸시하는 날에만 통과)
# 08-push.sh push <1|2>     gate를 다시 통과하고 승인한 SHA가 후보와 같을 때만 그 SHA를 푸시
# 08-push.sh live <1|2>     푸시 직후 라이브 여섯 문서가 승인한 커밋의 빌드와 같은지
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
EV=.planning/phases/08-terms-location-terms/08-EVIDENCE.md
T=$(mktemp -d) && T=$(cd "$T" && pwd -P)
trap 'rm -rf "${T:?}"' EXIT
fail() { printf 'FAIL %s\n' "$*" >&2; exit 1; }
# 파일에 맞는 줄이 없어야 한다. grep 오류(2)도 실패다. 본문은 찍지 않는다.
none() {
    local m="$1" f="$2" r=0; shift 2
    grep "$@" "$f" > "$T/hit" || r=$?
    [ "$r" -eq 1 ] || fail "$m (grep ${r}, $(wc -l < "$T/hit" | tr -d ' ')줄)"
}
# EVIDENCE에 마지막으로 적힌 「이름=값」을 읽는다. 값이 없으면 실패한다.
val() { local v; v=$(sed -n "s/^$1=//p" "$EV" | tail -n 1); [ -n "$v" ] || fail "EVIDENCE에 없는 값: $1"; printf '%s' "$v"; }
# 전체 해시(40자리)만 받는다
oid() { local v; v=$(val "$1"); printf '%s\n' "$v" | grep -qxE '[0-9a-f]{40}' || fail "40자리 해시가 아닌 값: $1"; printf '%s' "$v"; }
updated() { sed -n 's/^updated: "\(20[0-9][0-9]년 [0-9]*월 [0-9]*일\)"$/\1/p' "$1"; }
# 분쟁조정위원회 줄에서 전화와 누리집 주소만 같은 글자로 바꾼다
mask() { sed -E '/분쟁조정위원회: /s#[0-9]{4}-[0-9]{4}, <a href="https://[a-z0-9.]+">[a-z0-9.]+</a>#KOPICO#'; }
footer() {
    git show "$1:_includes/footer.html" > "$T/f"; git show "$1:_includes/css/common.css" > "$T/css"
    sed -n '/<nav class="rp-foot-nav"/,/<\/nav>/s/^ *\(<a .*\)$/\1/p' "$T/f" > "$T/got"
    cat > "$T/want" <<'EOF'
<a class="rp-foot-key" href="/privacy-policy/">개인정보처리방침</a>
<a href="/terms/">이용약관</a>
<a class="rp-foot-key" href="/location-terms/">위치기반서비스 이용약관</a>
<a href="/data-deletion/">데이터 삭제 안내</a>
<a href="/support/">고객 지원</a>
EOF
    diff "$T/want" "$T/got" >&2 || fail '푸터 링크의 순서나 강조가 다르다'
    [ "$(grep -c 'rp-foot-key' "$T/f")" = 2 ] || fail '강조한 링크가 두 개가 아니다'
    [ "$(grep 'rp-foot-key' "$T/css" | sed 's/^ *//')" = '.rp-foot-nav a.rp-foot-key { color: #F2B134; font-weight: 800; }' ] || fail '강조 규칙이 다르다'
    [ "$(grep 'rp-foot.*:focus' "$T/css" | sed 's/^ *//')" = '.rp-foot a:focus-visible { outline-color: #F2B134; }' ] || fail '푸터 포커스 규칙이 다르다'
    printf 'PASS footer %s\n' "$1"
}
same() {
    case "$1" in
        1) A=$(oid LT_APPROVED); F=location-terms/index.html
           WANT='_includes/css/common.css _includes/footer.html location-terms/index.html scripts/check-site.sh' ;;
        2) A=$(oid TERMS_APPROVED); F=terms/index.html; WANT='scripts/check-site.sh terms/index.html' ;;
        *) fail "푸시 번호: $1" ;;
    esac
    C=$(oid "PUSH${1}_SHA")
    git cat-file blob "$A" > "$T/a"; git show "${C}:${F}" > "$T/c"
    OLD=$(updated "$T/a"); NEW=$(updated "$T/c")
    [ -n "$OLD" ] && [ -n "$NEW" ] || fail 'updated 날짜가 없다'
    # 허용하는 차이는 승인한 날짜를 후보 날짜로 바꾼 것과 다시 확인한 분쟁조정위원회 연락처뿐이다
    sed "s/${OLD}/${NEW}/g" "$T/a" | mask > "$T/a2"; mask < "$T/c" > "$T/c2"
    cmp -s "$T/a2" "$T/c2" || { diff "$T/a2" "$T/c2" >&2 || :; fail '승인하지 않은 변경이 있다. 원고 승인을 다시 받는다'; }
    if [ "$1" = 1 ]; then
        K=$(val KOPICO)   # 예: 1833-6972 www.kopico.go.kr
        grep '분쟁조정위원회: ' "$T/c" | grep -qF "${K% *}, <a href=\"https://${K#* }\">${K#* }</a>" || fail '연락처가 다시 확인한 KOPICO 값과 다르다'
    fi
    printf 'PASS same %s approved=%s candidate=%s date=%s\n' "$1" "$A" "$C" "$NEW"
}
gate() {
    same "$1"
    B=$(oid "PUSH${1}_BASE")
    git fetch -q origin main
    [ "$(git rev-parse origin/main)" = "$B" ] || fail 'origin/main이 PUSH_BASE와 다르다'
    git merge-base --is-ancestor "$B" "$C" || fail '후보가 origin/main의 자손이 아니다'
    [ "$NEW" = "$(TZ=Asia/Seoul date '+%Y년 %-m월 %-d일')" ] || fail '시행일이 오늘(KST)이 아니다'
    git show "${C}:scripts/check-site.sh" | cmp -s - scripts/check-site.sh || fail '훅이 쓰는 작업 트리의 check-site가 후보와 다르다'
    GOT=$(git diff --name-only "$B" "$C" -- . ':(exclude).planning' ':(exclude)CLAUDE.md' ':(exclude).claude/CLAUDE.md' ':(exclude)README.md' | LC_ALL=C sort | paste -s -d ' ' -)
    [ "$GOT" = "$WANT" ] || fail "사이트 파일 목록이 다르다: ${GOT}"
    # 커밋마다 문서·내용·시각·build 가운데 한 종류만 바꾼다
    git rev-list "${B}..${C}" > "$T/revs"
    while IFS= read -r r; do
        n=$(git -c core.quotepath=off diff-tree --no-commit-id --name-only -r -m "$r" \
            | sed -E 's,^(\.planning/.*|(\.claude/)?CLAUDE\.md|README\.md)$,docs,; s,^_includes/.*,visual,; s,^scripts/.*,build,; s,^(location-terms|terms)/.*,content,' | LC_ALL=C sort -u | wc -l | tr -d ' ')
        [ "$n" -le 1 ] || fail "한 커밋에 여러 종류가 섞였다: ${r}"
    done < "$T/revs"
    # 푸시할 커밋의 메시지와 모든 변경에 사업자 값과 로컬 경로가 없어야 한다
    ruby -ryaml -e 'd = YAML.safe_load(File.read("_data/company.yml")); puts %w[representative biz_reg_no address phone].map { |k| d[k].to_s.strip }.reject(&:empty?)' > "$T/vals"
    [ -s "$T/vals" ] || fail '_data 값을 읽지 못했다'
    git log --format=%B "${B}..${C}" | sed 's/^/+/' > "$T/log"
    git log -p -m --format= "${B}..${C}" >> "$T/log"
    none '공개 범위에 사업자 값이 있다' "$T/log" -F -f "$T/vals"
    none '공개 범위에 로컬 경로가 있다' "$T/log" -E '^[+].*/([U]sers|private/[t]mp|var/[f]olders)/[a-z0-9]'
    if [ "$1" = 1 ]; then footer "$C"; fi
    scripts/check-site.sh "$C"
    printf 'PASS gate %s %s\n' "$1" "$C"
}
push() {
    gate "$1"
    [ "$(oid "PUSH${1}_APPROVED")" = "$C" ] || fail '승인한 SHA가 후보와 다르다'
    git push origin "${C}:refs/heads/main"
}
live() {
    C=$(oid "PUSH${1}_APPROVED")
    git fetch -q origin main
    [ "$(git rev-parse origin/main)" = "$C" ] || fail 'origin/main이 승인한 SHA가 아니다'
    S=$(gh api repos/SlimPumpkin/runningpencil.com/pages/builds/latest --jq '.status + " " + .commit')
    [ "$S" = "built ${C}" ] || fail "Pages 빌드: ${S}"
    mkdir "$T/src"; git archive "$C" | tar -x -C "$T/src"
    JEKYLL_ENV=production BUNDLE_GEMFILE="${PWD}/Gemfile" bundle exec jekyll build --safe -s "$T/src" -d "$T/site" > "$T/log" 2>&1 || fail '비교용 빌드 실패'
    while IFS='|' read -r p t; do
        code=$(curl -sS -o "$T/l" -w '%{http_code}' "https://runningpencil.com/${p}?cb=${C}")
        [ "$code" = 200 ] || fail "/${p} ${code}"
        grep -qF "<title>${t}</title>" "$T/l" || fail "/${p} 제목이 다르다"
        cmp -s "$T/l" "$T/site/${p}index.html" || fail "/${p}가 승인한 커밋의 빌드와 다르다"
        if [ "$1" = 2 ]; then none "/${p}의 검색 제외·임시 표시" "$T/l" -E 'name="robots"|임시 게시본'; fi
    done <<'EOF'
|러닝펜슬 - 달리고 걷는 길이 아트가 됩니다
privacy-policy/|개인정보처리방침 - 러닝펜슬
terms/|서비스 이용약관 - 러닝펜슬
location-terms/|위치기반서비스 이용약관 - 러닝펜슬
data-deletion/|데이터 삭제 안내 - 러닝펜슬
support/|고객 지원 - 러닝펜슬
EOF
    code=$(curl -sS -o "$T/l" -w '%{http_code}' "https://runningpencil.com/robots.txt?cb=${C}")
    [ "$code" = 404 ] || fail "robots.txt ${code}"
    printf 'PASS live %s %s\n' "$1" "$C"
}
case "${1:-}:$#" in
    footer:2 | same:2 | gate:2 | push:2 | live:2) "$1" "$2" ;;
    *) fail '사용법은 파일 머리 주석을 본다' ;;
esac
# 끝: 08-push.sh
