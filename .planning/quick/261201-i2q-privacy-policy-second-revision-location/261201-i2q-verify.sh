#!/usr/bin/env bash
# quick 261201-i2q 점검. 저장소와 원격을 바꾸지 않는다. 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   draft: 커밋하지 않은 원고 네 파일 / final <sha>: 커밋 구성, 9d951ee와 비교한 출력, 시행일 / live <sha>: 라이브
# 종료 코드는 0 통과, 1 점검 실패, 2 도구 오류다. 값과 낱말은 실행할 때 읽고, 걸린 파일과 줄 수만 출력한다.
set -u; export LC_ALL=en_US.UTF-8
BASE=9d951eec27873799a68fe3d852655600e1b7ee56    # 개정 전 라이브
LOCAL=81bfd6dc9ba69539fbffea139ad67e966d078a86   # 이 작업을 시작할 때의 로컬 main (푸시 전에 다시 만든 커밋)
DAY='2026년 12월 1일'; EFF_ISO=2026-12-01; EFF="${DAY} 두 번째 개정"; PREV="${DAY} 첫 번째 개정"   # 두 판의 시행일이 같다 (결정 13)
PP=privacy-policy/index.html; AR=privacy-policy/2026-12-01/index.html; OLD=privacy-policy/2026-11-30/index.html; DD=data-deletion/index.html; SU=support/index.html
INV=.planning/baseline/DATA-INVENTORY.md; DENY=prepare/publish-deny.txt; MAPS=.planning/codebase
DOCS=".claude/CLAUDE.md .planning/PROJECT.md .planning/baseline/URLS.md ${MAPS}/ARCHITECTURE.md ${MAPS}/CONVENTIONS.md ${MAPS}/STACK.md ${MAPS}/STRUCTURE.md CLAUDE.md"
SITE=(. ':(exclude).planning' ':(exclude)CLAUDE.md' ':(exclude).claude'); ERR=0; I=; K=
LEAK=(. ':(exclude)_data' ':(exclude)privacy-policy/2026-11-30' ':(exclude)privacy-policy/2026-12-01'); DIFF=(-p -M -U0 --text --no-ext-diff --no-textconv)
bad() { printf 'FAIL %s\n' "$*"; ERR=$((ERR + 1)); }; die() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
eq() { [ "$2" = "$3" ] || bad "$1"; }
same() { cmp -s "$2" "$3"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}: $1"; eq "$1" "$rc" 0; }
# 개수를 N에 넣는다. grep 종료 코드 2 이상은 「못 찾음」이 아니라 도구 오류다
count() { N=$(grep -c "$@"); rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; }
# aw <출력> <실패 설명> <awk 인자…>: 3은 기대한 모양이 없다는 뜻이고, 그 밖의 0 아닌 값은 도구 오류다
aw() { o=$1; l=$2; shift 2; awk "$@" > "$o"; rc=$?; case "$rc" in 0) ;; 3) bad "$l"; return 1 ;; *) die "awk 종료 코드 ${rc}: ${l}" ;; esac; }
HERE=$(cd "$(dirname "$0")" && pwd -P) || die '스크립트 경로'
TOP=$(git rev-parse --show-toplevel) && cd "$TOP" || die '저장소 안에서 실행한다'
W=$(mktemp -d "${TMPDIR:-/tmp}/i2q.XXXXXX") || die mktemp; trap 'rm -rf "${W:?}"' EXIT
W=$(cd "$W" && pwd -P) || die '임시 폴더'; export BUNDLE_GEMFILE="${TOP}/Gemfile"
build() { JEKYLL_ENV=production bundle exec jekyll build --safe -s "$1" -d "$2" > "$W/log" 2>&1 || die "빌드 실패: $2"; }
unpack() { mkdir -p "$2"; git archive --format=tar "$1" > "$W/a.tar" && tar -xf "$W/a.tar" -C "$2" || die "git archive $1"; }
files() { git -c core.quotepath=off diff-tree --no-commit-id --name-only -r "$1" | LC_ALL=C sort | paste -s -d ' ' -; }
trailer() { git log -1 --format=%B "$1" > "$W/m" || die log; count -xF 'Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>' "$W/m"; eq "Co-Authored-By ${1:0:12}" "$N" 1; }
only() { # only <이름> <파일 목록> <rev-list 인자…>: 해당 커밋(K)이 하나이고 파일 목록이 같아야 한다
    name=$1; want=$2; shift 2; K=$(git rev-list "$@") || die rev-list
    case "$K" in ''|*[[:space:]]*) bad "${name} 커밋이 하나가 아니다"; K= ;; *) eq "${name} 커밋의 파일 목록" "$(files "$K")" "$want"; trailer "$K" ;; esac; }
