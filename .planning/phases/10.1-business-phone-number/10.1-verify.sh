#!/usr/bin/env bash
# Phase 10.1 점검. 저장소와 원격을 바꾸지 않는다(archives make만 저장소 밖 폴더에 쓴다). 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   leaks: 유출 점검만 돈다. 모든 모드가 먼저 이것을 돈다(원격 main..HEAD의 커밋마다 낸 diff, 커밋하지 않은 변경과 새 파일, 커밋 메시지에서 차단 낱말·로컬 경로·_data 값·옛 지원 주소의 순증)
#   refactor [sha]: 10.1-02 리팩터 커밋(sha가 없으면 EVIDENCE의 REFACTOR_SHA). 세 파일·refactor:·trailer, 부모와 출력이 바이트까지 같음, 값 변형 빌드 셋의 줄 수, check-site
#   live <sha>: 푸시 뒤. 원격 main이 sha이고, sha production 빌드의 모든 index.html 경로가 라이브에서 200이며 바이트까지 같다. 먼저 scripts/check-live.sh <sha>를 돌린 뒤 부른다
#   recv [drafts]: 10.1-02 수신 게이트 기록(## 10.1-02 수신 게이트 절 뒤의 RECV_* 등) 판정. drafts는 EVIDENCE 사본(양성 하나, 음성 다섯)으로 판정 꼴을 증명한다
#   notice fixture|draft|commit|check [sha]: 10.1-03 두 약관 공지. 날짜 규칙, _data 임시 키, 바뀐 출력이 두 약관뿐, 공지 문단·#history·비교 표. fixture는 작업 트리 사본에 시험 글자, commit은 NOTICE_COMMIT_SHA, check는 내용만
#   relay [dns|drafts]: 10.1-05 발신 준비. dns는 조직 도메인 DKIM·SPF·MX(이름은 찍지 않음), 하위 모드가 없으면 dns와 ## 10.1-05 발신 준비 절의 값 판정, drafts는 EVIDENCE 사본으로 판정 꼴을 증명한다
#   archives make <밖 폴더>|selftest|draft|commit [sha]: 보관본 셋(처리방침 2026-12-05, 두 약관 2026-12-01)의 기대 파일. make는 저장소 밖에 쓰고, selftest는 원격 main으로 만들어 빌드해 본다
#   effective draft|commit [sha]: 10.1-06 시행일. _data 값 옮김·임시 키 없음, 새 연락처가 자리마다 보임(BIZ-08), 공지 문단 없음, 세 문서 #history·비교 표, 안내문 updated, 대장·이름 표
#   docs [sha]: 10.1-07 기준 문서 커밋(DOCS_BASE_SHA)과 10.1-08 규칙 문서 커밋(DOCS_RULES_SHA, 기본). 파일·순서, 방침 구간, 생성 구간, 낡은 표기, 처분 파일, 시행일 글자 없음
#   final notice|effective [sha]: 푸시 후보(기본 NOTICE_SHA·EFF_PUSH_SHA). sha 뒤에는 .planning/만, 커밋 구성(trailer·섞음·정한 사이트 커밋만), 열린 심사 0행, 하위 모드 판정, check-site. 끝에 공개될 커밋 수와 BLOB 줄
# 문서 파일 = .planning/ 아래와 CLAUDE.md, .claude/CLAUDE.md. 사이트 파일 = 그 밖의 추적 파일(08.1-verify.sh와 같은 분류, kind 하나로만 나눈다).
# 종료 코드는 0 통과, 1 점검 실패(FAIL 줄), 2 도구 오류(ERROR 줄)다. EVIDENCE 값이 없으면 FAIL이다.
# 값(번호·주소·이름)과 도메인 이름은 변수와 임시 파일로만 다루고, 걸린 파일·조항·줄 수만 찍는다.
# 뒤 계획(10.1-02~09)은 모드를 부르기만 한다. 결함을 고칠 때는 판정을 느슨하게 하지 않는 고침만 따로 커밋한다(10.1 공통 규칙 7).
set -u; export LC_ALL=en_US.UTF-8
PP=privacy-policy/index.html; TM=terms/index.html; LT=location-terms/index.html; SU=support/index.html; DD=data-deletion/index.html
EVI=.planning/phases/10.1-business-phone-number/10.1-EVIDENCE.md; DENY=prepare/publish-deny.txt
NAMESF=.planning/baseline/NAMES.md; URLSF=.planning/baseline/URLS.md; CKL=.planning/baseline/CONSOLE-CHECKLIST.md
KEYS=(trade_name representative biz_reg_no address support_email phone store_developer_name legal_name_en next_support_email next_phone)
ARCH=(privacy-policy/2026-11-30 privacy-policy/2026-12-01 privacy-policy/2026-12-01-2 privacy-policy/2026-12-04 privacy-policy/2026-12-05 terms/2026-12-01 location-terms/2026-12-01)
# trailer 예외: 이 단계 전에 GSD UAT 도구가 만든 미푸시 문서 커밋(trailer 없음, 공통 규칙 5 때문에 고칠 수 없음). 40자로만 적는다
NOTRAILER=(e762dca0ee08d5141708430c23b6b5bffbd70dfd)
ERR=0; R=; OLDV=
LEAK=(. ':(exclude)_data'); for a in "${ARCH[@]}"; do LEAK+=(":(exclude)${a}"); done
DIFF=(-p -M -U0 --text --no-ext-diff --no-textconv)
bad() { printf 'FAIL %s\n' "$*"; ERR=$((ERR + 1)); }; die() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
eq() { [ "$2" = "$3" ] || bad "$1"; }
same() { cmp -s "$2" "$3"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}: $1"; eq "$1" "$rc" 0; }
# 개수를 N에 넣는다. grep 종료 코드 2 이상은 「못 찾음」이 아니라 도구 오류다
count() { N=$(grep -c "$@"); rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; }
# aw <출력> <실패 설명> <awk 인자…>: 3은 기대한 모양이 없다는 뜻이고, 그 밖의 0 아닌 값은 도구 오류다
aw() { o=$1; l=$2; shift 2; awk "$@" > "$o"; rc=$?; case "$rc" in 0) ;; 3) bad "$l"; return 1 ;; *) die "awk 종료 코드 ${rc}: ${l}" ;; esac; }
TOP=$(git rev-parse --show-toplevel) && cd "$TOP" || die '저장소 안에서 실행한다'
W=$(mktemp -d "${TMPDIR:-/tmp}/v101.XXXXXX") || die mktemp; trap 'rm -rf "${W:?}"' EXIT
W=$(cd "$W" && pwd -P) || die '임시 폴더'; export BUNDLE_GEMFILE="${TOP}/Gemfile"
build() { JEKYLL_ENV=production bundle exec jekyll build --safe -s "$1" -d "$2" > "$W/log" 2>&1 || die "빌드 실패: ${2##*/}"; }
unpack() { mkdir -p "$2"; git archive --format=tar "$1" > "$W/a.tar" && tar -xf "$W/a.tar" -C "$2" || die "git archive ${1:0:12}"; }
files() { git -c core.quotepath=off diff-tree --no-commit-id --name-only -r "$1" | LC_ALL=C sort | paste -s -d ' ' -; }
trailer() { git log -1 --format=%B "$1" > "$W/m" || die log; count -xF 'Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>' "$W/m"; eq "Co-Authored-By ${1:0:12}" "$N" 1; }
# body <출력 html> <결과>: check-site의 extract_doc_body와 같은 경계(<div class="rp-doc"> 다음 줄부터 16칸 들여쓴 </div> 앞까지, 카드가 먼저 닫히면 없음)
body() { aw "$2" "본문 블록 없음: $(rel "$1")" '/^ *<div class="rp-doc">$/{f=1;next} f && /<\/(article|main)>/{exit} f && /^                <\/div>$/{e=1;exit} f{print} END{if(!e)exit 3}' "$1"; }
# sec <파일> <조항 id>: 조항 하나(<section id="…"> … </section>)를 찍는다. check-site의 extract_section과 같다(못 찾으면 1)
sec() { awk -v start="<section id=\"$2\">" 'f && /<section/{exit} index($0,start){f=1} f{print} f && /<\/section>/{ok=1;exit} END{exit !ok}' "$1"; }
# secf <파일> <조항 id> <결과>: sec을 파일로 쓴다. 조항이 없으면 FAIL과 1
secf() { sec "$1" "$2" > "$3"; rc=$?; [ "$rc" -le 1 ] || die "awk 종료 코드 ${rc}: sec"; [ "$rc" -eq 0 ] || { bad "조항 #${2}가 없다: $(rel "$1")"; return 1; }; }
# ev <이름>: EVIDENCE에서 그 이름의 마지막 값. 없으면 빈 값
ev() { [ -f "$EVI" ] || return 0; awk -v k="$1=" 'index($0,k)==1{v=substr($0,length(k)+1)} END{printf "%s",v}' "$EVI" || die "EVIDENCE 읽기: $1"; }
# rel <경로>: 임시 폴더 안 경로를 찍을 꼴로 줄인다(임시 폴더와 그 아래 첫 폴더 이름을 뺀다. 로컬 경로를 찍지 않는다)
rel() { rp=${1#"$W"/}; case "$rp" in */*) rp=${rp#*/} ;; esac; printf '%s' "$rp"; }
lines() { # lines <설명> <출력 파일> <기대 줄 수:글자>…: 출력 파일에서 글자가 든 줄 수를 본다
    l=$1; f=$2; shift 2; [ -f "$f" ] || { bad "${l}: 출력이 없다 $(rel "$f")"; return; }
    for x in "$@"; do count -F -- "${x#*:}" "$f"; eq "${l}: $(rel "$f")의 「${x#*:}」 ${N}줄 (기대 ${x%%:*})" "$N" "${x%%:*}"; done; }
# ── 날짜 (10.1 공통 규칙 9) ──
kr() { printf '%s년 %d월 %d일' "${1:0:4}" "$((10#${1:5:2}))" "$((10#${1:8:2}))"; }
md() { printf '%d월 %d일' "$((10#${1:5:2}))" "$((10#${1:8:2}))"; }
# plus <YYYY-MM-DD> <n>: n일 뒤(음수면 앞) 날짜. 실패하면 빈 출력과 1
plus() { pn=$2; case "$pn" in -*) ;; *) pn="+${pn}" ;; esac; date -j -v"${pn}d" -f %Y-%m-%d "$1" +%F 2> /dev/null; }
# isdate <값>: YYYY-MM-DD 꼴이고 실제 있는 날이면 0
isdate() { case "$1" in 20[0-9][0-9]-[01][0-9]-[0-3][0-9]) [ "$(date -j -f %Y-%m-%d "$1" +%F 2> /dev/null)" = "$1" ] ;; *) return 1 ;; esac; }
# istime <값>: KST 시각 YYYY-MM-DD HH:MM 꼴이면 0
istime() { isdate "${1:0:10}" && case "${1:10}" in ' '[0-2][0-9]:[0-5][0-9]) [ "$((10#${1:11:2}))" -le 23 ] ;; *) return 1 ;; esac; }
today() { TZ=Asia/Seoul date +%F; }
# ── 값 다루기 (찍지 않는다) ──
# snap <폴더>: 작업 트리의 추적 파일과 추적 안 된 파일(무시 목록 밖)을 복사한다(지운 추적 파일은 뺀다)
snap() {
    mkdir -p "$1" || die "mkdir ${1##*/}"; git ls-files -co --exclude-standard -z > "$W/snap-l" || die 'git ls-files'; : > "$W/snap-e"
    while IFS= read -r -d '' sf; do if [ -e "$sf" ] || [ -L "$sf" ]; then printf '%s\0' "$sf" >> "$W/snap-e"; fi; done < "$W/snap-l"
    tar -cf - --null -T "$W/snap-e" 2> "$W/snap-err" | tar -xf - -C "$1" || die "작업 트리 사본: ${1##*/}"
    [ ! -s "$W/snap-err" ] || die "작업 트리 사본 tar: $(head -n 1 "$W/snap-err")"; }
# setval <폴더> <키> <원본 키|""|=글자>: 사본 _data/company.yml의 한 키 값을 같은 파일의 원본 키 값이나 빈 값, 또는 = 뒤의 글자로 바꾼다.
#   바꿀 키가 없으면 빈 값은 건너뛰고, 그 밖에는 파일 끝에 키 줄을 더한다. 원본 키가 없으면 FAIL과 1. ruby YAML로 바뀐 값을 확인한다. 값은 찍지 않는다
setval() { ruby -ryaml -e '
y, k, s = ARGV; t = File.read(y, encoding: "UTF-8"); h = YAML.safe_load(t) || {}
v = if s == "" then "" elsif s.start_with?("=") then s[1..-1] else (h.key?(s) ? h[s].to_s : exit(4)) end
exit 6 if v.include?("\"") || v.include?("\\")
re = /^#{Regexp.escape(k)}: "[^"\\]*"/; n = t.scan(re).size
if n == 0
  exit 0 if v == "" && !h.key?(k)
  exit 5 if h.key?(k)
  t = t + (t.end_with?("\n") ? "" : "\n") + "#{k}: \"#{v}\"\n"
elsif n == 1 then t = t.sub(re) { "#{k}: \"#{v}\"" }
else exit 5 end
File.write(y, t); h2 = YAML.safe_load(File.read(y, encoding: "UTF-8")) || {}; exit 7 unless h2[k].to_s == v' "$1/_data/company.yml" "$2" "$3" > /dev/null 2>&1; rc=$?
    case "$rc" in 0) ;; 4) bad "_data 키 ${3}가 없다 (사본 ${1##*/})"; return 1 ;; *) die "_data 키 ${2} 바꾸기 (사본 ${1##*/}, 종료 코드 ${rc})" ;; esac; }
# val <커밋|폴더> <키>: 값을 표준 출력으로 낸다(변수로만 받는다). 키가 없으면 빈 글자. 읽지 못하면 2 (부르는 곳이 die)
val() { if [ -d "$1" ]; then cat "$1/_data/company.yml" 2> /dev/null; else git show "${1}:_data/company.yml" 2> /dev/null; fi > "$W/val-y" || return 2
    ruby -ryaml -e 'h = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")) || {}; print h[ARGV[1]].to_s' "$W/val-y" "$2" 2> /dev/null || return 2; }
