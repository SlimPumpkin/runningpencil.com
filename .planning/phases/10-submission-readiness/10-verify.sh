#!/usr/bin/env bash
# Phase 10 점검. 저장소 ref·index·작업 트리와 원격을 바꾸지 않는다(mkobj만 매달린 객체를 더한다). 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   leaks: 유출 점검만 돈다 (모든 모드가 먼저 이것을 돈다. 아래 「유출 점검」)
#   livecheck: 10-01 라이브 확인 스크립트(scripts/check-live.sh). 시험용 환경 변수 없이 돌려 통과하는지(양성), 원격 main의 대장·check-site.sh로 만든 사본마다
#     정확히 한 줄만 바꾼 음성 대조에서 종료 코드가 정확히 1이고 그 원인 글이 stderr에 있는지 본다
#     (N1 끝 슬래시 없는 URL, N2 틀린 기대 제목, N3 대장에만 있는 경로, N4 200을 돌려주는 금지 경로, N5 대장에서 뺀 페이지)
#   paths: 10-01 마일스톤 시작 커밋(EVIDENCE의 MILESTONE_BASE) 대비 기존 세 경로(처리방침·이용약관·삭제 안내). 세 커밋(MILESTONE_BASE·HEAD·원격 main)에 있고, 그때 원본 제목이 지금 기대 제목과 같고,
#     MILESTONE_BASE..HEAD에 지우거나 옮긴 커밋이 없고, permalink가 없고, CNAME이 같은지 본다. 음성 대조 둘(지워진 파일, 옮겨진 파일)
#   docs [draft|commit] [sha]: 10-01 규칙 문서. draft는 HEAD(기준)와 HEAD 사본 위에 작업 트리의 열 문서를 덮어쓴 매달린 커밋(대상), commit은 sha(없으면 EVIDENCE의 DOCS_SHA)의 부모(기준)와 sha(대상)를 비교한다.
#     하위 모드를 주지 않으면 EVIDENCE에 DOCS_SHA가 있을 때 commit, 없을 때 draft로 돈다. 바뀐 파일(열 문서), 두 방침 구간 같음, 「작업 규칙」의 D-15·D-14 불릿 자리와 수·끝 세 불릿,
#     Ground Rules의 같은 두 불릿과 999.1 Notes, 루트 「Deploy」의 이름, README·원본 맵의 이름, STALE10 없음, skills 구간 이후 그대로, 사본에서 다시 만든 .claude/CLAUDE.md 같음, pre-push·check-site 그대로
#   inventory: 10-02 데이터 목록(.planning/baseline/DATA-INVENTORY.md)의 세 함수 파일 인용을 앱 저장소 커밋 둘(699fb87c 인용 기준, 1bfa4795 옛 인용)의 git show 결과와 대조한다.
#     이동표 MOVES(같은 글은 바이트 비교, 글이 바뀐 범위는 확인 낱말), 새 인용 셋의 확인 낱말, 모든 인용 범위가 파일 안, 옛 인용 0, 구간 A·C·G의 고친 자리,
#     머리 기준 앱 커밋 그대로, 변경 기록 문단 하나, 음성 대조(새 줄 인용 하나를 옛 범위로 되돌린 사본은 실패), INVENTORY_SHA가 있으면 그 커밋의 꼴
#   baseline: 10-02 기준 문서 다섯(절차서·이름 표·09-CONTEXT·결정 목록·ROADMAP). 작업 6 _dmarc 줄(D-12), 작업 13의 D-18 한 줄·단계 17개·4번 줄(PHASE_BASE와 같음),
#     이름 표 표시명 규칙과 영문 서비스명 행, 09 D-01 줄 보존과 바로잡음 줄, 결정 목록 U13 상태·결정 줄, ROADMAP External Gates U13 행(D-06).
#     음성 대조 둘(작업 13의 번호 하나를 바꾼 사본, U13 상태 칸을 되돌린 사본), BASELINE_SHA가 있으면 그 커밋의 꼴
#   checklist [draft]: 10-03 콘솔 제출 체크리스트(.planning/baseline/CONSOLE-CHECKLIST.md). 절 열 개와 콘솔 절 여덟의 순서·이름, 콘솔마다 대조표 머리 하나·행 셋 이상·담당 이메일 행·로고·아이콘 행·게이트 표·상태·읽은 날 줄,
#     같음/다름 칸의 다섯 말, 모든 주소가 대장 라이브 행이나 그 문서의 고정 앵커(check-site.sh의 check_anchors)인지(「지금 등록된 값」 칸은 다르면 「다름」으로 시작), 답안 대조의 처리방침 앵커·데이터 목록 구간,
#     남은 제출 셋과 그래픽 목록, 켤 때 할 일·D-21·카카오 네이버 절, 설명 초안 길이, check-site 6번 낱말·SHAPE 없음. 양성 대조 하나와 음성 대조 일곱((가)(가2)(나)(다)(라)(마)(사)), draft가 아니면 (바)와
#     「읽기 전」 없음·읽은 날 꼴·U9(결정 목록 행·결정 줄·ROADMAP External Gates 행). draft는 「읽기 전」을 받아 준다. CHECKLIST_SHA가 있으면 그 커밋의 꼴과,
#     작업 트리의 체크리스트가 그 커밋의 것과 ### Apple 절 밖에서 바이트까지 같은지(10-04가 Apple 절을 고치므로. 음성 대조 하나), RELAY_SHA가 있으면 그 커밋의 것과 같은지
#   relay [dns]: 10-04 Apple 릴레이. dns는 dig 넷(SPF 줄 하나와 Google 포함, google._domainkey DKIM 레코드, MX smtp.google.com 한 줄, _dmarc 줄 수는 찍기만)을 보고 끝난다.
#     하위 모드가 없으면 이어서 EVIDENCE의 RELAY_* 값 꼴, ## 10-04 절의 SHAPE·메일 머리 원문 없음, 절차서 작업 13 9번의 두 갈래(RELAY_RESULT=pass이면 바뀜, 아니면 PHASE_BASE와 같음)·단계 17개,
#     삭제 안내 그대로(PHASE_BASE), 체크리스트 Apple 절 Email Sources 두 행 「같음」, RELAY_SHA가 있으면 그 커밋의 꼴, 통과일 때 음성 대조 둘(RELAY_RESULT=bounce, RELAY_SOURCES=domain)
#   same [대상] [기준]: 10-05 출력 동일(D-14). 대상(기본 EVIDENCE의 PUSH_SHA, 없으면 HEAD)과 기준(기본 지금 원격 main)을 git archive로 꺼내 production 빌드하고 두 출력 폴더의 diff -r가 빈지 본다.
#     다르면 다른 파일 이름만 찍는다. 음성 대조: 대상 출력 사본의 index.html 끝에 한 줄을 더하면 index.html 하나만 다르다고 나온다
#   final [sha]: 10-05 푸시 후보(기본 EVIDENCE의 PUSH_SHA). PUSH_BASE가 sha의 조상, 원격 main은 PUSH_BASE(푸시 전)나 sha(푸시 뒤), sha는 HEAD이거나 HEAD의 조상이고 sha 뒤 커밋·커밋하지 않은 변경은 .planning/ 안,
#     PUSH_BASE..sha의 .planning/ 밖 변경이 허용 다섯 파일 안이고 check-live·두 CLAUDE.md를 포함, pre-push 그대로, check-live가 TOOL_SHA의 것과 같음, 기록 커밋 여섯이 범위 안이고 trailer 한 줄,
#     same(sha, PUSH_BASE), 앞 모드 일곱(livecheck·paths·docs commit·inventory·baseline·checklist·relay), 체크리스트가 sha에 있고 「지금 열린 심사」 표에 데이터 행 없음, check-site sha.
#     끝에 공개될 커밋 수·목록과 고정 예외 줄을 찍는다
#   live [sha]: 10-05 푸시 뒤(기본 EVIDENCE의 PUSH_SHA). 원격 main이 sha가 아니면 실패. scripts/check-live.sh sha의 종료 코드를 그대로 쓰고(3이면 RESULT fail live 시간 초과로 3), 통과하면 paths를 다시 돈다
#   유출 점검: 원격 main..HEAD의 커밋마다 낸 diff, 커밋하지 않은 변경과 새 파일, 커밋 메시지에서 facts(_data/company.yml 값), path(로컬 경로 표지),
#     deny(prepare/publish-deny.txt 낱말, 대소문자 무관), shape(SHAPE: 콘솔 식별자·개인 메일 주소의 값 꼴 일곱 갈래)를 파일마다 순증으로 센다.
#     facts는 고정 예외 하나(10-CONTEXT·10-RESEARCH·10-VALIDATION에서 list_connected_browsers가 든 추가 줄)를 빼고 센다. 뺀 줄의 값은 원격 main의 _data 밖 추적 파일에 있어야 한다.
#     이어서 작업 트리의 단계 문서 열 개에 SHAPE에 맞는 줄이 없는지 본다(오탐 시험)
#   뒤 계획(10-02~05)은 모드를 더하기만 하고, 앞 계획이 만든 모드와 공통부는 고치지 않는다.
#   예외 하나: 10-04가 checklist의 CHECKLIST_SHA 고정을 「### Apple 절 밖에서 같음」으로 바꿨다(오케스트레이터 결정, 10-04 Task 3이 Apple 절을 고치므로).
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
# ── 10-01 ── 문서 점검(docs). 임시 파일 이름은 dc-로, 변수는 dc로 시작한다
DOCSA=(.claude/CLAUDE.md .planning/ROADMAP.md .planning/baseline/URLS.md .planning/codebase/ARCHITECTURE.md .planning/codebase/CONVENTIONS.md .planning/codebase/STACK.md
    .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md CLAUDE.md README.md)   # 문서 커밋의 열 파일