invs() { # 데이터 목록 커밋은 둘이고, 둘 다 이 파일만 바꿔야 한다. 나중 커밋을 I에 넣는다
    git rev-list "${LOCAL}..HEAD" -- "$INV" > "$W/i" || die rev-list; n=0; I=
    while IFS= read -r c; do n=$((n + 1)); I=${I:-$c}; eq "데이터 목록 커밋 ${c:0:12}의 파일 목록" "$(files "$c")" "$INV"; trailer "$c"; done < "$W/i"
    eq "데이터 목록 커밋이 둘이 아니다(${n}개)" "$n" 2; }
body() { aw "$2" "본문 블록 없음: ${2##*/}" '/<div class="rp-doc">/{f=1;next} f&&/^                <\/div>$/{e=1;exit} f{print} END{if(!e)exit 3}' "$1"; }
# 유출 점검. 파일마다 낱말별로 「추가된 줄 − 지워진 줄」을 세고 0보다 크면 걸린다. 전부터 공개된 값이 든 줄을 고친 것은 걸리지 않는다
scan() { LC_ALL=C awk 'NR==FNR{w[++n]=$0;next} function fin(i){for(i=1;i<=n;i++)if(c[i]>0)t[p]+=c[i];split("",c);p=""}
    /^diff --git/{fin();h=1;next} /^@@/{h=0;next} h&&/^\+\+\+ /{p=substr($0,7)} /^[-+]/{for(i=1;i<=n;i++)if(index($0,w[i]))c[i]+=/^\+/?1:-1}
    END{fin();for(f in t)print t[f],f}' "$W/v" "$1" > "$W/hit" || die '유출 점검 awk'; }
mark() { printf 'diff --git\n+++ b/%s\n@@\n' "$1"; LC_ALL=C sed 's/^/+/' || die sed; printf '\n'; }   # 표준 입력의 모든 줄을 추가된 줄로 만든다
leaks() { # BASE..HEAD의 커밋마다 낸 diff(중간에 넣었다 뺀 줄도 잡음), 커밋하지 않은 변경과 새 파일, 커밋 메시지를 한 파일에 모아 본다
    git rev-list "${BASE}..HEAD" > "$W/revs" && git ls-files -oz --exclude-standard -- "${LEAK[@]}" > "$W/new" && git log --format=%B "${BASE}..HEAD" > "$W/msgs" || die '유출 점검 목록'
    while IFS= read -r c; do git -c core.quotepath=off diff-tree -r -m --no-commit-id "${DIFF[@]}" "$c" -- "${LEAK[@]}" || die diff-tree; done < "$W/revs" > "$W/s"
    git -c core.quotepath=off diff-index "${DIFF[@]}" HEAD -- "${LEAK[@]}" >> "$W/s" || die diff-index
    while IFS= read -r -d '' f; do mark "$f" < "$f" || die "읽기: ${f}"; done < "$W/new" >> "$W/s"; mark '(커밋 메시지)' < "$W/msgs" >> "$W/s"
    for k in deny path trade_name representative biz_reg_no address support_email phone; do
        case "$k" in
            deny) ruby -e 'print File.read(ARGV[0], encoding: "UTF-8").unicode_normalize(:nfc).lines.map(&:strip).reject(&:empty?).join("\n")' "$DENY" > "$W/v" 2> /dev/null && [ -s "$W/v" ] || die "${DENY}가 없거나 비었다" ;;
            path) printf '%s/\n/%s/\n/%s/\n/%s/\n' "$HOME" Users private/tmp var/folders > "$W/v" ;;
            *) ruby -ryaml -e 'print YAML.safe_load(File.read("_data/company.yml")).fetch(ARGV[0]).to_s.strip' "$k" > "$W/v" || die "_data 키 ${k}"; [ -s "$W/v" ] || continue ;;
        esac
        mark t < "$W/v" > "$W/t"; scan "$W/t"; n=0; read -r n f < "$W/hit"   # 임시 파일의 시험 줄을 모두 잡는지 먼저 본다
        [ "${n:-0}" -ge "$(awk 'END{print NR}' "$W/v")" ] || die "유출 점검이 시험 줄을 잡지 못했다: ${k}"
        scan "$W/s"; while read -r n f; do bad "유출 ${k}: ${f} ${n}줄"; done < "$W/hit"
    done; printf 'OK 유출 점검을 돌렸다 (커밋 %s개)\n' "$(awk 'END{print NR}' "$W/revs")"; }
