#!/usr/bin/env bash
# Phase 9 점검. 저장소 ref·index·작업 트리와 원격을 바꾸지 않는다(mkobj만 매달린 객체를 더한다). 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   wordmark [draft|commit] [sha]: 09-01 두 줄 워드마크. draft는 HEAD 빌드(기준)와 작업 트리 빌드(대상), commit은 sha(없으면 EVIDENCE의 STYLE_SHA)의 부모(기준)와 sha(대상)를 비교한다.
#     하위 모드를 주지 않으면 EVIDENCE에 STYLE_SHA가 있을 때 commit, 없을 때 draft로 돈다. 바뀐 파일, 원본의 클래스·접근 이름·두 이름 사이 공백·끝 줄바꿈·숨김 선언,
#     출력 차이 범위(rp-brand·rp-foot-logo 줄뿐), 모든 페이지의 화면 글자, 음성 대조 둘(기준 빌드, 영문 줄을 지운 랜딩 사본), check-site
#   check15 [스크립트]: 09-02 점검 15번. 스크립트(없으면 scripts/check-site.sh)가 STYLE_SHA를 통과시키고, 일부러 망가뜨린 사본 넷(M1 헤더 영문 줄 요소를 지움, M2a 영문 줄 규칙에 숨김,
#     M2b 860px 미디어 줄에 숨김 규칙, M3 푸터 틀 없이 legal_name_en 값)에서 페이지마다 한 건씩 실패하고, 숨김이 아닌 규칙을 같은 미디어 줄에 더한 사본(M2c)은 통과하는지 본다
#   buildc [sha]: 09-02 build 커밋(없으면 EVIDENCE의 BUILD_SHA). 파일·제목·trailer·조상, 그 커밋의 check-site.sh의 bash -n·머리 주석·15번 블록 자리·사실값 없음, check15, 그 커밋 점검 통과
#   feat value: 09-02 작업 트리 _data/company.yml의 legal_name_en 줄과 값(빈 글자·글자 없음·자리표시 아님), .planning 밖 추적 변경, store_developer_name과의 일치 여부(NAME_MATCH)
#   feat draft: 09-02 작업 트리의 두 파일(차이 모양, feat value), HEAD 빌드 대비 사본 셋(V0 빈 값이면 출력이 같음, V1 시험 값이면 모든 페이지 상호 뒤 괄호 하나·check-site 통과,
#     V2 상호가 비면 영문 법인명도 없음), 음성 대조 둘, 작업 트리 빌드의 괄호 삽입과 check-site
#   feat commit [sha]: 09-02 feat 커밋(없으면 EVIDENCE의 FEAT_SHA). 파일·제목·trailer·BUILD_SHA 조상, 부모와의 차이 모양, 부모 빌드 대비 괄호 삽입, 빈 값 사본의 출력 동일, check-site, NAME_MATCH
#     feat에 하위 모드를 주지 않으면 EVIDENCE에 FEAT_SHA가 있을 때 commit, 없을 때 draft로 돈다
#   docs [draft|commit] [sha]: 09-03 문서 동기화. draft는 열한 문서를 작업 트리 것으로 바꾼 매달린 커밋(대상)과 HEAD(기준), commit은 sha(없으면 EVIDENCE의 DOCS_SHA)와 그 부모를 비교한다.
#     하위 모드를 주지 않으면 EVIDENCE에 DOCS_SHA가 있을 때 commit, 없을 때 draft로 돈다. 바뀐 파일(열한 파일), FEAT_SHA 조상, 두 방침 구간 같음, skills 구간 이후 그대로,
#     사본에서 다시 만든 .claude/CLAUDE.md 같음, 낡은 표기(STALE14·STALE9) 없음, 「열다섯」 줄 수, 새 키·클래스 이름, 이름 표·결정 목록 행, 파일마다·값마다 사실값이 든 줄의 순증 없음
#   모든 모드가 먼저 유출 점검(원격 main..HEAD의 커밋마다 낸 diff, 커밋하지 않은 변경과 새 파일, 커밋 메시지)을 돌린다.
#   뒤 계획(09-02~04)은 모드를 더하기만 하고, 앞 계획이 만든 모드와 공통부는 고치지 않는다.
# 종료 코드는 0 통과, 1 점검 실패, 2 도구 오류이고, live만 3(시간 안에 라이브가 맞지 않음)을 더 쓴다.
# 값은 실행할 때 _data/company.yml에서 읽고, 키 이름·파일·줄 수만 출력한다.
set -u; export LC_ALL=en_US.UTF-8
EVI=.planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md
ERR=0; R=; N=0; OUTN=0
LEAK=(. ':(exclude)_data' ':(exclude)privacy-policy/20*')   # 보관본 본문은 게시할 때의 값을 글자로 둔다
DIFF=(-p -M -U0 --text --no-ext-diff --no-textconv)
WM='_includes/css/common.css _includes/footer.html _includes/header.html'   # 워드마크가 바꾸는 세 파일 (정렬한 순서)
HIDE='rp-brand[^{}]*[{][^{}]*(display: *none|visibility: *hidden)'          # 선택자에 rp-brand가 든 규칙의 숨김 선언
EN='<span class="rp-brand-en">RunningPencil</span>'
PAIR='러닝펜슬</span> <span class="rp-brand-en">RunningPencil</span></span>'   # 두 이름 사이 공백 하나, 한 줄
LABEL='aria-label="러닝펜슬 RunningPencil 홈"'
bad() { printf 'FAIL %s\n' "$*"; ERR=$((ERR + 1)); }; die() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
eq() { [ "$2" = "$3" ] || bad "$1"; }
same() { cmp -s "$2" "$3"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}: $1"; eq "$1" "$rc" 0; }
# 개수를 N에 넣는다. grep 종료 코드 2 이상은 「못 찾음」이 아니라 도구 오류다
count() { N=$(grep -c "$@"); rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; }
# aw <출력> <실패 설명> <awk 인자…>: 3은 기대한 모양이 없다는 뜻이고, 그 밖의 0 아닌 값은 도구 오류다
aw() { o=$1; l=$2; shift 2; awk "$@" > "$o"; rc=$?; case "$rc" in 0) ;; 3) bad "$l"; return 1 ;; *) die "awk 종료 코드 ${rc}: ${l}" ;; esac; }
TOP=$(git rev-parse --show-toplevel) && cd "$TOP" || die '저장소 안에서 실행한다'
W=$(mktemp -d "${TMPDIR:-/tmp}/v09.XXXXXX") || die mktemp; trap 'rm -rf "${W:?}"' EXIT
W=$(cd "$W" && pwd -P) || die '임시 폴더'; export BUNDLE_GEMFILE="${TOP}/Gemfile"   # --safe 빌드는 심볼릭 링크를 거친 경로를 거부하므로 실제 경로로 바꾼다
build() { JEKYLL_ENV=production bundle exec jekyll build --safe -s "$1" -d "$2" > "$W/log" 2>&1 || die "빌드 실패: ${2##*/}"; }
unpack() { mkdir -p "$2"; git archive --format=tar "$1" > "$W/a.tar" && tar -xf "$W/a.tar" -C "$2" || die "git archive $1"; }
files() { git -c core.quotepath=off diff-tree --no-commit-id --name-only -r "$1" | LC_ALL=C sort | paste -s -d ' ' -; }
trailer() { git log -1 --format=%B "$1" > "$W/m" || die log; count -xF 'Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>' "$W/m"; eq "Co-Authored-By ${1:0:12}" "$N" 1; }
# ev <이름>: EVIDENCE에서 그 이름의 마지막 값. 없으면 빈 값
ev() { [ -f "$EVI" ] || return 0; awk -v k="$1=" 'index($0,k)==1{v=substr($0,length(k)+1)} END{printf "%s",v}' "$EVI" || die "EVIDENCE 읽기: $1"; }
# 유출 점검. 파일마다 낱말별로 「추가된 줄 − 지워진 줄」을 세고 0보다 크면 걸린다. 전부터 공개된 값이 든 줄을 고친 것은 걸리지 않는다
scan() { LC_ALL=C awk 'NR==FNR{w[++n]=$0;next} function fin(i){for(i=1;i<=n;i++)if(c[i]>0)t[p]+=c[i];split("",c);p=""}
    /^diff --git/{fin();h=1;next} /^@@/{h=0;next} h&&/^\+\+\+ /{p=substr($0,7)} /^[-+]/{for(i=1;i<=n;i++)if(index($0,w[i]))c[i]+=/^\+/?1:-1}
    END{fin();for(f in t)print t[f],f}' "$W/v" "$1" > "$W/hit" || die '유출 점검 awk'; }
mark() { printf 'diff --git\n+++ b/%s\n@@\n' "$1"; LC_ALL=C sed 's/^/+/' || die sed; printf '\n'; }   # 표준 입력의 모든 줄을 추가된 줄로 만든다
# vals <출력 파일>: _data/company.yml의 모든 키에서 빈 글자가 아닌 값을 한 줄에 하나씩 출력 파일에만 쓴다. 값을 화면에 찍지 않는다
vals() { ruby -ryaml -e 'd = YAML.safe_load(File.read("_data/company.yml", encoding: "UTF-8")) || {}; d.each_value { |v| s = v.to_s.strip; puts s unless s.empty? }' > "$1" 2> /dev/null || die '_data/company.yml 읽기'; }
leaks() { # R(원격 main)..HEAD의 커밋마다 낸 diff(중간에 넣었다 뺀 줄도 잡음), 커밋하지 않은 변경과 새 파일, 커밋 메시지를 한 파일에 모아 본다
    git merge-base --is-ancestor "$R" HEAD || die '원격 main이 HEAD의 조상이 아니다'
    git rev-list "${R}..HEAD" > "$W/revs" && git ls-files -oz --exclude-standard -- "${LEAK[@]}" > "$W/new" && git log --format=%B "${R}..HEAD" > "$W/msgs" || die '유출 점검 목록'
    while IFS= read -r c; do git -c core.quotepath=off diff-tree -r -m --no-commit-id "${DIFF[@]}" "$c" -- "${LEAK[@]}" || die diff-tree; done < "$W/revs" > "$W/s"
    git -c core.quotepath=off diff-index "${DIFF[@]}" HEAD -- "${LEAK[@]}" >> "$W/s" || die diff-index
    while IFS= read -r -d '' f; do mark "$f" < "$f" || die "읽기: ${f}"; done < "$W/new" >> "$W/s"; mark '(커밋 메시지)' < "$W/msgs" >> "$W/s"
    for k in facts path; do
        case "$k" in
            facts) vals "$W/v"; [ -s "$W/v" ] || continue ;;
            path) printf '%s/\n/%s/\n/%s/\n/%s/\n' "$HOME" Users private/tmp var/folders > "$W/v" ;;
        esac
        mark t < "$W/v" > "$W/t"; scan "$W/t"; n=0; read -r n f < "$W/hit"   # 임시 파일의 시험 줄을 모두 잡는지 먼저 본다
        [ "${n:-0}" -ge "$(awk 'END{print NR}' "$W/v")" ] || die "유출 점검이 시험 줄을 잡지 못했다: ${k}"
        scan "$W/s"; while read -r n f; do bad "유출 ${k}: ${f} ${n}줄"; done < "$W/hit"
    done; printf 'OK 유출 점검을 돌렸다 (커밋 %s개)\n' "$(awk 'END{print NR}' "$W/revs")"; }