# esc <값>: Liquid escape(CGI.escapeHTML)와 같은 글자. 변수로만 받는다
esc() { ruby -rcgi -e 'print CGI.escapeHTML(ARGV[0])' "$1" 2> /dev/null || return 2; }
# blobs <커밋|work> <경로…>: 「BLOB <해시> <경로>」 줄과 그 줄들의 git hash-object --stdin 값 「LISTHASH <해시>」를 $W/blobs-out에 쓰고, 그 값을 BLH에 넣는다
blobs() { bt=$1; shift; : > "$W/blobs"
    for bp in "$@"; do
        if [ "$bt" = work ]; then if [ -f "$bp" ]; then bh=$(git hash-object -- "$bp") || die "hash-object ${bp}"; else bh=none; fi
        else bh=$(git rev-parse --verify --quiet "${bt}:${bp}") || bh=none; fi
        printf 'BLOB %s %s\n' "$bh" "$bp" >> "$W/blobs"; done
    BLH=$(git hash-object --stdin < "$W/blobs") || die 'hash-object --stdin'; { cat "$W/blobs"; printf 'LISTHASH %s\n' "$BLH"; } > "$W/blobs-out"; }
# oldaddr: 옛 지원 주소(OLD)를 OLDV에 넣는다. TERMS_ARCHIVE_SRC가 있으면 그 커밋, 없으면 R의 support_email 값이다
oldaddr() { oc=$(ev TERMS_ARCHIVE_SRC); [ -n "$oc" ] || oc=$R; git cat-file -e "${oc}^{commit}" 2> /dev/null || die "옛 주소를 읽을 커밋이 없다 (TERMS_ARCHIVE_SRC ${oc:0:12})"
    OLDV=$(val "$oc" support_email) || die '옛 지원 주소 읽기'; }