DOCSF=$(printf '%s\n' "${DOCSA[@]}" | LC_ALL=C sort | paste -s -d ' ' -)   # 같은 열 파일 (정렬한 순서)
STALE10='자동 점검 하나|자동 점검은 .scripts/check-site.sh. 하나|마일스톤 전체 URL 확인은 Phase 10에서'   # 낡은 표기 (공통 규칙 8)
D15K='`scripts/check-live.sh <푸시한 커밋>`'; D14K='「지금 열린 심사」'
URL5K='- 법적 문서와 지원 페이지의 URL 다섯 개 '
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
# dcrules <CLAUDE.md> <출력>: 방침 구간 「작업 규칙」의 불릿 줄(「### 작업 규칙」부터 「마지막 규칙」 문단 전까지 「- 」로 시작하는 줄)을 차례로 쓴다. 못 찾으면 3
dcrules() { awk '/^### 작업 규칙/{f=1;next} f&&/^마지막 규칙/{exit} f&&/^## /{exit} f&&/^- /{print;n++} END{if(!n)exit 3}' "$1" > "$2"; rc=$?; [ "$rc" -le 3 ] || die "awk 종료 코드 ${rc}: dcrules"; return "$rc"; }
# dcgr <ROADMAP> <출력>: Ground Rules 절의 불릿 줄. 못 찾으면 3
dcgr() { awk '/^## Ground Rules/{f=1;next} f&&/^## /{exit} f&&/^- /{print;n++} END{if(!n)exit 3}' "$1" > "$2"; rc=$?; [ "$rc" -le 3 ] || die "awk 종료 코드 ${rc}: dcgr"; return "$rc"; }
# dcidx <글자> <파일>: 그 글자가 든 줄의 번호(하나뿐일 때)를 N에, 든 줄 수를 dcn에 넣는다
dcidx() { dcn=$(LC_ALL=C awk -v s="$1" 'index($0,s){n++} END{print n+0}' "$2") || die 'awk: dcidx'; N=$(LC_ALL=C awk -v s="$1" 'index($0,s){print NR; exit}' "$2") || die 'awk: dcidx'; }
docsrun() { # docsrun <draft|commit> <draft|sha>: 대상 dcK와 기준 dcP를 정하고 바뀐 파일·방침 구간·불릿 자리·Ground Rules·Deploy·이름·낡은 표기·생성 구간·점검 파일을 본다
    if [ "$1" = draft ]; then
        git -c core.quotepath=off diff --name-only HEAD -- . ':(exclude).planning/phases' > "$W/dc-ch" || die 'git diff'
        dcch=$(LC_ALL=C sort "$W/dc-ch" | paste -s -d ' ' -)
        eq "작업 트리의 .planning/phases 밖 추적 변경이 열 문서가 아니다: ${dcch}" "$dcch" "$DOCSF"
        dcP=$(git rev-parse --verify HEAD) || die 'HEAD'
        dca=(); for dcx in "${DOCSA[@]}"; do dca+=("${dcx}=${dcx}"); done
        dcK=$(mkobj HEAD "${dca[@]}") || exit 2   # HEAD 사본 위에 열 문서만 작업 트리 것으로 덮어쓴 매달린 커밋. ref는 만들지 않는다
    else
        dcK=$2; dcP=$(git rev-parse --verify --quiet "${dcK}^1") || die "부모 커밋이 없다: ${dcK:0:12}"
        case "$(git log -1 --format=%s "$dcK")" in docs:*) ;; *) bad '문서 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$dcK"
    fi
    git -c core.quotepath=off diff --name-only "$dcP" "$dcK" -- . ':(exclude).planning/phases' > "$W/dc-f" || die 'git diff 문서'
    dcf=$(LC_ALL=C sort "$W/dc-f" | paste -s -d ' ' -)
    eq "기준과 대상 사이에 .planning/phases 밖에서 바뀐 파일이 열 문서가 아니다: ${dcf}" "$dcf" "$DOCSF"
    # 점검 두 파일은 그대로이고, 단계 시작부터 바꾼 커밋도 없다
    git diff --quiet "$dcP" "$dcK" -- .githooks/pre-push scripts/check-site.sh; rc=$?
    case "$rc" in 0) ;; 1) bad '.githooks/pre-push나 scripts/check-site.sh가 기준과 대상에서 다르다' ;; *) die "git diff 종료 코드 ${rc}" ;; esac
    dcB=$(ev PHASE_BASE); [ "${#dcB}" = 40 ] || die 'EVIDENCE에 PHASE_BASE가 없다'
    git log --format=%H "${dcB}..${dcK}" -- .githooks/pre-push scripts/check-site.sh > "$W/dc-hk" || die 'git log 점검 파일'
    N=$(awk 'END{print NR}' "$W/dc-hk"); eq "PHASE_BASE 뒤에 pre-push·check-site.sh를 바꾼 커밋 ${N}개" "$N" 0
    unpack "$dcK" "$W/dc-src"; mkdir -p "$W/dc-base"
    for dcx in CLAUDE.md .claude/CLAUDE.md .planning/ROADMAP.md; do mkdir -p "$(dirname "$W/dc-base/${dcx}")" || die mkdir; git show "${dcP}:${dcx}" > "$W/dc-base/${dcx}" || die "git show 기준의 ${dcx}"; done
    # 두 방침 구간이 바이트까지 같다
    dcA1='/^## 이번 마일스톤 방침/{f=1;print;next} f&&(/^## /||/^<!-- GSD/){exit} f{print;n++} END{if(!n)exit 3}'; dcS='/^<!-- GSD:skills-start/{f=1} f{print;n++} END{if(!n)exit 3}'
    aw "$W/dc-a1" '루트 CLAUDE.md 방침 구간이 없다' "$dcA1" "$W/dc-src/CLAUDE.md" && aw "$W/dc-a2" '.claude/CLAUDE.md 방침 구간이 없다' "$dcA1" "$W/dc-src/.claude/CLAUDE.md" \
        && same '두 CLAUDE.md의 방침 구간이 다르다' "$W/dc-a1" "$W/dc-a2"
    # 「작업 규칙」 불릿: 다섯 URL 불릿 바로 뒤에 D-15·D-14 불릿이 이 순서로 하나씩, 끝 세 불릿은 기준과 같고, 수는 기준보다 둘 많다
    dcrules "$W/dc-src/CLAUDE.md" "$W/dc-r1" || bad '대상 「작업 규칙」 불릿이 없다'; dcrules "$W/dc-base/CLAUDE.md" "$W/dc-r0" || bad '기준 「작업 규칙」 불릿이 없다'
    dcr1=$(awk 'END{print NR}' "$W/dc-r1"); dcr0=$(awk 'END{print NR}' "$W/dc-r0")
    eq "「작업 규칙」 불릿 수 ${dcr1} (기준 ${dcr0} + 2가 아님)" "$dcr1" "$((dcr0 + 2))"
    dcidx "$URL5K" "$W/dc-r1"; dcu=$N; eq "「작업 규칙」의 다섯 URL 불릿 ${dcn}개" "$dcn" 1
    dcidx "$D15K" "$W/dc-r1"; dc15=$N; eq "「작업 규칙」에 D-15 불릿(${D15K}) ${dcn}개" "$dcn" 1
    dcidx "$D14K" "$W/dc-r1"; dc14=$N; eq "「작업 규칙」에 D-14 불릿(${D14K}) ${dcn}개" "$dcn" 1
    eq 'D-15·D-14 불릿이 다섯 URL 불릿 바로 뒤에 이 순서로 있지 않다' "${dc15:-x} ${dc14:-x}" "$((${dcu:-0} + 1)) $((${dcu:-0} + 2))"
    tail -n 3 "$W/dc-r1" > "$W/dc-t1"; tail -n 3 "$W/dc-r0" > "$W/dc-t0"; same '「작업 규칙」 끝 세 불릿이 기준과 다르다' "$W/dc-t0" "$W/dc-t1"
    LC_ALL=C awk '/^### 작업 규칙/{f=1} f&&/^마지막 규칙/{print; exit}' "$W/dc-src/CLAUDE.md" > "$W/dc-end" || die 'awk: 구간 끝 문단'
    count -F CONSOLE-CHECKLIST.md "$W/dc-end"; eq '방침 구간 끝 문단에 CONSOLE-CHECKLIST.md가 없다' "$N" 1
    # ROADMAP Ground Rules: 같은 두 불릿이 글자까지 같은 줄로, 불릿 수는 기준보다 둘 많다. 999.1 Notes에 wait_pages_build 불릿
    dcgr "$W/dc-src/.planning/ROADMAP.md" "$W/dc-g1" || bad '대상 Ground Rules 불릿이 없다'; dcgr "$W/dc-base/.planning/ROADMAP.md" "$W/dc-g0" || bad '기준 Ground Rules 불릿이 없다'
    eq "Ground Rules 불릿 수 $(awk 'END{print NR}' "$W/dc-g1") (기준 $(awk 'END{print NR}' "$W/dc-g0") + 2가 아님)" "$(awk 'END{print NR}' "$W/dc-g1")" "$(( $(awk 'END{print NR}' "$W/dc-g0") + 2 ))"
    for dcl in "${dc15:-0}" "${dc14:-0}"; do
        sed -n "${dcl}p" "$W/dc-r1" > "$W/dc-b"; [ -s "$W/dc-b" ] || { bad 'D-14·D-15 불릿을 읽지 못했다'; continue; }
        N=$(LC_ALL=C awk 'NR==FNR{s=$0;next} $0==s{n++} END{print n+0}' "$W/dc-b" "$W/dc-g1") || die 'awk: Ground Rules 비교'
        eq "Ground Rules에 루트 CLAUDE.md의 「작업 규칙」 ${dcl}번째 불릿과 같은 줄 ${N}개" "$N" 1
    done
    count -E '^- .*wait_pages_build' "$W/dc-src/.planning/ROADMAP.md"; dcw=$N
    LC_ALL=C awk '/^### Phase 999[.]1:/{f=1;next} f&&/^#/{exit} f&&/^- /&&/wait_pages_build/{n++} END{exit !n}' "$W/dc-src/.planning/ROADMAP.md" || bad "999.1 Notes에 wait_pages_build 불릿이 없다 (ROADMAP 전체 ${dcw}줄)"
    # 루트 「Deploy」, README·원본 맵의 이름, 낡은 표기
    LC_ALL=C awk '/^## Deploy/{f=1;next} f&&/^## /{exit} f' "$W/dc-src/CLAUDE.md" > "$W/dc-dep" || die 'awk: Deploy'
    for dcx in scripts/check-live.sh wait_pages_build 'diff -r'; do count -F -- "$dcx" "$W/dc-dep"; [ "$N" -ge 1 ] || bad "루트 「Deploy」에 ${dcx}가 없다"; done
    for dcx in README.md .planning/codebase/ARCHITECTURE.md .planning/codebase/CONVENTIONS.md .planning/codebase/STACK.md .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md; do
        count -F check-live.sh "$W/dc-src/$dcx"; [ "$N" -ge 1 ] || bad "${dcx}에 check-live.sh가 없다"; done
    for dcx in "${DOCSA[@]}"; do count -E -- "$STALE10" "$W/dc-src/$dcx"; eq "${dcx}에 STALE10이 ${N}줄 있다" "$N" 0; done
    # skills 구간 이후는 기준과 같고, 대상 사본에서 다시 만든 .claude/CLAUDE.md가 대상의 것과 같다
    aw "$W/dc-s0" 'skills 구간(기준)이 없다' "$dcS" "$W/dc-base/.claude/CLAUDE.md" && aw "$W/dc-s1" 'skills 구간(대상)이 없다' "$dcS" "$W/dc-src/.claude/CLAUDE.md" \
        && same 'skills·workflow·profile 구간이 기준과 다르다' "$W/dc-s0" "$W/dc-s1"
    cp -R "$W/dc-src" "$W/dc-gen" || die '복사: dc-gen'
    node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md --project-dir "$W/dc-gen" > /dev/null 2>&1 || die 'generate-claude-md'
    dce=$ERR; same '대상 사본에서 .claude/CLAUDE.md를 다시 만들면 달라진다' "$W/dc-src/.claude/CLAUDE.md" "$W/dc-gen/.claude/CLAUDE.md"
    [ "$ERR" -eq "$dce" ] && printf 'OK 대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다\n'
    if [ "$1" = draft ]; then printf 'OK 문서 원고: 「작업 규칙」 불릿 %s개(기준 %s개), D-15 %s번째·D-14 %s번째\n' "$dcr1" "$dcr0" "${dc15:-?}" "${dc14:-?}"
    else printf 'OK 문서 커밋 %s: 「작업 규칙」 불릿 %s개(기준 %s개), D-15 %s번째·D-14 %s번째\n' "${dcK:0:12}" "$dcr1" "$dcr0" "${dc15:-?}" "${dc14:-?}"; fi; }
# ── 10-02 ── 데이터 목록 대조(inventory). 임시 파일 이름은 iv-로, 변수는 iv로 시작한다
IVD=.planning/baseline/DATA-INVENTORY.md
IVA="${HOME}/dv/woody/running_pencil"   # 앱 저장소(PRIVATE). 작업 트리를 열지 않고 git show로만 읽는다
IVN=699fb87c; IVO=1bfa4795   # 세 함수 파일 인용의 기준 커밋, 옛 인용을 대조할 커밋(데이터 목록 머리의 기준 앱 커밋)
IVP=functions/src/running_pencil
IVF=(cleanup_user_data.ts user_data_cleanup.ts operator/account_deletion_steps.ts)   # 세 함수 파일 (IVP 아래)
# MOVES: 파일|옛 범위|새 범위|종류. 종류 same은 IVO의 옛 범위와 IVN의 새 범위 글이 바이트까지 같다는 뜻이고, 그 밖은 새 범위에 모두 있어야 할 확인 낱말(쉼표로 나눔)이다 (10-RESEARCH 줄 번호 이동표)
MOVES=('cleanup_user_data.ts|31-32|32-33|same'
    'cleanup_user_data.ts|58-68|72-83|cleanupUserData,deleteRunningPencilUserData'
    'cleanup_user_data.ts|63-68|78-83|deleteRunningPencilUserData,shouldDeletePrivateCourses'
    'cleanup_user_data.ts|67|82|same'
    'cleanup_user_data.ts|70-171|88-189|same'
    'cleanup_user_data.ts|103-110|121-128|same'
    'user_data_cleanup.ts|10-24|10-28|recursiveDelete,identity_index'
    'user_data_cleanup.ts|195-290|199-294|same'
    'user_data_cleanup.ts|203-212|207-216|same'
    'user_data_cleanup.ts|221-231|225-235|same'
    'user_data_cleanup.ts|236-243|240-247|same'
    'user_data_cleanup.ts|265-273|269-277|same'
    'operator/account_deletion_steps.ts|85-92|87-94|same'
    'operator/account_deletion_steps.ts|115-125|117-127|same')
# IVNEW: 트리거의 새 단계를 적은 새 인용. 파일|범위|확인 낱말
IVNEW=('cleanup_user_data.ts|84-86|deleteIdentityIndexAndUserDoc'
    'cleanup_user_data.ts|191-201|identity_index_and_user_doc'
    'operator/account_deletion_steps.ts|145-172|deleteIdentityIndexAndUserDoc,identity_index,firebaseUid')
