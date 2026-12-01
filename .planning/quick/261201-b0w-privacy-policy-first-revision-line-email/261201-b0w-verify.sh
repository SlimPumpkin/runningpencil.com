#!/usr/bin/env bash
# quick 261201-b0w 점검. 저장소와 원격을 바꾸지 않는다. 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   draft: 작업 트리의 원고 세 파일 / final <sha>: 커밋 구성과 428812b 대비 출력 / live <sha>: 라이브와 08-01 시작 조건
# 종료 코드는 0 통과, 1 점검 실패, 2 도구 오류다. 사업자 값은 실행할 때 읽고 개수만 출력한다.
set -u; export LC_ALL=en_US.UTF-8
BASE=428812b7a726571f41b97f7899db8ffefc5c1601    # 개정 전 라이브
LOCAL=1eee8d6e6c77e39ce5ecd4f24165d22819711376   # 이 작업을 시작할 때의 로컬 main
EFF='2026년 12월 1일'; EFF_ISO=2026-12-01; PREV='2026년 11월 30일'
PP=privacy-policy/index.html; AR=privacy-policy/2026-11-30/index.html; DD=data-deletion/index.html
INV=.planning/baseline/DATA-INVENTORY.md; GATE=.planning/phases/08-terms-location-terms/08-01-PLAN.md
DOCS='.claude/CLAUDE.md .planning/PROJECT.md .planning/ROADMAP.md .planning/baseline/URLS.md .planning/codebase/ARCHITECTURE.md .planning/codebase/CONVENTIONS.md .planning/codebase/STACK.md .planning/codebase/STRUCTURE.md .planning/phases/08-terms-location-terms/08-02-PLAN.md .planning/phases/08-terms-location-terms/08-CONTEXT.md .planning/todos/pending/2026-12-01-directions-location-use.md CLAUDE.md'
SITE=(. ':(exclude).planning' ':(exclude)CLAUDE.md' ':(exclude).claude'); ERR=0; I=; K=
bad() { printf 'FAIL %s\n' "$*"; ERR=$((ERR + 1)); }; die() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
eq() { [ "$2" = "$3" ] || bad "$1"; }; same() { cmp -s "$2" "$3" || bad "$1"; }
# 개수를 N에 넣는다. grep 종료 코드 2 이상은 「못 찾음」이 아니라 도구 오류다
count() { N=$(grep -c "$@"); rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; }
# aw <출력> <실패 설명> <awk 인자…>: 3은 기대한 모양이 없다는 뜻이고, 그 밖의 0 아닌 값은 도구 오류다
aw() { o=$1; l=$2; shift 2; awk "$@" > "$o"; rc=$?; case "$rc" in 0) ;; 3) bad "$l"; return 1 ;; *) die "awk 종료 코드 ${rc}: ${l}" ;; esac; }
HERE=$(cd "$(dirname "$0")" && pwd -P) || die '스크립트 경로'
TOP=$(git rev-parse --show-toplevel) && cd "$TOP" || die '저장소 안에서 실행한다'
W=$(mktemp -d "${TMPDIR:-/tmp}/b0w.XXXXXX") || die mktemp; trap 'rm -rf "${W:?}"' EXIT
W=$(cd "$W" && pwd -P) || die '임시 폴더'; export BUNDLE_GEMFILE="${TOP}/Gemfile"
build() { JEKYLL_ENV=production bundle exec jekyll build --safe -s "$1" -d "$2" > "$W/log" 2>&1 || die "빌드 실패: $2"; }
unpack() { mkdir -p "$2"; git archive --format=tar "$1" > "$W/a.tar" && tar -xf "$W/a.tar" -C "$2" || die "git archive $1"; }
files() { git -c core.quotepath=off diff-tree --no-commit-id --name-only -r "$1" | LC_ALL=C sort | paste -s -d ' ' -; }
trailer() { git log -1 --format=%B "$1" > "$W/m" || die log; count -xF 'Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>' "$W/m"; eq "Co-Authored-By ${1:0:12}" "$N" 1; }
only() { # only <이름> <파일 목록> <rev-list 인자…>: 해당 커밋(K)이 하나이고 파일 목록이 같아야 한다
    name=$1; want=$2; shift 2; K=$(git rev-list "$@") || die rev-list
    case "$K" in ''|*[[:space:]]*) bad "${name} 커밋이 하나가 아니다"; K= ;; *) eq "${name} 커밋의 파일 목록" "$(files "$K")" "$want"; trailer "$K" ;; esac; }
