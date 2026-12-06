#!/usr/bin/env bash
# Phase 10 점검. 저장소 ref·index·작업 트리와 원격을 바꾸지 않는다(mkobj만 매달린 객체를 더한다). 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   leaks: 유출 점검만 돈다 (모든 모드가 먼저 이것을 돈다. 아래 「유출 점검」)
#   livecheck: 10-01 라이브 확인 스크립트(scripts/check-live.sh). 시험용 환경 변수 없이 돌려 통과하는지(양성), 원격 main의 대장·check-site.sh로 만든 사본마다
#     정확히 한 줄만 바꾼 음성 대조에서 종료 코드가 정확히 1이고 그 원인 글이 stderr에 있는지 본다
#     (N1 끝 슬래시 없는 URL, N2 틀린 기대 제목, N3 대장에만 있는 경로, N4 200을 돌려주는 금지 경로, N5 대장에서 뺀 페이지)
#   paths: 10-01 마일스톤 시작 커밋(EVIDENCE의 MILESTONE_BASE) 대비 기존 세 경로(처리방침·이용약관·삭제 안내). 세 커밋(MILESTONE_BASE·HEAD·원격 main)에 있고, 그때 원본 제목이 지금 기대 제목과 같고,
#     MILESTONE_BASE..HEAD에 지우거나 옮긴 커밋이 없고, permalink가 없고, CNAME이 같은지 본다. 음성 대조 둘(지워진 파일, 옮겨진 파일)
#   유출 점검: 원격 main..HEAD의 커밋마다 낸 diff, 커밋하지 않은 변경과 새 파일, 커밋 메시지에서 facts(_data/company.yml 값), path(로컬 경로 표지),
#     deny(prepare/publish-deny.txt 낱말, 대소문자 무관), shape(SHAPE: 콘솔 식별자·개인 메일 주소의 값 꼴 일곱 갈래)를 파일마다 순증으로 센다.
#     facts는 고정 예외 하나(10-CONTEXT·10-RESEARCH·10-VALIDATION에서 list_connected_browsers가 든 추가 줄)를 빼고 센다. 뺀 줄의 값은 원격 main의 _data 밖 추적 파일에 있어야 한다.
#     이어서 작업 트리의 단계 문서 열 개에 SHAPE에 맞는 줄이 없는지 본다(오탐 시험)
#   뒤 계획(10-02~05)은 모드를 더하기만 하고, 앞 계획이 만든 모드와 공통부는 고치지 않는다.
# 종료 코드는 0 통과, 1 점검 실패, 2 도구 오류이고, live만 3(시간 안에 라이브가 맞지 않음)을 더 쓴다.
# 값은 실행할 때 _data/company.yml·prepare/publish-deny.txt에서 읽고, 키 이름·파일·줄 수만 출력한다.
set -u; export LC_ALL=en_US.UTF-8
EVI=.planning/phases/10-submission-readiness/10-EVIDENCE.md
PH=.planning/phases/10-submission-readiness
DENY=prepare/publish-deny.txt
ERR=0; R=; N=0
LEAK=(. ':(exclude)_data' ':(exclude)privacy-policy/20*')   # 보관본 본문은 게시할 때의 값을 글자로 둔다
DIFF=(-p -M -U0 --text --no-ext-diff --no-textconv)
FIXW=list_connected_browsers   # 고정 예외(공통 규칙 9)의 표지 낱말
FIXF="${PH}/10-CONTEXT.md ${PH}/10-RESEARCH.md ${PH}/10-VALIDATION.md"   # 고정 예외를 쓰는 세 파일
DOCS10=(10-01-PLAN.md 10-02-PLAN.md 10-03-PLAN.md 10-04-PLAN.md 10-05-PLAN.md 10-CONTEXT.md 10-DISCUSSION-LOG.md 10-RESEARCH.md 10-VALIDATION.md 10-PATTERNS.md)   # 오탐 시험의 단계 문서 열 개
# SHAPE 일곱 갈래 (값 꼴). 원본이 스스로 걸리지 않게 썼다: 숫자·16진 글자를 길게 잇지 않고, 도메인의 점은 [.]로, 머리 낱말 뒤에는 대괄호나 괄호가 온다
SHP=('(^|[^0-9A-Za-z])[0-9]{12,}([^0-9A-Za-z]|$)'
    '(^|[^0-9a-fA-F])[0-9a-f]{32}([^0-9a-fA-F]|$)'
    '[0-9]{6,}-[0-9a-z]{8,}[.]apps[.]googleusercontent[.]com'
    '[A-Za-z0-9._%+-]+@((gmail|googlemail|naver|hanmail|daum|nate|kakao|icloud|me|mac|outlook|hotmail|live|yahoo)[.](com|net)|privaterelay[.]appleid[.]com)'
    'AIza[0-9A-Za-z_-]{30,}'
    'p=MI[A-Za-z0-9+/]{40,}'
    '-----BEGIN ([A-Z]+ )?PRIVATE KEY-----')