# pages <사이트>: 출력의 모든 HTML 페이지를 사이트 기준 상대 경로로 정렬해 찍는다
pages() { (cd "$1" && find . -type f -name '*.html') > "$W/pg" || die "find: ${1##*/}"; sed 's|^\./||' "$W/pg" | LC_ALL=C sort; }
# grab <시작 글자> <끝 글자> <파일>: 시작 글자가 든 줄부터 처음 나오는 끝 글자 줄까지 원본 그대로 찍는다. 못 찾으면 3, 그 밖의 0 아닌 값은 도구 오류
grab() { awk -v s="$1" -v e="$2" 'index($0,s){f=1} f{print} f&&index($0,e){ok=1;exit} END{if(!ok)exit 3}' "$3"; rc=$?; case "$rc" in 0|3) return "$rc" ;; *) die "awk 종료 코드 ${rc}: grab" ;; esac; }
# tags <파일>: 태그를 걷어낸 글자만 찍는다 (aria-label 같은 속성 글자도 함께 빠진다)
tags() { awk '{gsub(/<[^>]*>/, ""); print}' "$1" || die 'awk: tags'; }
# brandtext <파일>: 헤더 홈 링크(<a class="rp-brand" 줄부터 처음 </a> 줄까지)의 화면 글자. logotext <파일>: 푸터 로고 묶음의 화면 글자. 못 찾으면 3
brandtext() { grab '<a class="rp-brand"' '</a>' "$1" > "$W/g" || return 3; tags "$W/g"; }
logotext() { grab '<div class="rp-foot-logo">' '</div>' "$1" > "$W/g" || return 3; tags "$W/g"; }
# occ <글자> <파일>: 파일에 그 글자가 겹치지 않게 몇 번 나오는지 N에 넣는다 (줄 수가 아니라 횟수)
occ() { N=$(LC_ALL=C awk -v s="$1" '{t=$0; while((i=index(t,s))>0){n++; t=substr(t,i+length(s))}} END{print n+0}' "$2") || die 'awk: occ'; }
# hidden <파일>: HIDE에 맞는 줄 수를 찍는다
hidden() { awk -v re="$HIDE" '$0 ~ re {n++} END{print n+0}' "$1"; rc=$?; [ "$rc" -lt 2 ] || die "awk 종료 코드 ${rc}: hidden"; }
nonl() { [ "$(tail -c 1 "$2" | wc -l | tr -d ' ')" = 0 ] || bad "$1"; }   # 마지막 바이트가 줄바꿈이 아니다
# outdiff <기준 사이트> <대상 사이트> <허용 정규식>: 파일 목록이 같고, HTML 아닌 파일은 바이트까지 같고, HTML은 모두 달라졌고, 바뀐 줄이 모두 허용 정규식에 맞는지 본다. 바뀐 페이지 수를 OUTN에 넣는다
outdiff() {
    (cd "$1" && find . -type f) | LC_ALL=C sort > "$W/od-a" || die "find: ${1##*/}"
    (cd "$2" && find . -type f) | LC_ALL=C sort > "$W/od-b" || die "find: ${2##*/}"
    same '두 빌드의 파일 목록이 다르다' "$W/od-a" "$W/od-b"; OUTN=0; odh=0; odf=0
    while IFS= read -r p; do
        [ -f "$2/$p" ] || continue; odf=$((odf + 1))
        case "$p" in
            *.html) odh=$((odh + 1)); LC_ALL=C diff "$1/$p" "$2/$p" > "$W/od-d"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}: ${p#./}"
                if [ "$rc" -eq 0 ]; then bad "출력이 바뀌지 않았다: ${p#./}"; continue; fi; OUTN=$((OUTN + 1))
                odn=$(LC_ALL=C awk -v re="$3" '/^[<>]/ && $0 !~ re {n++} END{print n+0}' "$W/od-d") || die 'awk: outdiff'
                eq "허용 범위 밖의 출력 차이: ${p#./} ${odn}줄" "$odn" 0 ;;
            *) same "HTML이 아닌 출력이 다르다: ${p#./}" "$1/$p" "$2/$p" ;;
        esac
    done < "$W/od-a"; printf 'OK 출력 비교: 파일 %s개, HTML %s개 가운데 %s개가 바뀜\n' "$odf" "$odh" "$OUTN"; }
