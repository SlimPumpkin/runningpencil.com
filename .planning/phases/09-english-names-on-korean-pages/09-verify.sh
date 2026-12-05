#!/usr/bin/env bash
# Phase 9 점검. 저장소 ref·index·작업 트리와 원격을 바꾸지 않는다(mkobj만 매달린 객체를 더한다). 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   wordmark [draft|commit] [sha]: 09-01 두 줄 워드마크. draft는 HEAD 빌드(기준)와 작업 트리 빌드(대상), commit은 sha(없으면 EVIDENCE의 STYLE_SHA)의 부모(기준)와 sha(대상)를 비교한다.
#     하위 모드를 주지 않으면 EVIDENCE에 STYLE_SHA가 있을 때 commit, 없을 때 draft로 돈다. 바뀐 파일, 원본의 클래스·접근 이름·두 이름 사이 공백·끝 줄바꿈·숨김 선언,
#     출력 차이 범위(rp-brand·rp-foot-logo 줄뿐), 모든 페이지의 화면 글자, 음성 대조 둘(기준 빌드, 영문 줄을 지운 랜딩 사본), check-site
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
usage() { printf '사용법: 09-verify.sh wordmark [draft|commit] [sha]\n' >&2; exit 2; }
MODE=${1:-}; SUB=${2:-}; SHA=${3:-}
case "$MODE" in
    wordmark)
        if [ -z "$SUB" ]; then if [ -n "$(ev STYLE_SHA)" ]; then SUB=commit; else SUB=draft; fi; fi
        case "$SUB" in
            draft) SHA=draft ;;
            commit) [ -n "$SHA" ] || SHA=$(ev STYLE_SHA); { [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null; } || die '커밋의 전체 해시를 주거나 EVIDENCE에 STYLE_SHA를 적는다' ;;
            *) usage ;;
        esac ;;
    *) usage ;;
esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote; R=${R%%[[:space:]]*}; [ "${#R}" = 40 ] || die '원격 main을 읽지 못했다'
leaks
case "$MODE" in
    wordmark) wordmark "$SUB" "$SHA" ;;
esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "$SHA"