SHAPE=$(printf '%s|' "${SHP[@]}"); SHAPE=${SHAPE%|}
bad() { printf 'FAIL %s\n' "$*"; ERR=$((ERR + 1)); }; die() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
eq() { [ "$2" = "$3" ] || bad "$1"; }
same() { cmp -s "$2" "$3"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}: $1"; eq "$1" "$rc" 0; }
# 개수를 N에 넣는다. grep 종료 코드 2 이상은 「못 찾음」이 아니라 도구 오류다
count() { N=$(grep -c "$@"); rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; }
# aw <출력> <실패 설명> <awk 인자…>: 3은 기대한 모양이 없다는 뜻이고, 그 밖의 0 아닌 값은 도구 오류다
aw() { o=$1; l=$2; shift 2; awk "$@" > "$o"; rc=$?; case "$rc" in 0) ;; 3) bad "$l"; return 1 ;; *) die "awk 종료 코드 ${rc}: ${l}" ;; esac; }
TOP=$(git rev-parse --show-toplevel) && cd "$TOP" || die '저장소 안에서 실행한다'
W=$(mktemp -d "${TMPDIR:-/tmp}/v10.XXXXXX") || die mktemp; trap 'rm -rf "${W:?}"' EXIT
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
# shapes <정규식> <diff 파일>: scan과 같은 셈법으로, 정규식에 맞는 줄의 「추가 − 지움」이 0보다 큰 파일을 hit에 쓴다
shapes() { LC_ALL=C awk -v re="$1" 'function fin(){if(c>0)t[p]+=c;c=0;p=""}
    /^diff --git/{fin();h=1;next} /^@@/{h=0;next} h&&/^\+\+\+ /{p=substr($0,7)} /^[-+]/{if($0 ~ re)c+=/^\+/?1:-1}
    END{fin();for(f in t)print t[f],f}' "$2" > "$W/hit" || die '유출 점검 awk (shape)'; }
mark() { printf 'diff --git\n+++ b/%s\n@@\n' "$1"; LC_ALL=C sed 's/^/+/' || die sed; printf '\n'; }   # 표준 입력의 모든 줄을 추가된 줄로 만든다
# vals <출력 파일>: _data/company.yml의 모든 키에서 빈 글자가 아닌 값을 한 줄에 하나씩 출력 파일에만 쓴다. 값을 화면에 찍지 않는다
vals() { ruby -ryaml -e 'd = YAML.safe_load(File.read("_data/company.yml", encoding: "UTF-8")) || {}; d.each_value { |v| s = v.to_s.strip; puts s unless s.empty? }' > "$1" 2> /dev/null || die '_data/company.yml 읽기'; }
lower() { LC_ALL=C tr '[:upper:]' '[:lower:]' < "$1" > "$2" || die "tr: ${1##*/}"; }   # ASCII 대문자만 소문자로 (deny 낱말과 diff를 같은 도구로 맞춘다)
# shapetest: 일곱 갈래마다 시험 줄을 실행할 때 조각을 이어 만들고, 그 갈래와 SHAPE 전체가 잡는지 본다. 못 잡으면 도구 오류
shapetest() {
    printf 'id %s%s x\n' 1234567 890123 > "$W/st1"
    printf 'k %s%s\n' 0123456789abcdef fedcba9876543210 > "$W/st2"
    printf 'c %s%s-%s.%s.%s\n' 123456 789 abcdefgh12 apps googleusercontent.com > "$W/st3"
    printf 'm %s@%s\nr %s@%s.%s\n' tester gmail.com relay7 privaterelay appleid.com > "$W/st4"
    printf 'k AIza%s%s\n' abcdefghij_KLMNO pqrstuvwxyz-12345 > "$W/st5"
    printf 'v=DKIM1; p=M%s%s%s\n' I ABCDEFGHIJabcdefghij0123 456789+/ABCDEFGHIJabcdef > "$W/st6"
    printf -- '-----%s %s %s-----\n' BEGIN PRIVATE KEY > "$W/st7"
    sti=0
    for str in "${SHP[@]}"; do
        sti=$((sti + 1)); mark t < "$W/st${sti}" > "$W/t"
        shapes "$str" "$W/t"; n=0; read -r n f < "$W/hit"; [ "${n:-0}" -ge 1 ] || die "SHAPE 갈래 ${sti}이(가) 시험 줄을 잡지 못했다"
        shapes "$SHAPE" "$W/t"; n=0; read -r n f < "$W/hit"; [ "${n:-0}" -ge 1 ] || die "SHAPE 전체가 갈래 ${sti}의 시험 줄을 잡지 못했다"
    done; }
# fixx: 고정 예외(공통 규칙 9). s에서 세 파일의 list_connected_browsers가 든 추가 줄을 빼 sf에 쓰고, 뺀 줄은 fx에, 파일마다 뺀 줄 수는 fxn에 쓴다
fixx() { LC_ALL=C awk -v ff="$FIXF" -v fw="$FIXW" -v fx="$W/fx" -v fn="$W/fxn" 'BEGIN{k=split(ff,a," ");for(i=1;i<=k;i++)ok[a[i]]=1}
    /^diff --git/{h=1;p="";print;next} /^@@/{h=0;print;next} h&&/^\+\+\+ /{p=substr($0,7)}
    !h && (p in ok) && /^\+/ && index($0,fw){print > fx; c[p]++; next} {print}
    END{for(q in c)print c[q],q > fn}' "$W/s" > "$W/sf" || die '고정 예외 awk'; }
leaks() { # R(원격 main)..HEAD의 커밋마다 낸 diff(중간에 넣었다 뺀 줄도 잡음), 커밋하지 않은 변경과 새 파일, 커밋 메시지를 한 파일에 모아 본다
    git merge-base --is-ancestor "$R" HEAD || die '원격 main이 HEAD의 조상이 아니다'
    git rev-list "${R}..HEAD" > "$W/revs" && git ls-files -oz --exclude-standard -- "${LEAK[@]}" > "$W/new" && git log --format=%B "${R}..HEAD" > "$W/msgs" || die '유출 점검 목록'
    while IFS= read -r c; do git -c core.quotepath=off diff-tree -r -m --no-commit-id "${DIFF[@]}" "$c" -- "${LEAK[@]}" || die diff-tree; done < "$W/revs" > "$W/s"
    git -c core.quotepath=off diff-index "${DIFF[@]}" HEAD -- "${LEAK[@]}" >> "$W/s" || die diff-index
    while IFS= read -r -d '' f; do mark "$f" < "$f" || die "읽기: ${f}"; done < "$W/new" >> "$W/s"; mark '(커밋 메시지)' < "$W/msgs" >> "$W/s"
    : > "$W/fx"; : > "$W/fxn"; fixx
    for k in facts path deny; do
        case "$k" in
            facts) vals "$W/v"; [ -s "$W/v" ] || continue; dx="$W/sf" ;;
            path) printf '%s/\n/%s/\n/%s/\n/%s/\n' "$HOME" Users private/tmp var/folders > "$W/v"; dx="$W/s" ;;
            deny) ruby -e 'print File.read(ARGV[0], encoding: "UTF-8").unicode_normalize(:nfc).lines.map(&:strip).reject(&:empty?).join("\n")' "$DENY" > "$W/v0" 2> /dev/null && [ -s "$W/v0" ] || die "${DENY}가 없거나 비었다"
                lower "$W/v0" "$W/v"; lower "$W/s" "$W/sl"; dx="$W/sl" ;;
        esac
        mark t < "$W/v" > "$W/t"; scan "$W/t"; n=0; read -r n f < "$W/hit"   # 임시 파일의 시험 줄을 모두 잡는지 먼저 본다
        [ "${n:-0}" -ge "$(awk 'END{print NR}' "$W/v")" ] || die "유출 점검이 시험 줄을 잡지 못했다: ${k}"
        scan "$dx"; while read -r n f; do bad "유출 ${k}: ${f} ${n}줄"; done < "$W/hit"
    done
    # 고정 예외로 뺀 줄에 든 값은 원격 main의 _data 밖 추적 파일에 이미 있어야 한다 (값은 변수와 git 인자로만 다루고 찍지 않는다)
    vals "$W/v"; fxt=$(awk 'END{print NR}' "$W/fx")
    while IFS= read -r fv; do
        [ -n "$fv" ] || continue
        LC_ALL=C awk -v s="$fv" 'index($0,s){f=1} END{exit !f}' "$W/fx" || continue
        git grep -q -F -e "$fv" "$R" -- . ':(exclude)_data'; rc=$?
        case "$rc" in 0) ;; 1) bad '고정 예외 줄의 값이 원격 main의 _data 밖 추적 파일에 없다' ;; *) die "git grep 종료 코드 ${rc}" ;; esac
    done < "$W/v"
    printf 'OK 고정 예외 %s줄 (%s)\n' "$fxt" "$(awk '{n=$2; sub(/.*\//,"",n); printf "%s%s", (NR>1?" ":""), n}' "$W/fxn")"
    shapetest; shapes "$SHAPE" "$W/s"; while read -r n f; do bad "유출 shape: ${f} ${n}줄"; done < "$W/hit"
    # 오탐 시험: 작업 트리의 단계 문서 열 개에 SHAPE에 맞는 줄이 없어야 한다
    sfp=$ERR
    for d in "${DOCS10[@]}"; do
        [ -f "${PH}/${d}" ] || die "단계 문서가 없다: ${d}"
        N=$(LC_ALL=C awk -v re="$SHAPE" '$0 ~ re {n++} END{print n+0}' "${PH}/${d}") || die "awk: ${d}"
        [ "$N" -eq 0 ] || bad "SHAPE 오탐: ${d} ${N}줄"
    done
    [ "$ERR" -eq "$sfp" ] && printf 'OK SHAPE 오탐 없음 (문서 %s개)\n' "${#DOCS10[@]}"
    printf 'OK 유출 점검을 돌렸다 (커밋 %s개)\n' "$(awk 'END{print NR}' "$W/revs")"; }