# mkobj <기준 커밋> <경로>=<파일>…: 임시 index에 기준 트리를 읽고 주어진 경로만 그 파일의 blob으로 바꾼 매달린 커밋을 만들어 해시를 찍는다. ref와 저장소 index는 건드리지 않는다
mkobj() {
    mb=$(git rev-parse --verify --quiet "${1}^{commit}") || die "mkobj 기준 커밋: ${1}"; shift; mi="$W/mkobj-index"; rm -f "$mi"
    GIT_INDEX_FILE="$mi" git read-tree "$mb" || die 'mkobj read-tree'
    for a in "$@"; do
        mp=${a%%=*}; mf=${a#*=}; [ -f "$mf" ] || die "mkobj 파일이 없다: ${mp}"
        mh=$(git hash-object -w -- "$mf") || die 'mkobj hash-object'
        mm=$(git ls-tree "$mb" -- "$mp" | awk '{print $1}'); [ -n "$mm" ] || mm=100644
        GIT_INDEX_FILE="$mi" git update-index --add --cacheinfo "${mm},${mh},${mp}" || die "mkobj update-index: ${mp}"
    done
    mt=$(GIT_INDEX_FILE="$mi" git write-tree) || die 'mkobj write-tree'
    git commit-tree "$mt" -p "$mb" -m 'mkobj' < /dev/null || die 'mkobj commit-tree'; }
# setkey <yml> <키> <값 파일|빈 글자>: yml 사본에서 그 키 줄의 큰따옴표 값만 바꾸고(줄 끝 주석은 둔다) 키 줄이 없으면 맨 끝에 더한다. 값은 큰따옴표 안에 맞게 escape 하고 찍지 않는다
setkey() {
    ruby -rjson -e '
y, k, vf = ARGV; v = vf.to_s.empty? ? "" : File.read(vf, encoding: "UTF-8").chomp
s = File.read(y, encoding: "UTF-8"); re = /^(#{Regexp.escape(k)}:[ \t]*)"(?:[^"\\\n]|\\.)*"/
n = s.scan(re).size; exit 3 if n > 1
if n == 1 then s = s.sub(re) { $1 + v.to_json } else s << "\n" unless s.empty? || s.end_with?("\n"); s << "#{k}: #{v.to_json}\n" end
File.write(y, s)' "$1" "$2" "${3:-}" > /dev/null 2>&1; rc=$?
    case "$rc" in 0) ;; 3) die "setkey: 키 ${2}의 줄이 여럿이다" ;; *) die "setkey: 키 ${2} (ruby 종료 코드 ${rc})" ;; esac; }
# synth <출력 파일>: 실행할 때마다 새 시험 값(영문 낱말, 무작위 16진 8자, &, '가 든 한 줄)을 출력 파일에만 쓴다.
#   영문 낱말 Quokka는 check-site 12번의 자리표시 정규식에 대소문자 무관하게 부분 문자열로도 걸리지 않고, 16진 글자와 &·'도 걸릴 수 없다
synth() { sh=$(od -An -N4 -tx1 /dev/urandom | tr -d ' \n'); [ "${#sh}" = 8 ] || die 'synth 무작위 값'; printf "Quokka %s & Quokka's\n" "$sh" > "$1" || die 'synth 쓰기'; }
# ── 09-01 ── 두 줄 워드마크
wmsrc() { if [ "$1" = draft ]; then cp "$2" "$3" || die "복사: $2"; else git show "${1}:${2}" > "$3" || die "git show: $2"; fi; }
wordmark() { # wordmark <draft|commit> <draft|sha>
    wS=$2
    if [ "$1" = draft ]; then
        git -c core.quotepath=off diff --name-only HEAD -- . ':(exclude).planning' > "$W/wm-ch" || die 'git diff'
        wch=$(LC_ALL=C sort "$W/wm-ch" | paste -s -d ' ' -)
        eq "작업 트리의 .planning 밖 추적 변경이 세 파일이 아니다: ${wch}" "$wch" "$WM"
        unpack HEAD "$W/wm-bs"; build "$W/wm-bs" "$W/wm-b"; build "$TOP" "$W/wm-t"
    else
        wP=$(git rev-parse --verify --quiet "${wS}^1") || die "부모 커밋이 없다: ${wS:0:12}"
        eq "style 커밋의 파일 목록이 세 파일이 아니다: $(files "$wS")" "$(files "$wS")" "$WM"
        case "$(git log -1 --format=%s "$wS")" in style:*) ;; *) bad 'style 커밋의 제목이 style:로 시작하지 않는다' ;; esac; trailer "$wS"
        wA=$(ev WORDMARK_APPROVED); wh=; wf=; wc=; wx=; read -r wh wf wc wx <<EOF
$wA
EOF
        { [ "${#wc}" = 40 ] && [ -z "$wx" ]; } || bad 'EVIDENCE의 WORDMARK_APPROVED가 해시 세 개가 아니다'
        eq 'header.html blob이 승인한 것과 다르다' "$(git rev-parse "${wS}:_includes/header.html")" "$wh"
        eq 'footer.html blob이 승인한 것과 다르다' "$(git rev-parse "${wS}:_includes/footer.html")" "$wf"
        eq 'common.css blob이 승인한 것과 다르다' "$(git rev-parse "${wS}:_includes/css/common.css")" "$wc"
        unpack "$wP" "$W/wm-bs"; build "$W/wm-bs" "$W/wm-b"; unpack "$wS" "$W/wm-ts"; build "$W/wm-ts" "$W/wm-t"
    fi
    # 원본
    wmsrc "$wS" _includes/header.html "$W/wm-h"; wmsrc "$wS" _includes/footer.html "$W/wm-f"; wmsrc "$wS" _includes/css/common.css "$W/wm-c"
    count -E "<a class=\"rp-brand\" [^>]*${LABEL}>" "$W/wm-h"; eq "헤더 홈 링크의 접근 이름이 D-13 값이 아니다 (${N}줄)" "$N" 1
    for wx in "header.html:$W/wm-h" "footer.html:$W/wm-f"; do
        wn=${wx%%:*}; wp=${wx#*:}
        occ "$EN" "$wp"; eq "${wn}의 영문 줄 요소 ${N}번 (기대 1)" "$N" 1
        occ 'class="rp-brand-text"' "$wp"; eq "${wn}의 두 줄 묶음 ${N}번 (기대 1)" "$N" 1
        occ "$PAIR" "$wp"; eq "${wn}의 「두 이름 사이 공백 하나」 꼴 ${N}번 (기대 1)" "$N" 1
    done
    if grab '<div class="rp-foot-logo">' '</div>' "$W/wm-f" > "$W/wm-fl"; then occ 'aria-label' "$W/wm-fl"; eq "푸터 로고 묶음에 접근 이름이 있다 (${N}번)" "$N" 0; else bad '푸터 로고 묶음이 없다'; fi
    nonl 'header.html 끝이 줄바꿈이다' "$W/wm-h"; nonl 'footer.html 끝이 줄바꿈이다' "$W/wm-f"; nonl 'common.css 끝이 줄바꿈이다' "$W/wm-c"
    count -E '^ *\.rp-brand-text \{[^{}]*\}$' "$W/wm-c"; eq "common.css의 .rp-brand-text 한 줄 규칙 ${N}개 (기대 1)" "$N" 1
    count -E '^ *\.rp-brand-en \{[^{}]*\}$' "$W/wm-c"; eq "common.css의 .rp-brand-en 한 줄 규칙 ${N}개 (기대 1)" "$N" 1
    wn=$(hidden "$W/wm-c") || exit 2; eq "common.css에 rp-brand 숨김 선언 ${wn}줄" "$wn" 0
    # 출력
    pages "$W/wm-b" > "$W/wm-pb"; pages "$W/wm-t" > "$W/wm-pt"; same '두 빌드의 HTML 페이지 목록이 다르다' "$W/wm-pb" "$W/wm-pt"
    outdiff "$W/wm-b" "$W/wm-t" 'rp-brand|rp-foot-logo'
    wpg=0; wng=0
    while IFS= read -r p; do
        wpg=$((wpg + 1)); f="$W/wm-t/$p"
        if brandtext "$f" > "$W/wm-bt"; then
            occ RunningPencil "$W/wm-bt"; eq "${p}: 헤더 홈 링크 글자의 RunningPencil ${N}번 (기대 1)" "$N" 1
            occ 러닝펜슬 "$W/wm-bt"; eq "${p}: 헤더 홈 링크 글자의 러닝펜슬 ${N}번 (기대 1)" "$N" 1
            occ '러닝펜슬 RunningPencil' "$W/wm-bt"; eq "${p}: 헤더 홈 링크 글자의 「러닝펜슬 RunningPencil」 ${N}번 (기대 1)" "$N" 1
        else bad "${p}: 헤더 홈 링크가 없다"; fi
        if logotext "$f" > "$W/wm-lt"; then
            occ RunningPencil "$W/wm-lt"; [ "$N" -ge 1 ] || bad "${p}: 푸터 로고 글자에 RunningPencil이 없다"
            occ '러닝펜슬 RunningPencil' "$W/wm-lt"; eq "${p}: 푸터 로고 글자의 「러닝펜슬 RunningPencil」 ${N}번 (기대 1)" "$N" 1
        else bad "${p}: 푸터 로고 묶음이 없다"; fi
        wn=$(hidden "$f") || exit 2; eq "${p}: rp-brand 숨김 선언 ${wn}줄" "$wn" 0
        # 음성 대조 1: 기준 빌드의 헤더 홈 링크 글자에는 RunningPencil이 없다
        if brandtext "$W/wm-b/$p" > "$W/wm-bb"; then occ RunningPencil "$W/wm-bb"; if [ "$N" = 0 ]; then wng=$((wng + 1)); else bad "음성 대조: 기준 빌드 ${p}의 헤더 홈 링크 글자에 RunningPencil ${N}번"; fi
        else bad "음성 대조: 기준 빌드 ${p}에 헤더 홈 링크가 없다"; fi
    done < "$W/wm-pt"
    # 음성 대조 2: 랜딩 출력에서 영문 줄 요소만 지운 사본은 접근 이름이 남아 있어도 화면 글자에 RunningPencil이 없다
    LC_ALL=C sed 's|<span class="rp-brand-en">[^<]*</span>||g' "$W/wm-t/index.html" > "$W/wm-neg" || die sed
    occ 'rp-brand-en">' "$W/wm-neg"; eq "음성 대조: 사본에 영문 줄 요소가 남았다 (${N}번)" "$N" 0
    occ "$LABEL" "$W/wm-neg"; eq "음성 대조: 사본에 접근 이름이 없다 (${N}번)" "$N" 1
    wneg=fail; if brandtext "$W/wm-neg" > "$W/wm-nb"; then occ RunningPencil "$W/wm-nb"; if [ "$N" = 0 ]; then wneg=pass; else bad "음성 대조: 영문 줄을 지운 랜딩 사본의 헤더 홈 링크 글자에 RunningPencil ${N}번"; fi
    else bad '음성 대조: 사본에 헤더 홈 링크가 없다'; fi
    printf 'OK 음성 대조: 기준 빌드 %s/%s개 페이지에 RunningPencil 없음, 영문 줄을 지운 랜딩 사본 %s\n' "$wng" "$wpg" "$wneg"
    if [ "$1" = draft ]; then scripts/check-site.sh || bad 'check-site 실패'; else scripts/check-site.sh "$wS" || bad 'check-site 실패'; fi
    printf 'OK 페이지 %s개 (바뀐 페이지 %s개)\n' "$wpg" "$OUTN"; }