IVPARA='탈퇴 정리 트리거 반영 (Phase 10 D-17'   # 변경 기록 문단의 머리
# ivfile <커밋> <파일>: 앱 커밋의 그 파일을 꺼낸 임시 파일 경로 (처음 부를 때 꺼낸다)
ivfile() { ivx="$W/iv-${1}-${2##*/}"; [ -f "$ivx" ] || git -C "$IVA" show "${1}:${IVP}/${2}" > "$ivx" 2> /dev/null || die "앱 커밋 ${1}의 ${2}를 읽지 못했다"; }
# ivrange <범위>: 시작을 iva, 끝을 ivb에 넣는다 (한 줄 범위는 둘이 같다)
ivrange() { iva=${1%%-*}; ivb=${1##*-}; }
# ivslice <커밋> <파일> <범위> <출력>
ivslice() { ivfile "$1" "$2"; ivrange "$3"; sed -n "${iva},${ivb}p" "$ivx" > "$4" || die sed; }
# ivwords <파일> <낱말,…>: 낱말이 모두 그 파일에 있는지 본다. 없는 낱말 수를 N에 넣는다
ivwords() { N=0; ivw=$2,; while [ -n "$ivw" ]; do ivk=${ivw%%,*}; ivw=${ivw#*,}; LC_ALL=C grep -q -F -- "$ivk" "$1"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; [ "$rc" -eq 0 ] || N=$((N + 1)); done; }
# ivbad: ivjudge의 실패. 음성 대조(IVQ=1)에서는 bad를 부르지 않고 IVE만 센다
ivbad() { IVE=$((IVE + 1)); if [ "$IVQ" = 1 ]; then printf '  (음성 사본에서 잡음) %s\n' "$*"; else bad "$*"; fi; }
# ivtok <토큰 목록> <토큰>: 목록에서 그 토큰과 정확히 같은 줄 수를 N에 넣는다
ivtok() { N=$(LC_ALL=C awk -v t="$2" '$0 == t {n++} END{print n+0}' "$1") || die 'awk: ivtok'; }
# ivcontent: 데이터 목록과 상관없이 앱 커밋 둘에서 이동표와 새 인용의 글을 본다
ivcontent() {
    for ivm in "${MOVES[@]}"; do
        IFS='|' read -r ivf ivo ivn ivk <<< "$ivm"
        ivfile "$IVO" "$ivf"; ivrange "$ivo"; [ "$ivb" -le "$(awk 'END{print NR}' "$ivx")" ] || bad "이동표 옛 범위가 ${IVO} 파일 밖이다: ${ivf}:${ivo}"
        ivslice "$IVO" "$ivf" "$ivo" "$W/iv-old"; ivslice "$IVN" "$ivf" "$ivn" "$W/iv-new"
        if [ "$ivk" = same ]; then same "이동 ${ivf}:${ivo} → ${ivn}의 글이 두 커밋에서 다르다" "$W/iv-old" "$W/iv-new"
        else ivwords "$W/iv-new" "$ivk"; eq "이동 ${ivf}:${ivn}(${IVN})에 확인 낱말 ${N}개가 없다" "$N" 0; fi
    done
    for ivm in "${IVNEW[@]}"; do
        IFS='|' read -r ivf ivr ivk <<< "$ivm"
        ivslice "$IVN" "$ivf" "$ivr" "$W/iv-new"; ivwords "$W/iv-new" "$ivk"; eq "새 인용 ${ivf}:${ivr}(${IVN})에 확인 낱말 ${N}개가 없다" "$N" 0
    done; }
# ivjudge <데이터 목록 파일>: 세 함수 파일 인용과 고친 자리를 본다. 실패는 ivbad로, 실패 수는 IVE에 남는다
ivjudge() { ivdoc=$1; IVE=0
    # 세 함수 파일의 인용은 모두 전체 경로이고, 범위는 IVN 파일 안이다
    LC_ALL=C grep -o -E '[A-Za-z0-9_./-]*(cleanup_user_data|user_data_cleanup|account_deletion_steps)\.ts:[0-9]+(-[0-9]+)?' "$ivdoc" > "$W/iv-all"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    LC_ALL=C grep -v -E "^${IVP}/((cleanup_user_data|user_data_cleanup)|operator/account_deletion_steps)\\.ts:" "$W/iv-all" > "$W/iv-short"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    ivs=$(awk 'END{print NR}' "$W/iv-short"); [ "$ivs" -eq 0 ] || ivbad "세 함수 파일의 인용 가운데 전체 경로가 아닌 것 ${ivs}개"
    LC_ALL=C sed "s#^${IVP}/##" "$W/iv-all" > "$W/iv-c" || die sed
    ivcn=0
    while IFS= read -r ivt; do
        ivf=${ivt%%:*}; ivrange "${ivt#*:}"; ivfile "$IVN" "$ivf"; ivcn=$((ivcn + 1))
        if [ "$iva" -lt 1 ] || [ "$iva" -gt "$ivb" ] || [ "$ivb" -gt "$(awk 'END{print NR}' "$ivx")" ]; then ivbad "인용 ${ivt}이(가) ${IVN} 파일 범위 밖이다"; fi
    done < "$W/iv-c"
    # 이동표: 옛 범위 인용은 하나도 없고(음성) 새 범위 인용은 하나 이상
    for ivm in "${MOVES[@]}"; do
        IFS='|' read -r ivf ivo ivn ivk <<< "$ivm"
        ivtok "$W/iv-c" "${ivf}:${ivo}"; [ "$N" -eq 0 ] || ivbad "옛 인용 ${ivf}:${ivo}이(가) ${N}곳 남았다"
        ivtok "$W/iv-c" "${ivf}:${ivn}"; [ "$N" -ge 1 ] || ivbad "새 줄 인용 ${ivf}:${ivn}이(가) 없다"
    done
    for ivm in "${IVNEW[@]}"; do IFS='|' read -r ivf ivr ivk <<< "$ivm"; ivtok "$W/iv-c" "${ivf}:${ivr}"; [ "$N" -ge 1 ] || ivbad "새 인용 ${ivf}:${ivr}이(가) 없다"; done
    # 고친 자리: 구간 A의 users/{uid} 문서를 지운다고 적은 행과 identity_index 행, 구간 C 탈퇴 정리 불릿, 구간 G 두 행
    ivc84="${IVP}/cleanup_user_data.ts:84-86"; ivc191="${IVP}/cleanup_user_data.ts:191-201"; ivs145="${IVP}/operator/account_deletion_steps.ts:145-172"
    ivsec=$(LC_ALL=C awk -v a="$ivc84" -v s="$ivs145" -v c191="$ivc191" '
        /^## /{sec=substr($0,4,1); if ($0 !~ /^## [A-J][.]/) sec=""}
        sec=="A" && /^[|]/ && index($0,"`cleanupUserData`") {ac++}
        sec=="A" && ((index($0,"| `users/{uid}.")==1 && index($0,"`deleteUserAccount`가 `users/{uid}` 문서를 삭제")) || index($0,"| `identity_index/")==1) {an++; if (!(index($0,"`cleanupUserData`") && index($0,a) && index($0,s))) am++}
        sec=="C" && index($0,"- 탈퇴 정리(`deleteRunningPencilUserData`)")==1 {cn++; if (!(index($0,"`cleanupUserData`") && index($0,a) && index($0,c191) && index($0,"`identity_index_and_user_doc`"))) cm++}
        sec=="G" && (index($0,"| `identity_index` 중 `firebaseUid == uid` |")==1 || index($0,"| `users/{uid}` 문서 (")==1) {gn++; if (!(index($0,"`cleanupUserData`") && index($0,a) && index($0,s))) gm++}
        END{printf "%d %d %d %d %d %d %d", ac, an, am, cn, cm, gn, gm}' "$ivdoc") || die 'awk: 구간'
    read -r ivac ivan ivam ivcc ivcm ivgn ivgm <<< "$ivsec"
    [ "$ivan" -eq 7 ] && [ "$ivam" -eq 0 ] || ivbad "구간 A: 고칠 행 ${ivan}개(기대 7) 가운데 cleanupUserData·두 새 인용이 없는 행 ${ivam}개"
    [ "$ivac" -eq 7 ] || ivbad "구간 A: cleanupUserData가 든 행이 ${ivac}개다 (고칠 일곱 행에만 있어야 한다)"
    [ "$ivcc" -eq 1 ] && [ "$ivcm" -eq 0 ] || ivbad "구간 C: 탈퇴 정리 불릿 ${ivcc}개(기대 1), 트리거 단계·두 인용이 없는 불릿 ${ivcm}개"
    [ "$ivgn" -eq 2 ] && [ "$ivgm" -eq 0 ] || ivbad "구간 G: 두 행 ${ivgn}개(기대 2) 가운데 cleanupUserData·두 새 인용이 없는 행 ${ivgm}개"
    # 머리의 기준 앱 커밋과 재확인 규칙은 그대로, 변경 기록 문단은 정확히 하나
    ivh=$(LC_ALL=C awk -v o="\`${IVO}\`" 'index($0,"**기준 앱 커밋:**")==1 {n++; if (index($0,o)) m++} END{printf "%d %d", n, m}' "$ivdoc") || die 'awk: 머리'
    [ "$ivh" = '1 1' ] || ivbad "머리 「기준 앱 커밋」 줄이 ${IVO}인 줄 하나가 아니다 (${ivh})"
    LC_ALL=C grep -q -F "이 목록의 행 번호는 모두 기준 앱 커밋 \`${IVO}\` 기준입니다" "$ivdoc"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; [ "$rc" -eq 0 ] || ivbad '재확인 규칙 문단의 기준 앱 커밋 문장이 없다'
    LC_ALL=C awk -v p="$IVPARA" 'index($0,p)==1' "$ivdoc" > "$W/iv-para" || die 'awk: 문단'
    ivpn=$(awk 'END{print NR}' "$W/iv-para"); [ "$ivpn" -eq 1 ] || ivbad "변경 기록 문단 「${IVPARA}」이(가) ${ivpn}개다"
    ivwords "$W/iv-para" "\`${IVN}\`,cleanup_user_data.ts,user_data_cleanup.ts,account_deletion_steps.ts"; [ "$N" -eq 0 ] || ivbad "변경 기록 문단에 ${IVN}·세 파일 이름 가운데 ${N}개가 없다"; }
inventory() {
    [ -f "$IVD" ] || die '데이터 목록이 없다'
    for ivc in "$IVN" "$IVO"; do git -C "$IVA" cat-file -e "${ivc}^{commit}" 2> /dev/null || die "앱 커밋 ${ivc}을(를) 읽지 못했다"; done
    ive0=$ERR; ivcontent
    [ "$ERR" -eq "$ive0" ] && printf 'OK 이동표 %s개(같은 글 %s개는 두 커밋에서 바이트까지 같음), 새 인용 %s개의 확인 낱말 (%s·%s)\n' "${#MOVES[@]}" "$(printf '%s\n' "${MOVES[@]}" | grep -c '|same$')" "${#IVNEW[@]}" "$IVN" "$IVO"
    IVQ=0; ivjudge "$IVD"
    [ "$IVE" -eq 0 ] && printf 'OK 데이터 목록: 세 함수 파일 인용 %s곳이 %s 안이고 옛 인용 0, 구간 A 일곱 행·C 불릿·G 두 행·머리·변경 기록 문단\n' "$ivcn" "$IVN"
    # 음성 대조: 새 줄 인용 하나를 이동표의 옛 범위로 되돌린 사본은 실패한다
    ivfrom="${IVP}/cleanup_user_data.ts:78-83"; ivto="${IVP}/cleanup_user_data.ts:63-68"
    LC_ALL=C awk -v f="$ivfrom" -v t="$ivto" '!d && (i = index($0, f)) { $0 = substr($0, 1, i - 1) t substr($0, i + length(f)); d = 1 } {print}' "$IVD" > "$W/iv-neg" || die 'awk: 음성 사본'
    lcone "$IVD" "$W/iv-neg" 1 1
    IVQ=1; ivjudge "$W/iv-neg"; IVQ=0
    [ "$IVE" -ge 1 ] && printf 'OK 음성 대조: 새 줄 인용 하나를 옛 범위로 되돌린 사본이 %s건으로 실패한다\n' "$IVE" || bad '음성 대조: 옛 범위로 되돌린 사본이 통과했다'
    # 데이터 목록 커밋의 꼴 (INVENTORY_SHA가 있을 때)
    ivsha=$(ev INVENTORY_SHA)
    if [ -n "$ivsha" ]; then
        { [ "${#ivsha}" = 40 ] && git cat-file -e "${ivsha}^{commit}" 2> /dev/null; } || die 'EVIDENCE의 INVENTORY_SHA가 커밋의 전체 해시가 아니다'
        eq "데이터 목록 커밋이 바꾼 파일: $(files "$ivsha")" "$(files "$ivsha")" "$IVD"
        case "$(git log -1 --format=%s "$ivsha")" in docs:*) ;; *) bad '데이터 목록 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$ivsha"
        git diff --quiet "$ivsha" -- "$IVD"; rc=$?; case "$rc" in 0) ;; 1) bad '작업 트리의 데이터 목록이 INVENTORY_SHA와 다르다' ;; *) die "git diff 종료 코드 ${rc}" ;; esac
        IVR=${ivsha:0:12}
    else IVR=draft; fi; }