# ── 10-01 ── 라이브 확인(livecheck). 임시 파일 이름은 lc-로, 변수는 lc로 시작한다
# lcone <원본> <사본> <지운 줄 수> <더한 줄 수>: 사본이 원본과 그만큼만 다른지 본다 (diff의 < 줄과 > 줄을 센다)
lcone() { diff "$1" "$2" > "$W/lc-d"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    lcm=$(grep -c '^<' "$W/lc-d"); lcp=$(grep -c '^>' "$W/lc-d")
    [ "$lcm" = "$3" ] && [ "$lcp" = "$4" ] || die "음성 사본이 원본과 기대한 만큼만 다르지 않다: ${2##*/} (지움 ${lcm}, 더함 ${lcp})"; }
# lcneg <이름> <원인 글> <환경 변수=값…>: check-live를 시험용 환경 변수로 돌려 종료 코드가 정확히 1이고 stderr에 원인 글이 있는지 본다
lcneg() { lcn=$1; lcw=$2; shift 2
    env CHECK_LIVE_RETRY_SECONDS=0 "$@" bash scripts/check-live.sh > "$W/lc-o" 2> "$W/lc-e"; rc=$?
    if [ "$rc" -ne 1 ]; then bad "음성 ${lcn}: 종료 코드 ${rc} (기대 1)"; return 0; fi
    LC_ALL=C grep -q -F -- "$lcw" "$W/lc-e"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    if [ "$rc" -eq 0 ]; then printf 'OK 음성 %s: 종료 코드 1, 원인 「%s」\n' "$lcn" "$lcw"; LCNEG=$((LCNEG + 1)); else bad "음성 ${lcn}: stderr에 「${lcw}」가 없다"; fi; }