# ── 09-02 ── 점검 15번과 영문 법인명
P15=0
# c15 <이름> <스크립트> <커밋> <기대 메시지|빈 글자>: 스크립트로 커밋을 점검한다. 메시지를 주면 종료 코드 1, 그 메시지 줄이 P15개, 끝 줄이 「실패 — P15건」인지 보고,
#   빈 글자면 통과하는지 본다. 스크립트 출력·시험 값·사본 해시는 찍지 않는다
c15() {
    ce=$ERR; bash "$2" "$3" > "$W/c15-o" 2>&1; crc=$?
    if [ -z "$4" ]; then
        if [ "$crc" -eq 0 ]; then printf 'OK %s 통과\n' "$1"; else bad "${1}: check-site가 통과하지 않았다 (종료 코드 ${crc})"; fi
        return 0
    fi
    eq "${1}: check-site 종료 코드 ${crc} (기대 1)" "$crc" 1
    count -F -- "$4" "$W/c15-o"; eq "${1}: 기대 메시지 ${N}줄 (기대 ${P15})" "$N" "$P15"
    cl=$(tail -n 1 "$W/c15-o") || die 'tail: c15'
    case "$cl" in "check-site: 실패 — ${P15}건 ("*) ;; *) bad "${1}: 끝 줄이 「실패 — ${P15}건」이 아니다" ;; esac
    [ "$ERR" -eq "$ce" ] && printf 'OK %s %s건\n' "$1" "$P15"; return 0; }
check15() { # check15 <스크립트>: STYLE_SHA를 기준으로, 기준 통과와 일부러 망가뜨린 사본 넷(M1·M2a·M2b·M3)의 페이지마다 한 건 실패, M2c 통과를 본다
    cs=$1; [ -f "$cs" ] || die '점검할 스크립트가 없다'
    cb=$(ev STYLE_SHA); { [ "${#cb}" = 40 ] && git cat-file -e "${cb}^{commit}" 2> /dev/null; } || die 'EVIDENCE에 STYLE_SHA가 없다'
    unpack "$cb" "$W/c15-s"; build "$W/c15-s" "$W/c15-b"; pages "$W/c15-b" > "$W/c15-p"
    P15=$(awk 'END{print NR}' "$W/c15-p") || die 'awk: check15'; [ "$P15" -ge 1 ] || bad '기준 빌드에 HTML 페이지가 없다'
    c15 기준 "$cs" "$cb" ''
    ch=_includes/header.html; cc=_includes/css/common.css; cy=_data/company.yml
    # 사본 원고. 바꾼 것이 실제로 들어갔는지 먼저 본다
    occ "$EN" "$W/c15-s/$ch"; eq "M1 원본 헤더의 영문 줄 요소 ${N}번 (기대 1)" "$N" 1
    LC_ALL=C sed 's|<span class="rp-brand-en">RunningPencil</span>||' "$W/c15-s/$ch" > "$W/c15-m1" || die 'sed: M1'
    occ 'rp-brand-en' "$W/c15-m1"; eq "M1 사본에 영문 줄 요소가 남았다 (${N}번)" "$N" 0
    occ "$LABEL" "$W/c15-m1"; eq "M1 사본에 접근 이름이 없다 (${N}번)" "$N" 1
    LC_ALL=C sed 's|^\( *\)\.rp-brand-en { |\1.rp-brand-en { display: none; |' "$W/c15-s/$cc" > "$W/c15-m2a" || die 'sed: M2a'
    count -E '^ *\.rp-brand-en \{ display: none; [^{}]*\}$' "$W/c15-m2a"; eq "M2a 사본의 숨김 규칙 ${N}줄 (기대 1)" "$N" 1
    cn=$(hidden "$W/c15-m2a") || exit 2; eq "M2a 사본의 HIDE 줄 ${cn}줄 (기대 1)" "$cn" 1
    LC_ALL=C sed 's|^\( *@media (max-width: 860px) {.*\) }$|\1 .rp-brand-en { visibility: hidden; } }|' "$W/c15-s/$cc" > "$W/c15-m2b" || die 'sed: M2b'
    count -E '^ *@media \(max-width: 860px\) \{ \.rp-nav \{ display: none; \} \.rp-brand-en \{ visibility: hidden; \} \}$' "$W/c15-m2b"; eq "M2b 사본의 860px 미디어 줄 숨김 규칙 ${N}줄 (기대 1)" "$N" 1
    cn=$(hidden "$W/c15-m2b") || exit 2; eq "M2b 사본의 HIDE 줄 ${cn}줄 (기대 1)" "$cn" 1
    LC_ALL=C sed 's|^\( *@media (max-width: 860px) {.*\) }$|\1 .rp-brand-en { font-size: 11px; } }|' "$W/c15-s/$cc" > "$W/c15-m2c" || die 'sed: M2c'
    count -E '^ *@media \(max-width: 860px\) \{ \.rp-nav \{ display: none; \} \.rp-brand-en \{ font-size: 11px; \} \}$' "$W/c15-m2c"; eq "M2c 사본의 860px 미디어 줄 워드마크 규칙 ${N}줄 (기대 1)" "$N" 1
    cn=$(hidden "$W/c15-m2c") || exit 2; eq "M2c 사본의 HIDE 줄 ${cn}줄 (기대 0)" "$cn" 0
    cp "$W/c15-s/$cy" "$W/c15-m3" || die '복사: M3'; count -E '^legal_name_en:' "$W/c15-m3"; eq "M3 원본에 legal_name_en 줄이 있다 (${N}줄)" "$N" 0
    synth "$W/c15-v"; setkey "$W/c15-m3" legal_name_en "$W/c15-v"
    count -E '^legal_name_en: "' "$W/c15-m3"; eq "M3 사본의 legal_name_en 줄 ${N}줄 (기대 1)" "$N" 1
    # 사본마다 기준에서 파일 하나만 바꾼 매달린 커밋을 만들어 점검한다
    cm=$(mkobj "$cb" "${ch}=${W}/c15-m1") || exit 2; c15 M1 "$cs" "$cm" '헤더 홈 링크(.rp-brand)에 화면 글자 RunningPencil이 없습니다: '
    cm=$(mkobj "$cb" "${cc}=${W}/c15-m2a") || exit 2; c15 M2a "$cs" "$cm" '헤더 홈 링크(.rp-brand)를 숨기는 규칙이 있습니다: '
    cm=$(mkobj "$cb" "${cc}=${W}/c15-m2b") || exit 2; c15 M2b "$cs" "$cm" '헤더 홈 링크(.rp-brand)를 숨기는 규칙이 있습니다: '
    cm=$(mkobj "$cb" "${cy}=${W}/c15-m3") || exit 2; c15 M3 "$cs" "$cm" '푸터 사업자 줄(.rp-foot-legal)에 legal_name_en 값이 없습니다: '
    cm=$(mkobj "$cb" "${cc}=${W}/c15-m2c") || exit 2; c15 M2c "$cs" "$cm" ''
    printf 'OK 점검 15번 사본 대조: 페이지 %s개 (P)\n' "$P15"; }