# ── 10-02 ── 기준 문서 점검(baseline). 임시 파일 이름은 bl-로, 변수는 bl로 시작한다
BLU=.planning/baseline/USER-TASKS.md; BLN=.planning/baseline/NAMES.md; BLD=.planning/baseline/DECISIONS.md
BL9=.planning/phases/09-english-names-on-korean-pages/09-CONTEXT.md; BLR=.planning/ROADMAP.md
BLF=$(printf '%s\n' "$BLU" "$BLN" "$BLD" "$BL9" "$BLR" | LC_ALL=C sort | paste -s -d ' ' -)   # 기준 문서 커밋의 다섯 파일 (정렬한 순서)
BL18='   - Auth 계정은 콘솔에서 지우지 않고 앱 탈퇴나 운영자 삭제 도구로 지웁니다.'   # D-18 한 줄 (작업 13의 4번 바로 아래)
BLD01='- **D-01 (Google 동의 화면 앱 이름):**'; BLFIX='  - **바로잡음 (2026-12-06, Phase 10 D-06):**'
# blbad: bljudge의 실패. 음성 대조(BLQ=1)에서는 bad를 부르지 않고 BLE만 센다
blbad() { BLE=$((BLE + 1)); if [ "$BLQ" = 1 ]; then printf '  (음성 사본에서 잡음) %s\n' "$*"; else bad "$*"; fi; }
# blstep <파일> <출력>: 작업 13(머리부터 작업 14 머리 앞까지)의 번호 붙은 단계 줄을 차례로 쓴다
blstep() { LC_ALL=C awk '/^## 작업 13/{f=1;next} /^## 작업 14/{f=0} f && /^[0-9]+\. /' "$1" > "$2" || die 'awk: 작업 13'; }
# bljudge <절차서> <이름 표> <09-CONTEXT> <결정 목록> <ROADMAP>: 다섯 파일의 D-06·D-12·D-18 반영과 단계 번호 보존을 본다
bljudge() { BLE=0
    # ROADMAP External Gates의 U13 행: 하나이고 Phase 10 D-06이 있고 막는 단계는 「없음 (결정됨)」 (U9 행은 10-03이 닫으므로 보지 않는다)
    blr=$(LC_ALL=C awk -F'|' '/^## External Gates/{f=1;next} f&&/^## /{f=0} f && index($0,"| U13 ")==1 {n++; c=$(NF-1); gsub(/^ +| +$/,"",c); if (index($0,"Phase 10 D-06") && c=="없음 (결정됨)") m++} END{printf "%d %d", n, m}' "$5") || die 'awk: ROADMAP'
    [ "$blr" = '1 1' ] || blbad "ROADMAP External Gates의 U13 행이 Phase 10 D-06과 「없음 (결정됨)」으로 닫힌 행 하나가 아니다 (${blr})"
    # 절차서 작업 6: _dmarc 줄 하나, 칸 넷, Phase 10 D-12와 p=none
    blu=$(LC_ALL=C awk -F'|' '/^## 작업 6/{f=1;next} /^## 작업 7/{f=0} f && index($0,"| `_dmarc`")==1 {n++; if (NF==6 && index($0,"Phase 10 D-12") && index($0,"`p=none`")) m++} END{printf "%d %d", n, m}' "$1") || die 'awk: 작업 6'
    [ "$blu" = '1 1' ] || blbad "작업 6의 _dmarc 줄이 칸 넷·Phase 10 D-12·p=none을 갖춘 줄 하나가 아니다 (${blu})"
    # 작업 13: D-18 한 줄이 정확히 하나이고 4번 줄 바로 아래, 번호 붙은 단계 17개가 1부터 차례로, 4번 줄은 PHASE_BASE와 같다
    bl13=$(LC_ALL=C awk -v s="$BL18" '/^## 작업 13/{f=1;next} /^## 작업 14/{f=0}
        f && index($0,"Auth 계정은 콘솔에서 지우지 않고") {n++; if ($0==s && index(prev,"4. ")==1) m++} f {prev=$0} END{printf "%d %d", n, m}' "$1") || die 'awk: 작업 13'
    [ "$bl13" = '1 1' ] || blbad "작업 13의 D-18 한 줄이 4번 바로 아래 하나가 아니다 (${bl13})"
    blstep "$1" "$W/bl-s1"; bln=$(awk 'END{print NR}' "$W/bl-s1")
    [ "$bln" -eq 17 ] || blbad "작업 13의 번호 붙은 단계가 ${bln}개다 (기대 17)"
    blq=$(LC_ALL=C awk '{split($0,a,"."); if (a[1]+0 != NR) {print NR; exit}}' "$W/bl-s1") || die 'awk: 단계 번호'
    [ -z "$blq" ] || blbad "작업 13의 ${blq}번째 단계 번호가 차례가 아니다"
    git show "${blB}:${BLU}" > "$W/bl-u0" || die "git show PHASE_BASE:${BLU}"; blstep "$W/bl-u0" "$W/bl-s0"
    sed -n 4p "$W/bl-s0" > "$W/bl-40"; sed -n 4p "$W/bl-s1" > "$W/bl-41"
    cmp -s "$W/bl-40" "$W/bl-41"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}"; [ "$rc" -eq 0 ] || blbad '작업 13의 4번 줄이 PHASE_BASE와 다르다'
    # 이름 표: 표시명 규칙의 Google 동의 화면 문장(U13을 가리킴), 영문 서비스명 행
    bln=$(LC_ALL=C awk '/^## 표시명 규칙/{f=1;next} f&&/^## /{f=0} f && index($0,"Google 동의 화면") && index($0,"러닝펜슬") && index($0,"Phase 10 D-06") && index($0,"U13") {n++} END{print n+0}' "$2") || die 'awk: 이름 표'
    [ "$bln" -eq 1 ] || blbad "이름 표 「표시명 규칙」에 Google 동의 화면·러닝펜슬·Phase 10 D-06·U13이 함께 든 줄이 ${bln}개다"
    bln=$(LC_ALL=C awk 'index($0,"| 영문 서비스명 |")==1 && index($0,"Phase 10 D-06") {n++} END{print n+0}' "$2") || die 'awk: 이름 표'
    [ "$bln" -eq 1 ] || blbad '이름 표의 영문 서비스명 행에 Phase 10 D-06이 없다'
    # 09-CONTEXT: D-01 줄은 PHASE_BASE와 같고, 바로 다음 줄이 바로잡음 줄
    git show "${blB}:${BL9}" > "$W/bl-90" || die "git show PHASE_BASE:${BL9}"
    LC_ALL=C awk -v s="$BLD01" 'index($0,s)==1' "$W/bl-90" > "$W/bl-d0" || die awk; LC_ALL=C awk -v s="$BLD01" 'index($0,s)==1' "$3" > "$W/bl-d1" || die awk
    [ "$(awk 'END{print NR}' "$W/bl-d0")" -eq 1 ] || die 'PHASE_BASE 09-CONTEXT에 D-01 줄이 하나가 아니다'
    cmp -s "$W/bl-d0" "$W/bl-d1"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}"; [ "$rc" -eq 0 ] || blbad '09-CONTEXT의 D-01 줄이 PHASE_BASE와 다르거나 하나가 아니다'
    bl9=$(LC_ALL=C awk -v s="$BLD01" -v r="$BLFIX" 'g {if (index($0,r)==1 && index($0,"러닝펜슬")) m=1; g=0} index($0,s)==1 {g=1} END{print m+0}' "$3") || die 'awk: 09-CONTEXT'
    [ "$bl9" -eq 1 ] || blbad '09-CONTEXT D-01 바로 다음 줄이 러닝펜슬을 적은 바로잡음 줄이 아니다'
    # 결정 목록: U13 표 행의 상태 칸, U13 풀이의 결정 줄 하나
    bld=$(LC_ALL=C awk -F'|' 'index($0,"| U13 |")==1 {n++; c=$(NF-1); sub(/^ +/,"",c); if (index(c,"결정됨 (2026-12-06")==1 && index(c,"Phase 10 D-06")) m++} END{printf "%d %d", n, m}' "$4") || die 'awk: 결정 목록'
    [ "$bld" = '1 1' ] || blbad "결정 목록 U13 행의 상태 칸이 「결정됨 (2026-12-06」·Phase 10 D-06이 아니다 (${bld})"
    bld=$(LC_ALL=C awk '/^### U13 /{f=1;next} f&&/^#/{f=0} f && index($0,"- **결정 (2026-12-06, Phase 10 D-06):**")==1 {n++} END{print n+0}' "$4") || die 'awk: U13 풀이'
    [ "$bld" -eq 1 ] || blbad "결정 목록 ### U13 절의 결정 줄이 ${bld}개다"; }
baseline() {
    blB=$(ev PHASE_BASE); [ "${#blB}" = 40 ] || die 'EVIDENCE에 PHASE_BASE가 없다'
    for blx in "$BLU" "$BLN" "$BLD" "$BL9" "$BLR"; do [ -f "$blx" ] || die "없다: ${blx}"; done
    BLQ=0; bljudge "$BLU" "$BLN" "$BL9" "$BLD" "$BLR"
    [ "$BLE" -eq 0 ] && printf 'OK 기준 문서: _dmarc 줄(D-12), 작업 13 한 줄(D-18)·단계 17개·4번 줄 그대로, 이름 표 두 곳·09 D-01 바로잡음·U13 결정(D-06), ROADMAP U13 행\n'
    # 음성 대조 둘: 작업 13의 5번 번호를 6으로 바꾼 절차서 사본, U13 상태 칸을 「열림」으로 되돌린 결정 목록 사본은 각각 실패한다
    LC_ALL=C awk '/^## 작업 13/{f=1} /^## 작업 14/{f=0} f && !d && /^5\. /{sub(/^5\. /,"6. "); d=1} {print}' "$BLU" > "$W/bl-nu" || die 'awk: 음성 사본'
    lcone "$BLU" "$W/bl-nu" 1 1
    BLQ=1; bljudge "$W/bl-nu" "$BLN" "$BL9" "$BLD" "$BLR"; BLQ=0
    [ "$BLE" -ge 1 ] && printf 'OK 음성 대조: 작업 13의 번호 하나를 바꾼 절차서 사본이 %s건으로 실패한다\n' "$BLE" || bad '음성 대조: 번호를 바꾼 절차서 사본이 통과했다'
    LC_ALL=C awk -F'|' -v OFS='|' 'index($0,"| U13 |")==1 && !d {$(NF-1)=" 열림 "; d=1} {print}' "$BLD" > "$W/bl-nd" || die 'awk: 음성 사본'
    lcone "$BLD" "$W/bl-nd" 1 1
    BLQ=1; bljudge "$BLU" "$BLN" "$BL9" "$W/bl-nd" "$BLR"; BLQ=0
    [ "$BLE" -ge 1 ] && printf 'OK 음성 대조: U13 상태 칸을 되돌린 결정 목록 사본이 %s건으로 실패한다\n' "$BLE" || bad '음성 대조: U13 상태 칸을 되돌린 사본이 통과했다'
    # 기준 문서 커밋의 꼴 (BASELINE_SHA가 있을 때)
    blsha=$(ev BASELINE_SHA)
    if [ -n "$blsha" ]; then
        { [ "${#blsha}" = 40 ] && git cat-file -e "${blsha}^{commit}" 2> /dev/null; } || die 'EVIDENCE의 BASELINE_SHA가 커밋의 전체 해시가 아니다'
        eq "기준 문서 커밋이 바꾼 파일: $(files "$blsha")" "$(files "$blsha")" "$BLF"
        case "$(git log -1 --format=%s "$blsha")" in docs:*) ;; *) bad '기준 문서 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$blsha"
        BLS=${blsha:0:12}
    else BLS=draft; fi; }
# ── 10-03 ── 콘솔 제출 체크리스트(checklist). 임시 파일 이름은 ck-로, 변수는 ck로 시작한다
CKF=.planning/baseline/CONSOLE-CHECKLIST.md; CKU=.planning/baseline/URLS.md; CKI=.planning/baseline/DATA-INVENTORY.md; CKS=scripts/check-site.sh
CKD=.planning/baseline/DECISIONS.md; CKR=.planning/ROADMAP.md
CKFILES=$(printf '%s\n' "$CKF" "$CKD" "$CKR" | LC_ALL=C sort | paste -s -d ' ' -)   # 체크리스트 커밋의 세 파일 (정렬한 순서)
# ckbad: ckjudge의 실패. 음성 대조(CKQ=1)에서는 bad를 부르지 않고 CKE만 센다. 첫 낱말([코드])은 ck-codes에 모아 음성 대조가 원인을 맞춰 본다
ckbad() { CKE=$((CKE + 1)); printf '%s\n' "${1%% *}" >> "$W/ck-codes"; if [ "$CKQ" = 1 ]; then printf '  (음성 사본에서 잡음) %s\n' "$*"; else bad "$*"; fi; }
# ckprep: 정본 목록을 만든다. ck-ok(대장 라이브 행 주소와, 그 뒤에 그 문서의 고정 앵커를 붙인 주소), ck-pp(처리방침 고정 앵커), ck-sec(데이터 목록 구간 글자), CKBAN(check-site 6번 낱말)
ckprep() {
    for ckx in "$CKF" "$CKU" "$CKI" "$CKS"; do [ -f "$ckx" ] || die "없다: ${ckx}"; done
    LC_ALL=C awk -F'|' 'index($0,"| `https://")==1 && NF>=6 {c=$4; gsub(/^ +| +$/,"",c); if (index(c,"라이브")==1) {u=$2; gsub(/[ `]/,"",u); print u}}' "$CKU" > "$W/ck-live" || die 'awk: 대장'
    [ "$(awk 'END{print NR}' "$W/ck-live")" -ge 6 ] || die '대장의 라이브 행이 여섯보다 적다'
    LC_ALL=C awk '$1=="check_anchors" && NF>=3 {p=$2; sub(/index[.]html$/,"",p); for (i=3;i<=NF;i++) print "https://runningpencil.com/" p "#" $i}' "$CKS" > "$W/ck-anc" || die "awk: ${CKS}"
    LC_ALL=C awk '$1=="check_anchors" && $2=="privacy-policy/index.html" {for (i=3;i<=NF;i++) print "#" $i}' "$CKS" > "$W/ck-pp" || die "awk: ${CKS}"
    [ "$(awk 'END{print NR}' "$W/ck-pp")" -eq 17 ] || die '처리방침 고정 앵커가 17개가 아니다'
    # 앵커 붙은 주소는 앞부분이 라이브 행일 때만 받는다
    LC_ALL=C awk 'NR==FNR {live[$0]=1; print; next} {b=$0; sub(/#.*/,"",b); if (b in live) print}' "$W/ck-live" "$W/ck-anc" > "$W/ck-ok" || die 'awk: 주소 목록'
    LC_ALL=C sed -n 's/^## \([A-J]\)[.] .*/\1/p' "$CKI" > "$W/ck-sec" || die sed
    [ "$(awk 'END{print NR}' "$W/ck-sec")" -ge 1 ] || die '데이터 목록에 ## A. 꼴 구간이 없다'
    CKBAN=$(LC_ALL=C sed -n 's/.*u10_hits=$(grep -o -E "([^)]*)?\([^"]*\)".*/\1/p' "$CKS") || die sed
    [ -n "$CKBAN" ] || die "${CKS}에서 6번 낱말을 읽지 못했다"; }