# 9d951ee의 출력에 CONTEXT의 글을 넣어 기대하는 페이지를 만들고, 새 출력과 바이트까지 비교한다.
# 앵커 17개, 제목, P1~P5·P7·P9, 이력, 비교 표 열한 행, 바꾸지 않을 줄을 이 비교 하나로 모두 본다. 글 순서(w)는 P1 P2 P3a P3b P3c P4 P5 P7 P9a~P9d, 삭제 안내의 전·후 네 쌍이다
page() { # page <파일> <고칠 자리 수>
    aw "$W/want" "$1: 고칠 자리를 찾지 못했거나, 7·8행이나 10·11행의 「변경 전」을 이은 글이 9d951ee의 글과 다르다" -v day="$DAY" -v eff="$EFF" -v prev="$PREV" -v want="$2" '
    BEGIN{N["purpose"]="개인정보의 처리 목적";N["items"]="처리하는 개인정보 항목과 처리 근거";N["retention"]="개인정보의 처리 및 보유 기간";N["location"]="개인위치정보의 처리";v[2]=v[9]="없음(새로 넣음)"
        split("purpose:기록 중 위치 기록:9|purpose:그 밖의 위치 이용:1|items:위치 기록의 항목:10|items:위치 기록의 수집 방법:11|items:검색과 경로 맞춤 요청의 수집 방법:2|retention:달린 기록이 있는 행의 항목:12|" \
            "location:처리 목적(기록):3|location:처리 목적(그 밖의 이용):4|location:처리 목적(장소 검색):5|location:제3자 제공:6|location:통보:7",R,"|")}
    function val(x, k){k=index(x,": ");return k?substr(x,k+2):x}   # 앞 이름이 있으면 뺀 글
    function raw(x){sub(/^ *<[a-z]+>/,"",x);sub(/<\/[a-z]+>$/,"",x);return x} function out(k,g,x){n++;printf "%" k "s<%s>%s</%s>\n","",g,x,g}
    NR==FNR{w[FNR]=$0;next} /<section id="/{s=$0;sub(/.*<section id="/,"",s);sub(/".*/,"",s)}
    /class="rp-legal-updated"/{n+=sub(/[0-9]+년 [0-9]+월 [0-9]+일/,day)}
    {for(i=13;i<20;i+=2)if(k=index($0,w[i])){$0=substr($0,1,k-1) w[i+1] substr($0,k+length(w[i]));n++}}
    s=="purpose"&&/<li>기록 중 위치 기록: /{v[1]=val(raw($0));out(28,"li",w[9]);out(28,"li",w[1]);next}
    s=="items"&&c&&/<td>/{v[2+c]=raw($0);out(40,"td",w[9+c]);c=c==1?2:0;next} s=="items"&&/<td>위치 기록</{c=1}
    s=="items"&&r&&/<td>이용자 입력</{v[5]=raw($0);out(40,"td",w[2]);r=0;next} s=="items"&&/<td>검색과 경로 맞춤 요청</{r=1}
    s=="retention"&&/<td>달린 기록/{v[6]=raw($0);out(40,"td",w[12]);next}
    s=="location"&&/<li>처리 목적: /{v[8]=t=val(raw($0));for(m=0;k=index(v[8],"다. ");m++)v[8]=substr(v[8],k+length("다. "));v[7]=substr(t,1,length(t)-length(v[8])-1)
        if(m!=3||v[7] " " v[8]!=t)e=1;for(i=3;i<6;i++)out(28,"li",w[i]);next}
    s=="location"&&/<li>제3자 제공: /{t=val(raw($0));k=index(t,"다. ")+length("다.");v[10]=substr(t,1,k-1);v[11]=substr(t,k+1);if(v[10] " " v[11]!=t)e=1;out(28,"li",w[6]);out(28,"li",w[7]);next}
    s=="history"&&/<p>이 개인/{n+=sub(day,eff)} s=="history"&&/<(h3>|figure )/{n+=sub(day " 개정",eff)}
    s=="history"&&/<li>/&&!z{z=1;out(28,"li",eff "·시행");out(28,"li",prev "·시행(같은 날 두 번째 개정 전까지 적용, <a href=\"/privacy-policy/2026-12-01/\">이전 버전 보기</a>)");next}
    s=="history"&&/<\/ul>/{print;out(24,"p","아래 표에는 이번 개정에서 바뀐 내용만 있습니다. 이전 개정의 비교 표는 그 개정으로 시행한 이전 버전에서 볼 수 있습니다.");next}
    s=="history"&&/<tbody>/{print;q=1;for(i=1;i<12;i++){split(R[i],a,":");printf "%36s<tr>\n","";out(40,"td","<a href=\"#" a[1] "\">" N[a[1]] "</a>: " a[2]);out(40,"td",v[i]);out(40,"td",val(w[a[3]]));printf "%36s</tr>\n",""}}
    /<\/tbody>/{q=0} s=="faq"&&r{out(28,"dd",w[8]);r=0;next} s=="faq"&&/<dt>위치 정보는 언제 수집하나요[?]</{r=1}
    !q{print} /<\/section>/{s=""} END{if(e||n!=want)exit 3}' "$W/p" "$O/$1" || return
    diff "$W/want" "$D/$1" > "$W/d"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    eq "$1 출력이 CONTEXT의 글로 만든 페이지와 다르다 (기대한 줄과 실제 줄): $(grep '^[0-9]' "$W/d" | head -n 8 | paste -s -d ' ' -)" "$rc" 0; }