# kind <커밋>: 그 커밋이 바꾼 파일로 site·docs·mixed 가운데 하나를 찍는다(문서 파일 = .planning/ 아래, CLAUDE.md, .claude/CLAUDE.md)
kind() { kf=$(files "$1") || die "files ${1:0:12}"; ks=0; kd=0
    for kp in $kf; do case "$kp" in .planning/*|CLAUDE.md|.claude/CLAUDE.md) kd=1 ;; *) ks=1 ;; esac; done
    if [ "$ks" = 1 ] && [ "$kd" = 1 ]; then printf mixed; elif [ "$ks" = 1 ]; then printf site; else printf docs; fi; }
# full <이름…>: EVIDENCE의 값이 커밋의 전체 해시인지 본다(아니면 FAIL과 1)
full() { for fu in "$@"; do fv=$(ev "$fu"); { [ "${#fv}" = 40 ] && git cat-file -e "${fv}^{commit}" 2> /dev/null; } || { bad "EVIDENCE의 ${fu}가 커밋의 전체 해시가 아니다"; return 1; }; done; }
# anc <앞> <뒤>: 앞이 뒤와 다르고 뒤의 조상이면 0
anc() { [ "$1" != "$2" ] && git merge-base --is-ancestor "$1" "$2" 2> /dev/null; }
# subj <커밋> <prefix> <설명>: 제목이 prefix로 시작하지 않으면 FAIL
subj() { case "$(git log -1 --format=%s "$1")" in "$2"*) ;; *) bad "${3} ${1:0:12}의 제목이 ${2}로 시작하지 않는다" ;; esac; }
# want <커밋> <설명> <파일…>: 바꾼 파일이 정확히 주어진 파일인지
want() { ws=$1; wl=$2; shift 2; ww=$(printf '%s\n' "$@" | LC_ALL=C sort | paste -s -d ' ' -); wf=$(files "$ws"); eq "${wl} ${ws:0:12}의 파일 목록이 「${ww}」가 아니다: ${wf}" "$wf" "$ww"; }
# ── 유출 점검 (모드 계약 1) ── 파일마다 낱말별로 「추가된 줄 − 지워진 줄」을 세고 0보다 크면 걸린다. 전부터 공개된 값이 든 줄을 고친 것은 걸리지 않는다
scan() { LC_ALL=C awk 'NR==FNR{w[++n]=$0;next} function fin(i){for(i=1;i<=n;i++)if(c[i]>0)t[p]+=c[i];split("",c);p=""}
    /^diff --git/{fin();h=1;next} /^@@/{h=0;next} h&&/^\+\+\+ /{p=substr($0,7)} /^[-+]/{for(i=1;i<=n;i++)if(index($0,w[i]))c[i]+=/^\+/?1:-1}
    END{fin();for(f in t)print t[f],f}' "$W/v" "$1" > "$W/hit" || die '유출 점검 awk'; }
mark() { printf 'diff --git\n+++ b/%s\n@@\n' "$1"; LC_ALL=C sed 's/^/+/' || die sed; printf '\n'; }   # 표준 입력의 모든 줄을 추가된 줄로 만든다
# allowed <낱말 이름> <파일>: 값별 허용 경로(OLD는 세 약관·방침 원본과 이름 표, 바뀐 support_email은 이름 표)
allowed() { case "$1" in
        old) case "$2" in "$PP"|"$TM"|"$LT"|"$NAMESF") return 0 ;; esac ;;
        support_email) [ "$2" = "$NAMESF" ] && return 0 ;;
    esac; return 1; }
leaks() { # R(원격 main)..HEAD의 커밋마다 낸 diff(중간에 넣었다 뺀 줄도 잡음), 커밋하지 않은 변경과 새 파일, 커밋 메시지를 한 파일에 모아 본다
    git rev-list "${R}..HEAD" > "$W/revs" && git ls-files -oz --exclude-standard -- "${LEAK[@]}" > "$W/new" && git log --format=%B "${R}..HEAD" > "$W/msgs" || die '유출 점검 목록'
    while IFS= read -r c; do git -c core.quotepath=off diff-tree -r -m --no-commit-id "${DIFF[@]}" "$c" -- "${LEAK[@]}" || die diff-tree; done < "$W/revs" > "$W/s"
    git -c core.quotepath=off diff-index "${DIFF[@]}" HEAD -- "${LEAK[@]}" >> "$W/s" || die diff-index
    while IFS= read -r -d '' f; do mark "$f" < "$f" || die "읽기: ${f}"; done < "$W/new" >> "$W/s"; mark '(커밋 메시지)' < "$W/msgs" >> "$W/s"
    for k in deny path old "${KEYS[@]}"; do
        case "$k" in
            deny) ruby -e 'print File.read(ARGV[0], encoding: "UTF-8").unicode_normalize(:nfc).lines.map(&:strip).reject(&:empty?).join("\n")' "$DENY" > "$W/v" 2> /dev/null && [ -s "$W/v" ] || die "${DENY}가 없거나 비었다" ;;
            path) printf '%s/\n/%s/\n/%s/\n/%s/\n' "$HOME" Users private/tmp var/folders > "$W/v" ;;
            old) printf '%s' "$OLDV" > "$W/v"; [ -s "$W/v" ] || continue ;;
            *) ruby -ryaml -e 'h = YAML.safe_load(File.read("_data/company.yml", encoding: "UTF-8")) || {}; print h[ARGV[0]].to_s.strip' "$k" > "$W/v" || die "_data 키 ${k}"
               [ -s "$W/v" ] || continue
               if [ "$k" = support_email ] && [ "$(cat "$W/v")" = "$OLDV" ]; then continue; fi ;;   # 옛 주소와 같으면 old 낱말이 본다
        esac
        mark t < "$W/v" > "$W/t"; scan "$W/t"; n=0; read -r n f < "$W/hit"   # 임시 파일의 시험 줄을 모두 잡는지 먼저 본다
        [ "${n:-0}" -ge "$(awk 'END{print NR}' "$W/v")" ] || die "유출 점검이 시험 줄을 잡지 못했다: ${k}"
        scan "$W/s"; while read -r n f; do allowed "$k" "$f" || bad "유출 ${k}: ${f} ${n}줄"; done < "$W/hit"
    done; printf 'OK 유출 점검을 돌렸다 (커밋 %s개)\n' "$(awk 'END{print NR}' "$W/revs")"; }
# ── 리팩터 (모드 계약 2) ──
refactor() { # refactor <sha>: 리팩터 커밋 S와 부모 P. 임시 폴더 이름은 r-로 시작한다
    S=$1; P=$(git rev-parse --verify --quiet "${S}^1") || die "부모 커밋이 없다: ${S:0:12}"
    want "$S" '리팩터 커밋' "$DD" "$LT" "$PP"; subj "$S" refactor: '리팩터 커밋'; trailer "$S"
    unpack "$P" "$W/r-p"; build "$W/r-p" "$W/r-po"; unpack "$S" "$W/r-s"; build "$W/r-s" "$W/r-so"
    LC_ALL=C diff -rq "$W/r-po" "$W/r-so" > "$W/dq"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    [ "$rc" -eq 0 ] || bad "리팩터 전후 출력이 다르다 (파일 $(awk 'END{print NR}' "$W/dq")개)"
    # 값 변형 사본 셋: 모든 키 비움(va), representative만 비움(vr), support_email과 phone 비움(vc)
    for rv in va vr vc; do cp -R "$W/r-s" "$W/r-${rv}" || die "복사: r-${rv}"; done
    for k in "${KEYS[@]}"; do setval "$W/r-va" "$k" ''; done; setval "$W/r-vr" representative ''; setval "$W/r-vc" support_email ''; setval "$W/r-vc" phone ''
    for rv in va vr vc; do build "$W/r-${rv}" "$W/r-${rv}o"; done
    for rv in so vao vro vco; do sec "$W/r-${rv}/$LT" rights > "$W/r-${rv}-rights" || bad "위치약관 #rights가 없다 (r-${rv})"; done
    lines '그대로' "$W/r-so-rights" '4:지원 이메일'
    lines '그대로' "$W/r-so/$DD" '6:회원탈퇴나 지원 이메일로' '6:건너뛰었거나 지원 이메일로' '1:<h3>① 앱에서 요청하기</h3>'
    lines '그대로' "$W/r-so/$PP" '1:위 연락처에서 맡습니다'
    lines '모든 값을 비운 빌드' "$W/r-vao/$LT" '0:<section id="manager">' '0:href="#manager"'; lines '모든 값을 비운 빌드' "$W/r-vao-rights" '0:지원 이메일'
    lines '모든 값을 비운 빌드' "$W/r-vao/$PP" '0:<section id="officer">' '0:href="#officer"' '0:위 연락처에서 맡습니다' '1:방법을 함께 알려 드립니다.' '0:열람 청구의 접수와 처리는' '0:이의는 지원 이메일로'
    lines '모든 값을 비운 빌드' "$W/r-vao/$DD" '0:<h3>① ' '0:회원탈퇴나 지원 이메일로' '0:건너뛰었거나 지원 이메일로' '6:건너뛰었다면' '1:(2~3번)'
    lines 'representative만 비운 빌드' "$W/r-vro/$LT" '0:<section id="manager">' '0:href="#manager"'; lines 'representative만 비운 빌드' "$W/r-vro-rights" '4:지원 이메일'
    lines 'representative만 비운 빌드' "$W/r-vro/$PP" '0:<section id="officer">' '0:href="#officer"' '0:열람 청구의 접수와 처리는' '1:이의는 지원 이메일로 제기할 수 있습니다.'
    lines 'support_email·phone을 비운 빌드' "$W/r-vco-rights" '0:지원 이메일' '0:메일에는 요구하는 내용' '0:답장으로 알려 드립니다'
    lines 'support_email·phone을 비운 빌드' "$W/r-vco/$LT" '1:<section id="manager">'
    lines 'support_email·phone을 비운 빌드' "$W/r-vco/$PP" '0:위 연락처에서 맡습니다' '1:<section id="officer">'
    lines 'support_email·phone을 비운 빌드' "$W/r-vco/$DD" '0:<h3>① ' '6:건너뛰었다면'
    scripts/check-site.sh "$S" || bad 'check-site 실패'; }
# ── 라이브 (모드 계약 3) ── 호스팅 빌드는 보지 않는다(호스팅에 따른 부분은 scripts/check-live.sh의 wait_pages_build 하나). 부르는 곳이 먼저 check-live를 돌린다
livemode() {
    lvS=$1; eq "원격 main이 ${lvS:0:12}가 아니다" "$R" "$lvS"
    unpack "$lvS" "$W/lv-src"
    lvU=$(ruby -ryaml -e 'print((YAML.safe_load(File.read(ARGV[0])) || {})["url"].to_s.sub(%r{/+\z}, ""))' "$W/lv-src/_config.yml" 2> /dev/null) || die '_config.yml의 url 읽기'
    case "$lvU" in https://?*) ;; *) die '_config.yml의 url이 https 주소가 아니다' ;; esac
    build "$W/lv-src" "$W/lv-site"
    (cd "$W/lv-site" && find . -type f -name index.html) > "$W/lv-find" || die find
    sed 's|^\./||' "$W/lv-find" | LC_ALL=C sort > "$W/lv-paths" || die sort
    lvN=0
    while IFS= read -r lvF; do
        lvD=${lvF%index.html}; lvN=$((lvN + 1))
        lvC=$(curl -sS --max-time 20 -o "$W/lv-l" -w '%{http_code}' "${lvU}/${lvD}?cb=${lvS}" 2> /dev/null) || die "curl /${lvD}"
        eq "/${lvD} 상태 코드 ${lvC}" "$lvC" 200
        if [ "$lvC" = 200 ]; then same "/${lvD}가 sha 빌드와 다르다" "$W/lv-site/${lvF}" "$W/lv-l"; fi
    done < "$W/lv-paths"
    [ "$lvN" -gt 0 ] || bad 'sha 빌드에 index.html이 없다'
    printf 'OK live 경로 %s개\n' "$lvN"; }
# ── 공지·보관본·시행일 공통 (10.1-03·06) ──
# #history 판정 ruby. 값(옛 주소·새 값)은 환경 변수로만 받고, 실패 줄에는 기대한 자리 이름만 쓴다(실제 줄은 찍지 않는다)
cat > "$W/hist.rb" <<'RUBY'
# 인자: <mode notice-tm|notice-lt|eff-tm|eff-lt|eff-pp> <T #history 출력> <O·B #history 출력> <T #history 원본> <변경 이유 줄을 쓸 파일>
mode, th, oh, sh, ro = ARGV
def rd(f) File.read(f, encoding: "UTF-8").lines.map(&:chomp) end
t = rd(th); o = rd(oh); s = rd(sh)
st = t.map(&:strip); os = o.map(&:strip)
kre = ENV.fetch("KRE"); mdn = ENV.fetch("MDN", ""); olde = ENV.fetch("OLDE"); newe = ENV.fetch("NEWE"); newp = ENV.fetch("NEWP")
errs = []; i = 0; broken = false
nxt = lambda { |want, label| return false if broken
  ok = want.is_a?(Regexp) ? (st[i] && st[i].match?(want)) : st[i] == want
  unless ok then errs << "#history #{i + 1}번째 줄이 #{label}이 아니다"; broken = true; return false end
  i += 1; true }
cmp = lambda { |a, b, label| errs << "#history #{label}" unless a == b }
op = os.each_index.select { |k| os[k].start_with?("<p>") }
oli = os.select { |x| x.start_with?("<li>") }
add = "<p>바뀌기 전 주소로 보낸 메일도 계속 받습니다.</p>"
new_none = "없음(새로 넣음)"
rows = case mode
  when "notice-tm", "eff-tm" then [["<a href=\"#reports\">제9조 (신고와 공개 코스 삭제)</a>: 지원 이메일", olde, newe, :e]]
  when "notice-lt", "eff-lt" then [
    ["<a href=\"#rights\">제8조 (이용자의 권리와 행사 방법)</a>: 지원 이메일", olde, newe, :e],
    ["<a href=\"#manager\">제10조 (위치정보관리책임자)</a>: 이메일", olde, newe, :e],
    ["<a href=\"#manager\">제10조 (위치정보관리책임자)</a>: 전화", new_none, newp, :p],
    ["<a href=\"#operator\">제14조 (사업자 정보)</a>: 이메일", olde, newe, :e],
    ["<a href=\"#operator\">제14조 (사업자 정보)</a>: 전화", new_none, newp, :p]]
  else [
    ["<a href=\"#location\">개인위치정보의 처리</a>: 위치정보관리책임자 이메일", olde, newe, :e],
    ["<a href=\"#location\">개인위치정보의 처리</a>: 위치정보관리책임자 전화", new_none, newp, :p],
    ["<a href=\"#rights\">정보주체의 권리와 행사 방법</a>: 지원 이메일", olde, newe, :e],
    ["<a href=\"#officer\">개인정보 보호책임자와 고충 처리</a>: 개인정보 보호책임자 이메일", olde, newe, :e],
    ["<a href=\"#officer\">개인정보 보호책임자와 고충 처리</a>: 개인정보 보호책임자 전화", new_none, newp, :p]] end
table = lambda {
  nxt.call("<h3>#{kre} 개정 전·후 비교</h3>", "시행일의 「개정 전·후 비교」 h3")
  nxt.call("<figure tabindex=\"0\" aria-label=\"#{kre} 개정 전·후 비교\">", "시행일의 비교 표 figure")
  ["<table>", "<thead>", "<tr>", "<th>항목</th>", "<th>변경 전</th>", "<th>변경 후</th>", "</tr>", "</thead>", "<tbody>"].each { |x| nxt.call(x, "표 머리의 #{x}") }
  rows.each_with_index { |(a, b, c, _), r|
    nxt.call("<tr>", "#{r + 1}번째 행의 <tr>")
    [[a, "항목"], [b, "변경 전"], [c, "변경 후"]].each { |v, lb| nxt.call("<td>#{v}</td>", "#{r + 1}번째 행의 「#{lb}」 칸(기대한 글이나 값)") }
    nxt.call("</tr>", "#{r + 1}번째 행의 </tr>") }
  ["</tbody>", "</table>", "</figure>"].each { |x| nxt.call(x, "표 끝의 #{x}") }
  nxt.call(add, "옛 주소도 받는다는 줄(D-10)") }
# 원본 표의 값 칸: notice는 변경 전 support_email·변경 후 next_ 키, 시행일은 변경 전 글자(Liquid 없음)·변경 후 support_email·phone
liq = lambda { |k| /\A<td>\{\{\s*site\.data\.company\.#{k}\s*\|\s*escape\s*\}\}<\/td>\z/ }
srcrows = lambda {
  tds = s.map(&:strip).select { |x| x.start_with?("<td>") }
  if tds.size != rows.size * 3 then errs << "원본 비교 표의 칸이 #{tds.size}개다 (기대 #{rows.size * 3})"; return end
  rows.each_with_index { |(_, b, _, k), r| bc = tds[r * 3 + 1]; ac = tds[r * 3 + 2]
    if mode.start_with?("notice")
      errs << "원본 #{r + 1}번째 행의 「변경 전」 칸이 site.data.company.support_email을 읽지 않는다" if b != new_none && !bc.match?(liq.call("support_email"))
      errs << "원본 #{r + 1}번째 행의 「변경 전」 칸이 「없음(새로 넣음)」이 아니다" if b == new_none && bc != "<td>#{new_none}</td>"
      errs << "원본 #{r + 1}번째 행의 「변경 후」 칸이 임시 키를 읽지 않는다" unless ac.match?(liq.call(k == :e ? "next_support_email" : "next_phone"))
    else
      errs << "원본 #{r + 1}번째 행의 「변경 전」 칸에 Liquid가 있다" if bc.include?("{{") || bc.include?("{%")
      errs << "원본 #{r + 1}번째 행의 「변경 후」 칸이 site.data.company.#{k == :e ? "support_email" : "phone"}을 읽지 않는다" unless ac.match?(liq.call(k == :e ? "support_email" : "phone"))
    end } }
nxt.call('<section id="history">', "<section id=\"history\">")
nxt.call(/\A<h2>.*<\/h2>\z/, "h2"); cmp.call(st[1], os[1], "h2가 기준 빌드와 다르다")
if mode.start_with?("notice")
  nxt.call(/\A<p>.*<\/p>\z/, "첫 <p>"); nxt.call(/\A<p>.*<\/p>\z/, "둘째 <p>")
  cmp.call(st[2], op[0] && os[op[0]], "첫 <p>가 기준 빌드와 다르다"); cmp.call(st[3], op[1] && os[op[1]], "둘째 <p>가 기준 빌드와 다르다")
  nxt.call("<ul>", "<ul>")
  nxt.call("<li>#{kre} 개정 예정(#{mdn} 공지)</li>", "「(시행일) 개정 예정((공지일) 공지)」 줄")
  nxt.call(oli[0] || "(기준 빌드의 li 없음)", "기준 빌드의 이력 줄"); errs << "기준 빌드의 이력 줄이 하나가 아니다" unless oli.size == 1
  nxt.call("</ul>", "</ul>(이력 줄이 둘이 아님)")
  if nxt.call(/\A<p>[^<>]+<\/p>\z/, "변경 이유 <p>(태그 없는 글 한 줄)")
    errs << "변경 이유 <p>에 「연락처」가 없다" unless st[i - 1].include?("연락처")
    File.write(ro, st[i - 1] + "\n") end
  table.call; nxt.call("</section>", "</section>")
  srcrows.call
else
  pp = mode == "eff-pp"; path = mode == "eff-tm" ? "terms" : "location-terms"
  nxt.call(pp ? "<p>이 개인정보처리방침은 #{kre}부터 시행합니다.</p>" : "<p>이 약관은 #{kre}부터 시행합니다.</p>", "시행 문장")
  nxt.call(/\A<p>.*<\/p>\z/, "둘째 <p>"); cmp.call(st[3], op[1] && os[op[1]], "둘째 <p>가 기준 빌드와 다르다")
  nxt.call("<ul>", "<ul>")
  nxt.call("<li>#{kre} 개정·시행</li>", "「(시행일) 개정·시행」 줄")
  if pp
    nxt.call("<li>2026년 12월 5일 개정·시행(#{kre} 개정 전까지 적용, <a href=\"/privacy-policy/2026-12-05/\">2026년 12월 5일 개정판 보기</a>)</li>", "2026년 12월 5일 개정판 줄")
    errs << "기준 빌드의 이력 줄이 다섯이 아니다" unless oli.size == 5
    (1..4).each { |q| nxt.call(oli[q] || "(기준 빌드의 li 없음)", "기준 빌드의 #{q + 1}번째 이력 줄") }
  else
    nxt.call("<li>2026년 12월 1일 제정·시행(#{kre} 개정 전까지 적용, <a href=\"/#{path}/2026-12-01/\">2026년 12월 1일 제정판 보기</a>)</li>", "2026년 12월 1일 제정판 줄")
  end
  nxt.call("</ul>", "</ul>(이력 줄 수가 다르다)")
  if pp
    ob = os.find { |x| x.start_with?("<p>아래 표에는") }
    nxt.call(ob || "(기준 빌드에 「아래 표에는」 문단 없음)", "기준 빌드의 「아래 표에는 …」 문단")
    table.call; nxt.call("</section>", "</section>")
  else
    # 변경 이유부터 D-10 줄까지가 B(공지 기간) 출력과 바이트까지 같다
    ou = o.index { |x| x.strip == "</ul>" }; oe = o.rindex { |x| x.strip == add }
    tu = t.index { |x| x.strip == "</ul>" }; te = t.rindex { |x| x.strip == add }
    if ou.nil? || oe.nil? || tu.nil? || te.nil? then errs << "변경 이유부터 옛 주소 줄까지를 찾지 못했다"
    elsif o[(ou + 1)..oe] != t[(tu + 1)..te] then errs << "변경 이유·비교 표·옛 주소 줄이 공지 기간 출력과 바이트까지 같지 않다 (D-22)" end
    unless broken then i = te + 1 if te; nxt.call("</section>", "</section>") end
  end
  srcrows.call
end
errs.each { |e| puts "E #{e}" }
RUBY
# histrun <설명> <ruby 인자…>: ruby hist의 E 줄을 FAIL로 바꾼다. 값은 환경 변수 KRE·MDN·OLDE·NEWE·NEWP로 넘긴다(부르는 곳이 export)
histrun() { hrl=$1; shift; ruby "$W/hist.rb" "$@" > "$W/hist-out" 2> "$W/hist-err" || die "#history 판정 ruby: $(head -n 1 "$W/hist-err")"
    while IFS= read -r hl; do case "$hl" in 'E '*) bad "${hrl}: ${hl#E }" ;; esac; done < "$W/hist-out"; }
# changed <A> <B> <결과>: 두 출력 폴더에서 다른 파일(한쪽에만 있는 것 포함)의 상대 경로
changed() { (cd "$1" && find . -type f) > "$W/ch-a" && (cd "$2" && find . -type f) > "$W/ch-b" || die find
    LC_ALL=C sort -u "$W/ch-a" "$W/ch-b" | sed 's|^\./||' > "$W/ch-all" || die sort; : > "$3"
    while IFS= read -r cq; do if [ -f "$1/$cq" ] && [ -f "$2/$cq" ] && cmp -s "$1/$cq" "$2/$cq"; then :; else printf '%s\n' "$cq" >> "$3"; fi; done < "$W/ch-all"; }
# nosec <파일> <조항 id> <결과>: 그 조항을 뺀 나머지
nosec() { awk -v start="<section id=\"$2\">" 'index($0,start){f=1} !f{print} f && /<\/section>/{f=0}' "$1" > "$3" || die 'awk nosec'; }
# lead <파일> <결과>: 앞의 빈 줄을 뺀다(공지 문단은 {%- if 앞에 붙어 본문 첫 빈 줄이 없어지므로 본문 비교 전에 맞춘다)
lead() { awk 'NF{f=1} f{print}' "$1" > "$2" || die 'awk lead'; }
# tops <본문> <결과>: 최상위 줄(공백 20칸 뒤 바로 <)
tops() { awk 'BEGIN{s="                    "} substr($0,1,20)==s && substr($0,21,1)=="<"{print}' "$1" > "$2" || die 'awk tops'; }
# updl <파일>: rp-legal-updated 줄
updl() { grep -F 'class="rp-legal-updated"' "$1"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; return 0; }
# figs <출력 html>: <figure 수와 tabindex="0"·aria-label이 함께 있는 <figure 수가 같다
figs() { count -F '<figure' "$1"; fa=$N; count -E '<figure[^>]*(tabindex="0"[^>]*aria-label="[^"]+"|aria-label="[^"]+"[^>]*tabindex="0")' "$1"
    eq "figure 속성: $(rel "$1")의 <figure ${fa}개 가운데 tabindex=\"0\"·aria-label이 함께 있는 것 ${N}개" "$fa" "$N"; }
# readers <원본 폴더>: 임시 키(site.data.company.next_)를 읽는 사이트 파일 목록(공백으로 이음, 문서 파일은 세지 않음)
readers() { (cd "$1" && grep -rlF 'site.data.company.next_' .) > "$W/rd-l"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}: readers"
    sed 's|^\./||' "$W/rd-l" | while IFS= read -r rq; do case "$rq" in .planning/*|CLAUDE.md|.claude/CLAUDE.md) ;; *) printf '%s\n' "$rq" ;; esac; done | LC_ALL=C sort | paste -s -d ' ' -; }
# datecheck <N> <E>: E ≥ N+8, E-7이 토·일·12월 25일·1월 1일이 아님 (10.1 공통 규칙 9)
datecheck() { dN8=$(plus "$1" 8) || die "date: ${1}+8"; [ ! "$2" \< "$dN8" ] || bad "시행일 ${2}이 공지일 ${1}+8(${dN8})보다 앞이다 (D-05)"
    dE7=$(plus "$2" -7) || die "date: ${2}-7"; dW=$(date -j -f %Y-%m-%d "$dE7" +%u) || die 'date %u'
    case "$dW" in 6|7) bad "공지 기간의 말일 ${dE7}이 토요일이나 일요일이다 (제161조 주의)" ;; esac
    case "${dE7:5:5}" in 12-25|01-01) bad "공지 기간의 말일 ${dE7}이 공휴일(12월 25일·1월 1일)이다" ;; esac
    printf 'OK 날짜: 공지일 %s, 시행일 %s, 공지 기간 말일 %s\n' "$1" "$2" "$dE7"; }
# ── 공지 (모드 계약 5) ── 임시 폴더 이름은 n-로 시작한다
NFX_MAIL='fx-next-mail-q7'; NFX_TEL='fx-next-tel-q7'   # fixture 시험 글자(값이 아님)
noticebody() { # noticebody <fixture|draft|commit|check> <sha|->: 날짜·_data·임시 키 읽는 곳·바뀐 출력·두 약관 판정. 기준 O = TERMS_ARCHIVE_SRC(없으면 R)
    nm=$1; ns=$2
    nN=$(ev NOTICE_LIVE_DATE); [ -n "$nN" ] || nN=$(ev NOTICE_PLAN); nE=$(ev EFFECTIVE_DATE); nd=1
    isdate "$nN" || { bad 'EVIDENCE에 NOTICE_PLAN(또는 NOTICE_LIVE_DATE)이 없거나 날짜 꼴이 아니다'; nd=0; }
    isdate "$nE" || { bad 'EVIDENCE에 EFFECTIVE_DATE가 없거나 날짜 꼴이 아니다'; nd=0; }
    if [ "$nd" = 1 ]; then datecheck "$nN" "$nE"
        if [ "$nm" != check ] && [ -z "$(ev NOTICE_LIVE_DATE)" ] && [ "$nN" \< "$(today)" ]; then bad "공지일 NOTICE_PLAN ${nN}이 KST 오늘보다 앞이다"; fi
        nKE=$(kr "$nE"); nMD=$(md "$nN"); else nKE='(시행일 없음)'; nMD='(공지일 없음)'; fi
    nO=$(ev TERMS_ARCHIVE_SRC); [ -n "$nO" ] || nO=$R; git cat-file -e "${nO}^{commit}" 2> /dev/null || die "기준 커밋이 없다: ${nO:0:12}"
    unpack "$nO" "$W/n-osrc"; build "$W/n-osrc" "$W/n-o"
    case "$nm" in
        draft) snap "$W/n-tsrc" ;;
        fixture) snap "$W/n-tsrc"; setval "$W/n-tsrc" next_support_email "=${NFX_MAIL}"; setval "$W/n-tsrc" next_phone "=${NFX_TEL}"
            [ "$NFX_MAIL" != "$OLDV" ] && [ "$NFX_TEL" != "$OLDV" ] || die 'fixture 시험 글자가 옛 주소와 같다' ;;
        *) unpack "$ns" "$W/n-tsrc" ;;
    esac
    build "$W/n-tsrc" "$W/n-t"
    # _data: 임시 키 둘이 한 줄씩 평평한 문자열로 있고, 그 밖의 키·값은 O와 같다 (phone·support_email 그대로, D-03)
    ruby -ryaml -e 'o, t = ARGV; ot = File.read(o, encoding: "UTF-8"); tt = File.read(t, encoding: "UTF-8"); oh = YAML.safe_load(ot) || {}; th = YAML.safe_load(tt) || {}
        %w[next_support_email next_phone].each { |k| n = tt.lines.count { |l| l.start_with?("#{k}:") }
          puts "E _data의 #{k} 줄이 #{n}개다 (기대 1)" if n != 1
          puts "E _data의 #{k} 값이 비었거나 평평한 문자열이 아니다" unless th[k].is_a?(String) && !th[k].strip.empty? }
        rest = th.reject { |k, _| %w[next_support_email next_phone].include?(k) }
        (rest.keys | oh.keys).sort.each { |k| puts "E _data의 #{k}가 기준 커밋과 다르다 (D-03)" unless rest[k] == oh[k] }' \
        "$W/n-osrc/_data/company.yml" "$W/n-tsrc/_data/company.yml" > "$W/n-data" 2> /dev/null || die '_data 비교 ruby'
    while IFS= read -r nl; do case "$nl" in 'E '*) bad "${nl#E }" ;; esac; done < "$W/n-data"
    eq "임시 키를 읽는 사이트 파일이 위치약관·이용약관 둘이 아니다: $(readers "$W/n-tsrc")" "$(readers "$W/n-tsrc")" "${LT} ${TM}"
    changed "$W/n-o" "$W/n-t" "$W/n-ch"; nC=$(LC_ALL=C sort "$W/n-ch" | paste -s -d ' ' -)
    eq "공지로 바뀐 출력이 위치약관·이용약관 둘이 아니다: ${nC}" "$nC" "${LT} ${TM}"
    NEWE=$(val "$W/n-tsrc" next_support_email) || die 'val'; NEWE=$(esc "$NEWE") || die esc; NEWP=$(val "$W/n-tsrc" next_phone) || die 'val'; NEWP=$(esc "$NEWP") || die esc
    OLDE=$(esc "$OLDV") || die esc
    for nf in "$TM" "$LT"; do
        no="$W/n-o/$nf"; nt="$W/n-t/$nf"; nk=${nf%%/*}
        [ -f "$nt" ] || { bad "공지 출력에 ${nf}가 없다"; continue; }
        eq "${nf}: rp-legal-updated 줄이 기준 빌드와 다르다 (D-25)" "$(updl "$nt")" "$(updl "$no")"
        grep -o '<section id="[^"]*">' "$no" | sed 's/<section id="//; s/">//' > "$W/n-ids" || die 'grep section id'
        while IFS= read -r nid; do [ "$nid" = history ] && continue
            if sec "$no" "$nid" > "$W/n-s1" && sec "$nt" "$nid" > "$W/n-s2"; then same "${nf}: #${nid} 조항이 기준 빌드와 다르다" "$W/n-s1" "$W/n-s2"; else bad "${nf}: #${nid} 조항을 꺼내지 못했다"; fi
        done < "$W/n-ids"
        body "$no" "$W/n-ob" && body "$nt" "$W/n-tb" || continue
        tops "$W/n-tb" "$W/n-tt"; nP1=$(sed -n 1p "$W/n-tt"); nP2=$(sed -n 2p "$W/n-tt")
        case "$nP1" in *바뀝니다*)
            nTags=$(printf '%s\n' "$nP1" | grep -o '<[^>]*>' | sed -E 's/^<\/?([A-Za-z0-9]+).*/\1/' | LC_ALL=C sort -u | paste -s -d ' ' -)
            case "$nTags" in a\ p|p) ;; *) bad "${nf}: 공지 문단에 p·a 밖의 태그가 있다 (${nTags})" ;; esac
            case "$nP1" in '                    <p>'*'</p>') ;; *) bad "${nf}: 공지 문단이 <p> 한 줄이 아니다" ;; esac
            case "$nP1" in *"$nKE"*) ;; *) bad "${nf}: 공지 문단에 시행일(EFFECTIVE_DATE의 KR 날짜)이 없다" ;; esac
            case "$nP1" in *'href="#history"'*) ;; *) bad "${nf}: 공지 문단에 href=\"#history\"가 없다" ;; esac
            case "$nP2" in '                    <p>'*'(이하 "회사")'*) ;; *) bad "${nf}: 공지 문단 바로 다음 최상위 줄이 「(이하 \"회사\")」 소개 문단이 아니다" ;; esac
            nosec "$W/n-tb" history "$W/n-tb2"; awk -v p="$nP1" '!d && $0==p {d=1; next} {print}' "$W/n-tb2" > "$W/n-tb3" || die awk ;;
        *) bad "${nf}: 공지 문단이 없다 (본문 첫 최상위 줄에 「바뀝니다」가 없음)"; nosec "$W/n-tb" history "$W/n-tb3" ;;
        esac
        nosec "$W/n-ob" history "$W/n-ob2"; lead "$W/n-ob2" "$W/n-ob3"; lead "$W/n-tb3" "$W/n-tb4"
        same "${nf}: 공지 문단과 #history를 뺀 본문이 기준 빌드와 다르다" "$W/n-ob3" "$W/n-tb4"
        secf "$nt" history "$W/n-th" && secf "$no" history "$W/n-oh" && secf "$W/n-tsrc/$nf" history "$W/n-sh" || continue
        case "$nk" in terms) nh=notice-tm ;; *) nh=notice-lt ;; esac
        KRE=$nKE; MDN=$nMD; export KRE MDN OLDE NEWE NEWP; histrun "$nf" "$nh" "$W/n-th" "$W/n-oh" "$W/n-sh" "$W/n-reason-${nk}"
        figs "$nt"
    done
    if [ -f "$W/n-reason-terms" ] && [ -f "$W/n-reason-location-terms" ]; then same '두 약관의 변경 이유 <p>가 다르다 (D-08)' "$W/n-reason-terms" "$W/n-reason-location-terms"; fi; }