body() { aw "$2" "본문 블록 없음: ${2##*/}" '/<div class="rp-doc">/{f=1;next} f&&/^                <\/div>$/{e=1;exit} f{print} END{if(!e)exit 3}' "$1"; }
pick() { aw "$2" "P1~P3 자리를 찾지 못했다: ${2##*/}" '
    function t(x){sub(/^ *<[a-z]+>/,"",x);sub(/<\/[a-z]+>$/,"",x);return x}
    /<section id="/{s=$0;sub(/.*<section id="/,"",s);sub(/".*/,"",s)}
    s=="purpose"&&/<li>기록 중 위치 기록: /{a=t($0);sub(/^기록 중 위치 기록: /,"",a);n++}
    s=="providers"&&r&&/<td>/{if(++r==3){b=t($0);n++;r=0}}
    s=="providers"&&/<td>LINE<\/td>/{r=1}
    s=="location"&&/<li>처리 목적: /{c=t($0);sub(/^처리 목적: /,"",c);n++}
    END{print a;print b;print c;if(n!=3)exit 3}' "$1"; }
gate8() { # 08-01 시작 조건을 글자 그대로 돌린다. 로컬(빌드 결과 폴더 $1)에서는 curl만 그 폴더를 읽게 바꾼다
    git diff --quiet "$LOCAL" HEAD -- "$GATE" || bad '08-01-PLAN.md가 계획 때와 다르다'
    git show "HEAD:${GATE}" > "$W/g" || die 'git show 08-01'
    CMD=$(sed -n '/<precondition>LINE/s/.*알린다: `\(.*\)`<\/precondition>.*/\1/p' "$W/g")
    case "$CMD" in "bash -c 'set -eu; U=https://runningpencil.com/privacy-policy/; "*"'") ;; *) die '08-01 시작 조건을 꺼내지 못했다' ;; esac
    mkdir -p "$W/bin"; P=$PATH
    [ "$1" = live ] || { P="$W/bin:$PATH"; cat > "$W/bin/curl" <<'SHIM'
#!/usr/bin/env bash
for u; do :; done
f="${RP_SITE}/${u#https://runningpencil.com/}index.html"
case "$*" in *http_code*) if [ -f "$f" ]; then printf 200; else printf 404; fi ;; *) cat "$f" ;; esac
SHIM
        chmod +x "$W/bin/curl"; }
    RP_SITE="$1" PATH="$P" bash -c "$CMD"; rc=$?; [ "$rc" -le 1 ] || die "08-01 시작 조건 종료 코드 ${rc}"
    eq '08-01 시작 조건(보관본, 데이터 목록 구간 C, #location)' "$rc" 0; }