# ckjudge <체크리스트 파일> <draft|full>: 절·콘솔 절·표·칸 말·주소·앵커·구간·남은 제출·초안·SHAPE를 본다. 실패는 ckbad로, 실패 수는 CKE에 남는다
ckjudge() { ckf=$1; CKE=0
    LC_ALL=C awk -v okf="$W/ck-ok" -v ppf="$W/ck-pp" -v secf="$W/ck-sec" -v mode="$2" -v df="$W/ck-draft" -v ff="$W/ck-full" '
    function trim(s) { gsub(/^ +| +$/, "", s); return s }
    function err(c, m) { printf "[%s] %s (%d행)\n", c, m, NR }
    # 줄 s의 주소(https://runningpencil.com 으로 시작해 URL 글자가 이어지는 데까지, 끝의 . , 는 뺌) 가운데 정본 밖 주소의 수
    function badurls(s,   u, n) { n = 0
        while (match(s, /https:\/\/runningpencil[.]com[A-Za-z0-9\/#._~%-]*/)) { u = substr(s, RSTART, RLENGTH); s = substr(s, RSTART + RLENGTH); sub(/[.,]+$/, "", u); if (!(u in ok)) n++ }
        return n }
    function strict(s, where) { if (badurls(s) > 0) err("url", where " 주소가 대장 라이브 행이나 그 문서의 고정 앵커가 아니다") }
    function word4(c) { return (index(c, "같음") == 1 || index(c, "다름 — 고칠 쪽: 콘솔") == 1 || index(c, "다름 — 고칠 쪽: 사이트") == 1 || index(c, "다름 — 콘솔 제약") == 1 || index(c, "해당 없음 — ") == 1) }
    BEGIN {
        while ((getline l < okf) > 0) ok[l] = 1; while ((getline l < ppf) > 0) pp[l] = 1; while ((getline l < secf) > 0) sec[l] = 1
        nS = split("지금 열린 심사|읽는 법|콘솔별 대조표|남은 제출|켤 때 할 일 (Facebook)|넘어온 확인 항목 (D-21)|출시 뒤|카카오·네이버 소개 자료|스토어 설명 문구 초안|개인정보 답안 대조", S, "|")
        nC = split("카카오|네이버|Google|Apple|Facebook|LINE|App Store Connect|Google Play Console", C, "|")
        nR = split("App Store 심사 제출|Google Play 프로덕션|Google 브랜드 확인 (선택, 나중에)", RM, "|")
        H = "| 필드 | 지금 등록된 값 | 사이트 정본 | 같음/다름 |"; G = "| 항목 | 충족 | 근거 |"; P = "| 답안 항목 | 처리방침 앵커 | 데이터 목록 구간 |"
        nD = split("- **Play 짧은 설명 (80자 이하):** |- **App Store 부제 (30자 이하):** |- **App Store 프로모션 텍스트 (170자 이하):** |- **App Store 키워드 (100바이트 이하, 쉼표로 구분):** ", D, "|")
        FULL = "### 전체 설명 (Play 전체 설명·App Store 설명 공통, 4000자 이하)"; printf "" > df; printf "" > ff }
    NR == 1 && $0 != "# 콘솔 제출 체크리스트 (Console Checklist)" { err("head", "제목 줄이 다르다") }
    !nh && index($0, "**작성일:** 2026-12-06") == 1 { hd1++ }
    !nh && index($0, "**기준:** SUBMIT-01·SUBMIT-02") == 1 { hd2++ }
    !nh && index($0, "**읽는 곳:** ") == 1 { hd3++ }
    !nh && index($0, "> ") == 1 && index($0, "PUBLIC") { pub++ }
    mode != "draft" && index($0, "읽기 전") { err("pend", "「읽기 전」이 남았다") }
    /^## / { h2[++nh] = substr($0, 4); s2 = h2[nh]; s3 = ""; tm = ""; next }
    /^### / { s3 = substr($0, 5); tm = ""
        if (s2 == "콘솔별 대조표") { cn[++nc] = s3 } else if (s2 == "남은 제출") { rn[++nr] = s3 }
        else if (s2 == "카카오·네이버 소개 자료") { if (s3 == "낸 것") kn1++; if (s3 == "다시 낼 목록") kn2++ }
        else if (s2 == "스토어 설명 문구 초안" && $0 == FULL) { full = 1 }
        next }
    # 콘솔 절
    s2 == "콘솔별 대조표" && s3 != "" {
        k = s3
        if ($0 == H) { hdr[k]++; tm = "cmp"; next }
        if ($0 == G) { ghd[k]++; tm = "gate"; next }
        if ($0 ~ /^\|---/) next
        if (index($0, "| ") == 1) {
            n = split($0, a, "|")
            if (tm == "cmp") {
                if (n != 6 || $0 !~ /\|$/) { err("cell", k " 대조표 행의 칸이 넷이 아니다"); next }
                c1 = trim(a[2]); c2 = trim(a[3]); c3 = trim(a[4]); c4 = trim(a[5]); rows[k]++
                if (index(c1, "담당 이메일") == 1) mail[k]++
                if (tolower(c1) ~ /로고|아이콘|logo|icon/) logo[k]++
                if (!word4(c4)) err("word", k " 「같음/다름」 칸이 다섯 말 가운데 하나로 시작하지 않는다")
                strict(c1 " " c3 " " c4, k " 대조표 행의 필드·정본·같음/다름 칸")
                if (badurls(c2) > 0 && index(c4, "다름") != 1) err("url2", k " 「지금 등록된 값」의 주소가 정본 꼴이 아닌데 「다름」으로 시작하지 않는다")
            } else if (tm == "gate") {
                if (n != 5 || $0 !~ /\|$/) { err("cell", k " 게이트 표 행의 칸이 셋이 아니다"); next }
                c2 = trim(a[3]); grow[k]++
                if (!(index(c2, "충족") == 1 || index(c2, "미충족 — ") == 1)) err("gate", k " 게이트 표의 충족 칸이 「충족」이나 「미충족 — 」으로 시작하지 않는다")
                strict($0, k " 게이트 표")
            } else err("table", k " 대조표·게이트 표 머리 밖의 표 행")
            next }
        tm = ""
        if (index($0, "상태: ") == 1) st[k]++
        if (index($0, "읽은 날: ") == 1) { rd[k]++
            okd = ($0 ~ /^읽은 날: 20[0-9][0-9]-[0-9][0-9]-[0-9][0-9], 읽은 방법: (브라우저 읽기|사용자가 읽어 줌)/)
            if (!okd && !(mode == "draft" && $0 == "읽은 날: 읽기 전")) err("read", k " 「읽은 날」 줄이 날짜와 읽은 방법을 담지 않는다") }
        strict($0, k " 절") ; next }
    # 개인정보 답안 대조
    s2 == "개인정보 답안 대조" {
        if (index($0, "https://runningpencil.com/data-deletion/#request")) preq++
        if ($0 == P) { phd++; tm = "pv"; strict($0, "개인정보 답안 대조"); next }
        if ($0 ~ /^\|---/) next
        if (tm == "pv" && index($0, "| ") == 1) {
            n = split($0, a, "|"); if (n != 5 || $0 !~ /\|$/) { err("cell", "개인정보 답안 대조 표 행의 칸이 셋이 아니다"); next }
            prow++; c2 = a[3]; c3 = a[4]; m = 0
            while (match(c2, /#[a-z-]+/)) { t = substr(c2, RSTART, RLENGTH); c2 = substr(c2, RSTART + RLENGTH); m++; if (!(t in pp)) err("anc", "처리방침 앵커 칸의 앵커가 고정 17개 밖이다") }
            if (!m) err("anc", "처리방침 앵커 칸에 앵커가 없다")
            m = 0; while (match(c3, /[A-Z]/)) { t = substr(c3, RSTART, 1); c3 = substr(c3, RSTART + 1); m++; if (!(t in sec)) err("sec", "데이터 목록 구간 칸의 글자가 데이터 목록 구간이 아니다") }
            if (!m) err("sec", "데이터 목록 구간 칸에 글자가 없다")
            strict($0, "개인정보 답안 대조 표"); next }
        tm = ""; strict($0, "개인정보 답안 대조"); next }
    # 그 밖의 절
    {
        strict($0, (s2 == "" ? "머리" : s2))
        if (s2 == "남은 제출" && s3 == "App Store 심사 제출") { if (index($0, "앱 아이콘")) ra1++; if (index($0, "스크린샷")) ra2++ }
        if (s2 == "남은 제출" && s3 == "Google Play 프로덕션") { if (index($0, "앱 아이콘")) rp1++; if (index($0, "그래픽 이미지")) rp2++; if (index($0, "휴대전화 스크린샷")) rp3++ }
        if (s2 == "켤 때 할 일 (Facebook)" && index($0, "https://runningpencil.com/data-deletion/#facebook")) fb++
        if (s2 == "넘어온 확인 항목 (D-21)") { for (i = 1; i <= 6; i++) if (index($0, DW[i])) dw[i]++ }
        if (s2 == "카카오·네이버 소개 자료") { if (index($0, "developers.kakao.com")) kd1++; if (index($0, "github.com/naver/naver-openapi-guide")) kd2++ }
        if (s2 == "스토어 설명 문구 초안") {
            for (i = 1; i <= nD; i++) if (index($0, D[i]) == 1) { dn[i]++; print i "\t" substr($0, length(D[i]) + 1) > df }
            if (full) print > ff }
    }
    BEGIN { split("판매자 상태 선언|약관 동의|판매자 이름|개발자 이름|도메인 소유 확인|2027-02-01", DW, "|") }
    END {
        if (hd1 != 1 || hd2 != 1 || hd3 != 1) err("head", "머리 세 줄(작성일·기준·읽는 곳)이 하나씩이 아니다")
        if (!pub) err("head", "머리의 PUBLIC 인용 블록이 없다")
        if (nh != nS) err("sec2", "## 절이 " nh "개다 (기대 " nS ")")
        for (i = 1; i <= nS; i++) if (h2[i] != S[i]) { err("sec2", i "번째 ## 절의 이름이나 순서가 다르다"); break }
        if (nc != nC) err("con", "콘솔 절이 " nc "개다 (기대 " nC ")")
        for (i = 1; i <= nC; i++) if (cn[i] != C[i]) { err("con", i "번째 콘솔 절의 이름이나 순서가 다르다"); break }
        for (i = 1; i <= nC; i++) { k = C[i]
            if (hdr[k] != 1) err("con", k " 대조표 머리가 " hdr[k] + 0 "개다")
            if (rows[k] < 3) err("con", k " 대조표 행이 " rows[k] + 0 "개다 (기대 셋 이상)")
            if (mail[k] != 1) err("con", k " 「담당 이메일」 행이 " mail[k] + 0 "개다")
            if (logo[k] < 1) err("logo", k " 「필드」 칸에 로고·아이콘이 든 행이 없다")
            if (ghd[k] != 1 || grow[k] < 1) err("con", k " 게이트 표 머리 " ghd[k] + 0 "개, 행 " grow[k] + 0 "개")
            if (st[k] < 1) err("con", k " 「상태: 」 줄이 없다")
            if (rd[k] != 1) err("con", k " 「읽은 날: 」 줄이 " rd[k] + 0 "개다") }
        if (nr != nR) err("rem", "남은 제출의 ### 절이 " nr "개다 (기대 " nR ")")
        for (i = 1; i <= nR; i++) if (rn[i] != RM[i]) { err("rem", i "번째 남은 제출 절의 이름이나 순서가 다르다"); break }
        if (!ra1 || !ra2) err("rem", "App Store 심사 제출에 앱 아이콘·스크린샷이 없다")
        if (!rp1 || !rp2 || !rp3) err("rem", "Google Play 프로덕션에 앱 아이콘·그래픽 이미지·휴대전화 스크린샷이 없다")
        if (!fb) err("fb", "켤 때 할 일 (Facebook)에 삭제 안내 #facebook 주소가 없다")
        for (i = 1; i <= 6; i++) if (!dw[i]) err("d21", "넘어온 확인 항목에 「" DW[i] "」이(가) 없다")
        if (kn1 != 1 || kn2 != 1 || !kd1 || !kd2) err("kn", "카카오·네이버 절의 ### 낸 것·### 다시 낼 목록이나 두 출처 도메인이 없다")
        for (i = 1; i <= nD; i++) if (dn[i] != 1) err("draft", "설명 초안 " i "번째 줄이 " dn[i] + 0 "개다")
        if (!full) err("draft", "전체 설명 ### 절이 없다")
        if (phd != 1 || prow < 1) err("pv", "개인정보 답안 대조 표 머리 " phd + 0 "개, 행 " prow + 0 "개")
        if (preq != 1) err("pv", "개인정보 답안 대조 절에 삭제 안내 #request 주소가 든 줄이 " preq + 0 "개다")
    }' "$ckf" > "$W/ck-e"; rc=$?; [ "$rc" -eq 0 ] || die "awk 종료 코드 ${rc}: ckjudge"
    while IFS= read -r ckl; do ckbad "$ckl"; done < "$W/ck-e"
    # 설명 초안의 길이 (UTF-8 글자, 키워드는 바이트)와 전체 설명 4000자
    ruby -e 'lim = { "1" => [80, :c], "2" => [30, :c], "3" => [170, :c], "4" => [100, :b] }
        File.read(ARGV[0], encoding: "UTF-8").each_line { |l| i, t = l.chomp.split("\t", 2); t = t.to_s.strip; n, k = lim[i]; next unless n
            v = k == :b ? t.bytesize : t.length; puts "[len] 설명 초안 #{i}번째 줄이 #{v}#{k == :b ? "바이트" : "자"}다 (한도 #{n})" if v > n || v == 0 }
        f = File.read(ARGV[1], encoding: "UTF-8").strip; puts "[len] 전체 설명이 #{f.length}자다 (한도 4000)" if f.empty? || f.length > 4000' "$W/ck-draft" "$W/ck-full" > "$W/ck-l" || die 'ruby: 초안 길이'
    while IFS= read -r ckl; do ckbad "$ckl"; done < "$W/ck-l"
    # check-site 6번 낱말은 파일 어디에도 없다 (없다고 밝힐 때도 쓰지 않는다)
    count -E "$CKBAN" "$ckf"; [ "$N" -eq 0 ] || ckbad "[ban] check-site 6번 낱말이 든 줄 ${N}개"
    # SHAPE (leaks와 별도로 파일 전체)
    N=$(LC_ALL=C awk -v re="$SHAPE" '$0 ~ re {n++} END{print n+0}' "$ckf") || die 'awk: SHAPE'
    [ "$N" -eq 0 ] || ckbad "[shape] SHAPE에 맞는 줄 ${N}개"; }
# ckneg <이름> <기대 코드> <사본> <지운 줄> <더한 줄> <draft|full> <설명>: 사본이 원본과 그만큼만 다르고, ckjudge가 기대 코드로 실패하는지 본다
ckneg() { lcone "$CKF" "$3" "$4" "$5"; : > "$W/ck-codes"; CKQ=1; ckjudge "$3" "$6"; CKQ=0
    LC_ALL=C grep -q -x -F -- "[$2]" "$W/ck-codes"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    if [ "$CKE" -ge 1 ] && [ "$rc" -eq 0 ]; then printf 'OK 음성 %s: %s 사본이 %s건으로 실패한다 (원인 [%s])\n' "$1" "$7" "$CKE" "$2"
    else bad "음성 ${1}: ${7} 사본이 [${2}]로 실패하지 않는다 (${CKE}건)"; fi; }
# ckapple <입력> <출력>: 「### Apple」 줄부터 다음 「##」로 시작하는 줄 앞까지를 뺀 나머지를 쓴다
ckapple() { LC_ALL=C awk '$0=="### Apple"{s=1; next} s && /^##/{s=0} !s{print}' "$1" > "$2" || die 'awk: ckapple'; }
# cknth <사본> <awk 식>: 콘솔 대조표의 첫 데이터 행(카카오 첫 행)을 awk 식으로 바꾼 사본을 만든다 ($3 지금 등록된 값, $5 같음/다름)
cknth() { LC_ALL=C awk -F'|' -v OFS='|' "!d && NF==6 && index(\$0,\"| \")==1 && \$0 !~ /^[|]---/ && \$2 != \" 필드 \" {${2}; d=1} {print}" "$CKF" > "$1" || die 'awk: 사본'; }
checklist() {
    ckprep; ckm=$1
    : > "$W/ck-codes"; CKQ=0; ckjudge "$CKF" "$ckm"
    [ "$CKE" -eq 0 ] && printf 'OK 체크리스트(%s): 절 열 개·콘솔 여덟 곳의 대조표·담당 이메일·게이트 표·상태·읽은 날·로고 행, 칸 말, 주소(대장 라이브 %s개·고정 앵커), 답안 대조 앵커·구간, 남은 제출, 초안 길이, 6번 낱말·SHAPE 없음\n' "$ckm" "$(awk 'END{print NR}' "$W/ck-live")"
    # 양성 대조: 「지금 등록된 값」에 끝 슬래시 없는 주소가 있어도 넷째 칸이 「다름 — 고칠 쪽: 콘솔」이면 통과한다
    cknth "$W/ck-pos" '$3=" `https://runningpencil.com` "; $5=" 다름 — 고칠 쪽: 콘솔 "'; lcone "$CKF" "$W/ck-pos" 1 1
    : > "$W/ck-codes"; CKQ=1; ckjudge "$W/ck-pos" "$ckm"; CKQ=0
    [ "$CKE" -eq 0 ] && printf 'OK 양성 대조: 「지금 등록된 값」의 끝 슬래시 없는 주소를 「다름 — 고칠 쪽: 콘솔」로 적은 사본은 통과한다\n' || bad "양성 대조: 끝 슬래시 없는 주소를 「다름」으로 적은 사본이 ${CKE}건으로 실패한다"
    # 음성 대조
    LC_ALL=C awk -F'|' -v OFS='|' '!d && NF==6 && index($0,"| ")==1 && $4 ~ /`https:\/\/runningpencil[.]com\/[a-z-]+\/`/ {sub(/\/`/,"`",$4); d=1} {print}' "$CKF" > "$W/ck-n1" || die 'awk: 사본'
    ckneg 가 url "$W/ck-n1" 1 1 "$ckm" '「사이트 정본」 칸 주소 하나의 끝 슬래시를 지운'
    cknth "$W/ck-n2" '$3=" `https://runningpencil.com` "; $5=" 같음 "'
    ckneg 가2 url2 "$W/ck-n2" 1 1 "$ckm" '「지금 등록된 값」에 끝 슬래시 없는 주소를 넣고 넷째 칸을 「같음」으로 둔'
    cknth "$W/ck-n3" '$5=" 비슷함 "'
    ckneg 나 word "$W/ck-n3" 1 1 "$ckm" '「같음/다름」 칸을 다섯 말 밖의 글로 바꾼'
    LC_ALL=C awk '$0=="### Apple"{s=1; n++; next} s && /^##/{s=0} s{n++; next} {print} END{print n > "/dev/stderr"}' "$CKF" > "$W/ck-n4" 2> "$W/ck-n4n" || die 'awk: 사본'
    ckneg 다 con "$W/ck-n4" "$(cat "$W/ck-n4n")" 0 "$ckm" '콘솔 절(Apple) 하나를 지운'
    ckw=${CKBAN%%|*}
    LC_ALL=C awk -v w="$ckw" '!d && index($0,"- **Play 짧은 설명 (80자 이하):** ")==1 {$0=$0 " " w; d=1} {print}' "$CKF" > "$W/ck-n5" || die 'awk: 사본'
    ckneg 라 ban "$W/ck-n5" 1 1 "$ckm" '설명 초안에 6번 낱말 하나를 넣은'
    LC_ALL=C awk '$0=="| 답안 항목 | 처리방침 앵커 | 데이터 목록 구간 |"{p=1} p && !d && /^[|] / && $0 !~ /답안 항목/ {sub(/`#[a-z-]+`/,"`#story`"); d=1} {print}' "$CKF" > "$W/ck-n6" || die 'awk: 사본'
    ckneg 마 anc "$W/ck-n6" 1 1 "$ckm" '개인정보 답안 대조의 처리방침 앵커 칸에 고정 17개 밖 앵커를 넣은'
    LC_ALL=C awk -F'|' '$0=="### 카카오"{s=1} s && /^##/ && $0!="### 카카오"{s=0} s && NF==6 && $2 != " 필드 " && tolower($2) ~ /로고|아이콘|logo|icon/ {n++; next} {print} END{print n+0 > "/dev/stderr"}' "$CKF" > "$W/ck-n7" 2> "$W/ck-n7n" || die 'awk: 사본'
    ckneg 사 logo "$W/ck-n7" "$(cat "$W/ck-n7n")" 0 "$ckm" '콘솔 절(카카오)에서 로고·아이콘 행을 지운'
    if [ "$ckm" != draft ]; then
        cknth "$W/ck-n8" '$3=" 읽기 전 "'
        ckneg 바 pend "$W/ck-n8" 1 1 "$ckm" '「지금 등록된 값」 칸 하나를 「읽기 전」으로 되돌린'
        # U9: 결정 목록 표 행의 상태 칸, 풀이의 결정 줄, ROADMAP External Gates 행
        ckd=$(LC_ALL=C awk -F'|' 'index($0,"| U9 |")==1 {n++; c=$(NF-1); sub(/^ +/,"",c); if (index(c,"결정됨 (")==1 && index($0,"Phase 10 D-07")) m++} END{printf "%d %d", n, m}' "$CKD") || die 'awk: 결정 목록'
        [ "$ckd" = '1 1' ] || bad "결정 목록 U9 행의 상태 칸이 「결정됨 (」·Phase 10 D-07이 아니다 (${ckd})"
        count -F 'Phase 10 D-07' "$CKD"; [ "$N" -ge 2 ] || bad "결정 목록에 Phase 10 D-07이 ${N}곳이다 (기대 둘 이상: U9 행과 결정 줄)"
        ckr=$(LC_ALL=C awk -F'|' '/^## External Gates/{f=1;next} f&&/^## /{f=0} f && index($0,"| U9 ")==1 {n++; c=$(NF-1); gsub(/^ +| +$/,"",c); if (index($0,"Phase 10 D-07") && c=="없음 (결정됨)") m++} END{printf "%d %d", n, m}' "$CKR") || die 'awk: ROADMAP'
        [ "$ckr" = '1 1' ] || bad "ROADMAP External Gates의 U9 행이 Phase 10 D-07과 「없음 (결정됨)」으로 닫힌 행 하나가 아니다 (${ckr})"
    fi
    # 체크리스트 커밋의 꼴 (CHECKLIST_SHA가 있을 때)
    cksha=$(ev CHECKLIST_SHA)
    if [ -n "$cksha" ]; then
        { [ "${#cksha}" = 40 ] && git cat-file -e "${cksha}^{commit}" 2> /dev/null; } || die 'EVIDENCE의 CHECKLIST_SHA가 커밋의 전체 해시가 아니다'
        eq "체크리스트 커밋이 바꾼 파일: $(files "$cksha")" "$(files "$cksha")" "$CKFILES"
        case "$(git log -1 --format=%s "$cksha")" in docs:*) ;; *) bad '체크리스트 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$cksha"
        # 작업 트리의 체크리스트는 CHECKLIST_SHA의 것과 ### Apple 절 밖에서 바이트까지 같다 (10-04가 Apple 절만 고친다. 오케스트레이터 결정)
        git show "${cksha}:${CKF}" > "$W/ck-c0" || die 'git show CHECKLIST_SHA 체크리스트'
        ckapple "$W/ck-c0" "$W/ck-c0x"; ckapple "$CKF" "$W/ck-c1x"
        same '작업 트리의 체크리스트가 CHECKLIST_SHA와 ### Apple 절 밖에서 다르다' "$W/ck-c0x" "$W/ck-c1x"
        # 음성 대조: Apple 절 밖의 한 줄(카카오 대조표 첫 행)만 바꾼 작업 트리 사본은 이 비교에서 다르다
        cknth "$W/ck-n9" '$5=" 음성 대조 "'; lcone "$CKF" "$W/ck-n9" 1 1; ckapple "$W/ck-n9" "$W/ck-n9x"
        cmp -s "$W/ck-c0x" "$W/ck-n9x"; rc=$?
        case "$rc" in 1) printf 'OK 음성 대조: Apple 절 밖의 한 줄을 바꾼 사본은 CHECKLIST_SHA 고정에서 다르다\n' ;; 0) bad '음성 대조: Apple 절 밖의 한 줄을 바꾼 사본이 CHECKLIST_SHA 고정을 통과했다' ;; *) die "cmp 종료 코드 ${rc}" ;; esac
        ckrl=$(ev RELAY_SHA)
        if [ -n "$ckrl" ]; then
            { [ "${#ckrl}" = 40 ] && git cat-file -e "${ckrl}^{commit}" 2> /dev/null; } || die 'EVIDENCE의 RELAY_SHA가 커밋의 전체 해시가 아니다'
            git diff --quiet "$ckrl" -- "$CKF"; rc=$?; case "$rc" in 0) ;; 1) bad '작업 트리의 체크리스트가 RELAY_SHA와 다르다' ;; *) die "git diff 종료 코드 ${rc}" ;; esac
        fi
        CKR12=${cksha:0:12}
    elif [ "$ckm" = draft ]; then CKR12=draft; else CKR12=uncommitted; fi; }