noticemode() { # noticemode <fixture|draft|commit|check> <sha|label>
    nmm=$1; nms=$2
    noticebody "$nmm" "$nms"
    case "$nmm" in commit)
        want "$nms" '공지 커밋' _data/company.yml "$LT" "$TM"; subj "$nms" feat: '공지 커밋'; trailer "$nms"
        if full REFACTOR_SHA; then anc "$(ev REFACTOR_SHA)" "$nms" || bad 'EVIDENCE의 REFACTOR_SHA가 공지 커밋의 조상이 아니다'; fi ;;
    esac
    case "$nmm" in draft) blobs work _data/company.yml "$LT" "$TM" ;; fixture) blobs work _data/company.yml "$LT" "$TM" ;; *) blobs "$nms" _data/company.yml "$LT" "$TM" ;; esac
    if [ "$nmm" = commit ]; then nB=$(ev NOTICE_BLOBS); [ -n "$nB" ] || bad 'EVIDENCE에 NOTICE_BLOBS가 없다'; [ -z "$nB" ] || eq '공지 커밋의 세 파일 LISTHASH가 EVIDENCE의 NOTICE_BLOBS와 다르다' "$BLH" "$nB"; fi
    case "$nmm" in draft) scripts/check-site.sh || bad 'check-site 실패' ;; commit) scripts/check-site.sh "$nms" || bad 'check-site 실패' ;; esac
    cat "$W/blobs-out"; }
# ── 보관본 (모드 계약 7) ── 임시 폴더 이름은 a-로 시작한다
# arexp <TM·LT 원본 커밋> <PP 원본 커밋> <시행일> <결과 폴더>: 기대 파일 셋을 결과 폴더의 같은 상대 경로에 쓴다
arexp() { aT=$1; aP=$2; aE=$3; aD=$4; aK=$(kr "$aE")
    git show "${aP}:${PP}" > "$W/a-pps" 2> /dev/null || die "git show ${aP:0:12}:${PP}"
    count -xF 'updated: "2026년 12월 5일"' "$W/a-pps"; [ "$N" = 1 ] || bad 'D-13: 처리방침이 먼저 개정됨 (PP_ARCHIVE_SRC의 처리방침 updated가 2026년 12월 5일이 아니다)'
    for af in "$TM" "$LT"; do git show "${aT}:${af}" > "$W/a-src1" 2> /dev/null || die "git show ${aT:0:12}:${af}"
        count -F -e '바뀝니다' -e 'next_' "$W/a-src1"; eq "TERMS_ARCHIVE_SRC의 ${af}에 공지 글귀나 임시 키가 ${N}줄 있다 (D-14)" "$N" 0; done
    unpack "$aT" "$W/a-ts"; build "$W/a-ts" "$W/a-to"
    if [ "$aP" = "$aT" ]; then aPo="$W/a-to"; else unpack "$aP" "$W/a-ps"; build "$W/a-ps" "$W/a-po"; aPo="$W/a-po"; fi
    mkdir -p "$aD/privacy-policy/2026-12-05" "$aD/terms/2026-12-01" "$aD/location-terms/2026-12-01" || die "mkdir ${aD##*/}"
    for ax in "pp:${aPo}/${PP}:privacy-policy/2026-12-05" "tm:${W}/a-to/${TM}:terms/2026-12-01" "lt:${W}/a-to/${LT}:location-terms/2026-12-01"; do
        IFS=: read -r ak asrc adst <<< "$ax"
        case "$ak" in
            pp) aTi='이전 개인정보처리방침(2026년 12월 5일 개정)'; aDe='2026년 12월 5일 개정으로 시행한 러닝펜슬 개인정보처리방침의 이전 버전입니다.'; aEy='PRIVACY POLICY'; aH='개인정보처리방침'; aU='2026년 12월 5일'
                aN="이 문서는 2026년 12월 5일 개정부터 ${aK} 개정 전까지 적용된 이전 버전입니다. 지금 적용되는 내용은 <a href=\"/privacy-policy/\">현행 개인정보처리방침</a>에서 볼 수 있습니다." ;;
            tm) aTi='이전 서비스 이용약관(2026년 12월 1일 제정)'; aDe='2026년 12월 1일 제정으로 시행한 러닝펜슬 서비스 이용약관의 이전 버전입니다.'; aEy='TERMS OF SERVICE'; aH='서비스 이용약관'; aU='2026년 12월 1일'
                aN="이 문서는 2026년 12월 1일부터 ${aK} 개정 전까지 적용된 이전 버전입니다. 지금 적용되는 내용은 <a href=\"/terms/\">현행 서비스 이용약관</a>에서 볼 수 있습니다." ;;
            lt) aTi='이전 위치기반서비스 이용약관(2026년 12월 1일 제정)'; aDe='2026년 12월 1일 제정으로 시행한 러닝펜슬 위치기반서비스 이용약관의 이전 버전입니다.'; aEy='LOCATION-BASED SERVICE TERMS'; aH='위치기반서비스 이용약관'; aU='2026년 12월 1일'
                aN="이 문서는 2026년 12월 1일부터 ${aK} 개정 전까지 적용된 이전 버전입니다. 지금 적용되는 내용은 <a href=\"/location-terms/\">현행 위치기반서비스 이용약관</a>에서 볼 수 있습니다." ;;
        esac
        body "$asrc" "$W/a-body" || continue
        { printf -- '---\nlayout: legal\ntitle: "%s"\ndescription: "%s"\neyebrow: "%s"\nheading: "%s"\nupdated: "%s"\nnoindex: true\n---\n' "$aTi" "$aDe" "$aEy" "$aH" "$aU"
          printf '                    <p>%s</p>\n' "$aN"; cat "$W/a-body"; } > "$aD/${adst}/index.html" || die "쓰기 ${adst}"
    done; }
ARF=(location-terms/2026-12-01/index.html privacy-policy/2026-12-05/index.html terms/2026-12-01/index.html)
# arhead <원본 파일>: 머리 아홉 줄의 꼴과 안내 한 줄, Liquid 없음
arhead() { awk 'NR==1&&$0!="---"{e=1} NR==2&&$0!="layout: legal"{e=1} NR==3&&$0!~/^title: "이전 .+\(2026년 1[0-2]월 [0-9]+일 (개정|제정)\)"$/{e=1}
        NR==4&&$0!~/^description: "2026년 1[0-2]월 [0-9]+일 (개정|제정)으로 시행한 러닝펜슬 .+의 이전 버전입니다\."$/{e=1} NR==5&&$0!~/^eyebrow: "[A-Z -]+"$/{e=1}
        NR==6&&$0!~/^heading: ".+"$/{e=1} NR==7&&$0!~/^updated: "2026년 1[0-2]월 [0-9]+일"$/{e=1} NR==8&&$0!="noindex: true"{e=1} NR==9&&$0!="---"{e=1}
        NR==10&&$0!~/^                    <p>이 문서는 .+ 적용된 이전 버전입니다\. 지금 적용되는 내용은 <a href="\/[a-z-]+\/">현행 .+<\/a>에서 볼 수 있습니다\.<\/p>$/{e=1}
        END{exit (e||NR<11)?3:0}' "$1"; rc=$?; case "$rc" in 0) ;; 3) bad "보관본 머리 아홉 줄이나 안내 줄의 꼴이 다르다: $(rel "$1")" ;; *) die "awk 종료 코드 ${rc}: arhead" ;; esac
    count -F -e '{%' -e '{{' "$1"; eq "보관본 원본에 Liquid가 ${N}줄 있다: $(rel "$1")" "$N" 0; }