judge() { # judge <원본 폴더> <빌드 결과> [커밋]: 428812b의 출력(O)과 비교한다
    S=$1; D=$2; O="$W/old"; unpack "$BASE" "$W/osrc"; build "$W/osrc" "$O"
    LC_ALL=C diff -rq "$O" "$D" > "$W/dq"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    got=$(sed -e "s|^Files ${O}/||" -e 's| and .* differ$||' -e "s|^Only in ${D}/|+|" "$W/dq" | LC_ALL=C sort | paste -s -d ';' -)
    eq "바뀐 출력이 세 파일이 아니다: ${got}" "$got" "+privacy-policy: 2026-11-30;${DD};${PP}"
    eq '바꾸거나 지운 줄이 삭제 안내 두 개, 처리방침 여섯 개가 아니다' "$(git diff --numstat "$BASE" ${3:+"$3"} -- "$DD" "$PP" | cut -f 2 | paste -s -d ' ' -)" '2 6'
    if [ -f "$D/$AR" ] && body "$O/$PP" "$W/b0" && body "$D/$AR" "$W/b1"; then
        printf '                    <p>이 문서는 %s부터 %s 개정 전까지 적용된 이전 버전입니다. 지금 적용되는 내용은 <a href="/privacy-policy/">현행 개인정보처리방침</a>에서 볼 수 있습니다.</p>\n' "$PREV" "$EFF" > "$W/b2"
        cat "$W/b0" >> "$W/b2"
        if cmp -s "$W/b1" "$W/b2"; then printf 'OK 보관본 본문 = 안내 문단 + 428812b 본문 %s바이트\n' "$(wc -c < "$W/b0" | tr -d ' ')"; else bad '보관본 본문이 안내 문단 + 428812b 본문과 다르다'; fi
        count -F -e '{%' -e '{{' "$S/$AR"; eq '보관본 원본에 Liquid가 있다' "$N" 0
        for x in "<title>이전 개인정보처리방침(${PREV} 시행) - 러닝펜슬</title>" '<h1 class="rp-legal-title">개인정보처리방침</h1>' "최종 업데이트: ${PREV}</p>" '<meta name="robots" content="noindex" />'; do
            count -F "$x" "$D/$AR"; eq "보관본에 한 번 있어야 한다: ${x}" "$N" 1; done
    else bad '보관본이 없거나 본문 블록을 찾지 못했다'; fi
    for f in "$PP" "$DD"; do
        count -F 'name="robots"' "$D/$f"; eq "검색 제외가 있다: ${f}" "$N" 0
        count -F "최종 업데이트: ${EFF}</p>" "$D/$f"; eq "최종 업데이트 날짜: ${f}" "$N" 1; done
    H='/<title>|<h1|<h2/{print} /<section id="/{print;n++} END{if(n!=17)exit 3}'
    aw "$W/h0" '428812b의 앵커 17개' "$H" "$O/$PP"; aw "$W/h1" '현행본의 앵커 17개' "$H" "$D/$PP"; same '현행본의 앵커 순서나 제목이 바뀌었다' "$W/h0" "$W/h1"
    for f in "$PP" "$AR" "$DD"; do [ -f "$D/$f" ] || continue
        count '<figure' "$D/$f"; n=$N; count -E '^ *<figure tabindex="0" aria-label="[^"]+">$' "$D/$f"; eq "figure 속성: ${f}" "$N" "$n"; done
    # P1~P3과 P5는 CONTEXT와, P1~P3은 비교 표와도 글자까지 같아야 한다
    aw "$W/c0" 'CONTEXT의 P1, P2, P3, P5를 찾지 못했다' '/^\*\*P[1235][.]/{k=1;next} k&&/^> /{print substr($0,3);k=0;n++} END{if(n!=4)exit 3}' "${HERE}/261201-b0w-CONTEXT.md"
    sed -E 's/\[([^]]*)\]\(([^)]*)\)/<a href="\2">\1<\/a>/g; s/^(기록 중 위치 기록|처리 목적): //' "$W/c0" > "$W/c1"; head -n 3 "$W/c1" > "$W/want"
    pick "$O/$PP" "$W/p0"; pick "$D/$PP" "$W/p1"; same 'P1~P3이 CONTEXT와 다르다' "$W/want" "$W/p1"
    if aw "$W/td" '비교 표의 칸이 아홉 개가 아니다' '/<section id="/{f=/id="history"/} f&&/<td>/{sub(/^ *<td>/,"");sub(/<\/td>$/,"");print;n++} END{if(n!=9)exit 3}' "$D/$PP"; then
        sed -n '2p;5p;8p' "$W/td" > "$W/t0"; same '「변경 전」이 428812b와 다르다' "$W/p0" "$W/t0"
        sed -n '3p;6p;9p' "$W/td" > "$W/t1"; same '「변경 후」가 본문과 다르다' "$W/p1" "$W/t1"
        eq '「항목」의 앵커 링크' "$(sed -n '1p;4p;7p' "$W/td" | sed 's/^<a href="\(#[a-z]*\)">.*/\1/' | paste -s -d ' ' -)" '#purpose #providers #location'
    fi
    sed "s/@/${EFF}/g" > "$W/hw" <<HIST
<p>이 개인정보처리방침은 @부터 시행합니다.</p>
<p>개인정보처리방침을 바꿀 때는 바뀌기 전 버전을 보관해 공개하고, 변경 전·후를 비교한 내용을 함께 공개합니다.</p>
<li>@ 개정·시행</li>
<li>${PREV} 제정·시행(@ 개정 전까지 적용, <a href="/privacy-policy/2026-11-30/">이전 버전 보기</a>)</li>
<h3>@ 개정 전·후 비교</h3>
<figure tabindex="0" aria-label="@ 개정 전·후 비교">
<th>항목</th>
<th>변경 전</th>
<th>변경 후</th>
HIST
    aw "$W/hg" '#history 없음' '/<section id="/{f=/id="history"/;if(f)e=1} f&&/<\/section>/{exit} f&&/<(p|li|h3|figure|th)[ >]/{sub(/^ */,"");print} END{if(!e)exit 3}' "$D/$PP"
    same '#history의 시행일, 이력, 비교 제목이 CONTEXT와 다르다' "$W/hw" "$W/hg"
    count -xF "                        <p>$(sed -n 4p "$W/c1")</p>" "$D/$DD"; eq 'P5가 삭제 안내에 한 번 있지 않다' "$N" 1
    git show "HEAD:${INV}" > "$W/inv" || die 'git show 데이터 목록'   # 완주 판정은 gate8이 본다
    aw "$W/iv" '데이터 목록의 LINE 행(P2), 시작 전 행(30m), 카카오맵 길찾기 행(열 칸) 가운데 하나가 없다' -F'|' -v p=" $(sed -n 2p "$W/c1")" '$2==" LINE "&&index($5,p)==1{a=1} $2~/^ 시작 전/&&$3~/30m/{b=1} $2~/^ 카카오맵 길찾기/&&NF==12{c=1} END{if(!(a&&b&&c))exit 3}' "$W/inv"
    gate8 "$D"; }
hits() { git grep -ohF -f "$W/v" "$@" -- . ':(exclude)_data' ':(exclude)privacy-policy/2026-11-30' > "$W/h"; rc=$?; [ "$rc" -le 1 ] || die "git grep 종료 코드 ${rc}"; C=$(wc -l < "$W/h" | tr -d ' '); }
leaks() { # 사업자 값과 로컬 경로: 시작 때보다 늘지 않아야 하고, 커밋 메시지에는 없어야 한다. 빈 값은 건너뛴다
    git log --format=%B "${BASE}..HEAD" > "$W/msgs" || die log
    for k in trade_name representative biz_reg_no address support_email phone home; do
        if [ "$k" = home ]; then printf '%s/' "$HOME" > "$W/v"
        else ruby -ryaml -e 'print YAML.safe_load(File.read("_data/company.yml")).fetch(ARGV[0]).to_s.strip' "$k" > "$W/v" || die "_data 키 ${k}"; fi
        [ -s "$W/v" ] || continue
        hits "$LOCAL"; was=$C; hits HEAD; [ "$C" -le "$was" ] || bad "유출 ${k}(커밋): ${was} -> ${C}"
        hits --untracked; [ "$C" -le "$was" ] || bad "유출 ${k}(작업 트리): ${was} -> ${C}"
        count -F -f "$W/v" "$W/msgs"; eq "유출 ${k}(커밋 메시지): ${N}" "$N" 0
    done; }
docs() { # 문서 커밋: 방침 구간 두 사본, 생성 구간, ROADMAP §08.1 Notes
    X="$W/src"; git show "${LOCAL}:.claude/CLAUDE.md" > "$W/cl" && git show "${LOCAL}:.planning/ROADMAP.md" > "$W/rm" || die 'git show 문서'
    A='/^## 이번 마일스톤 방침/{f=1;print;next} f&&(/^## /||/^<!-- GSD/){exit} f{print;n++} END{if(!n)exit 3}'
    B='/^<!-- GSD:skills-start/{f=1} f{print;n++} END{if(!n)exit 3}'
    R='/^### Phase 08[.]1: /{f=1;next} f&&/^### /{exit} f&&/^[*][*]Notes[*][*]/{print;n++} END{if(n!=1)exit 3}'
    aw "$W/a0" '루트 방침 구간' "$A" "$X/CLAUDE.md"; aw "$W/a1" '.claude 방침 구간' "$A" "$X/.claude/CLAUDE.md"; same '두 CLAUDE.md의 방침 구간이 다르다' "$W/a0" "$W/a1"
    aw "$W/s0" 'skills 구간(전)' "$B" "$W/cl"; aw "$W/s1" 'skills 구간(후)' "$B" "$X/.claude/CLAUDE.md"; same 'skills, workflow, profile 구간이 바뀌었다' "$W/s0" "$W/s1"
    cp -R "$X" "$W/gen" && node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md --project-dir "$W/gen" > /dev/null 2>&1 || die 'generate-claude-md'
    same '.claude/CLAUDE.md를 다시 만들면 달라진다' "$X/.claude/CLAUDE.md" "$W/gen/.claude/CLAUDE.md"
    aw "$W/n0" 'Notes(전)' "$R" "$W/rm"; aw "$W/n1" 'ROADMAP §08.1 Notes가 한 줄이 아니다' "$R" "$X/.planning/ROADMAP.md"
    N0=$(cat "$W/n0"); N1=$(cat "$W/n1"); LAST="${N0##*니다. }"
    case "$LAST" in *'Phase 8 계획 때'*) ;; *) die 'Notes의 마지막 문장을 꺼내지 못했다' ;; esac
    case "$N1" in *"니다. ${LAST}") ;; *) bad 'ROADMAP §08.1 Notes의 마지막 문장이나 자리가 바뀌었다' ;; esac
    case "${N1%"$LAST"}" in *'Phase 8 계획 때'*) bad 'Notes의 새 문장에 「Phase 8 계획 때」가 있다' ;; esac; }