buildc() { # buildc <sha>: build 커밋의 파일·제목·trailer·조상, 그 커밋의 check-site.sh의 문법·머리 주석·블록 자리·사실값 없음, check15, 그 커밋 점검 통과
    bs=$1
    eq "build 커밋의 파일 목록이 scripts/check-site.sh 하나가 아니다: $(files "$bs")" "$(files "$bs")" scripts/check-site.sh
    case "$(git log -1 --format=%s "$bs")" in build:*) ;; *) bad 'build 커밋의 제목이 build:로 시작하지 않는다' ;; esac; trailer "$bs"
    bb=$(ev STYLE_SHA); [ "${#bb}" = 40 ] || die 'EVIDENCE에 STYLE_SHA가 없다'
    git merge-base --is-ancestor "$bb" "$bs"; rc=$?
    case "$rc" in 0) ;; 1) bad 'STYLE_SHA가 build 커밋의 조상이 아니다' ;; *) die "merge-base 종료 코드 ${rc}" ;; esac
    git show "${bs}:scripts/check-site.sh" > "$W/bc-s" || die 'git show: scripts/check-site.sh'
    bash -n "$W/bc-s" 2> "$W/bc-n" || bad 'build 커밋의 check-site.sh가 bash -n을 통과하지 않는다'
    sed -n 2p "$W/bc-s" > "$W/bc-2" || die 'sed: buildc'; count -F '열다섯 가지' "$W/bc-2"; eq "2행의 「열다섯 가지」 ${N}번 (기대 1)" "$N" 1
    count -E '^#   15\. ' "$W/bc-s"; eq "머리 주석 15번 줄 ${N}개 (기대 1)" "$N" 1
    count -E '^# ── 15\.' "$W/bc-s"; eq "15번 블록 머리 ${N}개 (기대 1)" "$N" 1
    bl=$(awk '/^# ── 14\./{a=NR} /^# ── 15\./{b=NR} /^\[ "\$errors" -eq 0 \]/{c=NR} END{print a+0, b+0, c+0}' "$W/bc-s") || die 'awk: buildc'
    b14=0; b15=0; bend=0; read -r b14 b15 bend <<EOF
$bl
EOF
    { [ "$b14" -gt 0 ] && [ "$b14" -lt "$b15" ] && [ "$b15" -lt "$bend" ]; } || bad "15번 블록이 14번 블록 뒤, 마지막 errors 줄 앞에 있지 않다 (${b14} ${b15} ${bend}행)"
    vals "$W/bc-v"; if [ -s "$W/bc-v" ]; then count -F -f "$W/bc-v" "$W/bc-s"; eq "build 커밋의 check-site.sh에 사실값이 든 줄 ${N}줄" "$N" 0; fi
    check15 "$W/bc-s"
    bash "$W/bc-s" "$bs" > "$W/bc-o" 2>&1; rc=$?; eq "build 커밋을 그 커밋의 check-site.sh로 점검한 종료 코드 ${rc} (기대 0)" "$rc" 0
    printf 'OK build 커밋 %s 점검\n' "${bs:0:7}"; }
featvalue() { # 작업 트리 _data/company.yml의 legal_name_en 줄(하나, 맨 끝, 지운 줄 없음)과 값(빈 글자·글자 없음·자리표시 아님), .planning 밖 추적 변경, store_developer_name과의 일치 여부
    fy=_data/company.yml
    count -E '^legal_name_en: "' "$fy"; eq "${fy}의 legal_name_en 줄 ${N}개 (기대 1)" "$N" 1
    fl=$(tail -n 1 "$fy") || die "tail: ${fy}"; case "$fl" in 'legal_name_en: "'*) ;; *) bad "legal_name_en 줄이 ${fy}의 마지막 줄이 아니다" ;; esac
    git diff --numstat HEAD -- "$fy" > "$W/fv-n" || die 'git diff --numstat'
    fd=$(awk '{d += $2} END{print d+0}' "$W/fv-n") || die 'awk: feat value'; eq "${fy}에서 HEAD 대비 지운 줄 ${fd}줄" "$fd" 0
    git -c core.quotepath=off diff --name-only HEAD -- . ':(exclude).planning' > "$W/fv-c" || die 'git diff --name-only'
    while IFS= read -r p; do case "$p" in _data/company.yml|_includes/footer.html) ;; *) bad "허용하지 않은 추적 변경: ${p}" ;; esac; done < "$W/fv-c"
    ruby -ryaml -e 'd = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")) || {}; v = d["legal_name_en"].to_s
ph = /\u{CD94}\u{D6C4}|\u{AE30}\u{C7AC}|\u{C608}\u{C2DC}|TBD|TODO|placeholder|lorem|example/i
puts "empty" if v.empty?; puts "blank" if !v.empty? && v !~ /[[:alnum:]]/; puts "placeholder" if v =~ ph
puts(v == d["store_developer_name"].to_s ? "same" : "different")' "$fy" > "$W/fv-r" 2> /dev/null || die "${fy} 읽기"
    count -x empty "$W/fv-r"; eq 'legal_name_en 값이 빈 글자다' "$N" 0
    count -x blank "$W/fv-r"; eq 'legal_name_en 값에 글자나 숫자가 없다' "$N" 0
    count -x placeholder "$W/fv-r"; eq 'legal_name_en 값이 자리표시로 보인다' "$N" 0
    fm=$(tail -n 1 "$W/fv-r") || die 'tail: feat value'
    case "$fm" in same|different) printf 'NAME_MATCH %s\n' "$fm" ;; *) die 'store_developer_name 대조 결과를 읽지 못했다' ;; esac; }
FEATF='_data/company.yml _includes/footer.html'   # feat 커밋이 바꾸는 두 파일 (정렬한 순서)
TNTAG='{{ site.data.company.trade_name | escape }}'   # 푸터 상호 출력 태그
FRAG='{% if site.data.company.legal_name_en.size > 0 %}({{ site.data.company.legal_name_en | escape }}){% endif %}'   # 그 바로 뒤에 넣는 조각 (D-10)
# featrun <기준 사이트> <대상 사이트> <yml> <ins|hidden>: ruby 하나로 두 빌드의 HTML 목록이 같은지 보고, yml의 trade_name·legal_name_en을 CGI.escapeHTML(Liquid escape와 같음)한 뒤
#   ins는 모든 페이지에서 기준에 「<span>상호 상호값</span>」이 정확히 한 번 있고 대상이 그 자리만 「<span>상호 상호값(영문 법인명)</span>」으로 바꾼 것과 바이트까지 같은지,
#   hidden은 대상의 어느 HTML에도 escape 한 영문 법인명이 없는지 본다. ins는 두 값이 다 있어야, hidden은 영문 법인명만 있고 상호가 빈 글자여야 한다(시험 사본이 헛돌지 않게).
#   결과(p 페이지 수, n 맞은 페이지 수, bad 걸린 것과 경로)를 $W/fr-o에만 쓰고 값은 쓰지 않는다. 0 통과, 3 걸림, 그 밖은 도구 오류. 한국어 낱말은 \u escape로 쓴다
featrun() {
    ruby -rcgi -ryaml -e '
a, t, y, m = ARGV
d = YAML.safe_load(File.read(y, encoding: "UTF-8")) || {}
tn = CGI.escapeHTML(d["trade_name"].to_s).b; ln = CGI.escapeHTML(d["legal_name_en"].to_s).b
pa = Dir.chdir(a) { Dir.glob("**/*.html").sort }; pt = Dir.chdir(t) { Dir.glob("**/*.html").sort }
bad = []; bad << "list" if pa != pt || pt.empty?
bad << "value" if ln.empty? || (m == "ins" && tn.empty?) || (m == "hidden" && !tn.empty?)
n = 0
if bad.empty?
  old = "<span>\u{C0C1}\u{D638} ".b + tn + "</span>".b
  rep = "<span>\u{C0C1}\u{D638} ".b + tn + "(".b + ln + ")</span>".b
  pt.each do |p|
    tb = File.binread(File.join(t, p))
    if m == "ins"
      ab = File.binread(File.join(a, p))
      if ab.scan(old).size != 1 then bad << "base #{p}"; next end
      if tb == ab.sub(old) { rep } then n += 1 else bad << "page #{p}" end
    elsif tb.include?(ln) then bad << "page #{p}"
    else n += 1
    end
  end
end
puts "p #{pt.size}"; puts "n #{n}"; bad.each { |b| puts "bad #{b}" }
exit(bad.empty? ? 0 : 3)' "$1" "$2" "$3" "$4" > "$W/fr-o" 2> /dev/null; rc=$?
    case "$rc" in 0|3) return "$rc" ;; *) die "featrun ruby 종료 코드 ${rc}" ;; esac; }