# ── 10-04 ── Apple 릴레이(relay). 임시 파일 이름은 rl-로, 변수는 rl로 시작한다
RLDOM=runningpencil.com; RLDD=data-deletion/index.html; RLHEAD='## 10-04 Apple 릴레이'
RLHDR='^[[:space:]>*`-]*(received|authentication-results|dkim-signature|return-path):'   # 메일 머리 원문의 줄 머리 (줄을 소문자로 맞춰 본다)
RLEMS='| Sign in with Apple for Email Communication — Email Sources'   # 체크리스트 Apple 절 Email Sources 행(도메인·주소 둘)의 머리
# rldig <이름> <유형> <출력>: dig 출력은 임시 파일에만 쓰고 찍지 않는다(DKIM 공개키 값이 든다). 종료 코드가 0이 아니면 도구 오류
rldig() { dig +short +time=5 +tries=2 "$1" "$2" > "$3"; rc=$?; [ "$rc" -eq 0 ] || die "dig 종료 코드 ${rc}: ${1} ${2}"; }
# relaydns: dig 넷. 값은 찍지 않고 줄 수와 있음 여부만 찍는다
relaydns() {
    command -v dig > /dev/null || die 'dig가 없다'
    rle=$ERR
    rldig "$RLDOM" TXT "$W/rl-txt"
    rls=$(LC_ALL=C awk 'index($0,"\"v=spf1")==1 {n++; if (index($0,"include:_spf.google.com")) m++} END{printf "%d %d", n, m}' "$W/rl-txt") || die 'awk: SPF'
    [ "$rls" = '1 1' ] || bad "${RLDOM} TXT의 v=spf1 줄이 Google 포함과 함께 하나가 아니다 (v=spf1 줄·Google 포함 줄 ${rls})"
    rldig "google._domainkey.${RLDOM}" TXT "$W/rl-dk"
    rlk=$(LC_ALL=C awk 'NF{n++} NR==1 && index($0,"\"v=DKIM1")==1 {f=1} END{printf "%d %d", n, f}' "$W/rl-dk") || die 'awk: DKIM'
    read -r rlkn rlkf <<< "$rlk"
    { [ "$rlkn" -ge 1 ] && [ "$rlkf" -eq 1 ]; } || bad "google._domainkey.${RLDOM} TXT가 비었거나 첫 줄이 v=DKIM1로 시작하지 않는다 (줄 ${rlkn})"
    rldig "$RLDOM" MX "$W/rl-mx"
    rlm=$(LC_ALL=C awk 'NF{n++; if ($0 ~ /(^| )smtp[.]google[.]com[.]$/) m++} END{printf "%d %d", n, m}' "$W/rl-mx") || die 'awk: MX'
    [ "$rlm" = '1 1' ] || bad "${RLDOM} MX가 smtp.google.com.으로 끝나는 한 줄이 아니다 (줄·맞는 줄 ${rlm})"
    rldig "_dmarc.${RLDOM}" TXT "$W/rl-dm"; rld=$(LC_ALL=C awk 'NF{n++} END{print n+0}' "$W/rl-dm") || die 'awk: DMARC'
    [ "$ERR" -eq "$rle" ] && printf 'OK dig: %s TXT의 v=spf1 줄 1개(include:_spf.google.com 있음), google._domainkey DKIM 레코드 있음(첫 줄 v=DKIM1, 값은 찍지 않음), MX 1줄(smtp.google.com.)\n' "$RLDOM"
    printf 'OK _dmarc.%s TXT %s줄 (D-12 기록용, 판정하지 않음)\n' "$RLDOM" "$rld"; }
# rlbad: rljudge의 실패. 음성 대조(RLQ=1)에서는 bad를 부르지 않고 RLE만 센다
rlbad() { RLE=$((RLE + 1)); if [ "$RLQ" = 1 ]; then printf '  (음성 사본에서 잡음) %s\n' "$*"; else bad "$*"; fi; }
# rl9 <절차서> <출력>: 작업 13의 9번 블록(「9. 」로 시작하는 줄부터 「10. 」로 시작하는 줄 앞까지)
rl9() { LC_ALL=C awk '/^## 작업 13/{f=1;next} /^## 작업 14/{f=0} f && /^9[.] /{b=1} f && /^10[.] /{b=0} f && b' "$1" > "$2" || die 'awk: 9번'; }
# rlin <값> <허용 값…>: 값이 허용 값 가운데 하나이면 0
rlin() { rlv=$1; shift; for rlx in "$@"; do [ "$rlv" = "$rlx" ] && return 0; done; return 1; }
# rljudge <EVIDENCE> <절차서>: RELAY_* 값의 꼴(값은 찍지 않음), 9번 두 갈래(기준은 rl-90), 작업 13 단계 17개. 실패는 rlbad로, 실패 수는 RLE에 남는다
rljudge() { RLE=0; rlev0=$EVI; EVI=$1
    rlR=$(ev RELAY_RESULT); rlDt=$(ev RELAY_DATE); rlSo=$(ev RELAY_SOURCES); rlSm=$(ev RELAY_SPF_MARK); rlCl=$(ev RELAY_CLEANUP)
    rlRp=$(ev RELAY_RETURN_PATH); rlSp=$(ev RELAY_SPF); rlDk=$(ev RELAY_DKIM); rlDd=$(ev RELAY_DKIM_D)
    EVI=$rlev0
    case "$rlDt" in 20[0-9][0-9]-[01][0-9]-[0-3][0-9]) ;; *) rlbad 'RELAY_DATE가 YYYY-MM-DD 꼴이 아니다' ;; esac
    [ "$rlSo" = domain+address ] || rlbad 'RELAY_SOURCES가 domain+address가 아니다'
    [ -n "$rlSm" ] || rlbad 'RELAY_SPF_MARK가 비었다'
    rlin "$rlR" pass spam bounce none || rlbad 'RELAY_RESULT가 pass·spam·bounce·none 가운데 하나가 아니다'
    rlin "$rlRp" "$RLDOM" other || rlbad 'RELAY_RETURN_PATH가 runningpencil.com·other 가운데 하나가 아니다'
    rlin "$rlSp" pass fail softfail neutral none || rlbad 'RELAY_SPF가 pass·fail·softfail·neutral·none 가운데 하나가 아니다'
    rlin "$rlDk" pass fail none || rlbad 'RELAY_DKIM이 pass·fail·none 가운데 하나가 아니다'
    rlin "$rlDd" "$RLDOM" other none || rlbad 'RELAY_DKIM_D가 runningpencil.com·other·none 가운데 하나가 아니다'
    if [ "$rlDk" = none ] || [ "$rlDd" = none ]; then [ "$rlDk" = "$rlDd" ] || rlbad 'RELAY_DKIM과 RELAY_DKIM_D 가운데 하나만 none이다'; fi
    [ "$rlCl" = app-withdrawal ] || rlbad 'RELAY_CLEANUP이 app-withdrawal이 아니다'
    # 9번 두 갈래 (D-11): pass이면 바뀌었고 다섯 글자가 있다, 아니면 PHASE_BASE와 바이트까지 같다
    rl9 "$2" "$W/rl-91"; [ -s "$W/rl-91" ] || rlbad '작업 13의 9번 블록이 없다'
    cmp -s "$W/rl-90" "$W/rl-91"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}"
    if [ "$rlR" = pass ]; then
        [ "$rc" -eq 1 ] || rlbad '9번이 PHASE_BASE와 같다 (RELAY_RESULT=pass이면 바뀌어야 한다)'
        for rlw in 'Phase 10 D-11' privaterelay.appleid.com private.icloud.com '확인 메일을 먼저' "${rlDt:-RELAY_DATE 없음}"; do
            LC_ALL=C grep -q -F -- "$rlw" "$W/rl-91"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
            [ "$rc" -eq 0 ] || rlbad "9번에 「${rlw}」가 없다"
        done
    else [ "$rc" -eq 0 ] || rlbad '9번이 PHASE_BASE와 다르다 (RELAY_RESULT가 pass가 아니면 그대로여야 한다)'; fi
    blstep "$2" "$W/rl-st"; rln=$(awk 'END{print NR}' "$W/rl-st"); [ "$rln" -eq 17 ] || rlbad "작업 13의 번호 붙은 단계가 ${rln}개다 (기대 17)"; }
