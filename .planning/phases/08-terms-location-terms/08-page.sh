#!/usr/bin/env bash
# Phase 8 원고 점검. 사업자 값은 출력하지 않는다. macOS bash 3.2에서 돈다.
# 08-page.sh page <location|terms> <커밋>  조항·앵커·목차·날짜·필수 사실·금지 낱말
# 08-page.sh data <커밋>                   BIZ-07 전화 줄, check-site의 사업자 정보 조항 점검
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
CTX=.planning/phases/08-terms-location-terms/08-CONTEXT.md
T=$(mktemp -d) && T=$(cd "$T" && pwd -P)
trap 'if [ -e "$T/w" ]; then git worktree remove --force "$T/w"; fi; rm -rf "${T:?}"' EXIT
fail() { printf 'FAIL %s\n' "$*" >&2; exit 1; }
# 파일에 맞는 줄이 없어야 한다. grep 오류(2)도 실패다. 본문 대신 줄 번호만 찍는다.
none() {
    local m="$1" f="$2" r=0; shift 2
    grep -n "$@" "$f" > "$T/hit" || r=$?
    [ "$r" -eq 1 ] || fail "$m (grep ${r}, 줄 $(cut -d: -f1 "$T/hit" | paste -s -d , -))"
}
# 파일에서 한 조항만 뽑는다. 시작이나 끝을 찾지 못하면 실패한다.
sect() { awk -v s="<section id=\"$1\">" 'index($0,s){f=1} f{print} f&&/<\/section>/{ok=1;exit} END{exit !ok}' "$2" || fail "조항을 찾지 못했다: #$1"; }
# 문서마다 조항에 있어야 할 사실 (id|정규식;정규식). 문장 전체가 아니라 사실만 본다.
facts() {
    if [ "$1" = location ]; then cat <<'EOF'
changes|7일;30일;이유
service|네이버 ?지도;요청
fees|무료
retention|회원탈퇴
records|제16조 ?제2항;제6조 ?제5항;6개월
third-party|제공하지 않;통보
rights|철회;중지;열람;고지;정정;위치 권한;10일;지체 없이;href="mailto:;href="/data-deletion/#location"
children|만 14세 미만;법정대리인;보호의무자
manager|위치정보관리책임자: 
disputes|분쟁조정위원회: .*[0-9]{4}-[0-9]{4}, <a href="https://[a-z0-9.]+">[a-z0-9.]+</a>
EOF
    else cat <<'EOF'
changes|7일;30일
service|무료
account|만 14세;둘러보기
withdrawal|설정 → 내 계정 → 회원탈퇴;공개하지 않은 코스;href="/data-deletion/
courses|저작권;runningpencil[.]com;(고칠|수정할) 수 없;코스 삭제;복제;전송;전시;운영하는 동안
reports|href="/support/#report";href="mailto:;삭제
map-data|© OpenStreetMap contributors;ODbL;네이버클라우드;네이버㈜
location|href="/location-terms/"
privacy|href="/privacy-policy/"
disclaimer|고의
EOF
    fi
}
page() {
    case "$1" in
        location) F=location-terms/index.html; D=D-62; N=16; X='(보내|전송하)지 않|통신 ?(요금|비)' ;;
        terms) F=terms/index.html; D=D-63; N=18; X='비식별' ;;
        *) fail "문서 이름: $1" ;;
    esac
    git show "$2:${F}" > "$T/p"
    # 기대하는 조항은 CONTEXT D-62·D-63 목록에서 읽는다 (id|제목)
    awk -v k="- **${D} " 'index($0,k)==1{f=1;next} /^(- )?\*\*/{f=0} f' "$CTX" \
        | sed -n 's/^  - \([^`]*\) `#\([a-z-]*\)`.*$/\2|\1/p' > "$T/want"
    [ "$(wc -l < "$T/want" | tr -d ' ')" = "$N" ] || fail "${D} 목록이 ${N}개가 아니다"
    awk '/<section/{split($0,a,"\""); getline h; gsub(/^ *<h2>|<\/h2>$/,"",h); print a[2] "|" h}' "$T/p" > "$T/got"
    diff "$T/want" "$T/got" >&2 || fail "조항·앵커·제목이 ${D}와 다르다"
    sect contents "$T/p" | sed -n 's,^ *<li><a href="#\([a-z-]*\)">\(.*\)</a></li>$,\1|\2,p' > "$T/toc"
    sed 1d "$T/want" | diff - "$T/toc" >&2 || fail '목차 글이나 링크가 조항과 다르다'
    grep -oE '<[a-z][a-z0-9]*' "$T/p" | LC_ALL=C sort -u > "$T/tags"
    none '허용하지 않은 요소' "$T/tags" -vxE '<(section|h2|h3|p|ul|ol|li|dl|dt|dd|table|thead|tbody|tr|th|td|figure|strong|a|aside|footer)'
    none 'class·style 속성' "$T/p" -E ' (class|style)='
    grep -oE '\{\{[^}]*\}\}' "$T/p" > "$T/out" || fail '_data 값을 읽는 곳이 없다'
    none 'escape 없는 출력' "$T/out" -vF '| escape }}'
    none '값 바로 뒤의 조사' "$T/p" -E '\}\}[^(<" ]'
    ruby -ryaml -e 'puts YAML.safe_load(File.read("_data/company.yml")).values.map { |v| v.to_s.strip }.reject(&:empty?)' > "$T/vals"
    [ -s "$T/vals" ] || fail '_data 값을 읽지 못했다'
    none '원고에 직접 적은 사업자 값' "$T/p" -F -f "$T/vals"
    none '금지 낱말' "$T/p" -E "미확인|초안|추후|임시|온보딩|동의 화면|동의한 것으로|포인트|굿즈|코스북|배송지|전자상거래|^noindex:|${X}"
    U=$(sed -n 's/^updated: "\(20[0-9][0-9]년 [0-9]*월 [0-9]*일\)"$/\1/p' "$T/p")
    [ -n "$U" ] || fail 'front matter updated가 없다'
    sect history "$T/p" > "$T/h"
    grep -qF "${U}부터 시행" "$T/h" || fail '시행 문장의 날짜가 updated와 다르다'
    [ "$(sed -n 's,^ *<li>\(.*\)</li>$,\1,p' "$T/h")" = "${U} 제정·시행" ] || fail '이력은 「날짜 제정·시행」 한 줄이어야 한다'
    facts "$1" > "$T/facts"
    while IFS='|' read -r id all; do
        sect "$id" "$T/p" > "$T/s"
        printf '%s\n' "$all" | tr ';' '\n' > "$T/need"
        while IFS= read -r need; do
            grep -qE -- "$need" "$T/s" || fail "#${id}에 없는 사실: ${need}"
        done < "$T/need"
    done < "$T/facts"
    printf 'PASS page %s blob=%s\n' "$1" "$(git rev-parse "$2:${F}")"
}
# 분리한 작업 트리 $T/w를 빌드하고, 사업자 정보와 책임자 조항에서 그 글자가 나온 줄 수를 찍는다
phones() {
    JEKYLL_ENV=production BUNDLE_GEMFILE="${PWD}/Gemfile" bundle exec jekyll build --safe -s "$T/w" -d "$T/site" > "$T/log" 2>&1 || fail '빌드 실패'
    for id in operator manager; do
        sect "$id" "$T/site/location-terms/index.html" > "$T/s"
        grep -cF -- "$1" "$T/s" || [ $? -eq 1 ]
    done | paste -s -d ' ' -
}
data() {
    git worktree add -q --detach "$T/w" "$1"
    (cd "$T/w" && scripts/check-site.sh) > "$T/log" 2>&1 || fail '바꾸지 않은 커밋이 check-site에 실패했다'
    sed -i '' 's/^phone: .*/phone: "000-0000-0000"/' "$T/w/_data/company.yml"
    P=$(phones '전화: 000-0000-0000'); [ "$P" = '1 1' ] || fail "가짜 전화일 때 두 조항의 전화 줄: ${P} (기대 1 1)"
    sed -i '' 's/^phone: .*/phone: ""/' "$T/w/_data/company.yml"
    P=$(phones '전화:'); [ "$P" = '0 0' ] || fail "빈 전화일 때 두 조항의 전화 줄: ${P} (기대 0 0)"
    git -C "$T/w" checkout -q -- .
    for k in '상호: ' '주소: ' '이메일: '; do
        awk -v k="<li>${k}" '/<section id="operator">/{o=1} o&&/<\/section>/{o=0} !(o&&index($0,k))' "$T/w/location-terms/index.html" > "$T/cut"
        cp "$T/cut" "$T/w/location-terms/index.html"
        if (cd "$T/w" && scripts/check-site.sh) > "$T/log" 2>&1; then fail "사업자 정보 조항에 「${k}」가 없어도 check-site가 통과했다"; fi
        grep -F '사업자 정보 조항' "$T/log" | grep -qF "$k" || fail "check-site가 「${k}」 때문에 실패하지 않았다"
        git -C "$T/w" checkout -q -- .
    done
    printf 'PASS data %s\n' "$(git rev-parse "$1")"
}
case "${1:-}:$#" in
    page:3) page "$2" "$3" ;;
    data:2) data "$2" ;;
    *) fail '사용법은 파일 머리 주석을 본다' ;;
esac
# 끝: 08-page.sh