archivesmode() { # archivesmode <make|selftest|draft|commit> <폴더|sha|label>
    am=$1; as=$2
    case "$am" in
        selftest) aT=$R; aP=$R; aE=$(plus "$(today)" 8) || die 'date' ;;
        *) full TERMS_ARCHIVE_SRC PP_ARCHIVE_SRC || return 0; aT=$(ev TERMS_ARCHIVE_SRC); aP=$(ev PP_ARCHIVE_SRC); aE=$(ev EFFECTIVE_DATE)
           isdate "$aE" || { bad 'EVIDENCE에 EFFECTIVE_DATE가 없거나 날짜 꼴이 아니다'; return 0; } ;;
    esac
    arexp "$aT" "$aP" "$aE" "$W/a-exp"
    case "$am" in
        make) aX=$as; while [ ! -d "$aX" ]; do aX=$(dirname -- "$aX"); done; aX=$(cd "$aX" && pwd -P) || die '대상 폴더'; aTP=$(pwd -P)
            case "$aX/" in "$aTP"/*) die '대상 폴더가 저장소 안이다 (저장소 밖 폴더를 준다)' ;; esac
            mkdir -p "$as" || die "mkdir: 대상 폴더"; aR=$(cd "$as" && pwd -P) || die '대상 폴더'
            case "$aR/" in "$aTP"/*) die '대상 폴더가 저장소 안이다 (저장소 밖 폴더를 준다)' ;; esac
            for af in "${ARF[@]}"; do mkdir -p "$aR/${af%/index.html}" && cp "$W/a-exp/$af" "$aR/$af" || die "쓰기 ${af}"; done
            printf 'OK 보관본 기대 파일 셋을 저장소 밖 폴더에 썼다\n' ;;
        selftest) unpack "$R" "$W/a-st"; for af in "${ARF[@]}"; do mkdir -p "$W/a-st/${af%/index.html}" && cp "$W/a-exp/$af" "$W/a-st/$af" || die "복사 ${af}"; done
            build "$W/a-st" "$W/a-sto"
            for af in "${ARF[@]}"; do arhead "$W/a-st/$af"
                count -F 'name="robots"' "$W/a-sto/$af"; eq "보관본 출력의 name=\"robots\" 줄이 ${N}개다: ${af}" "$N" 1
                case "$af" in privacy-policy/*) aO="$W/a-to/$PP" ;; terms/*) aO="$W/a-to/$TM" ;; *) aO="$W/a-to/$LT" ;; esac
                body "$W/a-sto/$af" "$W/a-b1" && body "$aO" "$W/a-b0" && { sed -n 10p "$W/a-st/$af"; cat "$W/a-b0"; } > "$W/a-b2" && same "보관본 출력 본문이 안내 줄 + 원본 본문이 아니다: ${af}" "$W/a-b1" "$W/a-b2"
            done; printf 'OK 보관본 셋을 원격 main(%s)으로 만들어 빌드했다 (시행일은 KST 오늘+8)\n' "${R:0:12}" ;;
        draft) for af in "${ARF[@]}"; do if [ -f "$af" ]; then same "작업 트리의 ${af}가 기대 파일과 다르다" "$W/a-exp/$af" "$af"; else bad "작업 트리에 ${af}가 없다"; fi; done ;;
        commit) want "$as" '보관본 커밋' "${ARF[@]}"; subj "$as" feat: '보관본 커밋'; trailer "$as"
            for af in "${ARF[@]}"; do git show "${as}:${af}" > "$W/a-c" 2> /dev/null || { bad "보관본 커밋에 ${af}가 없다"; continue; }; same "보관본 커밋의 ${af}가 기대 파일과 다르다" "$W/a-exp/$af" "$W/a-c"; done ;;
    esac; }
# ── 시행일 (모드 계약 8) ── 임시 폴더 이름은 e-로 시작한다
EFFF=(_data/company.yml "$DD" "$LT" "$PP" "$SU" "$TM")
# spots <빌드 출력> <결과 폴더>: BIZ-08 자리마다 파일 하나와 목록(번호 TAB 자리 이름 TAB ps|s)을 쓴다. 페이지 전체가 아니라 자리마다 자른다
spots() { so=$1; sd=$2; mkdir -p "$sd" || die mkdir; : > "$sd/list"; si=0
    (cd "$so" && find . -type f -name index.html) | sed 's|^\./||' | LC_ALL=C sort > "$sd/pages" || die find
    while IFS= read -r spg; do si=$((si + 1)); awk '/<footer class="rp-foot">/{f=1} f{print} f&&/<\/footer>/{exit}' "$so/$spg" > "$sd/$si" || die awk; printf '%s\t%s\tps\n' "$si" "${spg} 푸터" >> "$sd/list"; done < "$sd/pages"
    for sx in "${SU}:contact:ps" "${PP}:officer:ps" "${PP}:location:ps" "${LT}:operator:ps" "${LT}:manager:ps" "${TM}:reports:s" "${PP}:rights:s" "${LT}:rights:s"; do
        IFS=: read -r sf sid sk <<< "$sx"; si=$((si + 1)); sec "$so/$sf" "$sid" > "$sd/$si" || : > "$sd/$si"; printf '%s\t%s\t%s\n' "$si" "${sf} #${sid}" "$sk" >> "$sd/list"; done
    si=$((si + 1)); awk '/<h2>문의처<\/h2>/{f=1} f{print} f&&/<\/section>/{exit}' "$so/$DD" > "$sd/$si" 2> /dev/null || : > "$sd/$si"; printf '%s\t%s\tps\n' "$si" "${DD} 문의처" >> "$sd/list"; }
effectivemode() { # effectivemode <draft|commit> <sha|label>
    em=$1; es=$2
    full PP_ARCHIVE_SRC || return 0; eB=$(ev PP_ARCHIVE_SRC); eE=$(ev EFFECTIVE_DATE)
    isdate "$eE" || { bad 'EVIDENCE에 EFFECTIVE_DATE가 없거나 날짜 꼴이 아니다'; return 0; }; eK=$(kr "$eE")
    unpack "$eB" "$W/e-bsrc"; build "$W/e-bsrc" "$W/e-b"
    cp -R "$W/e-bsrc" "$W/e-b2src" || die '복사 e-b2src'; setval "$W/e-b2src" support_email next_support_email || return 0; setval "$W/e-b2src" phone next_phone || return 0; build "$W/e-b2src" "$W/e-b2"
    if [ "$em" = draft ]; then snap "$W/e-tsrc"; else unpack "$es" "$W/e-tsrc"; fi; build "$W/e-tsrc" "$W/e-t"
    # _data: 임시 키 없음, 새 값 = B의 임시 키 값, 그 밖은 B와 같음, phone 줄 주석에 「칸만」 없음
    ruby -ryaml -e 'b, t = ARGV; bh = YAML.safe_load(File.read(b, encoding: "UTF-8")) || {}; tt = File.read(t, encoding: "UTF-8"); th = YAML.safe_load(tt) || {}
        nx = th.keys.grep(/\Anext_/); puts "E _data에 임시 키가 #{nx.size}개 남았다" unless nx.empty?
        puts "E _data의 phone이 B의 next_phone과 다르다" unless !bh["next_phone"].to_s.empty? && th["phone"] == bh["next_phone"]
        puts "E _data의 support_email이 B의 next_support_email과 다르다" unless !bh["next_support_email"].to_s.empty? && th["support_email"] == bh["next_support_email"]
        rest = ->(h) { h.reject { |k, _| k.start_with?("next_") || %w[phone support_email].include?(k) } }
        (rest.(th).keys | rest.(bh).keys).sort.each { |k| puts "E _data의 #{k}가 B와 다르다" unless rest.(th)[k] == rest.(bh)[k] }
        puts "E _data의 phone 줄 주석에 「칸만」이 남았다" if tt.lines.any? { |l| l.start_with?("phone:") && l.include?("칸만") }' \
        "$W/e-bsrc/_data/company.yml" "$W/e-tsrc/_data/company.yml" > "$W/e-data" 2> /dev/null || die '_data 비교 ruby'
    while IFS= read -r el; do case "$el" in 'E '*) bad "${el#E }" ;; esac; done < "$W/e-data"
    eq "임시 키를 읽는 사이트 파일이 남았다: $(readers "$W/e-tsrc")" "$(readers "$W/e-tsrc")" ''
    # 새 연락처가 보이는 자리 (BIZ-08). P·S는 새 값의 escape 글자이고 찍지 않는다
    eP=$(val "$W/e-tsrc" phone) || die val; eS=$(val "$W/e-tsrc" support_email) || die val; OLDE=$(esc "$OLDV") || die esc
    if [ -z "$eP" ] || [ -z "$eS" ]; then bad '새 phone이나 support_email 값이 비었다'; else
        eP=$(esc "$eP") || die esc; eS=$(esc "$eS") || die esc
        spots "$W/e-t" "$W/e-tsp"; spots "$W/e-b" "$W/e-bsp"
        while IFS="$(printf '\t')" read -r si sn sk; do
            count -F -e "$eS" "$W/e-tsp/$si"; eNs=$N; eNp=1; [ "$sk" = ps ] && { count -F -e "$eP" "$W/e-tsp/$si"; eNp=$N; }
            eo=1; [ "$eNp" -ge 1 ] || { bad "새 전화가 보이지 않는다: ${sn}"; eo=0; }; [ "$eNs" -ge 1 ] || { bad "새 지원 이메일이 보이지 않는다: ${sn}"; eo=0; }
            [ "$eo" = 1 ] && printf 'OK 새 연락처 %s\n' "$sn"
        done < "$W/e-tsp/list"
        while IFS="$(printf '\t')" read -r si sn sk; do [ "$sk" = ps ] || continue
            count -F -e "$eP" "$W/e-bsp/$si"; eq "새 전화가 B 빌드(phone이 빈 값)에서도 보인다 — 자리 셈이 가르지 못한다: ${sn}" "$N" 0
        done < "$W/e-bsp/list"
    fi
    (cd "$W/e-t" && grep -rlF '바뀝니다' .) > "$W/e-nt"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; count '' "$W/e-nt"; eq "시행일 출력에 「바뀝니다」가 든 파일이 ${N}개다 (공지 문단이 남음)" "$N" 0
    for ef in index.html privacy-policy/2026-11-30/index.html privacy-policy/2026-12-01/index.html privacy-policy/2026-12-01-2/index.html privacy-policy/2026-12-04/index.html; do
        same "${ef} 출력이 B′(B에 새 값을 넣은 빌드)와 다르다" "$W/e-b2/$ef" "$W/e-t/$ef"; done
    for ef in "$SU" "$DD"; do
        grep -vF 'class="rp-legal-updated"' "$W/e-b2/$ef" > "$W/e-x1"; grep -vF 'class="rp-legal-updated"' "$W/e-t/$ef" > "$W/e-x2"; same "${ef}가 updated 줄 밖에서 B′와 다르다" "$W/e-x1" "$W/e-x2"
        case "$(updl "$W/e-t/$ef")" in *"$eK"*) ;; *) bad "${ef}의 updated가 시행일이 아니다 (D-15)" ;; esac; done
    for ef in "$PP" "$TM" "$LT"; do et="$W/e-t/$ef"; eb="$W/e-b2/$ef"; ek=${ef%%/*}
        [ -f "$et" ] || { bad "시행일 출력에 ${ef}가 없다"; continue; }
        case "$(updl "$et")" in *"$eK"*) ;; *) bad "${ef}의 updated가 시행일이 아니다" ;; esac
        grep -o '<section id="[^"]*">' "$eb" | sed 's/<section id="//; s/">//' > "$W/e-ids" || die 'grep section id'
        while IFS= read -r eid; do [ "$eid" = history ] && continue
            if sec "$eb" "$eid" > "$W/e-s1" && sec "$et" "$eid" > "$W/e-s2"; then same "${ef}: #${eid} 조항이 B′와 다르다" "$W/e-s1" "$W/e-s2"; else bad "${ef}: #${eid} 조항을 꺼내지 못했다"; fi
        done < "$W/e-ids"
        body "$et" "$W/e-tb" && body "$eb" "$W/e-bb" && { tops "$W/e-tb" "$W/e-tt"; tops "$W/e-bb" "$W/e-bt"
            eq "${ef}: 소개 문단이 B′와 다르다" "$(grep -F '(이하 "회사")' "$W/e-tt")" "$(grep -F '(이하 "회사")' "$W/e-bt")"
            count -F '바뀝니다' "$W/e-tt"; eq "${ef}: 본문에 공지 문단이 남았다" "$N" 0; }
        secf "$et" history "$W/e-th" && secf "$W/e-b/$ef" history "$W/e-bh" && secf "$W/e-tsrc/$ef" history "$W/e-sh" || continue
        case "$ek" in privacy-policy) eh=eff-pp ;; terms) eh=eff-tm ;; *) eh=eff-lt ;; esac
        KRE=$eK; MDN=; NEWE=$eS; NEWP=$eP; export KRE MDN OLDE NEWE NEWP; histrun "$ef" "$eh" "$W/e-th" "$W/e-bh" "$W/e-sh" "$W/e-reason"
        figs "$et"
    done
    if [ "$em" = draft ]; then archivesmode draft draft; elif full ARCHIVES_SHA; then archivesmode commit "$(ev ARCHIVES_SHA)"; fi
    # URL 대장과 이름 표 (T 원본)
    for eu in privacy-policy/2026-12-05/ terms/2026-12-01/ location-terms/2026-12-01/; do
        eN=$(awk -F'|' -v u="/$eu" '{x=$2; gsub(/^[ `]+|[ `]+$/, "", x); sub(/^https:\/\/[^\/]*/, "", x)} x == u {n++; s=$4; gsub(/^ +| +$/, "", s); if (index(s, "라이브") == 1) l++} END{printf "%d %d", n, l}' "$W/e-tsrc/$URLSF") || die 'awk URLS'
        eq "URL 대장에 ${eu} 행이 하나가 아니거나 「라이브」로 시작하지 않는다 (행·라이브 ${eN})" "$eN" '1 1'; done
    awk -F'|' 'index($0, "| 지원 이메일 |") == 1' "$W/e-tsrc/$NAMESF" > "$W/e-nm" || die 'awk NAMES'; count '' "$W/e-nm"
    if [ "$N" != 1 ]; then bad "이름 표의 지원 이메일 행이 ${N}개다"; else
        eSv=$(val "$W/e-tsrc" support_email) || die val
        grep -qF -- "$eSv" "$W/e-nm" || bad '이름 표 지원 이메일 행에 지금 support_email 값이 없다'
        grep -qF -- "$OLDV" "$W/e-nm" || bad '이름 표 지원 이메일 행에 옛 지원 주소가 없다'
        grep -qF '계속 받음' "$W/e-nm" || bad '이름 표 지원 이메일 행에 「계속 받음」이 없다'; fi
    if [ "$em" = commit ]; then
        full ARCHIVES_SHA EFFECTIVE_SHA EFF_DOCS_SHA || return 0; eA=$(ev ARCHIVES_SHA); eF=$(ev EFFECTIVE_SHA)
        eq 'EVIDENCE의 EFF_DOCS_SHA가 판정한 커밋이 아니다' "$(ev EFF_DOCS_SHA)" "$es"
        anc "$eA" "$eF" || bad 'ARCHIVES_SHA가 EFFECTIVE_SHA의 조상이 아니다'; anc "$eF" "$es" || bad 'EFFECTIVE_SHA가 EFF_DOCS_SHA의 조상이 아니다'
        want "$eF" '시행일 커밋' "${EFFF[@]}"; subj "$eF" feat: '시행일 커밋'; trailer "$eF"
        want "$es" '시행일 문서 커밋' "$NAMESF" "$URLSF"; subj "$es" docs: '시행일 문서 커밋'; trailer "$es"
        blobs "$es" "${ARF[@]}" "${EFFF[@]}" "$NAMESF" "$URLSF"
        eV=$(ev EFF_BLOBS); [ -n "$eV" ] || bad 'EVIDENCE에 EFF_BLOBS가 없다'; [ -z "$eV" ] || eq '열한 파일의 LISTHASH가 EVIDENCE의 EFF_BLOBS와 다르다' "$BLH" "$eV"
        scripts/check-site.sh "$es" || bad 'check-site 실패'
    else blobs work "${ARF[@]}" "${EFFF[@]}" "$NAMESF" "$URLSF"; scripts/check-site.sh || bad 'check-site 실패'; fi
    cat "$W/blobs-out"; }