MODE=${1:-}; SHA=${2:-}
case "$MODE" in draft) SHA= ;;
    final|live) [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" || die '커밋의 전체 해시를 준다' ;;
    *) die '사용법: draft | final <sha> | live <sha>' ;; esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote
if [ "$MODE" = live ]; then
    eq 'origin/main이 푸시한 커밋이 아니다' "${R%%[[:space:]]*}" "$SHA"
    eq 'Pages 빌드가 이 커밋으로 끝나지 않았다' "$(gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit')" "built ${SHA}"
    unpack "$SHA" "$W/src"; build "$W/src" "$W/new"
    for p in '' privacy-policy/ privacy-policy/2026-11-30/ data-deletion/ terms/ support/; do
        code=$(curl -sS -o "$W/l" -w '%{http_code}' "https://runningpencil.com/${p}?cb=${SHA}") || die "curl /${p}"
        eq "/${p} 상태 코드 ${code}" "$code" 200; same "/${p}가 로컬 빌드와 다르다" "$W/new/${p}index.html" "$W/l"; done
    gate8 live
else
    eq "KST 오늘이 시행일(${EFF_ISO})이 아니다" "$(TZ=Asia/Seoul date '+%Y-%m-%d')" "$EFF_ISO"
    eq 'origin/main이 428812b가 아니다' "${R%%[[:space:]]*}" "$BASE"
    git merge-base --is-ancestor "$LOCAL" HEAD || bad 'HEAD가 시작 커밋의 자손이 아니다'
    only '데이터 목록' "$INV" "${LOCAL}..HEAD" -- "$INV"; I=$K
    if [ "$MODE" = draft ]; then
        eq '이미 커밋한 사이트 파일이 있다' "$(git diff --name-only "$BASE" HEAD -- "${SITE[@]}")" ''
        got=$(git status --porcelain --untracked-files=all -- "${SITE[@]}" | LC_ALL=C sort | paste -s -d ';' -)
        eq "커밋하지 않은 사이트 파일이 원고 세 개가 아니다: ${got}" "$got" " M ${DD}; M ${PP};?? ${AR}"
        build "$TOP" "$W/new"; judge "$TOP" "$W/new"
    else
        eq 'HEAD가 승인받을 커밋이 아니다' "$(git rev-parse HEAD)" "$SHA"
        eq '커밋하지 않은 추적 파일이 있다' "$(git status --porcelain --untracked-files=no)" ''
        only '내용' "${DD} ${AR} ${PP}" "${BASE}..${SHA}" -- "${SITE[@]}"
        git merge-base --is-ancestor "${I:-none}" "${K:-none}" 2> /dev/null || bad '데이터 목록 커밋이 내용 커밋보다 앞서지 않는다'
        eq '마지막(문서) 커밋의 파일 목록' "$(files "$SHA")" "$DOCS"; trailer "$SHA"
        unpack "$SHA" "$W/src"; build "$W/src" "$W/new"; judge "$W/src" "$W/new" "$SHA"; docs
        printf '공개될 커밋 %s개\n' "$(git rev-list --count "${BASE}..${SHA}")"
    fi
    scripts/check-site.sh ${SHA:+"$SHA"} || bad 'check-site 실패'
    leaks
fi
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "${SHA:-작업 트리}"