relay() {
    relaydns
    if [ "$1" = dns ]; then RLR=dns; return 0; fi
    rlB=$(ev PHASE_BASE); [ "${#rlB}" = 40 ] || die 'EVIDENCE에 PHASE_BASE가 없다'
    for rlx in "$BLU" "$CKF" "$RLDD"; do [ -f "$rlx" ] || die "없다: ${rlx}"; done
    git show "${rlB}:${BLU}" > "$W/rl-u0" || die "git show PHASE_BASE:${BLU}"
    rl9 "$W/rl-u0" "$W/rl-90"; [ -s "$W/rl-90" ] || die 'PHASE_BASE 절차서에 작업 13의 9번 블록이 없다'
    RLQ=0; rljudge "$EVI" "$BLU"
    rlres=$(ev RELAY_RESULT)
    [ "$RLE" -eq 0 ] && printf 'OK RELAY_* 값 꼴, 9번 두 갈래(RELAY_RESULT %s), 작업 13 단계 17개\n' "$rlres"
    # ## 10-04 절: SHAPE와 메일 머리 원문 꼴의 줄이 없다
    rle=$ERR
    LC_ALL=C awk -v h="$RLHEAD" '$0==h{f=1;print;next} f&&/^## /{exit} f' "$EVI" > "$W/rl-sec" || die 'awk: EVIDENCE 절'
    [ -s "$W/rl-sec" ] || bad "EVIDENCE에 「${RLHEAD}」 절이 없다"
    N=$(LC_ALL=C awk -v re="$SHAPE" '$0 ~ re {n++} END{print n+0}' "$W/rl-sec") || die 'awk: SHAPE'
    [ "$N" -eq 0 ] || bad "EVIDENCE ## 10-04 절에 SHAPE에 맞는 줄 ${N}개"
    N=$(LC_ALL=C awk -v re="$RLHDR" 'tolower($0) ~ re {n++} END{print n+0}' "$W/rl-sec") || die 'awk: 머리 원문'
    [ "$N" -eq 0 ] || bad "EVIDENCE ## 10-04 절에 메일 머리 원문 꼴의 줄 ${N}개"
    # 삭제 안내는 PHASE_BASE와 작업 트리에서 같다 (D-11)
    git diff --quiet "$rlB" -- "$RLDD"; rc=$?
    case "$rc" in 0) ;; 1) bad "${RLDD}가 PHASE_BASE와 다르다 (D-11)" ;; *) die "git diff 종료 코드 ${rc}" ;; esac
    # 체크리스트 Apple 절의 Email Sources 행 둘(도메인·주소), 마지막 칸이 모두 「같음」
    rlc=$(LC_ALL=C awk -F'|' -v p="$RLEMS" '$0=="### Apple"{s=1;next} s&&/^##/{s=0} s && index($0,p)==1 {n++; c=$(NF-1); gsub(/^ +| +$/,"",c); if (c=="같음") m++} END{printf "%d %d", n, m}' "$CKF") || die 'awk: 체크리스트 Apple 절'
    [ "$rlc" = '2 2' ] || bad "체크리스트 Apple 절의 Email Sources 행이 둘이고 마지막 칸이 모두 「같음」이 아니다 (행·같음 ${rlc})"
    [ "$ERR" -eq "$rle" ] && printf 'OK ## 10-04 절에 SHAPE·메일 머리 원문 없음, 삭제 안내 그대로, 체크리스트 Email Sources 두 행 「같음」\n'
    # 릴레이 결과 커밋의 꼴 (RELAY_SHA가 있을 때)
    rlsha=$(ev RELAY_SHA)
    if [ -n "$rlsha" ]; then
        { [ "${#rlsha}" = 40 ] && git cat-file -e "${rlsha}^{commit}" 2> /dev/null; } || die 'EVIDENCE의 RELAY_SHA가 커밋의 전체 해시가 아니다'
        if [ "$rlres" = pass ]; then rlf=$(printf '%s\n' "$CKF" "$BLU" | LC_ALL=C sort | paste -s -d ' ' -); else rlf=$CKF; fi
        eq "릴레이 결과 커밋이 바꾼 파일: $(files "$rlsha")" "$(files "$rlsha")" "$rlf"
        case "$(git log -1 --format=%s "$rlsha")" in docs:*) ;; *) bad '릴레이 결과 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$rlsha"
        RLR=${rlsha:0:12}
    else RLR=uncommitted; fi
    # 음성 대조 둘 (통과일 때만): EVIDENCE 사본 끝에 한 줄을 더하면 9번이 바뀐 상태에서 실패한다
    if [ "$rlres" = pass ]; then
        for rlneg in RELAY_RESULT=bounce RELAY_SOURCES=domain; do
            cp "$EVI" "$W/rl-ev" || die 'cp: EVIDENCE 사본'; printf '%s\n' "$rlneg" >> "$W/rl-ev" || die 'EVIDENCE 사본 쓰기'
            lcone "$EVI" "$W/rl-ev" 0 1
            RLQ=1; rljudge "$W/rl-ev" "$BLU"; RLQ=0
            if [ "$RLE" -ge 1 ]; then printf 'OK 음성 대조: EVIDENCE 사본에 %s를 더하면 %s건으로 실패한다\n' "$rlneg" "$RLE"; else bad "음성 대조: ${rlneg}를 더한 EVIDENCE 사본이 통과했다"; fi
        done
    fi; }
# ── 10-05 ── 푸시 전 점검(same·final)과 라이브(live). 임시 파일 이름은 sm-·fn-·lv5-로, 변수는 sm·fn·lv5로 시작한다
FNALLOW=(.claude/CLAUDE.md CLAUDE.md README.md scripts/check-live.sh scripts/check-site.sh)   # PUSH_BASE..sha에서 .planning/ 밖에 바뀌어도 되는 다섯 파일
FNMUST=(scripts/check-live.sh CLAUDE.md .claude/CLAUDE.md)   # 그 가운데 반드시 바뀐 셋
FNREC=(TOOL_SHA DOCS_SHA INVENTORY_SHA BASELINE_SHA CHECKLIST_SHA RELAY_SHA)   # PUSH_BASE..sha 안에 있고 trailer가 한 줄이어야 하는 기록 커밋
FNTRL='Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>'
FNOPEN='## 지금 열린 심사'   # 체크리스트의 열린 심사 절 (D-14·D-26)
FNPOL='/^## 이번 마일스톤 방침/{f=1;next} f&&(/^## /||/^<!-- GSD/){exit} f'   # 두 CLAUDE.md의 방침 구간
# fnhas <줄> <파일>: 파일에 그 줄과 똑같은 줄이 있으면 0, 없으면 1. grep 오류는 도구 오류
fnhas() { LC_ALL=C grep -q -x -F -- "$1" "$2"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; return "$rc"; }
# smcmp <기준 폴더> <대상 폴더> <출력>: 임시 폴더 안에서 상대 이름으로 diff -rq를 돌려 다른 파일 이름만 출력에 쓴다(본문과 임시 폴더 경로는 쓰지 않는다). 다른 파일 수를 N에 넣는다
smcmp() { (cd "$W" && diff -rq "$1" "$2") > "$W/sm-raw"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    LC_ALL=C sed -e "s#^Files $1/\\(.*\\) and $2/.* differ\$#다름 \\1#" -e "s#^Only in \\([^:]*\\): #한쪽에만 \\1/#" "$W/sm-raw" > "$3" || die sed
    N=$(awk 'END{print NR}' "$3") || die 'awk: smcmp'; }
# samemode <대상> <기준>: 두 커밋을 git archive로 꺼내 production 빌드하고 두 출력 폴더의 파일 목록과 바이트가 모두 같은지 본다(D-14).
#   음성 대조: 대상 출력 사본의 index.html 끝에 한 줄을 더하면, 같은 비교(기준 대 사본)가 index.html 하나만 다르다고 낸다
samemode() {
    smK=$(git rev-parse --verify --quiet "${1}^{commit}") || die "대상 커밋을 찾지 못했다: ${1}"
    smB=$(git rev-parse --verify --quiet "${2}^{commit}") || die "기준 커밋을 찾지 못했다: ${2}"
    rm -rf "$W/sm-ks" "$W/sm-k" "$W/sm-bs" "$W/sm-b" "$W/sm-n" || die 'rm: sm'
    unpack "$smK" "$W/sm-ks"; build "$W/sm-ks" "$W/sm-k"; unpack "$smB" "$W/sm-bs"; build "$W/sm-bs" "$W/sm-b"
    smn=$(find "$W/sm-k" -type f | awk 'END{print NR}') || die 'find: 대상 출력'
    [ "$smn" -ge 1 ] && [ -f "$W/sm-k/index.html" ] || die '대상 출력이 비었거나 index.html이 없다'
    sme=$ERR
    smcmp sm-b sm-k "$W/sm-d"
    if [ "$N" -ne 0 ]; then bad "출력이 다르다: 파일 ${N}개 (대상 ${smK:0:12}, 기준 ${smB:0:12})"; head -n 50 "$W/sm-d"; fi
    cp -R "$W/sm-k" "$W/sm-n" || die '복사: sm-n'; printf '<!-- same 음성 대조 -->\n' >> "$W/sm-n/index.html" || die '쓰기: sm-n'
    smcmp sm-b sm-n "$W/sm-nd"; smnn=$N
    if [ "$smnn" -eq 1 ] && fnhas '다름 index.html' "$W/sm-nd"; then printf 'OK 음성 대조: 대상 출력 사본의 index.html 끝에 한 줄을 더하면 파일 1개(index.html)가 다르다\n'
    else bad "음성 대조: index.html 끝에 한 줄을 더한 사본이 index.html 하나만 다르다고 나오지 않았다 (다른 파일 ${smnn}개)"; fi
    [ "$ERR" -eq "$sme" ] && printf 'OK 출력 동일: 파일 %s개 (대상 %s, 기준 %s)\n' "$smn" "${smK:0:12}" "${smB:0:12}"; }
# fnprev <모드> [하위 모드]: 앞 모드를 따로 된 프로세스로 다시 돈다. 0이면 RESULT 줄을 찍고, 1이면 FAIL·ERROR 줄과 함께 실패로 세고, 그 밖은 도구 오류
fnprev() {
    bash "${PH}/10-verify.sh" "$@" > "$W/fn-p" 2>&1; rc=$?
    fnr=$(awk '/^RESULT /{r=$0} END{print r}' "$W/fn-p") || die 'awk: fnprev'
    case "$rc" in
        0) case "$fnr" in "RESULT pass ${1} "*) printf '앞 모드 %s\n' "$fnr" ;; *) bad "앞 모드 $*: 종료 코드 0인데 RESULT pass 줄이 없다" ;; esac ;;
        1) LC_ALL=C awk '/^(FAIL|ERROR) /' "$W/fn-p"; bad "앞 모드 $*: ${fnr:-RESULT 줄 없음}" ;;
        *) LC_ALL=C awk '/^(FAIL|ERROR) /' "$W/fn-p" >&2; die "앞 모드 $*: 종료 코드 ${rc}" ;;
    esac; }