livecheck() {
    [ -f scripts/check-live.sh ] || die 'scripts/check-live.sh가 없다'
    bash -n scripts/check-live.sh || die 'scripts/check-live.sh 문법 오류'
    # 양성: 시험용 환경 변수 없이 (원격 main)
    env -u CHECK_LIVE_LEDGER -u CHECK_LIVE_CHECKSITE -u CHECK_LIVE_RETRY_SECONDS bash scripts/check-live.sh > "$W/lc-o" 2> "$W/lc-e"; rc=$?
    if [ "$rc" -eq 0 ] && LC_ALL=C grep -q '^check-live: 통과 ' "$W/lc-o"; then printf 'OK 양성: %s\n' "$(cat "$W/lc-o")"
    else bad "양성: 종료 코드 ${rc}, 통과 줄 없음"; head -n 20 "$W/lc-e"; fi   # check-live는 URL·상태 코드·경로만 찍는다
    git show "${R}:.planning/baseline/URLS.md" > "$W/lc-led" || die 'git show 대장'
    LCNEG=0
    # N1: /terms/ 행의 첫 칸 URL 끝 슬래시만 지운다 → 301
    LC_ALL=C sed 's#^| `https://runningpencil.com/terms/` |#| `https://runningpencil.com/terms` |#' "$W/lc-led" > "$W/lc-n1" || die sed
    lcone "$W/lc-led" "$W/lc-n1" 1 1; lcneg N1 'terms: 301' "CHECK_LIVE_LEDGER=$W/lc-n1"
    git show "${R}:scripts/check-site.sh" > "$W/lc-cs" || die 'git show check-site.sh'
    # N2: 기대 제목 블록에서 terms/index.html 줄의 제목 글만 바꾼다 → 제목이 다릅니다
    LC_ALL=C sed 's#^terms/index.html|.*$#terms/index.html|음성 시험 제목#' "$W/lc-cs" > "$W/lc-n2" || die sed
    lcone "$W/lc-cs" "$W/lc-n2" 1 1; lcneg N2 '제목이 다릅니다' "CHECK_LIVE_CHECKSITE=$W/lc-n2"
    # N3: 대장에 없는 경로의 라이브 행 하나를 더한다 → 대장 라이브 행에 페이지 파일이 없다, 그 URL은 404
    lch=$(od -An -N4 -tx1 /dev/urandom | tr -d ' \n') && [ "${#lch}" = 8 ] || die '시험 경로 16진'
    LC_ALL=C awk -v h="$lch" '{print} index($0, "| `https://runningpencil.com/location-terms/` |") == 1 {
        printf "| `https://runningpencil.com/check-live-probe-%s/` | ko | 라이브, 음성 시험 | 음성 시험 | 콘솔 등록 없음 |\n", h}' "$W/lc-led" > "$W/lc-n3" || die awk
    lcone "$W/lc-led" "$W/lc-n3" 0 1; lcneg N3 '대장 라이브 행에 페이지 파일이 없다' "CHECK_LIVE_LEDGER=$W/lc-n3"
    LC_ALL=C grep -q -F -- "check-live-probe-${lch}/: 404" "$W/lc-e"; rc=$?
    case "$rc" in 0) printf 'OK 음성 N3: 시험 경로가 404로도 잡혔다 (대조 문제가 있어도 라이브 점검까지 간다)\n' ;; 1) bad '음성 N3: 시험 경로의 404가 stderr에 없다' ;; *) die "grep 종료 코드 ${rc}" ;; esac
    # N4: FORBIDDEN 끝에 favicon을 더한다 (라이브에서 200인 폴더) → 404가 아님
    LC_ALL=C sed "s#^\\(FORBIDDEN='.*\\)'\$#\\1 favicon'#" "$W/lc-cs" > "$W/lc-n4" || die sed
    lcone "$W/lc-cs" "$W/lc-n4" 1 1; lcneg N4 '404가 아님' "CHECK_LIVE_CHECKSITE=$W/lc-n4"
    # N5: 대장에서 처리방침 2026-12-04 보관본 행을 지운다 → 대장에 없는 페이지
    LC_ALL=C grep -v -F '| `https://runningpencil.com/privacy-policy/2026-12-04/` |' "$W/lc-led" > "$W/lc-n5"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    lcone "$W/lc-led" "$W/lc-n5" 1 0; lcneg N5 '대장에 없는 페이지' "CHECK_LIVE_LEDGER=$W/lc-n5"
    [ "$ERR" -eq 0 ] && printf 'OK 양성 통과, 음성 %s개 실패 확인 (원격 main %s)\n' "$LCNEG" "${R:0:12}"; }