# featcheck <기준 사이트> <대상 사이트> <yml> <ins|hidden>: featrun이 걸린 경로만 찍는다. 맞은 페이지 수를 OUTN에 넣는다
featcheck() {
    featrun "$@"; frc=$?; OUTN=$(awk '$1=="n"{print $2}' "$W/fr-o") || die 'awk: featcheck'
    while read -r fk fx; do
        [ "$fk" = bad ] || continue
        case "$fx" in
            list) bad "featcheck ${4}: 두 빌드의 HTML 목록이 다르거나 비었다" ;;
            value) bad "featcheck ${4}: yml의 trade_name·legal_name_en이 이 모드의 조건에 맞지 않는다" ;;
            base\ *) bad "featcheck ${4}: 기준 페이지에 상호 <span>이 한 번이 아니다: ${fx#base }" ;;
            *) if [ "$4" = ins ]; then bad "featcheck ins: 대상이 상호 값 뒤에 괄호 하나만 넣은 꼴이 아니다: ${fx#page }"; else bad "featcheck hidden: 대상에 legal_name_en 값이 있다: ${fx#page }"; fi ;;
        esac
    done < "$W/fr-o"
    [ "$frc" -eq 0 ] && printf 'OK featcheck %s: HTML %s개 페이지\n' "$4" "$OUTN"; return 0; }
# featneg <이름> <기준 사이트> <대상 사이트> <yml> <ins|hidden>: 음성 대조. featrun이 모든 페이지에서 page로 걸려야 한다
featneg() {
    fn=$1; shift; featrun "$@"; frc=$?
    fnp=$(awk '$1=="p"{print $2}' "$W/fr-o") && fnb=$(awk '$1=="bad"&&$2=="page"{n++} END{print n+0}' "$W/fr-o") && fno=$(awk '$1=="bad"&&$2!="page"{n++} END{print n+0}' "$W/fr-o") || die 'awk: featneg'
    if [ "$frc" -eq 3 ] && [ "$fno" -eq 0 ] && [ "$fnb" -ge 1 ] && [ "$fnb" -eq "$fnp" ]; then printf 'OK 음성 대조 %s: %s개 페이지 모두 걸림\n' "$fn" "$fnb"
    else bad "음성 대조 ${fn}: featrun 종료 코드 ${frc}, 페이지 ${fnp}개 가운데 ${fnb}개 걸림, 다른 걸림 ${fno}건"; fi; }
# featshape <기준 footer> <대상 footer> <기준 yml> <대상 yml>: footer는 기준의 상호 출력 태그(한 번) 바로 뒤에 FRAG만 넣은 것과 바이트까지 같고 끝이 줄바꿈이 아니다.
#   yml은 기준에 legal_name_en이 없고, 대상이 store_developer_name 주석 줄 다음에 「# - legal_name_en 」 주석 한 줄, 맨 끝에 「legal_name_en: "」 키 줄 한 줄만 더한 꼴이다
featshape() {
    ruby -e '
fb, fa, yb, ya, tag, frag = ARGV
b = File.binread(fb); a = File.binread(fa); tag = tag.b; frag = frag.b; r = []
r << "footer-tag" if b.scan(tag).size != 1
r << "footer-body" unless a == b.sub(tag) { tag + frag }
r << "footer-nl" if a.end_with?("\n")
lb = File.binread(yb).lines; la = File.binread(ya).lines
i = lb.index { |l| l.start_with?("# - store_developer_name ") }
r << "yml-anchor" if i.nil? || lb.any? { |l| l.include?("legal_name_en") }
if i
  r << "yml-comment" unless la[i + 1].to_s.start_with?("# - legal_name_en ")
  r << "yml-key" unless la[-1].to_s.start_with?("legal_name_en: \"") && la[-1].to_s.end_with?("\n")
  r << "yml-rest" unless la.size == lb.size + 2 && la[0..i] == lb[0..i] && la[(i + 2)..-2] == lb[(i + 1)..-1]
end
r.each { |x| puts x }; exit(r.empty? ? 0 : 3)' "$1" "$2" "$3" "$4" "$TNTAG" "$FRAG" > "$W/fs-o" 2> /dev/null; rc=$?
    case "$rc" in 0|3) ;; *) die "featshape ruby 종료 코드 ${rc}" ;; esac
    while IFS= read -r fx; do
        case "$fx" in
            footer-tag) bad '기준 footer.html에 상호 출력 태그가 한 번이 아니다' ;;
            footer-body) bad 'footer.html 차이가 상호 출력 태그 바로 뒤에 영문 법인명 조각만 넣은 꼴이 아니다' ;;
            footer-nl) bad 'footer.html 끝이 줄바꿈이다' ;;
            yml-anchor) bad '기준 _data/company.yml에 store_developer_name 주석 줄이 없거나 legal_name_en이 이미 있다' ;;
            yml-comment) bad '_data/company.yml의 store_developer_name 주석 다음 줄이 legal_name_en 주석이 아니다' ;;
            yml-key) bad '_data/company.yml의 마지막 줄이 legal_name_en 키 줄이 아니다' ;;
            yml-rest) bad '_data/company.yml 차이가 더한 두 줄(주석, 맨 끝 키 줄)뿐이 아니다' ;;
            *) bad "featshape: ${fx}" ;;
        esac
    done < "$W/fs-o"
    [ "$rc" -eq 0 ] && printf 'OK 두 파일의 차이 모양 (footer 조각 한 군데, yml 두 줄)\n'; return 0; }
# featcopy <커밋> <폴더> [overlay]: 커밋을 풀고, 셋째 인자를 주면 작업 트리의 두 파일을 덮는다
featcopy() { unpack "$1" "$2"; if [ -n "${3:-}" ]; then { cp _data/company.yml "$2/_data/company.yml" && cp _includes/footer.html "$2/_includes/footer.html"; } || die '복사: 두 파일'; fi; }
# featempty <기준 사이트> <사본 폴더> <이름>: 사본의 legal_name_en을 빈 글자로 바꿔 빌드하고 기준 빌드와 diff -r로 같은지 본다 (NAME-03)
featempty() {
    setkey "$2/_data/company.yml" legal_name_en ''; build "$2" "${2}-b"; diff -r "$1" "${2}-b" > /dev/null 2>&1; rc=$?
    case "$rc" in 0) printf 'OK %s: legal_name_en을 빈 글자로 바꾼 사본의 출력이 기준과 같다\n' "$3" ;; 1) bad "${3}: legal_name_en을 빈 글자로 바꾼 사본의 출력이 기준과 다르다" ;; *) die "diff 종료 코드 ${rc}" ;; esac; }