# fnopen <체크리스트>: 「지금 열린 심사」 절 표의 데이터 행(머리 행과 구분 줄 다음 행) 수를 N에 넣는다. 표가 없으면 3
fnopen() { N=$(LC_ALL=C awk -v h="$FNOPEN" '$0==h{f=1;next} f&&/^## /{exit} f&&/^[|]/{if (!hd) {hd=1; next} if (!sep && $0 ~ /^[|][- :|]+$/) {sep=1; next} if (sep) n++}
    END{if (!hd || !sep) exit 3; print n+0}' "$1"); rc=$?; [ "$rc" -eq 0 ] || [ "$rc" -eq 3 ] || die "awk 종료 코드 ${rc}: fnopen"; return "$rc"; }
finalmode() { # finalmode <sha>: 푸시 후보 fnS. 범위와 출력 비교는 언제나 PUSH_BASE(fnB) 기준이다
    fnS=$(git rev-parse --verify --quiet "${1}^{commit}") || die "푸시 후보 커밋을 찾지 못했다: ${1}"
    fnB=$(ev PUSH_BASE); { [ "${#fnB}" = 40 ] && git cat-file -e "${fnB}^{commit}" 2> /dev/null; } || die 'EVIDENCE에 PUSH_BASE가 없다'
    fnfx=$(awk 'END{print NR}' "$W/fx") && fnfn=$(awk '{n=$2; sub(/.*\//,"",n); printf "%s%s", (NR>1?" ":""), n}' "$W/fxn") || die 'awk: 고정 예외'   # leaks가 남긴 고정 예외(공통 규칙 9)
    # 원격 main은 푸시 전에는 PUSH_BASE, 푸시 뒤에는 sha. PUSH_BASE는 sha의 조상, sha는 HEAD이거나 HEAD의 조상
    if [ "$R" = "$fnB" ]; then printf 'OK 원격 main: 푸시 전 (PUSH_BASE %s)\n' "${fnB:0:12}"; elif [ "$R" = "$fnS" ]; then printf 'OK 원격 main: 푸시 뒤 (sha %s)\n' "${fnS:0:12}"; else bad "원격 main ${R:0:12}이 PUSH_BASE도 sha도 아니다"; fi
    if [ "$fnB" != "$fnS" ] && git merge-base --is-ancestor "$fnB" "$fnS" 2> /dev/null; then :; else bad 'PUSH_BASE가 sha의 조상이 아니다'; fi
    git merge-base --is-ancestor "$fnS" HEAD 2> /dev/null || bad 'sha가 HEAD도 HEAD의 조상도 아니다'
    # sha 뒤 커밋과 커밋하지 않은 변경·새 파일은 .planning/ 안에만 있다
    git -c core.quotepath=off log --no-renames --format= --name-only "${fnS}..HEAD" > "$W/fn-after" || die 'sha 뒤 커밋 목록'
    git -c core.quotepath=off status --porcelain --no-renames --untracked-files=all > "$W/fn-st" || die 'git status'
    cut -c4- "$W/fn-st" >> "$W/fn-after" || die 'cut: fn-st'
    LC_ALL=C awk 'NF && index($0, ".planning/") != 1' "$W/fn-after" > "$W/fn-out" || die 'awk: fn-after'
    N=$(awk 'END{print NR}' "$W/fn-out"); if [ "$N" -ne 0 ]; then bad "sha 뒤 커밋이나 커밋하지 않은 변경이 .planning/ 밖에 있다 (${N}개)"; sed 's/^/  /' "$W/fn-out"; fi
    # PUSH_BASE..sha에서 .planning/ 밖에 바뀐 파일: 두 커밋의 차이로 판정하고, 커밋마다 모은 목록에만 있는 파일은 적기만 한다
    git -c core.quotepath=off diff --no-renames --name-only "$fnB" "$fnS" -- . ':(exclude).planning' > "$W/fn-net0" || die 'git diff PUSH_BASE sha'
    git -c core.quotepath=off log --no-renames --format= --name-only "${fnB}..${fnS}" -- . ':(exclude).planning' > "$W/fn-uni0" || die 'git log PUSH_BASE..sha'
    LC_ALL=C awk 'NF' "$W/fn-net0" | LC_ALL=C sort -u > "$W/fn-net" && LC_ALL=C awk 'NF' "$W/fn-uni0" | LC_ALL=C sort -u > "$W/fn-uni" || die 'sort: 바뀐 파일'
    fne=$ERR
    while IFS= read -r fnf; do rlin "$fnf" "${FNALLOW[@]}" || bad ".planning/ 밖에서 허용 목록 밖 파일이 바뀌었다: ${fnf}"; done < "$W/fn-net"
    for fnf in "${FNMUST[@]}"; do fnhas "$fnf" "$W/fn-net" || bad ".planning/ 밖에서 바뀌어야 할 ${fnf}가 바뀌지 않았다"; done
    LC_ALL=C comm -13 "$W/fn-net" "$W/fn-uni" > "$W/fn-extra" || die 'comm: 바뀐 파일'
    while IFS= read -r fnf; do printf 'NOTE 커밋마다 모은 목록에만 있는 파일(두 커밋 차이에는 없음): %s\n' "$fnf"; done < "$W/fn-extra"
    [ "$ERR" -eq "$fne" ] && printf 'OK .planning/ 밖에서 바뀐 파일 %s개: %s\n' "$(awk 'END{print NR}' "$W/fn-net")" "$(paste -s -d ' ' "$W/fn-net")"
    # .githooks/pre-push는 그대로이고, sha의 scripts/check-live.sh는 TOOL_SHA의 것과 같다
    git diff --quiet "$fnB" "$fnS" -- .githooks/pre-push; rc=$?
    case "$rc" in 0) ;; 1) bad '.githooks/pre-push가 PUSH_BASE와 sha에서 다르다' ;; *) die "git diff 종료 코드 ${rc}" ;; esac
    fnT=$(ev TOOL_SHA); { [ "${#fnT}" = 40 ] && git cat-file -e "${fnT}^{commit}" 2> /dev/null; } || die 'EVIDENCE의 TOOL_SHA가 커밋의 전체 해시가 아니다'
    fn1=$(git rev-parse --verify --quiet "${fnS}:scripts/check-live.sh"); fn0=$(git rev-parse --verify --quiet "${fnT}:scripts/check-live.sh")
    { [ -n "$fn1" ] && [ "$fn1" = "$fn0" ]; } && printf 'OK .githooks/pre-push 그대로, sha의 scripts/check-live.sh가 TOOL_SHA(%s)의 것과 같다\n' "${fnT:0:12}" || bad 'sha의 scripts/check-live.sh가 TOOL_SHA의 것과 다르다'
    # 기록 커밋 여섯은 PUSH_BASE..sha 안에 있고 trailer가 한 줄이다. 푸시 후보(이 계획의 기록 커밋)도 같다. 그 밖의 커밋은 trailer가 없으면 적기만 한다
    git rev-list --reverse "${fnB}..${fnS}" > "$W/fn-revs" || die rev-list
    fnrec=" ${fnS} "; fne=$ERR
    for fnk in "${FNREC[@]}"; do
        fnx=$(ev "$fnk"); { [ "${#fnx}" = 40 ] && git cat-file -e "${fnx}^{commit}" 2> /dev/null; } || { bad "EVIDENCE의 ${fnk}가 커밋의 전체 해시가 아니다"; continue; }
        fnhas "$fnx" "$W/fn-revs" || { bad "${fnk} ${fnx:0:12}이(가) PUSH_BASE..sha 안에 없다"; continue; }
        trailer "$fnx"; fnrec="${fnrec}${fnx} "
    done
    trailer "$fnS"
    fnu=0
    while IFS= read -r fnc; do
        case "$fnrec" in *" ${fnc} "*) continue ;; esac
        git log -1 --format=%B "$fnc" > "$W/fn-m" || die log; count -xF "$FNTRL" "$W/fn-m"
        [ "$N" = 1 ] || { printf 'NOTE trailer 없음: %s %s\n' "${fnc:0:7}" "$(git log -1 --format=%s "$fnc")"; fnu=$((fnu + 1)); }
    done < "$W/fn-revs"
    [ "$ERR" -eq "$fne" ] && printf 'OK 기록 커밋 %s개와 푸시 후보가 범위 안에 있고 trailer가 한 줄이다 (trailer 없는 다른 커밋 %s개)\n' "${#FNREC[@]}" "$fnu"
    # 출력 동일 (D-14)
    samemode "$fnS" "$fnB"
    # 앞 모드 일곱을 다시 돈다
    fnprev livecheck; fnprev paths; fnprev docs commit; fnprev inventory; fnprev baseline; fnprev checklist; fnprev relay
    # 두 CLAUDE.md의 방침 구간이 가리키는 체크리스트가 sha에 있고, 「지금 열린 심사」 표에 데이터 행이 없다 (D-26: 첫 제출보다 먼저 푸시)
    fne=$ERR
    for fnx in CLAUDE.md .claude/CLAUDE.md; do
        git show "${fnS}:${fnx}" > "$W/fn-cm" || die "git show sha:${fnx}"
        LC_ALL=C awk "$FNPOL" "$W/fn-cm" > "$W/fn-pol" || die 'awk: 방침 구간'
        count -F "$CKF" "$W/fn-pol"; [ "$N" -ge 1 ] || bad "sha의 ${fnx} 방침 구간이 ${CKF}를 가리키지 않는다"
    done
    git show "${fnS}:${CKF}" > "$W/fn-ck" 2> /dev/null || { bad "sha에 ${CKF}가 없다"; : > "$W/fn-ck"; }
    if fnopen "$W/fn-ck"; then [ "$N" -eq 0 ] || bad "체크리스트 「지금 열린 심사」 표에 데이터 행 ${N}개 (열린 심사가 있으면 푸시하지 않는다, D-14·D-26)"
    else bad '체크리스트 「지금 열린 심사」 절에 표(머리 행과 구분 줄)가 없다'; fi
    # 음성 대조: 표 구분 줄 아래에 데이터 행 하나를 더한 사본은 1행으로 센다
    LC_ALL=C awk -v h="$FNOPEN" '$0==h{f=1} f && !d && /^[|][- :|]+$/ {print; print "| 음성 대조 | 음성 대조 | 2026-12-06 | 대기 | |"; d=1; next} {print}' "$W/fn-ck" > "$W/fn-ckn" || die 'awk: 음성 사본'
    lcone "$W/fn-ck" "$W/fn-ckn" 0 1
    if fnopen "$W/fn-ckn" && [ "$N" -eq 1 ]; then :; else bad '음성 대조: 데이터 행 하나를 더한 사본을 1행으로 세지 못했다'; fi
    [ "$ERR" -eq "$fne" ] && printf 'OK 두 CLAUDE.md 방침 구간이 가리키는 체크리스트가 sha에 있고 「지금 열린 심사」 표에 데이터 행 0개 (음성 대조: 한 행을 더한 사본은 1행)\n'
    # scripts/check-site.sh <sha>
    bash scripts/check-site.sh "$fnS" > "$W/fn-cs" 2>&1; rc=$?
    if [ "$rc" -eq 0 ]; then printf 'OK %s\n' "$(tail -n 1 "$W/fn-cs")"; else tail -n 20 "$W/fn-cs"; bad "scripts/check-site.sh ${fnS:0:12} 실패 (종료 코드 ${rc})"; fi
    # 공개될 커밋과 고정 예외
    fncnt=$(git rev-list --count "${fnB}..${fnS}") || die 'rev-list --count'
    printf '공개될 커밋 %s개 (PUSH_BASE %s..sha %s)\n' "$fncnt" "${fnB:0:12}" "${fnS:0:12}"
    git log --format='%h %s' "${fnB}..${fnS}" || die 'git log'
    printf '고정 예외 %s줄 (%s): 공통 규칙 9, 뺀 줄의 값은 원격 main의 _data 밖 추적 파일에 이미 있다\n' "$fnfx" "$fnfn"; }
livemode() { # livemode <sha>: 푸시한 커밋. 푸시한 뒤에만 돌린다. check-live의 종료 코드를 그대로 쓰고(3은 빌드 대기 시간 초과), 통과하면 paths를 다시 돈다
    lv5S=$(git rev-parse --verify --quiet "${1}^{commit}") || die "푸시한 커밋을 찾지 못했다: ${1}"
    if [ "$R" != "$lv5S" ]; then bad "원격 main ${R:0:12}이 ${lv5S:0:12}가 아니다"; return 0; fi
    bash scripts/check-live.sh "$lv5S" > "$W/lv5-o" 2> "$W/lv5-e"; rc=$?
    case "$rc" in
        0) ;;
        1) cat "$W/lv5-e"; bad 'scripts/check-live.sh 실패 (종료 코드 1)'; return 0 ;;
        3) cat "$W/lv5-e"; printf 'RESULT fail live 시간 초과\n'; exit 3 ;;
        *) cat "$W/lv5-e" >&2; die "scripts/check-live.sh 종료 코드 ${rc}" ;;
    esac
    paths
    LC_ALL=C grep '^check-live: 통과 ' "$W/lv5-o"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; [ "$rc" -eq 0 ] || bad 'check-live 통과 줄이 없다'; }
usage() { printf '사용법: 10-verify.sh leaks | livecheck | paths | docs [draft|commit] [sha] | inventory | baseline | checklist [draft] | relay [dns] | same [대상] [기준] | final [sha] | live [sha]\n' >&2; exit 2; }
MODE=${1:-}; SUB=${2:-}; SHA=${3:-}
case "$MODE" in
    leaks|livecheck|paths|inventory|baseline) SHA=HEAD ;;
    checklist) case "$SUB" in ''|draft) ;; *) usage ;; esac ;;
    relay) case "$SUB" in ''|dns) ;; *) usage ;; esac ;;
    same) ;;
    final|live) [ -z "$SHA" ] || usage ;;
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
    leaks) ;;
    livecheck) livecheck; SHA=${R:0:12} ;;
    paths) paths; SHA=$(ev MILESTONE_BASE); SHA=${SHA:0:12} ;;
    docs) docsrun "$SUB" "$SHA" ;;
    inventory) inventory; SHA=$IVR ;;
    baseline) baseline; SHA=$BLS ;;
    checklist) checklist "${SUB:-full}"; SHA=$CKR12 ;;
    relay) relay "${SUB:-full}"; SHA=$RLR ;;
    same) smT=$SUB; [ -n "$smT" ] || smT=$(ev PUSH_SHA); [ -n "$smT" ] || smT=HEAD; samemode "$smT" "${SHA:-$R}"; SHA=${smK:0:12} ;;
    final) fnT=$SUB; [ -n "$fnT" ] || fnT=$(ev PUSH_SHA); [ -n "$fnT" ] || die '푸시 후보를 주거나 EVIDENCE에 PUSH_SHA를 적는다'; finalmode "$fnT"; SHA=$fnS ;;
    live) lv5T=$SUB; [ -n "$lv5T" ] || lv5T=$(ev PUSH_SHA); [ -n "$lv5T" ] || die '푸시한 커밋을 주거나 EVIDENCE에 PUSH_SHA를 적는다'; livemode "$lv5T"; SHA=$lv5S ;;
esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "$SHA"