# ── 기록 판정 공통 ──
# evs <EVIDENCE> <머리 줄> <이름>: 머리 줄 뒤에 있는 그 이름의 마지막 값(없으면 빈 값)
evs() { awk -v h="$2" -v k="$3=" '$0==h && !H {H=1; next} H && index($0,k)==1 {v=substr($0,length(k)+1)} END{printf "%s", v}' "$1" || die 'awk evs'; }
# jbad: 판정 함수의 실패. 음성 사본 시험(JQ=1)에서는 FAIL을 세지 않고 JE만 센다
jbad() { JE=$((JE + 1)); if [ "${JQ:-0}" = 1 ]; then printf '  (음성 사본에서 잡음) %s\n' "$*"; else bad "$*"; fi; }
# addrs <파일>: 메일 주소 꼴 줄 수를 N에 넣는다
addrs() { count -E '[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.' "$1"; }
# negs <판정 함수> <양성 파일> <음성 설명|파일…>: 양성은 실패 0, 음성은 실패 1건 이상이어야 한다(판정 꼴 증명)
negs() { ngf=$1; ngp=$2; shift 2
    JE=0; JQ=0; ng0=$ERR; "$ngf" "$ngp"; [ "$ERR" -eq "$ng0" ] && printf 'OK 양성 사본이 통과했다\n' || bad '양성 사본이 통과하지 못했다'
    for ngx in "$@"; do JQ=1; JE=0; "$ngf" "${ngx##*|}"; JQ=0
        if [ "$JE" -ge 1 ]; then printf 'OK 음성 사본(%s)을 잡았다 (%s건)\n' "${ngx%|*}" "$JE"; else bad "음성 사본(${ngx%|*})이 통과했다"; fi; done; }
# ── 수신 게이트 (모드 계약 4) ──
RCHEAD='## 10.1-02 수신 게이트'
rcjudge() { rf=$1; JE=0
    count -xF "$RCHEAD" "$rf"; [ "$N" -ge 1 ] || jbad "EVIDENCE에 「${RCHEAD}」 절이 없다"
    ra=$(evs "$rf" "$RCHEAD" ALIAS_REMOVED_AT); rg=$(evs "$rf" "$RCHEAD" GROUP_CREATED_AT); rok=1
    istime "$ra" || { jbad 'ALIAS_REMOVED_AT가 KST 시각(YYYY-MM-DD HH:MM) 꼴이 아니다'; rok=0; }
    istime "$rg" || { jbad 'GROUP_CREATED_AT가 KST 시각(YYYY-MM-DD HH:MM) 꼴이 아니다'; rok=0; }
    if [ "$rok" = 1 ] && [ ! "$ra" \< "$rg" ]; then jbad '그룹을 별칭을 지우기 전에 만들었다 (GROUP_CREATED_AT가 ALIAS_REMOVED_AT 뒤가 아니다)'; fi
    for rkv in RECV_HISTORY=off RECV_MODERATION=none RECV_SPAM=post RECV_POST=anyone RECV_MEMBER=each RECV_MANAGER=yes RECV_FIRST_NEW=inbox RECV_FIRST_OLD=inbox RECV_NEW=4/4 RECV_OLD=4/4 RECV_HELD=0 RECV_GROUP_CONV=0; do
        [ "$(evs "$rf" "$RCHEAD" "${rkv%%=*}")" = "${rkv#*=}" ] || jbad "${rkv%%=*}가 ${rkv#*=}가 아니다"; done
    case "$(evs "$rf" "$RCHEAD" OLD_SENDAS)" in ok|reverified) ;; *) jbad 'OLD_SENDAS가 ok·reverified 가운데 하나가 아니다' ;; esac
    rd=$(evs "$rf" "$RCHEAD" RECV_DATE)
    if isdate "$rd"; then [ "$rd" \> "$(today)" ] && jbad 'RECV_DATE가 KST 오늘보다 뒤다'; else jbad 'RECV_DATE가 날짜 꼴이 아니다'; fi
    addrs "$rf"; [ "$N" -eq 0 ] || jbad "EVIDENCE에 메일 주소 꼴 줄이 ${N}개 있다"; return 0; }
recvmode() { # recvmode <drafts|->
    if [ "$1" = drafts ]; then rt=$(today)
        { printf '%s\n\n' "$RCHEAD"; printf 'ALIAS_REMOVED_AT=%s 10:00\nGROUP_CREATED_AT=%s 10:05\n' "$rt" "$rt"
          printf '%s\n' RECV_HISTORY=off RECV_MODERATION=none RECV_SPAM=post RECV_POST=anyone RECV_MEMBER=each RECV_MANAGER=yes RECV_FIRST_NEW=inbox RECV_FIRST_OLD=inbox RECV_NEW=4/4 RECV_OLD=4/4 RECV_HELD=0 RECV_GROUP_CONV=0 OLD_SENDAS=ok
          printf 'RECV_DATE=%s\n' "$rt"; } > "$W/rc-pos" || die '사본 쓰기'
        sed 's|^RECV_OLD=4/4$|RECV_OLD=3/4|' "$W/rc-pos" > "$W/rc-n1"; sed 's|^RECV_HISTORY=off$|RECV_HISTORY=on|' "$W/rc-pos" > "$W/rc-n2"
        sed 's|^RECV_HELD=0$|RECV_HELD=1|' "$W/rc-pos" > "$W/rc-n3"; grep -v '^OLD_SENDAS=' "$W/rc-pos" > "$W/rc-n4"
        { cat "$W/rc-pos"; printf '메모: x%sy.zz\n' '@'; } > "$W/rc-n5" || die '사본 쓰기'
        for rn in 1 2 3 4 5; do cmp -s "$W/rc-pos" "$W/rc-n${rn}" && die "음성 사본 ${rn}이 양성 사본과 같다"; done
        negs rcjudge "$W/rc-pos" 'RECV_OLD=3/4|'"$W/rc-n1" 'RECV_HISTORY=on|'"$W/rc-n2" 'RECV_HELD=1|'"$W/rc-n3" 'OLD_SENDAS 없음|'"$W/rc-n4" '주소 꼴 줄|'"$W/rc-n5"
    else [ -f "$EVI" ] || die "EVIDENCE가 없다"; rcjudge "$EVI"; fi; }
# ── 발신 준비 (모드 계약 6) ──
RLHEAD='## 10.1-05 발신 준비'
# rldig <이름> <유형> <출력>: dig 출력은 임시 파일에만 쓰고 찍지 않는다
rldig() { dig +short +time=5 +tries=2 "$1" "$2" > "$3"; rc=$?; [ "$rc" -eq 0 ] || die "dig 종료 코드 ${rc} (${2})"; }
relaydns() {
    command -v dig > /dev/null || die 'dig가 없다'
    rlm=$(val . next_support_email) || die val; [ -n "$rlm" ] || { rlm=$(val . support_email) || die val; }
    rld=${rlm#*@}; [ -n "$rld" ] && [ "$rld" != "$rlm" ] || die '_data의 지원 주소에서 도메인을 읽지 못했다'
    rls=$(ev DKIM_SELECTOR); [ -n "$rls" ] || rls=google
    case "$rls" in *[!A-Za-z0-9-]*) die 'DKIM_SELECTOR가 낱말이 아니다' ;; esac
    rldig "${rls}._domainkey.${rld}" TXT "$W/rl-dk"; rlk=$(LC_ALL=C awk 'index($0,"\"v=DKIM1")==1{n++} END{print n+0}' "$W/rl-dk") || die 'awk DKIM'
    [ "$rlk" = 1 ] || bad "조직 도메인 DKIM 레코드가 하나가 아니다 (${rlk}개)"
    rldig "$rld" TXT "$W/rl-txt"; rlp=$(LC_ALL=C awk 'index($0,"\"v=spf1")==1{n++; if (index($0,"include:_spf.google.com")) m++} END{printf "%d %d", n, m}' "$W/rl-txt") || die 'awk SPF'
    [ "$rlp" = '1 1' ] || bad "조직 도메인 SPF 줄이 맞지 않다 (v=spf1 ${rlp%% *}줄)"
    rldig "$rld" MX "$W/rl-mx"; rlx=$(LC_ALL=C awk 'NF{n++} END{print n+0}' "$W/rl-mx") || die 'awk MX'
    [ "$rlx" -ge 1 ] || bad '조직 도메인 MX가 없다'
    printf 'OK dig: 조직 도메인 DKIM 레코드 %s개, v=spf1 줄 %s개, MX %s줄 (이름과 값은 찍지 않음)\n' "$rlk" "${rlp%% *}" "$rlx"; }
# rlmail101 <EVIDENCE> <RELAY_RESULT>: 머리 줄 뒤의 RELAY_MAIL·RELAY_AUTH 줄 수·꼴·짝, D-34 다시 보내기, 메일마다 마지막 값으로 한 D-29 계산(①②가 각자 받은편지함, 반송 없음이면 pass).
#   실패마다 「E 설명」, 끝에 「C <계산 값|bad>」를 $W/rl-mail에 쓴다 (Phase 10 rlmail의 꼴)
rlmail101() { LC_ALL=C awk -v h="$RLHEAD" -v R="$2" '
    BEGIN{S="^(pass|fail|softfail|neutral|none|temperror|permerror)$"; D="^(pass|fail|neutral|none|policy|temperror|permerror)$"}
    $0==h && !H {H=NR; next}
    !H {next}
    /^RELAY_MAIL[123]=/ {k=substr($0, 11, 1); m[k]++; mv[k, m[k]]=substr($0, 13)}
    /^RELAY_AUTH[123]=/ {k=substr($0, 11, 1); a[k]++; av[k, a[k]]=substr($0, 13)}
    END{
        fb=0
        for (k = 1; k <= 3; k++) {
            kb=0; mx=(k == 3) ? 1 : 2; mk=m[k] + 0; ak=a[k] + 0
            if (mk < 1 || mk > mx) {print "E RELAY_MAIL" k " 줄이 " mk "개다 (메일 " k "은 " (k == 3 ? "한 줄" : "한두 줄") ")"; kb=1}
            if (mk != ak) {print "E RELAY_MAIL" k "(" mk "줄)와 RELAY_AUTH" k "(" ak "줄)의 줄 수가 다르다"; kb=1}
            for (i = 1; i <= mk; i++) {
                n=split(mv[k, i], f, ":"); arr=(f[3] == "inbox" || f[3] == "spam")
                if (!(n == 3 && f[1] == k && ((f[2] ~ /^[123]$/ && arr) || (f[2] == "none" && (f[3] == "bounce" || f[3] == "none"))))) {
                    print "E RELAY_MAIL" k "의 " i "번째 값이 <k>:<1|2|3|none>:<inbox|spam|bounce|none> 꼴이 아니다"; kb=1; continue }
                cond[k, i]=((f[2] != "none" && f[2] != k) || (f[2] == "none" && f[3] == "none"))
                if (i > ak) continue
                g=split(av[k, i], e, ":")
                if (arr) pr=(g == 3 && e[1] == k && e[2] ~ S && e[3] ~ D); else pr=(av[k, i] == k ":nomail")
                if (!pr) {print "E RELAY_AUTH" k "의 " i "번째 값이 RELAY_MAIL" k "의 짝 꼴이 아니다 (" (arr ? "도착: <k>:<SPF>:<DKIM>" : "받은 메일 없음: <k>:nomail") ")"; kb=1}
            }
            if (kb) {fb=1; continue}
            if (mk == 2 && !cond[k, 1]) print "E RELAY_MAIL" k "의 첫 줄이 다시 보낼 조건(다른 메일함 도착이나 안 옴)이 아닌데 다시 보낸 줄이 있다 (D-34)"
            if (k < 3 && mk == 1 && R != "pass" && cond[k, 1]) print "E RELAY_MAIL" k "가 다시 보낼 조건인데 다시 보낸 줄이 없다 (RELAY_RESULT가 pass가 아님, D-34)"
        }
        if (fb) {print "C bad"; exit}
        bo=0; sp=0
        for (k = 1; k <= 3; k++) { split(mv[k, m[k]], f, ":"); if (f[3] == "bounce") bo=1; if (k < 3 && f[3] == "spam") sp=1 }
        if (!bo && mv[1, m[1]] == "1:1:inbox" && mv[2, m[2]] == "2:2:inbox") c="pass"; else if (bo) c="bounce"; else if (sp) c="spam"; else c="none"
        print "C " c }' "$1" > "$W/rl-mail" || die 'awk: 메일별 값'; }
# rlsec <EVIDENCE> <출력>: ## 10.1-05 발신 준비 절(머리 줄부터 다음 「## 」 줄 앞까지)
rlsec() { LC_ALL=C awk -v h="$RLHEAD" '$0==h{f=1;print;next} f&&/^## /{exit} f' "$1" > "$2" || die 'awk 발신 준비 절'; }
# rljudge101 <EVIDENCE>: 발신 준비 기록의 값 판정(값은 찍지 않음). 실패는 jbad, 수는 JE
rljudge101() { rf=$1; JE=0; rv() { evs "$rf" "$RLHEAD" "$1"; }
    count -xF "$RLHEAD" "$rf"; [ "$N" -ge 1 ] || jbad "EVIDENCE에 「${RLHEAD}」 절이 없다"
    case "$(rv DKIM_SELECTOR)" in ''|*[!A-Za-z0-9-]*) jbad 'DKIM_SELECTOR가 낱말이 아니다' ;; esac
    case "$(rv DKIM_BITS)" in 2048|1024) ;; *) jbad 'DKIM_BITS가 2048이나 1024가 아니다' ;; esac
    for rkv in DKIM_ADMIN=authenticating SENDAS_NEW=verified APPLE_ROWS=4 APPLE_ADDED=domain+address RELAY_PRE_DKIM=pass RELAY_PRE_DKIM_D=org RELAY_CLEANUP=app-withdrawal; do
        [ "$(rv "${rkv%%=*}")" = "${rkv#*=}" ] || jbad "${rkv%%=*}가 ${rkv#*=}가 아니다"; done
    case "$(rv APPLE_SPF)" in ''|*[[:space:]]*) jbad 'APPLE_SPF가 비었거나 낱말이 아니다' ;; esac
    case "$(rv RELAY_PRE_RP)" in ours|other) ;; *) jbad 'RELAY_PRE_RP가 ours·other 가운데 하나가 아니다' ;; esac
    case "$(rv RELAY_PRE_SPF)" in pass|fail|softfail|neutral|none) ;; *) jbad 'RELAY_PRE_SPF가 pass·fail·softfail·neutral·none 가운데 하나가 아니다' ;; esac
    isdate "$(rv RELAY_DATE)" || jbad 'RELAY_DATE가 날짜 꼴이 아니다'; isdate "$(rv APP_ASK)" || jbad 'APP_ASK가 날짜 꼴이 아니다'
    rlR=$(rv RELAY_RESULT); rlmail101 "$rf" "$rlR"
    while IFS= read -r rll; do case "$rll" in 'E '*) jbad "${rll#E }" ;; esac; done < "$W/rl-mail"
    rlC=$(LC_ALL=C awk '/^C /{print $2}' "$W/rl-mail") || die 'awk rl-mail'
    [ "$rlC" = bad ] || [ "$rlC" = "$rlR" ] || jbad "RELAY_RESULT가 메일마다 마지막 값으로 계산한 값(${rlC})과 다르다 (D-29·D-34)"
    [ "$rlR" = pass ] || jbad 'RELAY_RESULT가 pass가 아니다'
    rlsec "$rf" "$W/rl-sec"; addrs "$W/rl-sec"; [ "$N" -eq 0 ] || jbad "발신 준비 절에 메일 주소 꼴 줄이 ${N}개 있다 (D-31)"
    LC_ALL=C tr '[:upper:]' '[:lower:]' < "$W/rl-sec" > "$W/rl-sec2" || die tr
    count -E '(^|[^a-z0-9-])[a-z0-9-]+\.(com|net|org|kr|io|app|dev|me)([^a-z0-9-]|$)' "$W/rl-sec2"; [ "$N" -eq 0 ] || jbad "발신 준비 절에 호스트 이름 꼴 줄이 ${N}개 있다 (D-31)"
    return 0; }