judge() { # judge <원본 폴더> <빌드 결과>: 9d951ee의 출력(O)과 비교한다
    S=$1; D=$2; O="$W/old"; unpack "$BASE" "$W/osrc"; build "$W/osrc" "$O"
    for f in "$PP" "$AR" "$OLD" "$DD" "$SU"; do [ -f "$S/$f" ] && [ -f "$D/$f" ] || { bad "파일이 없다: ${f}"; return; }; done
    LC_ALL=C diff -rq "$O" "$D" > "$W/dq"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    got=$(sed -e "s|^Files ${O}/||" -e 's| and .* differ$||' -e "s|^Only in ${D}/|+|" "$W/dq" | LC_ALL=C sort | paste -s -d ';' -)
    eq "바뀐 출력이 네 파일이 아니다: ${got}" "$got" "+privacy-policy: 2026-12-01;${DD};${PP};${SU}"; same '2026-11-30 보관본의 출력이 바뀌었다' "$O/$OLD" "$D/$OLD"
    if body "$O/$PP" "$W/b0" && body "$D/$AR" "$W/b1"; then   # 새 보관본(P8)은 출력의 본문과 원본 파일 전체를 본다
        { printf '%20s<p>이 문서는 %s부터 같은 날 두 번째 개정 전까지 적용된 이전 버전입니다. 지금 적용되는 내용은 <a href="/privacy-policy/">현행 개인정보처리방침</a>에서 볼 수 있습니다.</p>\n' '' "$PREV"; cat "$W/b0"; } > "$W/b2"
        { printf '%s\n' --- 'layout: legal' "title: \"이전 개인정보처리방침(${PREV})\"" "description: \"${PREV}으로 시행한 러닝펜슬 개인정보처리방침의 이전 버전입니다.\"" \
            'eyebrow: "PRIVACY POLICY"' 'heading: "개인정보처리방침"' "updated: \"${DAY}\"" 'noindex: true' ---; cat "$W/b2"; } > "$W/a0"
        same '보관본 본문이 안내 문단 + 9d951ee 본문과 다르다' "$W/b2" "$W/b1"; same '보관본 원본이 P8의 front matter + 안내 문단 + 9d951ee 본문과 다르다' "$W/a0" "$S/$AR"
        count -F -e '{%' -e '{{' "$S/$AR"; eq '보관본 원본에 Liquid가 있다' "$N" 0
    fi
    aw "$W/c" 'CONTEXT의 원고 초안에서 글 열두 개(P1~P5, P7, P9a~P9d)와 삭제 안내의 전·후 네 쌍을 찾지 못했다' -F'`' '/^## /{f=/원고 초안/} f&&/^ *> /{sub(/^ *> /,"");print;n++;if(y)n+=99}
        f&&/^- .*` → `/{print $(NF-3);print $(NF-1);n++;y=1} END{if(n!=16)exit 3}' "${HERE}/261201-i2q-CONTEXT.md" || return
    sed -E 's/\[([^]]*)\]\(([^)]*)\)/<a href="\2">\1<\/a>/g' "$W/c" > "$W/p" || die sed; page "$PP" 51; page "$DD" 5; page "$SU" 2
    # 아래는 CONTEXT의 글이 틀려도 잡도록 따로 본다. 비교 표의 「변경 전」에만 「읽기만」 한 줄과 「GPS」 다섯 줄이 남는다
    for x in "0:$PP" "0:$DD" "0:$SU" "1:$AR" "1:$OLD"; do count -F '<meta name="robots" content="noindex" />' "$D/${x#*:}"; eq "검색 제외 ${N}줄: ${x#*:}" "$N" "${x%%:*}"; done
    for x in '1:개정 전·후 비교</h3>' '2:이전 버전 보기</a>' '5:GPS' '1:읽기만' '1:<td>코스를 그리거나 기록을 시작하기 전 화면에서는 지도에 내 위치를 보여 주려고 위치를 읽기만'; do
        count -F -- "${x#*:}" "$D/$PP"; eq "${PP}: 「${x#*:}」 ${N}줄" "$N" "${x%%:*}"; done
    count -F '읽기만' "$D/$SU"; eq "${SU}: 「읽기만」 ${N}줄" "$N" 0; count -F GPS "$D/$DD"; eq "${DD}: 「GPS」 ${N}줄" "$N" 0
    for f in "$PP" "$SU"; do count -E '보내지 않|전송하지 않|미확인' "$D/$f"; eq "${f}: 금지 문구 ${N}줄" "$N" 0; done
    for f in "$PP" "$AR" "$DD"; do count '<figure' "$D/$f"; n=$N; count -E '^ *<figure tabindex="0" aria-label="[^"]+">$' "$D/$f"; eq "figure 속성: ${f}" "$N" "$n"; done
    for f in "$DD" "$AR" "$PP" "$SU"; do printf 'BLOB %s %s\n' "$(git hash-object "$S/$f")" "$f"; done; }