featdraft() { # 기준 A는 HEAD 빌드, 대상은 작업 트리. 사본 셋(V0 빈 값, V1 시험 값, V2 상호 빈 글자 + 시험 값)과 음성 대조 둘
    git -c core.quotepath=off diff --name-only HEAD -- . ':(exclude).planning' > "$W/fd-ch" || die 'git diff'
    fch=$(LC_ALL=C sort "$W/fd-ch" | paste -s -d ' ' -)
    eq "작업 트리의 .planning 밖 추적 변경이 두 파일이 아니다: ${fch}" "$fch" "$FEATF"
    { git show HEAD:_includes/footer.html > "$W/fd-fb" && git show HEAD:_data/company.yml > "$W/fd-yb"; } || die 'git show HEAD'
    featshape "$W/fd-fb" _includes/footer.html "$W/fd-yb" _data/company.yml
    featvalue
    featcopy HEAD "$W/fd-as"; build "$W/fd-as" "$W/fd-a"
    featcopy HEAD "$W/fd-v0" overlay; featempty "$W/fd-a" "$W/fd-v0" V0
    featcopy HEAD "$W/fd-v1" overlay; synth "$W/fd-s1"; setkey "$W/fd-v1/_data/company.yml" legal_name_en "$W/fd-s1"; build "$W/fd-v1" "$W/fd-v1-b"
    featcheck "$W/fd-a" "$W/fd-v1-b" "$W/fd-v1/_data/company.yml" ins
    fm=$(mkobj HEAD "_data/company.yml=${W}/fd-v1/_data/company.yml" "_includes/footer.html=${W}/fd-v1/_includes/footer.html") || exit 2
    bash scripts/check-site.sh "$fm" > "$W/fd-c1" 2>&1; rc=$?; if [ "$rc" -eq 0 ]; then printf 'OK V1 사본 커밋을 check-site가 통과시킨다\n'; else bad "V1 사본 커밋의 check-site 종료 코드 ${rc}"; fi
    featcopy HEAD "$W/fd-v2" overlay; synth "$W/fd-s2"; setkey "$W/fd-v2/_data/company.yml" trade_name ''; setkey "$W/fd-v2/_data/company.yml" legal_name_en "$W/fd-s2"
    build "$W/fd-v2" "$W/fd-v2-b"; featcheck "$W/fd-a" "$W/fd-v2-b" "$W/fd-v2/_data/company.yml" hidden
    # 음성 대조: 괄호가 없는 출력(V0)을 V1 값으로 ins 판정하면, 값이 든 출력(V1)을 상호만 비운 V1 값으로 hidden 판정하면 모든 페이지가 걸려야 한다
    featneg 'ins(V0 출력)' "$W/fd-a" "$W/fd-v0-b" "$W/fd-v1/_data/company.yml" ins
    cp "$W/fd-v1/_data/company.yml" "$W/fd-n2.yml" || die '복사: 음성 대조'; setkey "$W/fd-n2.yml" trade_name ''
    featneg 'hidden(V1 출력)' "$W/fd-a" "$W/fd-v1-b" "$W/fd-n2.yml" hidden
    build "$TOP" "$W/fd-t"; featcheck "$W/fd-a" "$W/fd-t" _data/company.yml ins
    scripts/check-site.sh || bad 'check-site 실패 (작업 트리)'
    printf 'OK feat draft: 작업 트리 빌드에서 바뀐 페이지 %s개\n' "$OUTN"; }
# namematch <yml>: legal_name_en과 store_developer_name의 글자가 같은지만 찍는다 (값은 찍지 않음)
namematch() {
    nm=$(ruby -ryaml -e 'd = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")) || {}; print(d["legal_name_en"].to_s == d["store_developer_name"].to_s ? "same" : "different")' "$1" 2> /dev/null) || die "namematch: ${1##*/}"
    case "$nm" in same|different) printf 'NAME_MATCH %s\n' "$nm" ;; *) die 'store_developer_name 대조 결과를 읽지 못했다' ;; esac; }
featcommit() { # featcommit <sha>: feat 커밋의 파일·제목·trailer·조상, 부모와의 차이 모양, 부모 빌드 대비 괄호 삽입, 빈 값 사본의 출력 동일, check-site, NAME_MATCH
    fs=$1; fp=$(git rev-parse --verify --quiet "${fs}^1") || die "부모 커밋이 없다: ${fs:0:12}"
    eq "feat 커밋의 파일 목록이 두 파일이 아니다: $(files "$fs")" "$(files "$fs")" "$FEATF"
    case "$(git log -1 --format=%s "$fs")" in feat:*) ;; *) bad 'feat 커밋의 제목이 feat:로 시작하지 않는다' ;; esac; trailer "$fs"
    fb=$(ev BUILD_SHA); [ "${#fb}" = 40 ] || die 'EVIDENCE에 BUILD_SHA가 없다'
    git merge-base --is-ancestor "$fb" "$fs"; rc=$?
    case "$rc" in 0) ;; 1) bad 'BUILD_SHA가 feat 커밋의 조상이 아니다' ;; *) die "merge-base 종료 코드 ${rc}" ;; esac
    { git show "${fp}:_includes/footer.html" > "$W/fc-fb" && git show "${fs}:_includes/footer.html" > "$W/fc-fa" \
        && git show "${fp}:_data/company.yml" > "$W/fc-yb" && git show "${fs}:_data/company.yml" > "$W/fc-ya"; } || die 'git show: feat 커밋'
    featshape "$W/fc-fb" "$W/fc-fa" "$W/fc-yb" "$W/fc-ya"
    featcopy "$fp" "$W/fc-ps"; build "$W/fc-ps" "$W/fc-p"; featcopy "$fs" "$W/fc-ss"; build "$W/fc-ss" "$W/fc-s"
    featcheck "$W/fc-p" "$W/fc-s" "$W/fc-ss/_data/company.yml" ins; fcn=$OUTN
    featcopy "$fs" "$W/fc-v0"; featempty "$W/fc-p" "$W/fc-v0" V0
    scripts/check-site.sh "$fs" || bad 'check-site 실패'
    namematch "$W/fc-ss/_data/company.yml"
    printf 'OK feat 커밋 %s: 부모 빌드 대비 바뀐 페이지 %s개\n' "${fs:0:7}" "$fcn"; }
# ── 09-03 ── 문서 동기화(docs). 임시 파일 이름은 dc-로, 변수는 dc로 시작한다(앞 함수가 쓰는 전역 이름과 겹치지 않게)
DOCSA=(CLAUDE.md .claude/CLAUDE.md README.md .planning/codebase/ARCHITECTURE.md .planning/codebase/CONCERNS.md .planning/codebase/CONVENTIONS.md .planning/codebase/STACK.md
    .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md .planning/baseline/NAMES.md .planning/baseline/DECISIONS.md)   # 문서 커밋의 열한 파일