# ── 10-01 ── 마일스톤 시작 대비 경로 대조(paths). 임시 파일 이름은 pt-로, 변수는 pt로 시작한다
PT3=(privacy-policy/index.html terms/index.html data-deletion/index.html)   # 기존 세 경로
# ptdr <파일>: MILESTONE_BASE..HEAD에서 그 파일을 지우거나 옮긴 커밋 수를 N에 넣는다
ptdr() { git log -M --diff-filter=DR --format=%H "${ptB}..HEAD" -- "$1" > "$W/pt-log" || die "git log: $1"; N=$(awk 'END{print NR}' "$W/pt-log"); }
paths() {
    ptB=$(ev MILESTONE_BASE); [ "${#ptB}" = 40 ] || die 'EVIDENCE에 MILESTONE_BASE가 없다'
    eq 'MILESTONE_BASE가 3530c42가 아니다' "$ptB" "$(git rev-parse --verify --quiet '3530c42^{commit}')"
    git merge-base --is-ancestor "$ptB" HEAD; rc=$?
    case "$rc" in 0) ;; 1) bad 'MILESTONE_BASE가 HEAD의 조상이 아니다' ;; *) die "merge-base 종료 코드 ${rc}" ;; esac
    eq 'MILESTONE_BASE의 제목이 「docs: 프로젝트 초기화」가 아니다' "$(git log -1 --format=%s "$ptB")" 'docs: 프로젝트 초기화'
    git show "HEAD:scripts/check-site.sh" > "$W/pt-cs" || die 'git show check-site.sh'
    aw "$W/pt-t" 'HEAD check-site.sh에 EXPECTED_TITLES가 없다' -v q="'" 'index($0, "EXPECTED_TITLES=" q) == 1 { f = 1; $0 = substr($0, length("EXPECTED_TITLES=" q) + 1) }
        f { n++; if (substr($0, length($0)) == q) { print substr($0, 1, length($0) - 1); exit } print } END { if (!n) exit 3 }' "$W/pt-cs"
    for ptf in "${PT3[@]}"; do
        for ptc in "$ptB" HEAD "$R"; do git cat-file -e "${ptc}:${ptf}" 2> /dev/null || bad "${ptf}이(가) ${ptc:0:12}에 없다"; done
        ptw=$(awk -F'|' -v p="$ptf" '$1 == p { sub(/^[^|]*[|]/, ""); print; exit }' "$W/pt-t")
        [ -n "$ptw" ] || bad "HEAD EXPECTED_TITLES에 ${ptf} 줄이 없다"
        git show "${ptB}:${ptf}" > "$W/pt-f" 2> /dev/null || die "git show MILESTONE_BASE:${ptf}"
        ptg=$(LC_ALL=C sed -n 's:.*<title>\(.*\)</title>.*:\1:p' "$W/pt-f" | head -n 1)
        eq "${ptf}: MILESTONE_BASE 원본의 제목이 지금 기대 제목과 다르다" "$ptg" "$ptw"
        ptdr "$ptf"; eq "${ptf}: MILESTONE_BASE..HEAD에 지우거나 옮긴 커밋 ${N}개" "$N" 0
        git show "HEAD:${ptf}" > "$W/pt-h" || die "git show HEAD:${ptf}"
        N=$(awk 'NR==1 && $0 != "---" {exit} NR==1 {f=1; next} f && $0 == "---" {exit} f && /^permalink:/ {n++} END {print n+0}' "$W/pt-h") || die 'awk: front matter'
        eq "${ptf}: HEAD front matter에 permalink: 줄이 있다" "$N" 0
    done
    git show HEAD:_config.yml > "$W/pt-cfg" || die 'git show _config.yml'
    count -E '^permalink:' "$W/pt-cfg"; eq "HEAD _config.yml에 permalink: 키가 ${N}줄 있다" "$N" 0
    for ptc in "$ptB" HEAD; do git show "${ptc}:CNAME" > "$W/pt-cn" || die "git show ${ptc}:CNAME"; printf 'runningpencil.com\n' > "$W/pt-cx"; same "CNAME이 ${ptc:0:12}에서 runningpencil.com 한 줄이 아니다" "$W/pt-cn" "$W/pt-cx"; done
    # 음성 대조: 같은 판정이 지워진 파일과 옮겨진 파일에서는 커밋을 낸다
    for ptf in .planning/HANDOFF.json .planning/todos/pending/2026-12-02-check-hardening-phase3-7.md; do
        ptdr "$ptf"; [ "$N" -ge 1 ] && printf 'OK 음성 대조: %s 지우거나 옮긴 커밋 %s개\n' "${ptf##*/}" "$N" || bad "음성 대조: ${ptf##*/}에서 지우거나 옮긴 커밋을 찾지 못했다"
    done
    [ "$ERR" -eq 0 ] && printf 'OK 세 경로가 마일스톤 시작 커밋과 같다 (%s, 세 파일, 지우거나 옮긴 커밋 0)\n' "${ptB:0:12}"; }
usage() { printf '사용법: 10-verify.sh leaks | livecheck | paths\n' >&2; exit 2; }
MODE=${1:-}; SUB=${2:-}; SHA=${3:-}
case "$MODE" in
    leaks|livecheck|paths) SHA=HEAD ;;
    *) usage ;;
esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote; R=${R%%[[:space:]]*}; [ "${#R}" = 40 ] || die '원격 main을 읽지 못했다'
leaks
case "$MODE" in
    leaks) ;;
    livecheck) livecheck; SHA=${R:0:12} ;;
    paths) paths; SHA=$(ev MILESTONE_BASE); SHA=${SHA:0:12} ;;
esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "$SHA"