inventory() { # 데이터 목록(HEAD)의 구간 C·D와 근거 경로
    git show "HEAD:${INV}" > "$W/inv" || die 'git show 데이터 목록'
    awk -F'|' 'function need(c,x){if(!c)print x} /^## /{s=$0;u=0} /^### /{u=/위치를 읽는 세 시점/} u&&/^\|/{m+=NF==6?1:9}
    /^\*\*기준 앱 커밋:\*\*.*f2c86631/{a++} s~/^## 재확인/&&/quick 261201-i2q/&&/b5374f35/{a++} s~/^## 근거로/&&/^- `/{if(g[$0]++)dup=1;if(/(course_detail_panel|directions_target|course_editor_screen|\/place_search_screen|functions_place_searcher|\/pre_start_screen|run_session_notifier|run_log_meta|location_sample_bus)[.]dart`$|`pubspec[.]lock`$/)v++}
    u&&$2~/^ 에디터/&&$3~/현재 위치/&&$3~/장소 검색/&&$3~/구간 D/&&/b5374f35/{e+=1} u&&$2~/^ 시작 전/&&$3~/30m/&&$3~/거리/&&$3~/기기에서/{e+=2} u&&$2~/^ 기록 중/&&$3~/완주를 판정/{e+=4}
    s~/^## D[.]/&&$2~/장소 검색 `searchPlaces`/&&NF==12&&/반올림/&&/b5374f35/&&/NCP_LOCATION=unknown/&&/NCP_RETENTION=unknown/{d+=1}
    s~/^## D[.]/&&$2==" 지도 앱 길찾기 (도착지 좌표, 이동 수단) "&&NF==12&&$7==" 해당 여부를 정하지 않음 "&&/출발지 좌표로 넘기지 않/&&/d5b76466/&&/실기기/&&/049e2f21/&&/iPhone/&&/b5374f35/{d+=2}
    s~/^## C[.]/&&/^- 위치를 받는 방법/&&/FusedLocationClient/&&/LocationManagerClient/&&/CLLocationManager/&&/forceLocationManager/&&/b5374f35/{d+=4}
    s~/^## C[.]/&&/^- 출발 지점 번호:/&&/gateStartIndex/&&/startCheckpointIndex/&&/b5374f35/{d+=8} s~/^## C[.]/&&$2~/나머지 필드/&&NF==12&&/gateStartIndex/{d+=16} s~/^## C[.]/&&$2~/active_run/&&/gateStartIndex/{d+=32} s~/^## C[.]/&&/^- 기록을 시작할 때의 첫 위치:/&&/측정 시각/&&/실기기/&&/049e2f21/&&/iPhone/&&/b5374f35/{d+=64}
    (s~/^## [CD][.]/&&/카카오맵 길찾기/)||/directions-location-use|2026-12-02/{y=1} s!~/^## 재확인/&&/기기 GPS|GPS 궤적|GPS 로그|GPS 위치가 아님/{y=1} s~/^## C[.]/&&$2~/runs\/.*path|active_run/&&NF!=12{y=1}
    END{need(a==2,"기준 앱 커밋이나 재확인 규칙의 이번 기록");need(v==10&&!dup,"근거로 삼은 경로(새 파일 열 개, 중복 없음)");need(m==5,"세 시점 표(세 행, 네 칸)");need(e==7,"세 시점 표의 글")
        need(d==127,"구간 D의 searchPlaces 행이나 지도 앱 길찾기 행(열 칸), 구간 C의 「위치를 받는 방법」·「출발 지점 번호」·「첫 위치」 불릿이나 gateStartIndex를 적을 두 행");need(!y,"옛 행 이름이나 GPS 표현, 할 일 파일의 경로, 2026-12-02가 남았거나 구간 C의 두 행이 열 칸이 아님")}' "$W/inv" > "$W/io" || die '데이터 목록 awk'
    while IFS= read -r x; do bad "데이터 목록: ${x}"; done < "$W/io"; }
docs() { # 문서 커밋: 방침 구간 두 사본, 생성 구간, 비교 표 규칙, 페이지 수, URL 대장
    X="$W/src"; git show "${LOCAL}:.claude/CLAUDE.md" > "$W/cl" || die 'git show 문서'
    A='/^## 이번 마일스톤 방침/{f=1;print;next} f&&(/^## /||/^<!-- GSD/){exit} f{print;n++} END{if(!n)exit 3}'; B='/^<!-- GSD:skills-start/{f=1} f{print;n++} END{if(!n)exit 3}'
    aw "$W/a1" '루트 방침 구간' "$A" "$X/CLAUDE.md"; aw "$W/a2" '.claude 방침 구간' "$A" "$X/.claude/CLAUDE.md"; same '두 CLAUDE.md의 방침 구간이 다르다' "$W/a1" "$W/a2"
    aw "$W/s0" 'skills 구간(전)' "$B" "$W/cl"; aw "$W/s1" 'skills 구간(후)' "$B" "$X/.claude/CLAUDE.md"; same 'skills, workflow, profile 구간이 바뀌었다' "$W/s0" "$W/s1"
    cp -R "$X" "$W/gen" && node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md --project-dir "$W/gen" > /dev/null 2>&1 || die 'generate-claude-md'
    same '.claude/CLAUDE.md를 다시 만들면 달라진다' "$X/.claude/CLAUDE.md" "$W/gen/.claude/CLAUDE.md"
    for x in '방침 구간' PROJECT CONVENTIONS; do case "$x" in PROJECT) f="$X/.planning/PROJECT.md" ;; CONVENTIONS) f="$X/${MAPS}/CONVENTIONS.md" ;; *) f="$W/a1" ;; esac
        count -F '최근 개정의 비교 표만' "$f"; [ "$N" -ge 1 ] || bad "비교 표 규칙(결정 5)이 없다: ${x}"
        count -E '같은 날 다시 시행한 판은 두 번째부터 .*`-2`, `-3`.*그날의 순번' "$f"; [ "$N" -ge 1 ] || bad "같은 날 개정 규칙(결정 13)이 없다: ${x}"; done
    count -F '없음(새로 넣음)' "$X/${MAPS}/CONVENTIONS.md"; [ "$N" -ge 1 ] || bad 'CONVENTIONS에 「없음(새로 넣음)」 규칙이 없다'
    for f in CLAUDE.md .claude/CLAUDE.md "${MAPS}"/{ARCHITECTURE,CONVENTIONS,STACK,STRUCTURE}.md; do count -E '페이지 여섯 개|페이지 6개|(여섯|다섯) 페이지' "$X/$f"; eq "낡은 페이지 수가 남았다: ${f}" "$N" 0; done
    aw "$W/u" 'URL 대장의 두 보관본 행' -F'|' '$2~/y\/2026-11-30\//&&$4~/^ 라이브/{n++} $2~/y\/2026-12-01\//&&$4~/2026-12-01 두 번째 개정 푸시에 포함/&&$4~/noindex/{n+=2} END{if(n!=3)exit 3}' "$X/.planning/baseline/URLS.md"; }