relaymode() { # relaymode <dns|drafts|->
    case "$1" in
        dns) relaydns ;;
        drafts) rt=$(today)
            { printf '%s\n\n' "$RLHEAD"; printf '%s\n' DKIM_SELECTOR=google DKIM_BITS=2048 DKIM_ADMIN=authenticating SENDAS_NEW=verified APPLE_ROWS=4 APPLE_ADDED=domain+address APPLE_SPF=pass \
                RELAY_PRE_RP=ours RELAY_PRE_SPF=pass RELAY_PRE_DKIM=pass RELAY_PRE_DKIM_D=org RELAY_MAIL1=1:1:inbox RELAY_AUTH1=1:pass:pass RELAY_MAIL2=2:2:inbox RELAY_AUTH2=2:pass:pass \
                RELAY_MAIL3=3:3:spam RELAY_AUTH3=3:pass:pass "RELAY_DATE=${rt}" RELAY_RESULT=pass RELAY_CLEANUP=app-withdrawal "APP_ASK=${rt}"; } > "$W/rl-pos" || die '사본 쓰기'
            sed 's|^RELAY_MAIL2=2:2:inbox$|RELAY_MAIL2=2:2:spam|' "$W/rl-pos" > "$W/rl-n1"
            sed -e 's|^RELAY_MAIL3=3:3:spam$|RELAY_MAIL3=3:none:bounce|' -e 's|^RELAY_AUTH3=3:pass:pass$|RELAY_AUTH3=3:nomail|' "$W/rl-pos" > "$W/rl-n2"
            grep -v '^APPLE_ADDED=' "$W/rl-pos" > "$W/rl-n3"; sed 's|^RELAY_PRE_DKIM_D=org$|RELAY_PRE_DKIM_D=other|' "$W/rl-pos" > "$W/rl-n4"
            { cat "$W/rl-pos"; printf '메모: 보낸 곳 %s.%s\n' relay-host com; } > "$W/rl-n5" || die '사본 쓰기'
            for rn in 1 2 3 4 5; do cmp -s "$W/rl-pos" "$W/rl-n${rn}" && die "음성 사본 ${rn}이 양성 사본과 같다"; done
            negs rljudge101 "$W/rl-pos" '②가 2:2:spam|'"$W/rl-n1" '③이 bounce|'"$W/rl-n2" 'APPLE_ADDED 없음|'"$W/rl-n3" 'RELAY_PRE_DKIM_D=other|'"$W/rl-n4" '절 안에 호스트 이름 꼴|'"$W/rl-n5" ;;
        *) relaydns; [ -f "$EVI" ] || die "EVIDENCE가 없다"; rljudge101 "$EVI" ;;
    esac; }
# ── 기준·규칙 문서 (모드 계약 9) ── 임시 폴더 이름은 d-로 시작한다
STALE101='보관본 ?넷|(열|10) ?개? ?페이지|페이지는? ?(열|10) ?개|연락 수단은 지원 이메일 하나|두 약관의 보관본은 아직|연락은 공개 이메일로만'
DISP=(.planning/phases/06-data-deletion-rewrite/06-REVIEW-DISPOSITION.md .planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md .planning/phases/08-terms-location-terms/08-REVIEW-DISPOSITION.md .planning/phases/08.1-privacy-policy-revision/08.1-REVIEW-DISPOSITION.md)
DOCSB=(.planning/REQUIREMENTS.md .planning/baseline/DECISIONS.md .planning/baseline/DATA-INVENTORY.md .planning/baseline/USER-TASKS.md "${DISP[@]}")
DOCSR=(CLAUDE.md .claude/CLAUDE.md .planning/PROJECT.md .planning/codebase/CONVENTIONS.md .planning/codebase/ARCHITECTURE.md .planning/codebase/STACK.md .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md .planning/codebase/CONCERNS.md)
# within <커밋> <설명> <허용 파일…>: 바꾼 파일이 모두 허용 목록 안
within() { wc0=$1; wl=$2; shift 2; wn=0; for wp in $(files "$wc0"); do case " $* " in *" ${wp} "*) ;; *) wn=$((wn + 1)) ;; esac; done; eq "${wl} ${wc0:0:12}가 정한 파일 밖을 ${wn}개 바꿨다" "$wn" 0; }
docsmode() { # docsmode <규칙 문서 커밋|빈 값>
    dK=$1; [ -n "$dK" ] || { full DOCS_RULES_SHA || return 0; dK=$(ev DOCS_RULES_SHA); }
    full DOCS_BASE_SHA EFF_DOCS_SHA || return 0; dB=$(ev DOCS_BASE_SHA); dE=$(ev EFFECTIVE_DATE)
    isdate "$dE" || { bad 'EVIDENCE에 EFFECTIVE_DATE가 없거나 날짜 꼴이 아니다'; return 0; }
    within "$dB" '기준 문서 커밋' "${DOCSB[@]}"; subj "$dB" docs: '기준 문서 커밋'; trailer "$dB"
    within "$dK" '규칙 문서 커밋' "${DOCSR[@]}"; subj "$dK" docs: '규칙 문서 커밋'; trailer "$dK"
    anc "$(ev EFF_DOCS_SHA)" "$dB" || bad 'EFF_DOCS_SHA가 DOCS_BASE_SHA의 조상이 아니다'; anc "$dB" "$dK" || bad 'DOCS_BASE_SHA가 규칙 문서 커밋의 조상이 아니다'
    # 두 커밋의 추가된 줄에 시행일 글자가 없다(키 이름 EFFECTIVE_DATE로만 가리킨다)
    for dc in "$dB" "$dK"; do git diff "${DIFF[@]}" "${dc}^" "$dc" > "$W/d-diff" || die 'git diff 문서 커밋'
        grep '^+' "$W/d-diff" > "$W/d-add"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
        count -F -e "$dE" -e "$(kr "$dE")" "$W/d-add"; eq "문서 커밋 ${dc:0:12}이 시행일을 글자로 ${N}줄 더했다" "$N" 0; done
    unpack "$dK" "$W/d-src"; dS="$W/d-src"
    dA1='/^## 이번 마일스톤 방침/{f=1;print;next} f&&(/^## /||/^<!-- GSD/){exit} f{print;n++} END{if(!n)exit 3}'
    aw "$W/d-a1" '루트 CLAUDE.md 방침 구간이 없다' "$dA1" "$dS/CLAUDE.md" && aw "$W/d-a2" '.claude/CLAUDE.md 방침 구간이 없다' "$dA1" "$dS/.claude/CLAUDE.md" \
        && same '두 CLAUDE.md의 방침 구간이 다르다' "$W/d-a1" "$W/d-a2"
    cp -R "$dS" "$W/d-gen" || die '복사: d-gen'
    node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md --project-dir "$W/d-gen" > /dev/null 2>&1 || die 'generate-claude-md'
    same '사본에서 .claude/CLAUDE.md를 다시 만들면 달라진다' "$dS/.claude/CLAUDE.md" "$W/d-gen/.claude/CLAUDE.md"
    cat "$dS/CLAUDE.md" "$dS/.claude/CLAUDE.md" "$dS/.planning/PROJECT.md" "$dS/.planning/codebase/"*.md > "$W/d-all" || die '문서 모으기'
    count -E -- "$STALE101" "$W/d-all"; eq "두 CLAUDE.md·PROJECT·원본 맵에 낡은 표기(STALE101)가 ${N}줄 있다" "$N" 0
    for dp in privacy-policy/2026-12-05/ terms/2026-12-01/ location-terms/2026-12-01/; do for df in CLAUDE.md .planning/codebase/ARCHITECTURE.md .planning/codebase/STRUCTURE.md; do
        count -F -- "$dp" "$dS/$df"; [ "$N" -ge 1 ] || bad "${df}에 ${dp}가 없다"; done; done
    for dn in TERMS_ARCHIVE_SRC PP_ARCHIVE_SRC; do dv=$(ev "$dn"); if [ "${#dv}" = 40 ]; then count -F -- "${dv:0:7}" "$dS/.planning/codebase/CONVENTIONS.md"; [ "$N" -ge 1 ] || bad "CONVENTIONS에 ${dn}의 앞 7자가 없다"; else bad "EVIDENCE의 ${dn}가 40자가 아니다"; fi; done
    dq=$dS/.planning/REQUIREMENTS.md
    awk '/\*\*SUP-02\*\*/' "$dq" > "$W/d-l"; count -F '도메인 주소)' "$W/d-l"; eq "REQUIREMENTS SUP-02 줄에 「도메인 주소)」가 ${N}줄 남았다" "$N" 0
    awk '/\*\*BIZ-03\*\*/' "$dq" > "$W/d-l"; count -F '값 없이 칸만' "$W/d-l"; eq "REQUIREMENTS BIZ-03 줄에 「값 없이 칸만」이 ${N}줄 남았다" "$N" 0
    awk 'index($0, "| 전화번호 공개 |") == 1' "$dq" > "$W/d-l"; count -F '칸만 마련' "$W/d-l"; eq "REQUIREMENTS 범위 밖 표 「전화번호 공개」 행에 「칸만 마련」이 남았다" "$N" 0
    awk 'index($0, "| 문의 메일") == 1' "$dS/.planning/baseline/DATA-INVENTORY.md" > "$W/d-l"; count '' "$W/d-l"
    if [ "$N" -ge 1 ]; then count -F 'Google 그룹' "$W/d-l"; [ "$N" -ge 1 ] || bad '데이터 목록 「문의 메일」 행에 「Google 그룹」이 없다'
        count -F '사용자 이메일 별칭' "$W/d-l"; eq '데이터 목록 「문의 메일」 행에 「사용자 이메일 별칭」이 남았다' "$N" 0; else bad '데이터 목록에 「문의 메일」 행이 없다'; fi
    for dx in "06:WR-04" "07:WR-04" "08:WR-03" "08:IN-02" "08.1:IN-01"; do
        dfile=; for dd in "${DISP[@]}"; do case "${dd##*/}" in "${dx%%:*}-REVIEW-DISPOSITION.md") dfile=$dd ;; esac; done
        ruby -ryaml -e 'fm = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")[/\A---\n(.*?)\n---\n/m, 1].to_s) || {}; f = (fm["findings"] || []).find { |x| x["id"] == ARGV[1] }
            exit(f && f["disposition"] == "fixed" ? 0 : 3)' "$dS/$dfile" "${dx#*:}" > /dev/null 2>&1; rc=$?
        case "$rc" in 0) ;; 3) bad "처분 파일 ${dx%%:*}의 ${dx#*:}가 fixed가 아니다" ;; *) die "처분 파일 읽기 ruby: ${dx}" ;; esac; done
    for dd in "${DISP[@]}"; do ruby -ryaml -e 'fm = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")[/\A---\n(.*?)\n---\n/m, 1].to_s) || {}
            exit(fm["open"].to_i == (fm["findings"] || []).count { |x| x["disposition"] == "open" } && fm.key?("open") ? 0 : 3)' "$dS/$dd" > /dev/null 2>&1; rc=$?
        case "$rc" in 0) ;; 3) bad "처분 파일 ${dd##*/}의 open: 값이 open 처분 수와 다르다" ;; *) die "처분 파일 읽기 ruby: ${dd##*/}" ;; esac; done
    printf 'OK 기준 문서 커밋 %s와 규칙 문서 커밋 %s를 봤다\n' "${dB:0:12}" "${dK:0:12}"; }
# ── 푸시 후보 (모드 계약 10) ── 임시 폴더 이름은 f-로 시작한다
# redate101 <원본> <결과> <KR 날짜|@E> <MD 날짜|@N>: 공지의 날짜 자리 줄(공지 <p>, 예정 <li>, <h3>, <figure)에서만 날짜를 바꾸고 바꾼 자리 줄 수를 찍는다
redate101() { ruby -e '
src, out, e, n = ARGV
pats = [/\A<p>.*바뀝니다.*href="#history".*<\/p>\z/, /\A<li>[^<]* 개정 예정\([^<]* 공지\)<\/li>\z/, /\A<h3>[^<]* 개정 전·후 비교<\/h3>\z/, /\A<figure tabindex="0" aria-label="[^"]* 개정 전·후 비교">\z/]
c = 0
r = File.read(src, encoding: "UTF-8").lines.map { |l| if pats.any? { |p| l.strip.match?(p) } then c += 1; l.gsub(/\d{4}년 \d{1,2}월 \d{1,2}일/, e).gsub(/\d{1,2}월 \d{1,2}일 공지/, "#{n} 공지") else l end }
File.write(out, r.join); print c' "$1" "$2" "$3" "$4" 2> "$W/f-rd-err" || die "날짜 바꾸기 ruby: $(head -n 1 "$W/f-rd-err")"; }
# datefix <커밋>: 날짜 고침 커밋이면 0 (제목 fix:, 파일이 두 약관 안, 바뀐 줄이 날짜 자리뿐)
datefix() { dfc=$1; case "$(git log -1 --format=%s "$dfc")" in fix:*) ;; *) return 1 ;; esac
    for dfp in $(files "$dfc"); do case "$dfp" in "$TM"|"$LT") ;; *) return 1 ;; esac
        git show "${dfc}^:${dfp}" > "$W/f-d0" 2> /dev/null && git show "${dfc}:${dfp}" > "$W/f-d1" 2> /dev/null || return 1
        redate101 "$W/f-d0" "$W/f-d0n" @E @N > /dev/null; redate101 "$W/f-d1" "$W/f-d1n" @E @N > /dev/null; cmp -s "$W/f-d0n" "$W/f-d1n" || return 1; done; return 0; }