DOCSF=$(printf '%s\n' "${DOCSA[@]}" | LC_ALL=C sort | paste -s -d ' ' -)   # 같은 열한 파일 (정렬한 순서)
STALE14='열네 가지|열넷'   # 낡은 점검 개수
STALE9='Phase 9에서 국문 페이지에도? 표기합니다|Phase 9는 국문 페이지에|Phase 9부터 국문 페이지에도|본문\)에는 한국어 이름만|영문 표기는 Phase 9'   # Phase 9 전의 미래형 문장
docsrun() { # docsrun <draft|commit> <draft|sha>: 대상 K와 기준 P를 정하고, 바뀐 파일·조상·방침 구간·생성 구간·낡은 표기·새 이름·사실값 순증을 본다
    if [ "$1" = draft ]; then
        git -c core.quotepath=off diff --name-only HEAD -- . ':(exclude).planning' > "$W/dc-ch" || die 'git diff'
        dcch=$(LC_ALL=C sort "$W/dc-ch" | paste -s -d ' ' -)
        eq "작업 트리의 .planning 밖 추적 변경이 세 문서가 아니다: ${dcch}" "$dcch" '.claude/CLAUDE.md CLAUDE.md README.md'
        dcP=$(git rev-parse --verify HEAD) || die 'HEAD'
        dca=(); for dcx in "${DOCSA[@]}"; do dca+=("${dcx}=${dcx}"); done
        dcK=$(mkobj HEAD "${dca[@]}") || exit 2   # 열한 파일만 작업 트리 것으로 바꾼 매달린 커밋. ref는 만들지 않는다
    else
        dcK=$2; dcP=$(git rev-parse --verify --quiet "${dcK}^1") || die "부모 커밋이 없다: ${dcK:0:12}"
        case "$(git log -1 --format=%s "$dcK")" in docs:*) ;; *) bad '문서 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$dcK"
    fi
    git -c core.quotepath=off diff --name-only "$dcP" "$dcK" > "$W/dc-f" || die 'git diff 문서'
    dcf=$(LC_ALL=C sort "$W/dc-f" | paste -s -d ' ' -)
    eq "기준과 대상 사이에 바뀐 파일이 열한 문서가 아니다: ${dcf}" "$dcf" "$DOCSF"
    dcF=$(ev FEAT_SHA); [ "${#dcF}" = 40 ] || die 'EVIDENCE에 FEAT_SHA가 없다'
    git merge-base --is-ancestor "$dcF" "$dcP"; rc=$?
    case "$rc" in 0) ;; 1) bad 'FEAT_SHA가 문서 커밋 기준의 조상이 아니다' ;; *) die "merge-base 종료 코드 ${rc}" ;; esac
    # 방침 구간 두 사본, skills 구간 이후, 사본에서 다시 만든 .claude/CLAUDE.md
    unpack "$dcK" "$W/dc-src"; git show "${dcP}:.claude/CLAUDE.md" > "$W/dc-cl0" || die 'git show 기준의 .claude/CLAUDE.md'
    dcA1='/^## 이번 마일스톤 방침/{f=1;print;next} f&&(/^## /||/^<!-- GSD/){exit} f{print;n++} END{if(!n)exit 3}'; dcB='/^<!-- GSD:skills-start/{f=1} f{print;n++} END{if(!n)exit 3}'
    aw "$W/dc-a1" '루트 CLAUDE.md 방침 구간이 없다' "$dcA1" "$W/dc-src/CLAUDE.md" && aw "$W/dc-a2" '.claude/CLAUDE.md 방침 구간이 없다' "$dcA1" "$W/dc-src/.claude/CLAUDE.md" \
        && same '두 CLAUDE.md의 방침 구간이 다르다' "$W/dc-a1" "$W/dc-a2"
    aw "$W/dc-s0" 'skills 구간(기준)이 없다' "$dcB" "$W/dc-cl0" && aw "$W/dc-s1" 'skills 구간(대상)이 없다' "$dcB" "$W/dc-src/.claude/CLAUDE.md" \
        && same 'skills·workflow·profile 구간이 기준과 다르다' "$W/dc-s0" "$W/dc-s1"
    cp -R "$W/dc-src" "$W/dc-gen" || die '복사: dc-gen'
    node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md --project-dir "$W/dc-gen" > /dev/null 2>&1 || die 'generate-claude-md'
    dce=$ERR; same '대상 사본에서 .claude/CLAUDE.md를 다시 만들면 달라진다' "$W/dc-src/.claude/CLAUDE.md" "$W/dc-gen/.claude/CLAUDE.md"
    [ "$ERR" -eq "$dce" ] && printf 'OK 대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다\n'
    # 낡은 표기, 「열다섯」 줄 수, 새 키·클래스 이름, 이름 표·결정 목록 행
    cat "$W/dc-src/README.md" "$W/dc-src/CLAUDE.md" "$W/dc-src/.claude/CLAUDE.md" "$W/dc-src/.planning/codebase/"*.md > "$W/dc-all" || die '문서 모으기'
    count -E -- "$STALE14" "$W/dc-all"; eq "README·두 CLAUDE.md·원본 맵에 STALE14가 ${N}줄 있다" "$N" 0
    count -E -- "$STALE9" "$W/dc-all"; eq "README·두 CLAUDE.md·원본 맵에 STALE9가 ${N}줄 있다" "$N" 0
    count -F 열다섯 "$W/dc-all"; dc15=$N; [ "$dc15" -ge 14 ] || bad "「열다섯」이 든 줄 ${dc15}줄 (기대 14줄 이상)"
    grep -F 열다섯 "$W/dc-all" > "$W/dc-15"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count -F RunningPencil "$W/dc-15"; dcR=$N; [ "$dcR" -ge 12 ] || bad "「열다섯」과 RunningPencil이 함께 든 줄 ${dcR}줄 (기대 12줄 이상)"
    for dcx in CLAUDE.md .claude/CLAUDE.md .planning/codebase/CONVENTIONS.md .planning/codebase/STACK.md .planning/baseline/NAMES.md .planning/baseline/DECISIONS.md; do
        count -F legal_name_en "$W/dc-src/$dcx"; [ "$N" -ge 1 ] || bad "${dcx}에 legal_name_en이 없다"; done
    for dcx in CLAUDE.md .planning/codebase/CONVENTIONS.md .planning/codebase/ARCHITECTURE.md; do
        count -F rp-brand-en "$W/dc-src/$dcx"; [ "$N" -ge 1 ] || bad "${dcx}에 rp-brand-en이 없다"; done
    count -E '^\| 영문 법인명 \|.*`legal_name_en`' "$W/dc-src/.planning/baseline/NAMES.md"; eq "이름 표의 영문 법인명 행(legal_name_en) ${N}줄 (기대 1)" "$N" 1
    count -E '^\| U11 \|.*\| 결정됨' "$W/dc-src/.planning/baseline/DECISIONS.md"; eq "결정 목록의 U11 결정됨 행 ${N}줄 (기대 1)" "$N" 1
    # 사실값: 열한 파일마다, 값마다 「대상에서 그 값이 든 줄 수 − 기준에서 그 값이 든 줄 수」가 0보다 크면 걸린다 (leaks와 같은 scan 셈법)
    git -c core.quotepath=off diff "${DIFF[@]}" "$dcP" "$dcK" -- "${DOCSA[@]}" > "$W/dc-diff" || die 'git diff 문서 사실값'
    vals "$W/v"; [ -s "$W/v" ] || die '사실값 점검: _data/company.yml에 값이 하나도 없다'   # leaks가 남긴 경로 표지를 값으로 다시 쓴다
    mark t < "$W/v" > "$W/t"; scan "$W/t"; dcn=0; read -r dcn dcx < "$W/hit"
    [ "${dcn:-0}" -ge "$(awk 'END{print NR}' "$W/v")" ] || die '사실값 점검이 시험 줄을 잡지 못했다'
    scan "$W/dc-diff"; while read -r dcn dcx; do bad "사실값: ${dcx} ${dcn}줄"; done < "$W/hit"
    if [ "$1" = draft ]; then printf 'OK 문서 원고: 「열다섯」 %s줄 (RunningPencil도 든 줄 %s줄)\n' "$dc15" "$dcR"
    else printf 'OK 문서 커밋 %s: 「열다섯」 %s줄 (RunningPencil도 든 줄 %s줄)\n' "${dcK:0:7}" "$dc15" "$dcR"; fi; }
usage() { printf '사용법: 09-verify.sh wordmark [draft|commit] [sha] | check15 [스크립트] | buildc [sha] | feat [value|draft|commit] [sha] | docs [draft|commit] [sha]\n' >&2; exit 2; }
MODE=${1:-}; SUB=${2:-}; SHA=${3:-}
case "$MODE" in
    wordmark)
        if [ -z "$SUB" ]; then if [ -n "$(ev STYLE_SHA)" ]; then SUB=commit; else SUB=draft; fi; fi
        case "$SUB" in
            draft) SHA=draft ;;
            commit) [ -n "$SHA" ] || SHA=$(ev STYLE_SHA); { [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null; } || die '커밋의 전체 해시를 주거나 EVIDENCE에 STYLE_SHA를 적는다' ;;
            *) usage ;;
        esac ;;
    check15) SHA=${SUB:-scripts/check-site.sh}; [ -f "$SHA" ] || die "점검할 스크립트가 없다" ;;
    buildc) SHA=${SUB:-$(ev BUILD_SHA)}; { [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null; } || die "build 커밋의 전체 해시를 주거나 EVIDENCE에 BUILD_SHA를 적는다" ;;
    feat)
        if [ -z "$SUB" ]; then if [ -n "$(ev FEAT_SHA)" ]; then SUB=commit; else SUB=draft; fi; fi
        case "$SUB" in
            value) SHA=value ;;
            draft) SHA=draft ;;
            commit) [ -n "$SHA" ] || SHA=$(ev FEAT_SHA); { [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null; } || die 'feat 커밋의 전체 해시를 주거나 EVIDENCE에 FEAT_SHA를 적는다' ;;
            *) usage ;;
        esac ;;
    docs)
        if [ -z "$SUB" ]; then if [ -n "$(ev DOCS_SHA)" ]; then SUB=commit; else SUB=draft; fi; fi
        case "$SUB" in
            draft) SHA=draft ;;
            commit) [ -n "$SHA" ] || SHA=$(ev DOCS_SHA); { [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null; } || die '문서 커밋의 전체 해시를 주거나 EVIDENCE에 DOCS_SHA를 적는다' ;;
            *) usage ;;
        esac ;;
    *) usage ;;
esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote; R=${R%%[[:space:]]*}; [ "${#R}" = 40 ] || die '원격 main을 읽지 못했다'
leaks
case "$MODE" in
    wordmark) wordmark "$SUB" "$SHA" ;;
    check15) check15 "$SHA" ;;
    buildc) buildc "$SHA" ;;
    feat) case "$SUB" in value) featvalue ;; draft) featdraft ;; commit) featcommit "$SHA" ;; esac ;;
    docs) docsrun "$SUB" "$SHA" ;;
esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "$SHA"