MODE=${1:-}; SHA=${2:-}
case "$MODE" in draft) SHA= ;; final|live) [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" || die '커밋의 전체 해시를 준다' ;; *) die '사용법: draft | final <sha> | live <sha>' ;; esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote; leaks
if [ "$MODE" = live ]; then
    eq 'origin/main이 푸시한 커밋이 아니다' "${R%%[[:space:]]*}" "$SHA"
    eq 'Pages 빌드가 이 커밋으로 끝나지 않았다' "$(gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit')" "built ${SHA}"
    unpack "$SHA" "$W/src"; build "$W/src" "$W/site"
    for p in '' privacy-policy/ privacy-policy/2026-12-01/ privacy-policy/2026-11-30/ data-deletion/ terms/ support/; do
        code=$(curl -sS -o "$W/l" -w '%{http_code}' "https://runningpencil.com/${p}?cb=${SHA}") || die "curl /${p}"
        eq "/${p} 상태 코드 ${code}" "$code" 200; same "/${p}가 로컬 빌드와 다르다" "$W/site/${p}index.html" "$W/l"; done
else
    eq 'origin/main이 9d951ee가 아니다' "${R%%[[:space:]]*}" "$BASE"
    git merge-base --is-ancestor "$LOCAL" HEAD || bad 'HEAD가 시작 커밋의 자손이 아니다'
    invs; inventory
    if [ "$MODE" = draft ]; then
        eq '이미 커밋한 사이트 파일이 있다' "$(git diff --name-only "$BASE" HEAD -- "${SITE[@]}")" ''
        got=$(git status --porcelain --untracked-files=all -- "${SITE[@]}" | LC_ALL=C sort | paste -s -d ';' -)
        eq "커밋하지 않은 사이트 파일이 원고 네 개가 아니다: ${got}" "$got" " M ${DD}; M ${PP}; M ${SU};?? ${AR}"; build "$TOP" "$W/site"; judge "$TOP" "$W/site"
    else
        eq "KST 오늘이 시행일(${EFF_ISO})이 아니다" "$(TZ=Asia/Seoul date '+%Y-%m-%d')" "$EFF_ISO"
        eq 'HEAD가 승인받을 커밋이 아니다' "$(git rev-parse HEAD)" "$SHA"; eq '커밋하지 않은 추적 파일이 있다' "$(git status --porcelain --untracked-files=no)" ''
        only '내용' "${DD} ${AR} ${PP} ${SU}" "${BASE}..${SHA}" -- "${SITE[@]}"
        git merge-base --is-ancestor "${I:-none}" "${K:-none}" 2> /dev/null || bad '데이터 목록 커밋이 내용 커밋보다 앞서지 않는다'
        eq '마지막(문서) 커밋의 파일 목록' "$(files "$SHA")" "$DOCS"; trailer "$SHA"
        unpack "$SHA" "$W/src"; build "$W/src" "$W/site"; judge "$W/src" "$W/site"; docs
        printf '공개될 커밋 %s개\n' "$(git rev-list --count "${BASE}..${SHA}")"
    fi
    scripts/check-site.sh ${SHA:+"$SHA"} || bad 'check-site 실패'
fi
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "${SHA:-작업 트리}"