inlist() { il=$1; shift; for ix in "$@"; do [ -n "$ix" ] && [ "$ix" = "$il" ] && return 0; done; return 1; }
finalmode() { # finalmode <notice|effective> <sha|빈 값>
    fm=$1; fs=$2
    if [ -z "$fs" ]; then case "$fm" in notice) fn=NOTICE_SHA ;; *) fn=EFF_PUSH_SHA ;; esac; full "$fn" || return 0; fs=$(ev "$fn"); fi
    fT=$(today); fH=$(TZ=Asia/Seoul date +%H) || die date
    # 공통: sha는 HEAD이거나 그 조상, sha 뒤에는 .planning/만, R은 sha의 조상, 머지 없음
    git merge-base --is-ancestor "$fs" HEAD || bad '푸시 후보가 HEAD이거나 HEAD의 조상이 아니다'
    { git -c core.quotepath=off log --format= --name-only "${fs}..HEAD" && git -c core.quotepath=off status --porcelain --untracked-files=all | cut -c4-; } > "$W/f-after" || die '푸시 후보 뒤 변경 목록'
    grep -v -e '^$' -e '^\.planning/' "$W/f-after" > "$W/f-out"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count '' "$W/f-out"; eq "푸시 후보 뒤 커밋이나 커밋하지 않은 변경이 .planning/ 밖에 있다 (${N}개)" "$N" 0
    anc "$R" "$fs" || bad '원격 main이 푸시 후보의 조상이 아니다'
    eq '원격 main..푸시 후보에 머지 커밋이 있다' "$(git rev-list --merges "${R}..${fs}")" ''
    # 커밋 구성 (빠진 EVIDENCE 값이 있어도 끝까지 본다)
    case "$fm" in
        notice) if [ -z "$(ev NOTICE_LIVE)" ]; then fallow=("$(ev REFACTOR_SHA)" "$(ev NOTICE_COMMIT_SHA)"); else fallow=(''); fi ;;
        *) fallow=("$(ev ARCHIVES_SHA)" "$(ev EFFECTIVE_SHA)") ;;
    esac
    fNC=$(ev NOTICE_COMMIT_SHA); fTool=$(ev TOOL_SHA); fE0=$ERR; fS=0; fD=0
    git rev-list --reverse "${R}..${fs}" > "$W/f-revs" || die rev-list
    while IFS= read -r fc; do
        if inlist "$fc" "${NOTRAILER[@]}"; then fx=0
            [ "$(kind "$fc")" = docs ] || { bad "trailer 예외 커밋 ${fc:0:12}가 문서 커밋이 아니다"; fx=1; }
            { [ "${#fTool}" = 40 ] && anc "$fc" "$fTool"; } || { bad "trailer 예외 커밋 ${fc:0:12}가 이 단계 전 커밋이 아니다 (TOOL_SHA의 조상이 아님)"; fx=1; }
            [ "$fx" = 0 ] && printf 'OK trailer 예외 %s (이 단계 전 커밋)\n' "${fc:0:12}"
        else trailer "$fc"; fi
        case "$(kind "$fc")" in
            mixed) bad "커밋 ${fc:0:12}가 사이트 파일과 문서 파일을 함께 바꿨다" ;;
            site) fS=$((fS + 1))
                if inlist "$fc" "${fallow[@]}"; then :
                elif [ "$fm" = notice ] && [ "${#fNC}" = 40 ] && anc "$fNC" "$fc" && datefix "$fc"; then printf 'OK 날짜 고침 커밋 %s\n' "${fc:0:12}"
                else bad "정하지 않은 사이트 커밋 ${fc:0:12}"; fi ;;
            *) fD=$((fD + 1)) ;;
        esac
    done < "$W/f-revs"
    [ "$ERR" -eq "$fE0" ] && printf 'OK 커밋 구성 %s개 (site %s, docs %s)\n' "$(awk 'END{print NR}' "$W/f-revs")" "$fS" "$fD"
    # 「지금 열린 심사」 표의 데이터 행 0
    git show "${fs}:${CKL}" > "$W/f-ck" 2> /dev/null || die '체크리스트 읽기'
    fO=$(awk '/^## 지금 열린 심사/{f=1;next} f&&/^## /{exit} f&&/^\|/&&!/^\|[- |]+$/&&index($0,"| 콘솔 |")!=1{n++} END{print n+0}' "$W/f-ck") || die 'awk 열린 심사'
    eq "체크리스트 「지금 열린 심사」에 데이터 행이 ${fO}개 있다 (D-14·D-26)" "$fO" 0
    [ "$((10#$fH))" -lt 21 ] || bad "KST 시각이 21시를 넘었다 (공통 규칙 9)"
    case "$fm" in
        notice)
            if [ -z "$(ev NOTICE_LIVE)" ]; then
                fA=$(ev TERMS_ARCHIVE_SRC); [ -n "$fA" ] || bad 'EVIDENCE에 TERMS_ARCHIVE_SRC가 없다'; [ -z "$fA" ] || eq 'TERMS_ARCHIVE_SRC가 원격 main이 아니다 (첫 공지 푸시)' "$fA" "$R"
                eq "KST 오늘(${fT})이 NOTICE_PLAN이 아니다" "$fT" "$(ev NOTICE_PLAN)"
                if full REFACTOR_SHA; then refactor "$(ev REFACTOR_SHA)"; fi
                [ -f "$EVI" ] && rcjudge "$EVI"
            else fP=$(ev NOTICE_APPROVED); eq '원격 main이 마지막 NOTICE_APPROVED가 아니다 (날짜 고침 다시 푸시)' "$R" "$fP"; fi
            noticebody check "$fs"
            # 승인 blob(NOTICE_COMMIT_SHA, LISTHASH = NOTICE_BLOBS)에서 날짜 자리만 지금 E·N으로 바꾼 것과 sha의 세 blob이 같다
            if full NOTICE_COMMIT_SHA && isdate "$(ev EFFECTIVE_DATE)" && isdate "$nN"; then
                blobs "$fNC" _data/company.yml "$LT" "$TM"; fB=$(ev NOTICE_BLOBS); [ -n "$fB" ] || bad 'EVIDENCE에 NOTICE_BLOBS가 없다'; [ -z "$fB" ] || eq '공지 커밋의 세 파일 LISTHASH가 NOTICE_BLOBS와 다르다' "$BLH" "$fB"
                eq '푸시 후보의 _data/company.yml이 승인 blob과 다르다' "$(git rev-parse --verify --quiet "${fs}:_data/company.yml")" "$(git rev-parse --verify --quiet "${fNC}:_data/company.yml")"
                for ff in "$LT" "$TM"; do git show "${fNC}:${ff}" > "$W/f-a0" 2> /dev/null || die "승인 blob 읽기 ${ff}"
                    fn=$(redate101 "$W/f-a0" "$W/f-a1" "$(kr "$(ev EFFECTIVE_DATE)")" "$(md "$nN")"); eq "승인 blob ${ff}의 날짜 자리가 ${fn}줄이다 (기대 4)" "$fn" 4
                    eq "푸시 후보의 ${ff}가 승인 blob에서 날짜 자리만 바꾼 것과 다르다" "$(git rev-parse --verify --quiet "${fs}:${ff}")" "$(git hash-object "$W/f-a1")"; done
            else bad '승인 blob과 비교하지 못했다 (NOTICE_COMMIT_SHA·EFFECTIVE_DATE·공지일 가운데 빠진 것이 있다)'; fi
            blobs "$fs" _data/company.yml "$LT" "$TM" ;;
        effective)
            fPA=$(ev PP_ARCHIVE_SRC); [ -n "$fPA" ] || bad 'EVIDENCE에 PP_ARCHIVE_SRC가 없다'; [ -z "$fPA" ] || eq '원격 main이 PP_ARCHIVE_SRC가 아니다' "$R" "$fPA"
            isdate "$(ev NOTICE_LIVE_DATE)" || bad 'EVIDENCE에 NOTICE_LIVE_DATE가 없다'
            eq "KST 오늘(${fT})이 EFFECTIVE_DATE가 아니다" "$fT" "$(ev EFFECTIVE_DATE)"
            relaymode -
            if full EFF_DOCS_SHA; then effectivemode commit "$(ev EFF_DOCS_SHA)"; fi
            if full DOCS_RULES_SHA; then docsmode "$(ev DOCS_RULES_SHA)"; fi
            # sha 빌드의 index.html 경로와 URL 대장의 라이브 행이 서로 같다(check-live 대장 대조를 미리 봄)
            unpack "$fs" "$W/f-src"; build "$W/f-src" "$W/f-site"
            (cd "$W/f-site" && find . -type f -name index.html) | sed -e 's|^\./||' -e 's|index\.html$||' -e 's|^|/|' | LC_ALL=C sort > "$W/f-pg" || die find
            awk -F'|' 'index($2, "`https://") { u = $2; s = $4; gsub(/^[ `]+|[ `]+$/, "", u); gsub(/^ +| +$/, "", s); if (index(s, "라이브") == 1) { sub(/^https:\/\/[^\/]*/, "", u); print u } }' "$W/f-src/$URLSF" | LC_ALL=C sort > "$W/f-ul" || die 'awk 대장'
            comm -3 "$W/f-pg" "$W/f-ul" > "$W/f-cm" || die comm; count '' "$W/f-cm"; eq "빌드의 index.html 경로와 URL 대장의 라이브 행이 ${N}개 어긋난다" "$N" 0
            blobs "$fs" "${ARF[@]}" "${EFFF[@]}" "$NAMESF" "$URLSF" ;;
    esac
    scripts/check-site.sh "$fs" || bad 'check-site 실패'
    printf '공개될 커밋 %s개\n' "$(git rev-list --count "${R}..${fs}")"; grep '^BLOB ' "$W/blobs-out"; }
# ── 모드 이름과 인자 ──
# cmt <이름> <값>: 값이 없으면 EVIDENCE 이름의 값을 쓰고, 커밋의 전체 해시인지 본다
cmt() { cv=$2; [ -n "$cv" ] || cv=$(ev "$1"); { [ "${#cv}" = 40 ] && git cat-file -e "${cv}^{commit}" 2> /dev/null; } || die "커밋의 전체 해시를 주거나 EVIDENCE에 ${1}를 적는다"; SHA=$cv; }
USAGE='사용법: 10.1-verify.sh leaks | refactor [sha] | live <sha> | recv [drafts] | notice fixture|draft|commit|check [sha] | relay [dns|drafts] | archives make <밖 폴더>|selftest|draft|commit [sha] | effective draft|commit [sha] | docs [sha] | final notice|effective [sha]'
MODE=${1:-}; ARG=${2:-}; SHA=${3:-}
case "$MODE" in
    leaks) SHA=- ;;
    refactor) cmt REFACTOR_SHA "$ARG" ;;
    live) [ -n "$ARG" ] || die 'live에는 sha를 준다'; cmt '(live 인자)' "$ARG" ;;
    notice) case "$ARG" in fixture|draft) SHA=$ARG ;; commit) cmt NOTICE_COMMIT_SHA "$SHA" ;; check) [ -n "$SHA" ] || die 'notice check에는 sha를 준다'; cmt '(check 인자)' "$SHA" ;; *) printf '%s\n' "$USAGE" >&2; exit 2 ;; esac ;;
    archives) case "$ARG" in make) [ -n "$SHA" ] || die 'archives make에는 저장소 밖 폴더를 준다' ;; selftest|draft) SHA=$ARG ;; commit) cmt ARCHIVES_SHA "$SHA" ;; *) printf '%s\n' "$USAGE" >&2; exit 2 ;; esac ;;
    effective) case "$ARG" in draft) SHA=draft ;; commit) cmt EFF_DOCS_SHA "$SHA" ;; *) printf '%s\n' "$USAGE" >&2; exit 2 ;; esac ;;
    recv) case "$ARG" in ''|drafts) SHA=${ARG:--} ;; *) printf '%s\n' "$USAGE" >&2; exit 2 ;; esac ;;
    relay) case "$ARG" in ''|dns|drafts) SHA=${ARG:--} ;; *) printf '%s\n' "$USAGE" >&2; exit 2 ;; esac ;;
    docs) SHA=; if [ -n "$ARG" ]; then cmt '(docs 인자)' "$ARG"; fi ;;
    final) case "$ARG" in notice|effective) if [ -n "$SHA" ]; then cmt '(final 인자)' "$SHA"; fi ;; *) printf '%s\n' "$USAGE" >&2; exit 2 ;; esac ;;
    *) printf '%s\n' "$USAGE" >&2; exit 2 ;;
esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote; R=${R%%[[:space:]]*}; [ "${#R}" = 40 ] || die '원격 main을 읽지 못했다'
git cat-file -e "${R}^{commit}" 2> /dev/null || die '원격 main 커밋이 로컬에 없다 (git fetch)'
git merge-base --is-ancestor "$R" HEAD || die '원격 main이 HEAD의 조상이 아니다'
oldaddr
leaks
case "$MODE" in
    leaks) ;;
    refactor) refactor "$SHA" ;;
    live) livemode "$SHA" ;;
    notice) noticemode "$ARG" "$SHA" ;;
    archives) archivesmode "$ARG" "$SHA" ;;
    effective) effectivemode "$ARG" "$SHA" ;;
    recv) recvmode "$SHA" ;;
    relay) relaymode "$SHA" ;;
    docs) docsmode "$SHA" ;;
    final) finalmode "$ARG" "$SHA" ;;
esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
case "$MODE" in notice|archives|effective|final) LABEL="$ARG"; case "$ARG" in commit|check|notice|effective) [ -z "$SHA" ] || LABEL="${ARG} ${SHA}" ;; esac ;; *) LABEL=${SHA:--} ;; esac
printf 'RESULT pass %s %s\n' "$MODE" "$LABEL"
