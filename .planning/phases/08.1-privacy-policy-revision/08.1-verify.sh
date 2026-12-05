#!/usr/bin/env bash
# Phase 08.1 점검. 저장소와 원격을 바꾸지 않는다. 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   refactor [sha]: D-12 리팩터 커밋(sha가 없으면 EVIDENCE의 REFACTOR_SHA). 파일·제목·trailer, 부모와 출력 비교, 빈 값 사본 빌드 두 개
#   inv-lines [sha]: 08.1-02 데이터 목록 재기준 커밋(sha가 없으면 EVIDENCE의 INV_LINES_SHA). 파일·제목·trailer, 머리 줄, 재기준 기록, 인용 풀이·범위·빈 줄, 옛 인용 대조(LIST)
#   inv-facts [sha]: 08.1-02 새 처리 반영 커밋(sha가 없으면 EVIDENCE의 INV_FACTS_SHA). 파일·제목·trailer, INV_LINES_SHA가 조상, 인용 풀이·범위·빈 줄, 꼭 있을 낱말, 없어야 할 표기
#   pp draft|commit [sha]: 08.1-03 처리방침 원고. draft는 작업 트리, commit은 커밋(sha가 없으면 EVIDENCE의 PP_SHA). 원격 main 빌드(O)와 비교하는 내용 점검은 함수 pp_body이고 08.1-05 final도 부른다. 끝에 BLOB 줄
#   dd draft|commit [sha]: 08.1-04 삭제 안내 원고. draft는 작업 트리, commit은 커밋(sha가 없으면 EVIDENCE의 DD_SHA). 원격 main 빌드(O)와 비교하는 내용 점검은 함수 dd_body이고 08.1-05 final도 부른다. 끝에 BLOB 줄
#   ops [sha]: 08.1-04 운영 문서 커밋(sha가 없으면 EVIDENCE의 OPS_SHA). 일곱 파일·제목·trailer·DD_SHA가 조상, TESTING·CONCERNS의 낡은 수 표기, URL 대장 새 행, 절차서 작업 13·14, N3, 리뷰 처분 네 항목
#   docs [sha]: 08.1-05 원본 맵·CLAUDE.md 문서 커밋(sha가 없으면 EVIDENCE의 DOCS_SHA). 여덟 파일 안·제목·trailer·OPS_SHA가 조상, 방침 구간 두 사본, 생성 밖 구간, 다시 만든 .claude/CLAUDE.md, 낡은 수 표기, 보관본 원본 커밋, ROADMAP 요구사항 줄, 새 시행일 없음
#   final [sha]: 08.1-05 푸시 후보(sha가 없으면 EVIDENCE의 PUSH_SHA). KST 오늘이 시행일. 원격 main·조상, 커밋 구성·순서, 앞 모드 재점검, pp_body·dd_body, 승인 blob과 시행일 자리만 다름, check-site. 끝에 공개될 커밋 수와 BLOB 세 줄
#   live [sha]: 08.1-05 푸시 뒤(sha가 없으면 EVIDENCE의 PUSH_SHA). 원격 main과 Pages 빌드가 sha, 아홉 경로가 200이고 sha 빌드와 바이트까지 같음. 푸시한 뒤에만 돌린다
#   inv4 [sha]: 08.1-06 D-30 데이터 목록 커밋(sha가 없으면 EVIDENCE의 INV4_SHA). invfacts, PUSH_SHA가 조상, 「개별 삭제 요청 반영 (Phase 08.1 D-30」 한 줄, 구간 F·G의 세 행과 「확인할 것」 의견 REST 행
#   ut4 [sha]: 08.1-06 D-30 절차서 커밋(sha가 없으면 EVIDENCE의 UT4_SHA). c4one(절차서 하나·docs:·trailer·INV4_SHA가 조상), 작업 13의 17번 낱말, 남은 옛 문장, 「끝났는지 확인」의 17번
#   rev4 draft|commit [sha]: 08.1-07 네 번째 개정 원고. draft는 작업 트리, commit은 삭제 안내 커밋(sha가 없으면 EVIDENCE의 DD4_SHA). REV4_EFF·ARCHIVE4_SRC, c4one 두 번과 승인 blob(commit), check-site, 원격 main 빌드(O)와 비교하는 내용 점검은 함수 rev4_body이고 08.1-08 final4도 부른다. 끝에 BLOB 세 줄
#   docs4 [sha]: 08.1-08 원본 맵·CLAUDE.md·URL 대장 문서 커밋(sha가 없으면 EVIDENCE의 DOCS4_SHA). 열 파일 안·docs:·trailer·DD4_SHA가 조상, 새 시행일 없음, 방침 구간 두 사본, 생성 밖 구간, 다시 만든 .claude/CLAUDE.md, 낡은 수 표기(STALE·STALE4), 네 번째 보관본 원본 커밋, URL 대장 새 행
#   rec4 [sha]: 08.1-08 기록 커밋(sha가 없으면 EVIDENCE의 REC4_SHA). c4one(세 파일·docs·trailer·DOCS4_SHA가 조상), 리뷰 처분 8항목·open·total·Source, VERIFICATION frontmatter의 override 넷, VERIFICATION·VALIDATION에서 지운 줄 없음, VALIDATION 새 모드 행
#   final4 [sha]: 08.1-08 푸시 후보(sha가 없으면 EVIDENCE의 PUSH4_SHA). KST 오늘이 시행일. 원격 main = PUSH4_BASE = ARCHIVE4_SRC = PUSH_SHA, 조상, 커밋 구성·순서, 앞 모드 재점검(inv4fn·ut4fn·docs4fn·rec4fn·c4one), rev4_body, 승인 blob과 시행일 자리만 다름(redate4), check-site. 끝에 공개될 커밋 수와 BLOB 세 줄
#   live4 [sha]: 08.1-08 푸시 뒤(sha가 없으면 EVIDENCE의 PUSH4_SHA). 원격 main과 Pages 빌드가 sha, 열 경로(LIVEP4)가 200이고 sha 빌드와 바이트까지 같음. 푸시한 뒤에만 돌린다
#   08.1-06~08의 새 모드는 첫 dispatcher 줄에서 새 보관본(privacy-policy/2026-12-04)만 유출 점검에서 뺀다
#   모든 모드가 먼저 유출 점검(원격 main..HEAD의 커밋마다 낸 diff, 커밋하지 않은 변경과 새 파일, 커밋 메시지)을 돌린다.
#   뒤 계획(08.1-02~05)은 모드를 더하기만 하고, 앞 계획이 만든 모드와 공통부는 고치지 않는다.
# 종료 코드는 0 통과, 1 점검 실패, 2 도구 오류다. 값과 낱말은 실행할 때 읽고, 걸린 파일과 줄 수만 출력한다.
set -u; export LC_ALL=en_US.UTF-8
PP=privacy-policy/index.html; DD=data-deletion/index.html
EVI=.planning/phases/08.1-privacy-policy-revision/08.1-EVIDENCE.md; DENY=prepare/publish-deny.txt
KEYS=(trade_name representative biz_reg_no address support_email phone store_developer_name); ERR=0; R=
LEAK=(. ':(exclude)_data' ':(exclude)privacy-policy/2026-11-30' ':(exclude)privacy-policy/2026-12-01' ':(exclude)privacy-policy/2026-12-01-2')
DIFF=(-p -M -U0 --text --no-ext-diff --no-textconv)
bad() { printf 'FAIL %s\n' "$*"; ERR=$((ERR + 1)); }; die() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
eq() { [ "$2" = "$3" ] || bad "$1"; }
same() { cmp -s "$2" "$3"; rc=$?; [ "$rc" -le 1 ] || die "cmp 종료 코드 ${rc}: $1"; eq "$1" "$rc" 0; }
# 개수를 N에 넣는다. grep 종료 코드 2 이상은 「못 찾음」이 아니라 도구 오류다
count() { N=$(grep -c "$@"); rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"; }
# aw <출력> <실패 설명> <awk 인자…>: 3은 기대한 모양이 없다는 뜻이고, 그 밖의 0 아닌 값은 도구 오류다
aw() { o=$1; l=$2; shift 2; awk "$@" > "$o"; rc=$?; case "$rc" in 0) ;; 3) bad "$l"; return 1 ;; *) die "awk 종료 코드 ${rc}: ${l}" ;; esac; }
TOP=$(git rev-parse --show-toplevel) && cd "$TOP" || die '저장소 안에서 실행한다'
W=$(mktemp -d "${TMPDIR:-/tmp}/v081.XXXXXX") || die mktemp; trap 'rm -rf "${W:?}"' EXIT
W=$(cd "$W" && pwd -P) || die '임시 폴더'; export BUNDLE_GEMFILE="${TOP}/Gemfile"
build() { JEKYLL_ENV=production bundle exec jekyll build --safe -s "$1" -d "$2" > "$W/log" 2>&1 || die "빌드 실패: ${2##*/}"; }
unpack() { mkdir -p "$2"; git archive --format=tar "$1" > "$W/a.tar" && tar -xf "$W/a.tar" -C "$2" || die "git archive $1"; }
files() { git -c core.quotepath=off diff-tree --no-commit-id --name-only -r "$1" | LC_ALL=C sort | paste -s -d ' ' -; }
trailer() { git log -1 --format=%B "$1" > "$W/m" || die log; count -xF 'Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>' "$W/m"; eq "Co-Authored-By ${1:0:12}" "$N" 1; }
body() { aw "$2" "본문 블록 없음: ${2##*/}" '/<div class="rp-doc">/{f=1;next} f&&/^                <\/div>$/{e=1;exit} f{print} END{if(!e)exit 3}' "$1"; }
# sec <파일> <조항 id>: 조항 하나(<section id="…"> … </section>)를 찍는다. check-site의 extract_section과 같다(못 찾으면 1)
sec() { awk -v start="<section id=\"$2\">" 'f && /<section/{exit} index($0,start){f=1} f{print} f && /<\/section>/{ok=1;exit} END{exit !ok}' "$1"; }
# ev <이름>: EVIDENCE에서 그 이름의 마지막 값. 없으면 빈 값
ev() { [ -f "$EVI" ] || return 0; awk -v k="$1=" 'index($0,k)==1{v=substr($0,length(k)+1)} END{printf "%s",v}' "$EVI" || die "EVIDENCE 읽기: $1"; }
# variant <원본 폴더> <대상 폴더> <키…|all>: 원본을 복사하고 대상의 _data/company.yml에서 주어진 키의 값만 ""로 바꾼다. 값은 출력하지 않는다
variant() {
    src=$1; dst=$2; shift 2; if [ "$1" = all ]; then set -- "${KEYS[@]}"; fi
    cp -R "$src" "$dst" || die "복사: ${dst##*/}"; y="$dst/_data/company.yml"; [ -f "$y" ] || die "_data/company.yml이 없다: ${dst##*/}"
    for k in "$@"; do
        count -E "^${k}: \"[^\"]*\"" "$y"; [ "$N" = 1 ] || die "_data 키 ${k}의 줄이 하나가 아니다(${N}줄)"
        sed -E "s/^(${k}: )\"[^\"]*\"/\\1\"\"/" "$y" > "$y.n" && mv "$y.n" "$y" || die "sed: ${k}"
    done
    ruby -ryaml -e 'h=YAML.safe_load(File.read(ARGV.shift)); ARGV.each{|k| exit 3 unless h.fetch(k).to_s.empty?}' "$y" "$@" > /dev/null 2>&1 || die "_data 값을 비우지 못했다: $*"; }
# 유출 점검. 파일마다 낱말별로 「추가된 줄 − 지워진 줄」을 세고 0보다 크면 걸린다. 전부터 공개된 값이 든 줄을 고친 것은 걸리지 않는다
scan() { LC_ALL=C awk 'NR==FNR{w[++n]=$0;next} function fin(i){for(i=1;i<=n;i++)if(c[i]>0)t[p]+=c[i];split("",c);p=""}
    /^diff --git/{fin();h=1;next} /^@@/{h=0;next} h&&/^\+\+\+ /{p=substr($0,7)} /^[-+]/{for(i=1;i<=n;i++)if(index($0,w[i]))c[i]+=/^\+/?1:-1}
    END{fin();for(f in t)print t[f],f}' "$W/v" "$1" > "$W/hit" || die '유출 점검 awk'; }
mark() { printf 'diff --git\n+++ b/%s\n@@\n' "$1"; LC_ALL=C sed 's/^/+/' || die sed; printf '\n'; }   # 표준 입력의 모든 줄을 추가된 줄로 만든다
leaks() { # R(원격 main)..HEAD의 커밋마다 낸 diff(중간에 넣었다 뺀 줄도 잡음), 커밋하지 않은 변경과 새 파일, 커밋 메시지를 한 파일에 모아 본다
    git rev-list "${R}..HEAD" > "$W/revs" && git ls-files -oz --exclude-standard -- "${LEAK[@]}" > "$W/new" && git log --format=%B "${R}..HEAD" > "$W/msgs" || die '유출 점검 목록'
    while IFS= read -r c; do git -c core.quotepath=off diff-tree -r -m --no-commit-id "${DIFF[@]}" "$c" -- "${LEAK[@]}" || die diff-tree; done < "$W/revs" > "$W/s"
    git -c core.quotepath=off diff-index "${DIFF[@]}" HEAD -- "${LEAK[@]}" >> "$W/s" || die diff-index
    while IFS= read -r -d '' f; do mark "$f" < "$f" || die "읽기: ${f}"; done < "$W/new" >> "$W/s"; mark '(커밋 메시지)' < "$W/msgs" >> "$W/s"
    for k in deny path "${KEYS[@]}"; do
        case "$k" in
            deny) ruby -e 'print File.read(ARGV[0], encoding: "UTF-8").unicode_normalize(:nfc).lines.map(&:strip).reject(&:empty?).join("\n")' "$DENY" > "$W/v" 2> /dev/null && [ -s "$W/v" ] || die "${DENY}가 없거나 비었다" ;;
            path) printf '%s/\n/%s/\n/%s/\n/%s/\n' "$HOME" Users private/tmp var/folders > "$W/v" ;;
            *) ruby -ryaml -e 'print YAML.safe_load(File.read("_data/company.yml")).fetch(ARGV[0]).to_s.strip' "$k" > "$W/v" || die "_data 키 ${k}"; [ -s "$W/v" ] || continue ;;
        esac
        mark t < "$W/v" > "$W/t"; scan "$W/t"; n=0; read -r n f < "$W/hit"   # 임시 파일의 시험 줄을 모두 잡는지 먼저 본다
        [ "${n:-0}" -ge "$(awk 'END{print NR}' "$W/v")" ] || die "유출 점검이 시험 줄을 잡지 못했다: ${k}"
        scan "$W/s"; while read -r n f; do bad "유출 ${k}: ${f} ${n}줄"; done < "$W/hit"
    done; printf 'OK 유출 점검을 돌렸다 (커밋 %s개)\n' "$(awk 'END{print NR}' "$W/revs")"; }
lines() { # lines <설명> <출력 파일> <기대 줄 수:글자>…: 출력 파일에서 글자가 든 줄 수를 본다
    l=$1; f=$2; shift 2; [ -f "$f" ] || { bad "${l}: 출력이 없다 ${f#"$W"/*/}"; return; }
    for x in "$@"; do count -F -- "${x#*:}" "$f"; eq "${l}: ${f#"$W"/*/}의 「${x#*:}」 ${N}줄 (기대 ${x%%:*})" "$N" "${x%%:*}"; done; }
refactor() { # refactor <sha>: D-12 리팩터 커밋 S와 부모 P
    S=$1; P=$(git rev-parse --verify --quiet "${S}^1") || die "부모 커밋이 없다: ${S:0:12}"
    eq "리팩터 커밋의 파일 목록이 두 파일이 아니다: $(files "$S")" "$(files "$S")" "${DD} ${PP}"
    case "$(git log -1 --format=%s "$S")" in refactor:*) ;; *) bad '리팩터 커밋의 제목이 refactor:로 시작하지 않는다' ;; esac; trailer "$S"
    unpack "$P" "$W/r-p"; build "$W/r-p" "$W/r-po"; unpack "$S" "$W/r-s"; build "$W/r-s" "$W/r-so"   # 폴더 이름은 leaks의 임시 파일과 겹치지 않게 r-로 시작한다
    LC_ALL=C diff -rq "$W/r-po" "$W/r-so" > "$W/dq"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    [ "$rc" -eq 0 ] || bad "리팩터 전후 출력이 다르다 (파일 $(awk 'END{print NR}' "$W/dq")개)"
    variant "$W/r-s" "$W/r-va" all; build "$W/r-va" "$W/r-vao"; variant "$W/r-s" "$W/r-vr" representative; build "$W/r-vr" "$W/r-vro"
    lines '모든 값을 비운 빌드' "$W/r-vao/$PP" '1:방법을 함께 알려 드립니다.' '0:열람 청구의 접수와 처리는' '0:이의는 지원 이메일로'
    lines '모든 값을 비운 빌드' "$W/r-vao/$DD" '1:(2~3번)' '0:(2~4번)'
    lines 'representative만 비운 빌드' "$W/r-vro/$PP" '0:열람 청구의 접수와 처리는' '1:이의는 지원 이메일로 제기할 수 있습니다.'
    lines 'representative만 비운 빌드' "$W/r-vro/$DD" '1:(2~4번)'
    scripts/check-site.sh "$S" || bad 'check-site 실패'; }
# ── 08.1-02 ── 데이터 목록 인용(`경로:행`) 점검. 앱 저장소는 확정 커밋을 git show로만 읽는다
INV=.planning/baseline/DATA-INVENTORY.md; INV_APP="${HOME}/dv/woody/running_pencil"; INV_NEW=1bfa4795
INV_HEAD='**기준 앱 커밋:** 앱 저장소 `running_pencil`의 `1bfa4795` (2026-12-04)'
# cites <문서 커밋> <대조할 부모 커밋|-> <출력>: 인용을 풀어 FAIL·LIST·OK 줄을 쓴다(코드 줄은 쓰지 않는다)
#   인용의 기준 커밋(옛 인용 대조용): 같은 줄의 「앱 `<8자>`」 하나면 그 커밋, 여럿이면 가장 나중 커밋, 없으면 f2c86631
cites() { ruby -e '
app, newc, s, p = ARGV; doc = ".planning/baseline/DATA-INVENTORY.md"; cit = /`([A-Za-z0-9_.\/-]+):([0-9]+(?:-[0-9]+)?(?:,[0-9]+(?:-[0-9]+)?)*)`/
def rd(cmd) o = IO.popen(cmd, err: File::NULL, &:read).force_encoding("UTF-8"); $?.success? ? o : nil end
def lines(o) a = o.split("\n", -1); a.pop if a.last == ""; a end
$c = {}; def show(app, c, f) $c.fetch([c, f]) { $c[[c, f]] = (o = rd(["git", "-C", app, "show", "#{c}:#{f}"])) && lines(o) } end
def anc(app, a, b) system("git", "-C", app, "merge-base", "--is-ancestor", a, b, out: File::NULL, err: File::NULL) end
def nz(t) t.gsub(/\s+/, "") end
def nums(spec) spec.split(",").map { |i| i.split("-").map(&:to_i) } end
def parse(text, cit)
  paths = []; sec = false; out = []
  text.each_line { |l| l = l.chomp; if l.start_with?("## ") then sec = (l == "## 근거로 삼은 경로") elsif sec && (m = l.match(/\A- `([^` ]+)`\z/)) then paths << m[1] end }
  text.each_line.with_index(1) { |l, n| l.scan(cit) { |f, sp| out << [n, f, sp, l.scan(/앱 `([0-9a-f]{8})`/).flatten] } }
  [paths, out]; end
def res(paths, f) return f if f.include?("/") || paths.include?(f); c = paths.select { |x| x.split("/").last == f }; c.size == 1 ? c[0] : nil end
st = rd(["git", "show", "#{s}:#{doc}"]) or abort("데이터 목록을 읽지 못했다")
sp, sc = parse(st, cit); dev = sc.count { |x| x[1] == "config/dev.json" }; sc = sc.reject { |x| x[1] == "config/dev.json" }
sc.each { |n, f, spec, _|
  q = res(sp, f); unless q then puts "FAIL 인용을 풀지 못했다: #{f}:#{spec} (데이터 목록 #{n}행)"; next end
  nl = show(app, newc, q); unless nl then puts "FAIL #{newc}에 파일이 없다: #{q}"; next end
  nums(spec).each { |e| if e.any? { |x| x < 1 || x > nl.size } then puts "FAIL 범위 밖: #{f}:#{spec} (파일 #{nl.size}줄, 데이터 목록 #{n}행)"
    elsif e.size == 2 && e[0] > e[1] then puts "FAIL 역순: #{f}:#{spec} (데이터 목록 #{n}행)"
    elsif nl[e[0] - 1].strip.empty? then puts "FAIL 빈 줄을 가리킨다: #{f}:#{spec} (데이터 목록 #{n}행)" end } }
listed = 0
if p != "-"
  pt = rd(["git", "show", "#{p}:#{doc}"]) or abort("부모의 데이터 목록을 읽지 못했다")
  pp, pc = parse(pt, cit); pc = pc.reject { |x| x[1] == "config/dev.json" }
  if pc.map { |x| x[1] } != sc.map { |x| x[1] } then puts "FAIL 부모와 인용의 개수·경로 순서가 다르다 (부모 #{pc.size}곳, 커밋 #{sc.size}곳)"
  else pc.each_with_index { |(n, f, spec, mk), i|
    u = mk.uniq; base = u.size == 1 ? u[0] : (u.find { |m| u.all? { |o| anc(app, o, m) } } || "f2c86631")
    q = res(pp, f) or next; ol = show(app, base, q) or next; nl = show(app, newc, q) or next
    have = {}; nl.each { |l| have[nz(l)] = true }
    cov = {}; nums(sc[i][2]).each { |e| (e[0]..e[-1]).each { |x| cov[nz(nl[x - 1])] = true if x >= 1 && x <= nl.size } }
    miss = 0; nums(spec).each { |e| (e[0]..e[-1]).each { |x| next if x < 1 || x > ol.size; t = nz(ol[x - 1]); miss += 1 if t.length >= 8 && have[t] && !cov[t] } }
    if miss > 0 then listed += 1; puts "LIST 옛 인용 대조 #{f}:#{spec} #{miss}줄 (기준 #{base[0, 8]}, 부모의 데이터 목록 #{n}행)" end } end
end
puts "OK 인용 #{sc.size}곳을 #{newc}에서 풀었다 (config/dev.json #{dev}곳 제외)#{p == "-" ? "" : ", 옛 인용 대조 #{listed}건"}"
' "$INV_APP" "$INV_NEW" "$1" "$2" > "$3" 2> "$W/cites-err" || die "인용 점검 ruby: $(head -n 1 "$W/cites-err")"; }
invlines() { # invlines <sha>: 데이터 목록 재기준 커밋 S와 부모 P
    S=$1; P=$(git rev-parse --verify --quiet "${S}^1") || die "부모 커밋이 없다: ${S:0:12}"
    git -C "$INV_APP" cat-file -e "${INV_NEW}^{commit}" 2> /dev/null || die "앱 확정 커밋 ${INV_NEW}를 읽지 못했다"
    eq "재기준 커밋의 파일 목록이 데이터 목록 하나가 아니다: $(files "$S")" "$(files "$S")" "$INV"
    case "$(git log -1 --format=%s "$S")" in docs:*) ;; *) bad '재기준 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$S"
    git show "${S}:${INV}" > "$W/inv" || die "데이터 목록 읽기: ${S:0:12}"
    count -xF -- "$INV_HEAD" "$W/inv"; eq "머리의 기준 앱 커밋 줄 ${N}줄 (기대 1)" "$N" 1
    aw "$W/rule" '「재확인 규칙」 절이 없다' '/^## /{f=($0=="## 재확인 규칙"); if(f)e=1; next} f{print} END{if(!e)exit 3}' "$W/inv" || return 0
    count -F "$INV_NEW" "$W/rule"; [ "$N" -ge 1 ] || bad "「재확인 규칙」에 ${INV_NEW}가 없다"
    count '^재기준 (Phase 08\.1' "$W/rule"; eq "「재확인 규칙」의 「재기준 (Phase 08.1」 줄 ${N}줄 (기대 1)" "$N" 1
    cites "$S" "$P" "$W/cites"
    while IFS= read -r l; do case "$l" in FAIL\ *) bad "${l#FAIL }" ;; *) printf '%s\n' "$l" ;; esac; done < "$W/cites"; }
# invfacts <sha>: 데이터 목록 새 처리 반영 커밋 S. 옛 인용 대조는 하지 않는다(cites의 둘째 인자 -)
INV_MUST=(funnel_course_detail_view funnel_run_button_tap funnel_location_permission funnel_run_start_tap funnel_run_end funnel_badge_earned
    funnel_editor_open funnel_editor_save funnel_editor_exit_unsaved funnel_course_publish funnel_awards_tab_open funnel_awards_locked_tap
    funnel_login_sheet_open funnel_login_provider_tap funnel_login_sheet_result funnel_login_complete
    feedback osType recordsDeletedAt isAtOrAfterRecordsDeleted app_location_service_while_recording_run 'roll_keep_for 27d'
    myRunRecords runRecordPath announcement_banner_enabled AD_ID 'Google Workspace' kReleaseMode autodeleteAnonymousUsers)
# 없어야 할 표기: Analytics 행의 설정 미확인, 머리의 prod·stg 없음, 구간 H·prod 전제의 prod 없음, dev_tools_test_event 미확인 (Task 1 전의 데이터 목록에서 옮김)
INV_GONE=('설정 미확인' 'prod·stg 프로젝트는 아직 없습니다' 'prod와 stg 프로젝트는 아직 없고' 'prod 없음, prod 생성 때' 'prod는 아직 없다'
    '`dev_tools_test_event`가 출시 빌드에서 보이는지는 확인하지 못했습니다')
invfacts() {
    S=$1; L=$(ev INV_LINES_SHA)
    git -C "$INV_APP" cat-file -e "${INV_NEW}^{commit}" 2> /dev/null || die "앱 확정 커밋 ${INV_NEW}를 읽지 못했다"
    eq "새 처리 반영 커밋의 파일 목록이 데이터 목록 하나가 아니다: $(files "$S")" "$(files "$S")" "$INV"
    case "$(git log -1 --format=%s "$S")" in docs:*) ;; *) bad '새 처리 반영 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$S"
    if [ "${#L}" = 40 ] && [ "$L" != "$S" ] && git merge-base --is-ancestor "$L" "$S" 2> /dev/null; then :; else bad 'EVIDENCE의 INV_LINES_SHA가 새 처리 반영 커밋의 조상이 아니다'; fi
    git show "${S}:${INV}" > "$W/inv" || die "데이터 목록 읽기: ${S:0:12}"
    count '^새 처리 반영 (Phase 08\.1' "$W/inv"; eq "「새 처리 반영 (Phase 08.1」 줄 ${N}줄 (기대 1)" "$N" 1
    cites "$S" - "$W/cites"
    while IFS= read -r l; do case "$l" in FAIL\ *) bad "${l#FAIL }" ;; *) printf '%s\n' "$l" ;; esac; done < "$W/cites"
    for w in "${INV_MUST[@]}"; do count -F -- "$w" "$W/inv"; [ "$N" -ge 1 ] || bad "꼭 있을 낱말이 없다: ${w}"; done
    count -E 'fcmTokens.*ACTIVE.*2026-12-04|fcmTokens.*2026-12-04.*ACTIVE|ACTIVE.*fcmTokens.*2026-12-04|ACTIVE.*2026-12-04.*fcmTokens|2026-12-04.*fcmTokens.*ACTIVE|2026-12-04.*ACTIVE.*fcmTokens' "$W/inv"
    [ "$N" -ge 1 ] || bad '한 줄에 fcmTokens·ACTIVE·2026-12-04가 함께 있는 줄이 없다'
    D=$(ev CONSOLE_READ); printf '%s\n' "$D" | grep -qE '^2026-[0-9]{2}-[0-9]{2}$' || bad 'EVIDENCE의 CONSOLE_READ가 날짜 꼴이 아니다'
    if aw "$W/secb" '구간 B가 없다' '/^## /{f=(index($0,"## B. ")==1); if(f)e=1; next} f{print} END{if(!e)exit 3}' "$W/inv"; then
        count -F -- "$D" "$W/secb"; [ "$N" -ge 1 ] || bad "구간 B에 CONSOLE_READ 날짜(${D})가 든 줄이 없다"; fi
    for w in "${INV_GONE[@]}"; do count -F -- "$w" "$W/inv"; eq "없어야 할 표기가 ${N}줄 있다: ${w}" "$N" 0; done
    # 「위치를 읽는 세 시점」 표: 칸 값이 「저장하지 않음」 하나뿐인 칸. awk의 문자열 == 는 로캘 정렬로 비교해 한글이 같다고 나올 수 있어 index·length로 본다
    aw "$W/three" '「위치를 읽는 세 시점」 표가 없다' '/^### 위치를 읽는 세 시점$/{f=1;e=1;next} f&&/^#/{f=0} f&&/^\| /{n=split($0,c,"|"); for(i=2;i<n;i++){v=c[i]; gsub(/^ +| +$/,"",v); if(index(v,"저장하지 않음")==1 && length(v)==length("저장하지 않음"))k++}} END{if(!e)exit 3; print k+0}' "$W/inv" \
        && { read -r k < "$W/three"; eq "「위치를 읽는 세 시점」 표에 「저장하지 않음」뿐인 칸이 ${k}개 있다" "$k" 0; }
    printf 'OK 꼭 있을 낱말 %s개와 없어야 할 표기 %s개를 봤다\n' "${#INV_MUST[@]}" "${#INV_GONE[@]}"; }
# ── 08.1-03 ── 처리방침 세 번째 개정 원고. 새 보관본은 원격 main(R) 빌드의 본문으로 만든다
AR2=privacy-policy/2026-12-01-2/index.html
# kr <YYYY-MM-DD>: 「YYYY년 M월 D일」(앞의 0 없음)
kr() { printf '%s년 %d월 %d일' "${1:0:4}" "$((10#${1:5:2}))" "$((10#${1:8:2}))"; }
# snap <대상 폴더>: 작업 트리에서 추적 파일과 무시하지 않은 새 파일만 복사한다(.git과 무시한 폴더는 복사하지 않는다)
snap() { mkdir -p "$1"; git ls-files -z -c -o --exclude-standard > "$W/ls0" || die 'ls-files'
    while IFS= read -r -d '' f; do [ -f "$f" ] && printf '%s\0' "$f"; done < "$W/ls0" > "$W/ls1"
    tar -cf - --null -T "$W/ls1" | tar -xf - -C "$1" || die '작업 트리 복사'; }
# ppcheck <T 처리방침 출력> <O 처리방침 출력> <KR 시행일>: 이력·비교 표·바꾸지 않을 조항·내용 낱말을 보고 FAIL·LIST·OK 줄을 쓴다
ppcheck() { ruby -e '
t, o, k = ARGV; out = []; fl = ->(m) { out << "FAIL #{m}" }; ls = ->(m) { out << "LIST #{m}" }
ids = %w[contents purpose items providers children retention destruction third-party processors transfer location security auto-collection rights officer remedies history]
keep = %w[contents children third-party auto-collection rights officer remedies]
def rd(p) File.read(p, encoding: "UTF-8").lines.map(&:chomp) end
def bodyl(a) i = a.index { |l| l.include?("<div class=\"rp-doc\">") } or abort("본문 시작이 없다"); j = a[(i + 1)..-1].index { |l| l == "                </div>" } or abort("본문 끝이 없다"); [i + 1, a[(i + 1)...(i + 1 + j)]] end
def secs(b) h = {}; cur = nil; b.each_with_index { |l, i| if (m = l.match(/<section id="([^"]+)">/)) then cur = m[1]; h[cur] = [] end; h[cur] << [i, l] if cur; cur = nil if cur && l.include?("</section>") }; h end
def rows(sec) r = []; cur = nil; sec.each { |_, s| x = s.strip; if x == "<tr>" then cur = [] elsif x == "</tr>" then r << cur if cur; cur = nil elsif cur && (m = x.match(/\A<td>(.*)<\/td>\z/)) then cur << m[1] end }; r.reject(&:empty?) end
def lsd(a, b) # 두 줄 목록의 diff(normal): [[지운 줄 수, 더한 줄 수, 더한 줄의 b 안 번호(0부터)…]]
  require "tempfile"; fa = Tempfile.new("a"); fb = Tempfile.new("b"); fa.write(a.join("\n") + "\n"); fb.write(b.join("\n") + "\n"); fa.close; fb.close
  o = IO.popen(["diff", fa.path, fb.path], &:read).force_encoding("UTF-8"); abort("diff 실패") if $?.exitstatus > 1
  d = 0; add = []; o.each_line { |l| if (m = l.match(/\A(\d+)(?:,(\d+))?([acd])(\d+)(?:,(\d+))?\n?\z/)) then d += (m[2] ? m[2].to_i - m[1].to_i + 1 : 1) if m[3] != "a"; (m[4].to_i..(m[5] || m[4]).to_i).each { |x| add << x - 1 } if m[3] != "d" end }; [d, add] end
ta = rd(t); oa = rd(o); ts, tb = bodyl(ta); _, ob = bodyl(oa); tsec = secs(tb); osec = secs(ob)
st = ->(h, x) { (h[x] || []).map { |_, s| s }.join("\n") }
ids.each { |x| fl.("조항이 없다: ##{x}") unless tsec[x] && osec[x] }
abort("조항이 없어 더 보지 않는다") unless ids.all? { |x| tsec[x] && osec[x] }
keep.each { |x| fl.("바꾸지 않을 조항이 원격 main과 다르다: ##{x}") if st.(tsec, x) != st.(osec, x) }
it = ->(b) { b.take_while { |s| !s.include?("<section id=") } }; fl.("소개 문단이 원격 main과 다르다") if it.(tb) != it.(ob)
fl.("조항 제목(h2)이 원격 main과 다르다") if tb.grep(/<h2>/) != ob.grep(/<h2>/)
pt = rows(tsec["providers"]); po = rows(osec["providers"])
if pt.size != po.size then fl.("#providers 표의 행 수가 원격 main과 다르다 (#{pt.size}, 원격 #{po.size})")
else pt.each_with_index { |r, i| fl.("#providers 표 #{i + 1}행의 「받는 항목」·「필수/선택」 칸이 원격 main과 다르다") if r[1, 2] != po[i][1, 2] } end
tbs = tb.join("\n"); has = ->(x, w) { st.(tsec, x).include?(w) }
fl.("본문에 위치약관 링크(href=\"/location-terms/)가 없다") unless tbs.include?("href=\"/location-terms/")
%w[purpose location].each { |x| %w[진행률 이탈].each { |w| fl.("##{x}에 「#{w}」가 없다") unless has.(x, w) } }
d03 = "만 14세 미만은 가입할 수 없어 법정대리인의 동의로 개인위치정보를 처리하는 경우가 없습니다. 회사는 보호의무자의 동의로 개인위치정보를 처리하는 서비스를 제공하지 않습니다."
fl.("#location에 D-03 두 문장이 없다") unless has.("location", d03); fl.("#location에 「보호의무자의 권리」가 없다") unless has.("location", "보호의무자의 권리")
%w[2개월 14개월 둘러보기 사용자\ 에이전트 경로\ 계산\ 서버 의견].each { |w| fl.("#retention에 「#{w}」가 없다") unless has.("retention", w) }
fl.("#retention에 새 활동 때 기간을 다시 센다는 낱말(재설정·다시 셈·다시 셉)이 없다") unless %w[재설정 다시\ 셈 다시\ 셉].any? { |w| has.("retention", w) }
fl.("#security에 「접속·오류 기록」이 없다") unless has.("security", "접속·오류 기록")
ir = rows(tsec["items"]); ["위치 기록", "위치정보 수집·이용·제공사실 확인자료"].each { |c| r = ir.select { |x| x[0] == c }
  fl.("#items 표에서 첫 칸이 「#{c}」인 행이 하나가 아니거나 「OS 종류」가 없다") unless r.size == 1 && r[0].join(" ").include?("OS 종류") }
fl.("#items에 「의견」이 없다") unless has.("items", "의견"); fl.("본문에 「네이버㈜」가 없다") unless tbs.include?("네이버㈜")
%w[processors transfer].each { |x| fl.("##{x}에 「Google Workspace」가 없다") unless has.(x, "Google Workspace") }
%w[processors third-party].each { |x| fl.("##{x}에 「네이버㈜」가 있다") if has.(x, "네이버㈜") }
# 이력
h = tsec["history"].map { |_, s| s.strip }; ho = osec["history"].map { |_, s| s.strip }
fl.("#history의 시행 문장이 「이 개인정보처리방침은 #{k}부터 시행합니다.」가 아니다") unless h.count("<p>이 개인정보처리방침은 #{k}부터 시행합니다.</p>") == 1
uli = ->(a) { i = a.index("<ul>"); j = a.index("</ul>"); i && j && j > i ? a[(i + 1)...j] : [] }
ol = uli.(ho); want = ["<li>#{k} 개정·시행</li>", "<li>2026년 12월 1일 두 번째 개정·시행(#{k} 개정 전까지 적용, <a href=\"/privacy-policy/2026-12-01-2/\">이전 버전 보기</a>)</li>"] + (ol[1, 2] || [])
fl.("#history의 이력 네 줄이 정해진 글과 다르다") if ol.size != 3 || uli.(h) != want
n = ta.count { |l| l.include?("이전 버전 보기") }; fl.("「이전 버전 보기」 #{n}줄 (기대 3)") if n != 3
n = ta.count { |l| l.include?("전·후 비교</h3>") }; fl.("「전·후 비교</h3>」 #{n}줄 (기대 1)") if n != 1
fl.("비교 표 제목(h3)이 「#{k} 개정 전·후 비교」가 아니다") unless h.count("<h3>#{k} 개정 전·후 비교</h3>") == 1
fl.("비교 표 figure의 aria-label이 「#{k} 개정 전·후 비교」가 아니다") unless h.count("<figure tabindex=\"0\" aria-label=\"#{k} 개정 전·후 비교\">") == 1
# 비교 표: 「항목」은 조항 링크로 시작, 「변경 전」은 원격 main 본문(#history 밖)의 한 줄 안 글이거나 「없음(새로 넣음)」, 「변경 후」는 새 본문(#history 밖)의 한 줄 안 글
h2 = {}; ids.each { |x| tsec[x].each { |_, s| if (m = s.match(/<h2>(?:\d+\. )?(.*)<\/h2>/)) then h2[x] ||= m[1] end } }
hi = tsec["history"].map(&:first); oi = osec["history"].map(&:first)
tn = tb.each_with_index.reject { |_, i| hi.include?(i) }; on = ob.each_with_index.reject { |_, i| oi.include?(i) }.map(&:first)
hk = h.index("<h3>#{k} 개정 전·후 비교</h3>"); cmp = hk ? rows(tsec["history"][hk..-1]) : []
fl.("비교 표가 비었다") if cmp.empty?
cmp.each_with_index { |r, i| q = "비교 표 #{i + 1}행"
  if r.size != 3 then fl.("#{q}의 칸이 셋이 아니다"); next end
  fl.("#{q}에 빈 칸이 있다") if r.any? { |c| c.strip.empty? }
  m = r[0].match(/\A<a href="#([a-z-]+)">([^<]+)<\/a>: (.+)\z/)
  fl.("#{q}의 「항목」이 17개 앵커 가운데 하나의 링크와 조항 이름으로 시작하지 않는다") unless m && ids.include?(m[1]) && h2[m[1]] == m[2]
  fl.("#{q}의 「변경 전」이 「없음(새로 넣음)」도 아니고 원격 main 본문의 글도 아니다") unless r[1] == "없음(새로 넣음)" || on.any? { |s| s.include?(r[1]) }
  fl.("#{q}의 「변경 후」가 새 본문의 글이 아니다") unless tn.any? { |s, _| s.include?(r[2]) }
  fl.("#{q}의 「변경 전」과 「변경 후」가 같다") if r[1] == r[2] }
# LIST: 「변경 후」가 덮지 않는 새 줄(글이 없는 구조 줄은 빼고), 「몇 주」·「90일」 줄, 조항별 바뀐 줄 수
_, add = lsd(on, tn.map(&:first)); aft = cmp.map { |r| r[2] }.compact
un = add.map { |x| tn[x] }.select { |s, _| tx = s.gsub(/<[^>]+>/, "").strip; !tx.empty? && aft.none? { |a| s.include?(a) } }.map { |_, i| ts + i + 1 }
ls.("비교 표의 「변경 후」가 덮지 않는 새 줄 #{un.size}개: 출력 #{un.join(",")}행") unless un.empty?
w = ta.each_with_index.select { |l, _| l.include?("몇 주") || l.include?("90일") }.map { |_, i| i + 1 }
ls.("「몇 주」나 「90일」이 든 줄: 출력 #{w.join(",")}행") unless w.empty?
ch = ids.map { |x| d, a = lsd(osec[x].map(&:last), tsec[x].map(&:last)); d + a.size > 0 ? "##{x} -#{d} +#{a.size}" : nil }.compact
ls.("조항별 바뀐 줄: #{ch.join(", ")}") unless ch.empty?
out << "OK 비교 표 #{cmp.size}행을 봤다"; puts out' "$1" "$2" "$3" > "$W/ppc" 2> "$W/ppc-err" || die "처리방침 점검 ruby: $(head -n 1 "$W/ppc-err")"
    while IFS= read -r l; do case "$l" in FAIL\ *) bad "${l#FAIL }" ;; *) printf '%s\n' "$l" ;; esac; done < "$W/ppc"; }
pp_body() { # pp_body <원본 폴더> <빌드 T> <빌드 O> <시행일 YYYY-MM-DD>: 새 출력 T를 원격 main 출력 O와 비교한다
    ps=$1; pt=$2; po=$3; pk=$(kr "$4"); OLDAR=(privacy-policy/2026-12-01/index.html privacy-policy/2026-11-30/index.html)
    for f in "$PP" "$AR2" "$DD" "${OLDAR[@]}"; do [ -f "$pt/$f" ] || { bad "출력이 없다: ${f}"; return; }; done; [ -f "$ps/$AR2" ] || { bad "보관본 원본이 없다: ${AR2}"; return; }
    # 출력 차이는 처리방침, 새 보관본 폴더, 삭제 안내 안에만 있고, 처리방침과 새 보관본은 꼭 있다
    LC_ALL=C diff -rq "$po" "$pt" > "$W/pdq"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    got=$(sed -e "s|^Files ${po}/||" -e 's| and .* differ$||' -e "s|^Only in ${pt}/\(.*\): |+\1/|" -e "s|^Only in ${po}/\(.*\): |-\1/|" -e "s|^Only in ${pt}: |+|" -e "s|^Only in ${po}: |-|" "$W/pdq" | LC_ALL=C sort | paste -s -d ' ' -)
    n=0; for x in $got; do case "$x" in "$PP"|"$DD"|+privacy-policy/2026-12-01-2) ;; *) n=$((n + 1)) ;; esac; done
    eq "출력 차이가 처리방침·새 보관본·삭제 안내 밖에 있다: ${got}" "$n" 0
    case " $got " in *" $PP "*) ;; *) bad '처리방침 출력이 원격 main과 같다' ;; esac; case " $got " in *' +privacy-policy/2026-12-01-2 '*) ;; *) bad '새 보관본 폴더가 출력에 새로 생기지 않았다' ;; esac
    # 새 보관본: 원본 = 정해진 front matter + 안내 줄 + O 본문, 출력 본문 = 안내 줄 + O 본문, 원본에 Liquid 없음
    if body "$po/$PP" "$W/pb-ob" && body "$pt/$AR2" "$W/pb-ab"; then
        { printf '%20s<p>이 문서는 2026년 12월 1일 두 번째 개정부터 %s 개정 전까지 적용된 이전 버전입니다. 지금 적용되는 내용은 <a href="/privacy-policy/">현행 개인정보처리방침</a>에서 볼 수 있습니다.</p>\n' '' "$pk"; cat "$W/pb-ob"; } > "$W/pb-x"
        { printf '%s\n' --- 'layout: legal' 'title: "이전 개인정보처리방침(2026년 12월 1일 두 번째 개정)"' 'description: "2026년 12월 1일 두 번째 개정으로 시행한 러닝펜슬 개인정보처리방침의 이전 버전입니다."' \
            'eyebrow: "PRIVACY POLICY"' 'heading: "개인정보처리방침"' 'updated: "2026년 12월 1일"' 'noindex: true' ---; cat "$W/pb-x"; } > "$W/pb-s"
        same '보관본 원본이 정해진 front matter + 안내 줄 + 원격 main 본문과 다르다' "$W/pb-s" "$ps/$AR2"; same '보관본 출력 본문이 안내 줄 + 원격 main 본문과 다르다' "$W/pb-x" "$W/pb-ab"
    fi
    count -F -e '{%' -e '{{' "$ps/$AR2"; eq "보관본 원본에 Liquid가 있다 (${N}줄)" "$N" 0
    for x in "0:$PP" "1:$AR2" "1:${OLDAR[0]}" "1:${OLDAR[1]}"; do count -F '<meta name="robots" content="noindex" />' "$pt/${x#*:}"; eq "검색 제외 ${N}줄 (기대 ${x%%:*}): ${x#*:}" "$N" "${x%%:*}"; done
    count -F 'class="rp-legal-updated"' "$pt/$PP"; a=$N; count -F "class=\"rp-legal-updated\">최종 업데이트: ${pk}<" "$pt/$PP"; [ "$a" = 1 ] && [ "$N" = 1 ] || bad "처리방침 rp-legal-updated 줄에 ${pk}가 없다"
    ppcheck "$pt/$PP" "$po/$PP" "$pk"
    for x in GPS funnel_; do count -F -- "$x" "$pt/$PP"; eq "처리방침 출력에 「${x}」 ${N}줄" "$N" 0; done
    for f in "$PP" "$AR2" "$DD"; do count '<figure' "$pt/$f"; n=$N; count -E '^ *<figure tabindex="0" aria-label="[^"]+">$' "$pt/$f"; eq "figure 속성: ${f} (${N}/${n})" "$N" "$n"; done
    # 값을 모두 비운 빌드: 빈 값 분기(D-12)가 그대로이고, 「지원 이메일로」가 원격 main의 같은 빌드보다 많으면 LIST
    variant "$ps" "$W/pb-tv" all; build "$W/pb-tv" "$W/pb-tvo"
    lines '모든 값을 비운 빌드' "$W/pb-tvo/$PP" '1:방법을 함께 알려 드립니다.' '0:열람 청구의 접수와 처리는'
    [ -d "$W/pb-osrc" ] || unpack "$R" "$W/pb-osrc"; variant "$W/pb-osrc" "$W/pb-ov" all; build "$W/pb-ov" "$W/pb-ovo"
    count -F '지원 이메일로' "$W/pb-tvo/$PP"; a=$N; count -F '지원 이메일로' "$W/pb-ovo/$PP"
    [ "$a" -le "$N" ] || printf 'LIST 값을 모두 비운 빌드의 「지원 이메일로」 %s줄 (원격 main %s줄, %s줄 많음)\n' "$a" "$N" "$((a - N))"
    for f in "$PP" "$AR2"; do printf 'BLOB %s %s\n' "$(git hash-object "$ps/$f")" "$f"; done; }
ppmode() { # ppmode <draft|commit> [sha]
    M=$1; S=${2:-}; E=$(ev PP_EFF); A=$(ev ARCHIVE_SRC); L=$(ev INV_FACTS_SHA)
    printf '%s\n' "$E" | grep -qE '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$' || { bad 'EVIDENCE의 PP_EFF가 날짜 꼴이 아니다'; return; }
    { [ "${#A}" = 40 ] && git cat-file -e "${A}^{commit}" 2> /dev/null; } || { bad 'EVIDENCE의 ARCHIVE_SRC가 커밋의 전체 해시가 아니다'; return; }
    unpack "$R" "$W/pb-osrc"; build "$W/pb-osrc" "$W/pb-o"
    if [ "$A" != "$R" ]; then   # 보관본을 만든 커밋과 지금 원격 main의 처리방침 본문이 같아야 한다
        unpack "$A" "$W/pb-asrc"; build "$W/pb-asrc" "$W/pb-a"
        body "$W/pb-a/$PP" "$W/pb-a1" && body "$W/pb-o/$PP" "$W/pb-a2" && same 'ARCHIVE_SRC와 원격 main의 처리방침 본문이 다르다' "$W/pb-a1" "$W/pb-a2"; fi
    if [ "$M" = draft ]; then snap "$W/pb-tsrc"; else
        unpack "$S" "$W/pb-tsrc"
        eq "내용 커밋의 파일 목록이 새 보관본과 처리방침이 아니다: $(files "$S")" "$(files "$S")" "${AR2} ${PP}"
        case "$(git log -1 --format=%s "$S")" in feat:*) ;; *) bad '내용 커밋의 제목이 feat:로 시작하지 않는다' ;; esac; trailer "$S"
        if [ "${#L}" = 40 ] && git merge-base --is-ancestor "$L" "$S" 2> /dev/null; then :; else bad 'EVIDENCE의 INV_FACTS_SHA가 내용 커밋의 조상이 아니다'; fi
        for x in "PP_APPROVED:$PP" "AR_APPROVED:$AR2"; do b=$(git rev-parse --verify --quiet "${S}:${x#*:}") || b=
            eq "커밋한 ${x#*:}의 blob이 EVIDENCE의 ${x%%:*}와 다르다" "$b" "$(ev "${x%%:*}")"; done
    fi
    build "$W/pb-tsrc" "$W/pb-t"
    if [ "$M" = draft ]; then scripts/check-site.sh || bad 'check-site 실패'; else scripts/check-site.sh "$S" || bad 'check-site 실패'; fi
    pp_body "$W/pb-tsrc" "$W/pb-t" "$W/pb-o" "$E"; }
# ── 08.1-04 ── 삭제 안내 원고. 임시 폴더 이름은 db-·dd·dl-로 시작한다
# ddcheck <T 삭제 안내 출력> <O 삭제 안내 출력> <T 처리방침 출력>: 바꾸지 않을 조항·D-11·D-21·D-26을 보고 FAIL·LIST·OK 줄을 쓴다(본문 글은 찍지 않는다)
ddcheck() { ruby -e '
t, o, p = ARGV; out = []; fl = ->(m) { out << "FAIL #{m}" }; ls = ->(m) { out << "LIST #{m}" }
def rd(x) File.read(x, encoding: "UTF-8").lines.map(&:chomp) end
def bodyl(a) i = a.index { |l| l.include?("<div class=\"rp-doc\">") } or abort("본문 시작이 없다"); j = a[(i + 1)..-1].index { |l| l == "                </div>" } or abort("본문 끝이 없다"); [i + 1, a[(i + 1)...(i + 1 + j)]] end
# 조항 이름은 id가 있으면 id, 없으면 「h2:<제목>」이다
def secs(b) h = {}; buf = nil; key = nil
  b.each { |l| if (m = l.match(/<section(?: id="([^"]+)")?>/)) then buf = []; key = m[1] end
    next unless buf; buf << l; key ||= (x = l.match(/<h2>(.*)<\/h2>/)) && "h2:#{x[1]}"
    if l.include?("</section>") then h[key || "?"] = buf.join("\n"); buf = nil; key = nil end }; h end
def rows(s) r = []; cur = nil; s.split("\n").each { |x| x = x.strip; if x == "<tr>" then cur = [] elsif x == "</tr>" then r << cur if cur; cur = nil elsif cur && (m = x.match(/\A<td>(.*)<\/td>\z/)) then cur << m[1] end }; r.reject(&:empty?) end
def lsd(a, b) # 두 줄 목록의 diff(normal): 더한 줄의 b 안 번호(0부터)
  require "tempfile"; fa = Tempfile.new("a"); fb = Tempfile.new("b"); fa.write(a.join("\n") + "\n"); fb.write(b.join("\n") + "\n"); fa.close; fb.close
  o = IO.popen(["diff", fa.path, fb.path], &:read).force_encoding("UTF-8"); abort("diff 실패") if $?.exitstatus > 1
  add = []; o.each_line { |l| if (m = l.match(/\A(\d+)(?:,(\d+))?([acd])(\d+)(?:,(\d+))?\n?\z/)) && m[3] != "d" then (m[4].to_i..(m[5] || m[4]).to_i).each { |x| add << x - 1 } end }; add end
ta = rd(t); ts, tb = bodyl(ta); _, ob = bodyl(rd(o)); tsec = secs(tb); osec = secs(ob)
# D-18: 제공자 섹션 여섯, 「처리 기간과 완료 알림」, 「문의처」, 소개 문단은 원격 main과 같다
%w[google apple facebook kakao naver line].each { |x| if tsec[x].nil? then fl.("조항이 없다: ##{x}") elsif tsec[x] != osec[x] then fl.("제공자 조항이 원격 main과 다르다: ##{x}") end }
fl.("조항이 없다: 「처리 기간과 완료 알림」") unless tsec["h2:처리 기간과 완료 알림"]
["처리 기간과 완료 알림", "문의처"].each { |x| fl.("조항이 원격 main과 다르다: 「#{x}」") if tsec["h2:#{x}"] != osec["h2:#{x}"] }
it = ->(b) { b.take_while { |s| !s.include?("<section") } }; fl.("소개 문단이 원격 main과 다르다") if it.(tb) != it.(ob)
# D-11: 「코스 삭제」 줄에 기록·제목·모양, D-21: 「의견」 두 줄 이상
cd = tb.select { |l| l.include?("코스 삭제") }; fl.("「코스 삭제」가 든 줄이 없다") if cd.empty?
cd.each { |l| %w[기록 제목 모양].each { |w| fl.("「코스 삭제」가 든 줄에 「#{w}」가 없다") unless l.include?(w) } }
n = tb.count { |l| l.include?("의견") }; fl.("본문에 「의견」이 #{n}줄이다 (2줄 이상)") if n < 2
# D-26: 「남는 데이터」 표의 Crashlytics 행 기간 칸이 처리방침 #retention에 그대로 있다
rs = tsec["h2:남는 데이터"]; cr = rs ? rows(rs).select { |r| r[0].include?("Firebase Crashlytics") } : []
fl.("「남는 데이터」 표에 첫 칸이 Firebase Crashlytics인 행이 없다") if cr.empty?
_, pb = bodyl(rd(p)); ret = secs(pb)["retention"] or abort("처리방침 #retention이 없다")
cr.each { |r| if ret.include?(r[-1]) then out << "OK Crashlytics 행의 기간 칸이 처리방침 #retention에 있다" else fl.("「남는 데이터」 표 Crashlytics 행의 기간 칸이 처리방침 #retention에 없다") end }
# LIST: 원격 main에 없던 새 줄(글이 없는 구조 줄은 빼고), 「파일」이 든 줄
nw = lsd(ob, tb).select { |x| !tb[x].gsub(/<[^>]+>/, "").strip.empty? }.map { |x| ts + x + 1 }
ls.("원격 main에 없던 새 줄 #{nw.size}개: 출력 #{nw.join(",")}행") unless nw.empty?
fi = tb.each_with_index.select { |l, _| l.include?("파일") }.map { |_, i| ts + i + 1 }
ls.("「파일」이 든 줄: 출력 #{fi.join(",")}행") unless fi.empty?
puts out' "$1" "$2" "$3" > "$W/ddc" 2> "$W/ddc-err" || die "삭제 안내 점검 ruby: $(head -n 1 "$W/ddc-err")"
    while IFS= read -r l; do case "$l" in FAIL\ *) bad "${l#FAIL }" ;; *) printf '%s\n' "$l" ;; esac; done < "$W/ddc"; }
# ddloc <삭제 안내 출력> <설명>: #location 첫 <ol>의 항목 수 N에 대해 「(2~N번)」이 #location에 한 번 있다
ddloc() { sec "$1" location > "$W/dl-s" || { bad "#location이 없다: $2"; return; }
    n=$(awk '/<ol>/ && !d {f=1; next} f && /<\/ol>/ {f=0; d=1} f && /<li>/ {c++} END {print c + 0}' "$W/dl-s") || die "awk: #location 항목 수"
    count -F "(2~${n}번)" "$W/dl-s"; eq "#location 첫 <ol> 항목 ${n}개인데 「(2~${n}번)」이 ${N}줄이다: $2" "$N" 1
    printf 'OK #location 첫 <ol> 항목 %s개, 「(2~%s번)」 %s줄: %s\n' "$n" "$n" "$N" "$2"; }
dd_body() { # dd_body <원본 폴더> <빌드 T> <빌드 O> <시행일 YYYY-MM-DD>: 새 출력 T를 원격 main 출력 O와 비교한다
    dS=$1; dT=$2; dO=$3; dk=$(kr "$4")
    for f in "$DD" "$PP"; do [ -f "$dT/$f" ] || { bad "출력이 없다: ${f}"; return; }; done; [ -f "$dO/$DD" ] || { bad "원격 main 출력이 없다: ${DD}"; return; }
    # 출력 차이는 처리방침, 새 보관본 폴더, 삭제 안내 안에만 있고, 삭제 안내는 꼭 있다
    LC_ALL=C diff -rq "$dO" "$dT" > "$W/ddq"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    got=$(sed -e "s|^Files ${dO}/||" -e 's| and .* differ$||' -e "s|^Only in ${dT}/\(.*\): |+\1/|" -e "s|^Only in ${dO}/\(.*\): |-\1/|" -e "s|^Only in ${dT}: |+|" -e "s|^Only in ${dO}: |-|" "$W/ddq" | LC_ALL=C sort | paste -s -d ' ' -)
    n=0; for x in $got; do case "$x" in "$PP"|"$DD"|+privacy-policy/2026-12-01-2) ;; *) n=$((n + 1)) ;; esac; done
    eq "출력 차이가 처리방침·새 보관본·삭제 안내 밖에 있다: ${got}" "$n" 0
    case " $got " in *" $DD "*) ;; *) bad '삭제 안내 출력이 원격 main과 같다' ;; esac
    count -F 'class="rp-legal-updated"' "$dT/$DD"; a=$N; count -F "class=\"rp-legal-updated\">최종 업데이트: ${dk}<" "$dT/$DD"; [ "$a" = 1 ] && [ "$N" = 1 ] || bad "삭제 안내 rp-legal-updated 줄에 ${dk}가 없다"
    count -F 'name="robots"' "$dT/$DD"; eq "삭제 안내에 검색 제외 줄이 있다 (${N}줄)" "$N" 0
    ddcheck "$dT/$DD" "$dO/$DD" "$dT/$PP"; ddloc "$dT/$DD" '새 출력'
    # 값을 모두 비운 빌드: #location 번호 범위가 맞고, 「지원 이메일로」가 원격 main의 같은 빌드보다 많지 않다
    variant "$dS" "$W/db-tv" all; build "$W/db-tv" "$W/db-tvo"; ddloc "$W/db-tvo/$DD" '값을 모두 비운 새 출력'
    [ -d "$W/db-osrc" ] || unpack "$R" "$W/db-osrc"; variant "$W/db-osrc" "$W/db-ov" all; build "$W/db-ov" "$W/db-ovo"
    count -F '지원 이메일로' "$W/db-tvo/$DD"; a=$N; count -F '지원 이메일로' "$W/db-ovo/$DD"
    [ "$a" -le "$N" ] || bad "값을 모두 비운 빌드의 삭제 안내 「지원 이메일로」 ${a}줄이 원격 main ${N}줄보다 많다"
    count '<figure' "$dT/$DD"; n=$N; count -E '^ *<figure tabindex="0" aria-label="[^"]+">$' "$dT/$DD"; eq "figure 속성: ${DD} (${N}/${n})" "$N" "$n"
    printf 'BLOB %s %s\n' "$(git hash-object "$dS/$DD")" "$DD"; }
ddmode() { # ddmode <draft|commit> [sha]
    M=$1; S=${2:-}; E=$(ev DD_EFF); P=$(ev PP_SHA)
    printf '%s\n' "$E" | grep -qE '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$' || { bad 'EVIDENCE의 DD_EFF가 날짜 꼴이 아니다'; return; }
    { [ "${#P}" = 40 ] && git cat-file -e "${P}^{commit}" 2> /dev/null; } || { bad 'EVIDENCE의 PP_SHA가 커밋의 전체 해시가 아니다'; return; }
    unpack "$R" "$W/db-osrc"; build "$W/db-osrc" "$W/db-o"
    if [ "$M" = draft ]; then snap "$W/db-tsrc"; else
        unpack "$S" "$W/db-tsrc"
        eq "내용 커밋의 파일 목록이 삭제 안내 하나가 아니다: $(files "$S")" "$(files "$S")" "$DD"
        case "$(git log -1 --format=%s "$S")" in fix:*) ;; *) bad '내용 커밋의 제목이 fix:로 시작하지 않는다' ;; esac; trailer "$S"
        git merge-base --is-ancestor "$P" "$S" 2> /dev/null || bad 'EVIDENCE의 PP_SHA가 내용 커밋의 조상이 아니다'
        b=$(git rev-parse --verify --quiet "${S}:${DD}") || b=; eq "커밋한 ${DD}의 blob이 EVIDENCE의 DD_APPROVED와 다르다" "$b" "$(ev DD_APPROVED)"
    fi
    build "$W/db-tsrc" "$W/db-t"
    # 새 출력의 처리방침과 새 보관본은 PP_SHA 빌드와 같다(날짜만 바꾼 커밋 뒤에는 다르므로 dd_body에 넣지 않는다)
    unpack "$P" "$W/db-psrc"; build "$W/db-psrc" "$W/db-p"
    for f in "$PP" "$AR2"; do if [ -f "$W/db-t/$f" ] && [ -f "$W/db-p/$f" ]; then same "새 출력이 PP_SHA 빌드와 다르다: ${f}" "$W/db-p/$f" "$W/db-t/$f"; else bad "출력이 없다: ${f}"; fi; done
    if [ "$M" = draft ]; then scripts/check-site.sh || bad 'check-site 실패'; else scripts/check-site.sh "$S" || bad 'check-site 실패'; fi
    dd_body "$W/db-tsrc" "$W/db-t" "$W/db-o" "$E"; }
# ── 08.1-04 ── 운영 문서 커밋(절차서·결정 목록·URL 대장·보조 원본 맵·리뷰 처분). 임시 파일 이름은 op-로 시작한다. 파일은 커밋에서 꺼내 본다
OPSF=(dec:.planning/baseline/DECISIONS.md url:.planning/baseline/URLS.md ut:.planning/baseline/USER-TASKS.md con:.planning/codebase/CONCERNS.md tst:.planning/codebase/TESTING.md
    d06:.planning/phases/06-data-deletion-rewrite/06-REVIEW-DISPOSITION.md d07:.planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md)
STALE='보관본 ?(두|2) ?개|\) 둘이다|(여덟|일곱|8|7) ?페이지|페이지는? ?(여덟|일곱|8|7) ?개'   # 08.1 공통 규칙 13
# need <파일> <설명> <글자…>: 글자마다 한 줄 이상 있어야 한다 / none <파일> <설명> <글자…>: 0줄이어야 한다
need() { nf=$1; nl=$2; shift 2; for x in "$@"; do count -F -- "$x" "$nf"; [ "$N" -ge 1 ] || bad "${nl}에 「${x}」가 없다"; done; }
none() { nf=$1; nl=$2; shift 2; for x in "$@"; do count -F -- "$x" "$nf"; eq "${nl}에 「${x}」가 ${N}줄 있다" "$N" 0; done; }
# opsec <파일> <머리 글> <출력>: 「## 머리 글」로 시작하는 절 하나(다음 「## 」 앞까지)를 꺼낸다
opsec() { aw "$3" "절이 없다: $2" -v h="## $2" 'f&&/^## /{exit} index($0,h)==1{f=1} f{print} END{if(!f)exit 3}' "$1"; }
# opdisp <처분 파일> <설명> <id> <기대 처분>: 머리의 disposition 줄
opdisp() { v=$(awk -v id="  - id: $3" '$0==id{f=1;next} f&&/^    disposition: /{print $2;exit} f&&/^  - id: /{exit}' "$1") || die "awk: $2 $3"; eq "${2} 머리의 ${3} 처분이 ${v:-없음}이다 (기대 ${4})" "$v" "$4"; }
# opopen <처분 파일> <설명>: 머리의 open 값이 disposition: open 줄 수와 같다
opopen() { count -xF '    disposition: open' "$1"; v=$(sed -n 's/^open: //p' "$1"); eq "${2} 머리의 open ${v:-없음}이 open 처분 ${N}개와 다르다" "$v" "$N"; }
opsmode() { # opsmode <sha>: 운영 문서 커밋 S
    S=$1; D=$(ev DD_SHA); RF=$(ev REFACTOR_SHA); PS=$(ev PP_SHA)
    for x in "DD_SHA:$D" "REFACTOR_SHA:$RF" "PP_SHA:$PS"; do v=${x#*:}
        { [ "${#v}" = 40 ] && git cat-file -e "${v}^{commit}" 2> /dev/null; } || { bad "EVIDENCE의 ${x%%:*}가 커밋의 전체 해시가 아니다"; return; }; done
    want=$(for x in "${OPSF[@]}"; do printf '%s\n' "${x#*:}"; done | LC_ALL=C sort | paste -s -d ' ' -)
    eq "운영 문서 커밋의 파일 목록이 일곱 파일이 아니다: $(files "$S")" "$(files "$S")" "$want"
    case "$(git log -1 --format=%s "$S")" in docs:*) ;; *) bad '운영 문서 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$S"
    git merge-base --is-ancestor "$D" "$S" 2> /dev/null || bad 'EVIDENCE의 DD_SHA가 운영 문서 커밋의 조상이 아니다'
    for x in "${OPSF[@]}"; do git show "${S}:${x#*:}" > "$W/op-${x%%:*}" 2> /dev/null || { bad "커밋에 파일이 없다: ${x#*:}"; return; }; done
    # 낡은 수 표기(TESTING·CONCERNS)
    for x in tst:TESTING con:CONCERNS; do count -E -- "$STALE" "$W/op-${x%%:*}"; eq "${x#*:}에 낡은 수 표기가 ${N}줄 있다" "$N" 0; done
    # URL 대장의 새 보관본 행
    grep -F '| `https://runningpencil.com/privacy-policy/2026-12-01-2/` | ko |' "$W/op-url" > "$W/op-urow"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count '' "$W/op-urow"; eq "URL 대장의 2026-12-01-2 보관본 행이 ${N}줄이다 (기대 1)" "$N" 1
    [ "$N" = 1 ] && need "$W/op-urow" 'URL 대장의 새 보관본 행' '세 번째 개정' '리디렉션 금지' 'noindex' '콘솔 등록 없음' '#history'
    # 절차서 작업 13·14
    if opsec "$W/op-ut" '작업 13 — ' "$W/op-t13"; then
        need "$W/op-t13" '절차서 작업 13' '1bfa4795' '매월 정리' '처리를 마친 날' 'records --apply' '<prod 프로젝트 ID>' '휴지통'
        none "$W/op-t13" '절차서 작업 13' '92e986c3' '기기의 앱에 남아 있던 기록이 다시 올라올 수 있어'; fi
    if opsec "$W/op-ut" '작업 14 — ' "$W/op-t14"; then need "$W/op-t14" '절차서 작업 14' '처리를 마친 날' '매월 정리'; fi
    # 결정 목록 N3
    grep '^| N3 |' "$W/op-dec" > "$W/op-n3"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count '' "$W/op-n3"; eq "결정 목록 N3 행이 ${N}줄이다 (기대 1)" "$N" 1
    [ "$N" = 1 ] && need "$W/op-n3" '결정 목록 N3 행' '결정 바뀜' '08.1 D-07' 'Phase 6 D-26'
    # 리뷰 처분: 07 IN-02(PP_SHA)·IN-03(REFACTOR_SHA)은 fixed, 07·06 WR-04는 REFACTOR_SHA와 고친 것·남은 것이 든 deferred
    r=${RF:0:12}; p=${PS:0:12}
    for x in "d07:IN-02:info:fixed:${p}" "d07:IN-03:info:fixed:${r}" "d07:WR-04:warning:deferred:${r}" "d06:WR-04:warning:deferred:${r}"; do
        IFS=: read -r f id sv dp src <<< "$x"; opdisp "$W/op-${f}" "$f" "$id" "$dp"
        count -E "^\| ${id} \| ${sv} \| ${dp} \| ${src} — " "$W/op-${f}"; eq "${f} 표의 ${id} 행이 ${dp}·Source ${src}가 아니다 (${N}줄)" "$N" 1
        if [ "$dp" = deferred ]; then count -E "^\| ${id} \| .*고친 것: .*남은 것: " "$W/op-${f}"; eq "${f} 표의 ${id} Source에 고친 것과 남은 것이 함께 없다" "$N" 1; fi
    done
    opopen "$W/op-d07" d07; opopen "$W/op-d06" d06
    printf 'OK 운영 문서 커밋 %s의 일곱 파일을 봤다\n' "${S:0:12}"; }
# ── 08.1-05 ── 문서 커밋(docs), 푸시 후보(final), 라이브(live). 임시 폴더 이름은 dc-·fn-·lv-로 시작하고, 앞 모드 함수가 쓰는 전역 이름과 겹치지 않게 변수는 dc·f·lv로 시작한다
DOCSF=(.claude/CLAUDE.md .planning/PROJECT.md .planning/ROADMAP.md .planning/codebase/ARCHITECTURE.md .planning/codebase/CONVENTIONS.md .planning/codebase/STACK.md .planning/codebase/STRUCTURE.md CLAUDE.md)
DOCS_REQ='**Requirements**: PRIV-01, PRIV-02, PRIV-03, PRIV-04, PRIV-05, PRIV-06, PRIV-08, PRIV-09, PRIV-11, DEL-03, DEL-05, DEL-06'
LIVEP=('' privacy-policy/ privacy-policy/2026-12-01-2/ privacy-policy/2026-12-01/ privacy-policy/2026-11-30/ data-deletion/ terms/ location-terms/ support/)
# full <이름…>: EVIDENCE의 값이 커밋의 전체 해시인지 본다(아니면 1)
full() { for dcn in "$@"; do dcv=$(ev "$dcn"); { [ "${#dcv}" = 40 ] && git cat-file -e "${dcv}^{commit}" 2> /dev/null; } || { bad "EVIDENCE의 ${dcn}가 커밋의 전체 해시가 아니다"; return 1; }; done; }
docsmode() { # docsmode <sha>: 원본 맵·CLAUDE.md 문서 커밋 K와 그 부모
    dcK=$1; dcP=$(git rev-parse --verify --quiet "${dcK}^1") || die "부모 커밋이 없다: ${dcK:0:12}"
    full OPS_SHA ARCHIVE_SRC || return 0; dcO=$(ev OPS_SHA); dcA=$(ev ARCHIVE_SRC); dcE=$(ev PP_EFF)
    printf '%s\n' "$dcE" | grep -qE '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$' || { bad 'EVIDENCE의 PP_EFF가 날짜 꼴이 아니다'; return 0; }
    dcF=$(files "$dcK"); dcn=0; for dcx in $dcF; do case " ${DOCSF[*]} " in *" ${dcx} "*) ;; *) dcn=$((dcn + 1)) ;; esac; done
    eq "문서 커밋이 여덟 파일 밖을 바꿨다: ${dcF}" "$dcn" 0
    for dcx in CLAUDE.md .claude/CLAUDE.md .planning/codebase/CONVENTIONS.md .planning/ROADMAP.md; do case " ${dcF} " in *" ${dcx} "*) ;; *) bad "문서 커밋이 ${dcx}를 바꾸지 않았다" ;; esac; done
    case "$(git log -1 --format=%s "$dcK")" in docs:*) ;; *) bad '문서 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$dcK"
    { [ "$dcO" != "$dcK" ] && git merge-base --is-ancestor "$dcO" "$dcK" 2> /dev/null; } || bad 'EVIDENCE의 OPS_SHA가 문서 커밋의 조상이 아니다'
    # 문서 커밋은 새 시행일을 글자로 담지 않는다(날짜가 밀려도 사이트 파일만 고치도록)
    git diff "${DIFF[@]}" "$dcP" "$dcK" > "$W/dc-diff" || die 'git diff 문서 커밋'
    grep '^+' "$W/dc-diff" > "$W/dc-add"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count -F -e "$dcE" -e "$(kr "$dcE")" "$W/dc-add"; eq "문서 커밋이 새 시행일을 글자로 더했다 (${N}줄)" "$N" 0
    unpack "$dcK" "$W/dc-src"; git show "${dcP}:.claude/CLAUDE.md" > "$W/dc-cl0" || die 'git show 부모의 .claude/CLAUDE.md'
    dcA1='/^## 이번 마일스톤 방침/{f=1;print;next} f&&(/^## /||/^<!-- GSD/){exit} f{print;n++} END{if(!n)exit 3}'; dcB='/^<!-- GSD:skills-start/{f=1} f{print;n++} END{if(!n)exit 3}'
    aw "$W/dc-a1" '루트 CLAUDE.md 방침 구간이 없다' "$dcA1" "$W/dc-src/CLAUDE.md" && aw "$W/dc-a2" '.claude/CLAUDE.md 방침 구간이 없다' "$dcA1" "$W/dc-src/.claude/CLAUDE.md" \
        && same '두 CLAUDE.md의 방침 구간이 다르다' "$W/dc-a1" "$W/dc-a2"
    aw "$W/dc-s0" 'skills 구간(부모)이 없다' "$dcB" "$W/dc-cl0" && aw "$W/dc-s1" 'skills 구간(커밋)이 없다' "$dcB" "$W/dc-src/.claude/CLAUDE.md" \
        && same 'skills·workflow·profile 구간이 부모와 다르다' "$W/dc-s0" "$W/dc-s1"
    cp -R "$W/dc-src" "$W/dc-gen" || die '복사: dc-gen'
    node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md --project-dir "$W/dc-gen" > /dev/null 2>&1 || die 'generate-claude-md'
    same '커밋 사본에서 .claude/CLAUDE.md를 다시 만들면 달라진다' "$W/dc-src/.claude/CLAUDE.md" "$W/dc-gen/.claude/CLAUDE.md"
    cat "$W/dc-src/CLAUDE.md" "$W/dc-src/.claude/CLAUDE.md" "$W/dc-src/.planning/PROJECT.md" "$W/dc-src/.planning/codebase/"*.md > "$W/dc-all" || die '문서 모으기'
    count -E -- "$STALE" "$W/dc-all"; eq "두 CLAUDE.md·PROJECT·원본 맵에 낡은 수 표기가 ${N}줄 있다" "$N" 0
    count -F "\`${dcA:0:7}\`" "$W/dc-src/.planning/codebase/CONVENTIONS.md"; [ "$N" -ge 1 ] || bad "CONVENTIONS에 보관본 원본 커밋 ${dcA:0:7}이 없다"
    if aw "$W/dc-req" 'ROADMAP §08.1에 요구사항 줄이 없다' '/^### Phase 08\.1:/{f=1;next} f&&/^### Phase /{exit} f&&/^\*\*Requirements\*\*:/{print;n++} END{if(!n)exit 3}' "$W/dc-src/.planning/ROADMAP.md"; then
        count '' "$W/dc-req"; dcn=$N; count -xF -- "$DOCS_REQ" "$W/dc-req"; [ "$dcn" = 1 ] && [ "$N" = 1 ] || bad "ROADMAP §08.1 요구사항 줄이 정한 목록이 아니다 (${dcn}줄)"; fi
    printf 'OK 문서 커밋 %s를 봤다\n' "${dcK:0:12}"; }
# redate <pp|dd> <원본 파일> <옛 시행일> <새 시행일> <출력>: 시행일 자리 줄에서만 KR(옛)을 KR(새)로 바꾸고, 바꾼 자리 줄 수를 찍는다
#   pp: front matter updated, #history 시행 문장, 이력 첫째·둘째 줄, 비교 표 h3와 figure aria-label, 보관본 안내 줄 / dd: front matter updated
redate() { ruby -e '
k, src, o, n, out = ARGV
pats = [/\Aupdated: "/]
pats += [/<p>이 개인정보처리방침은 [^<]*부터 시행합니다\.<\/p>/, /\A *<li>[^<(]* 개정·시행<\/li>\z/, /<li>2026년 12월 1일 두 번째 개정·시행\(/,
  /<h3>[^<]* 개정 전·후 비교<\/h3>/, /<figure tabindex="0" aria-label="[^"]* 개정 전·후 비교">/, /<p>이 문서는 2026년 12월 1일 두 번째 개정부터 /] if k == "pp"
c = 0
r = File.read(src, encoding: "UTF-8").lines.map { |l| if l.include?(o) && pats.any? { |p| l.chomp.match?(p) } then c += 1; l.gsub(o, n) else l end }
File.write(out, r.join); print c' "$1" "$2" "$(kr "$3")" "$(kr "$4")" "$5" 2> "$W/fn-rd-err" || die "시행일 바꾸기 ruby: $(head -n 1 "$W/fn-rd-err")"; }
# fpos <sha>: R..푸시 후보에서 몇 번째 커밋인지(없으면 빈 값)
fpos() { awk -v s="$1" '$1==s{print $2; exit}' "$W/fn-pos" || die 'awk fpos'; }
# forder <앞 이름> <뒤 이름>: EVIDENCE의 두 커밋이 R..푸시 후보 안에 있고 앞 이름이 먼저다
forder() { fa=$(fpos "$(ev "$1")"); fb=$(fpos "$(ev "$2")")
    if [ -z "$fa" ] || [ -z "$fb" ]; then bad "순서: ${1}나 ${2}가 원격 main..푸시 후보에 없다"; elif [ "$fa" -ge "$fb" ]; then bad "순서: ${1}가 ${2}보다 앞서지 않는다"; fi; }
finalmode() { # finalmode <sha>: 푸시 후보 FS
    FS=$1; FT=$(TZ=Asia/Seoul date +%F) || die 'date'
    full PUSH_BASE REFACTOR_SHA INV_LINES_SHA INV_FACTS_SHA INV_WS_SHA ARCHIVE_SRC PP_SHA INV_D11_SHA DD_SHA OPS_SHA DOCS_SHA || return 0
    for fx in PP_APPROVED AR_APPROVED DD_APPROVED; do fv=$(ev "$fx"); { [ "${#fv}" = 40 ] && git cat-file -e "${fv}^{blob}" 2> /dev/null; } || { bad "EVIDENCE의 ${fx}가 blob의 전체 해시가 아니다"; return 0; }; done
    for fx in PP_EFF DD_EFF; do printf '%s\n' "$(ev "$fx")" | grep -qE '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$' || { bad "EVIDENCE의 ${fx}가 날짜 꼴이 아니다"; return 0; }; done
    FIX=0; if [ -n "$(ev INV_FIX_SHA)$(ev PP_FIX_SHA)" ]; then full INV_FIX_SHA PP_FIX_SHA || return 0; FIX=1; fi
    printf 'OK 시행일로 볼 KST 오늘 %s\n' "$FT"
    # 원격 main과 조상 관계, 푸시 후보 뒤에는 .planning/만
    eq "원격 main이 EVIDENCE의 PUSH_BASE가 아니다" "$R" "$(ev PUSH_BASE)"
    { [ "$R" != "$FS" ] && git merge-base --is-ancestor "$R" "$FS"; } || bad '원격 main이 푸시 후보의 조상이 아니다'
    git merge-base --is-ancestor "$FS" HEAD || bad '푸시 후보가 HEAD의 조상이 아니다'
    { git -c core.quotepath=off log --format= --name-only "${FS}..HEAD" && git -c core.quotepath=off status --porcelain --untracked-files=all | cut -c4-; } > "$W/fn-after" || die '푸시 후보 뒤 변경 목록'
    grep -v -e '^$' -e '^\.planning/' "$W/fn-after" > "$W/fn-out"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count '' "$W/fn-out"; eq "푸시 후보 뒤 커밋이나 커밋하지 않은 변경이 .planning/ 밖에 있다 (${N}개)" "$N" 0
    # 커밋 구성: 머지 없음, 모두 trailer, 사이트 파일과 다른 파일을 섞지 않음, 사이트 커밋과 데이터 목록 커밋은 정해진 것뿐
    eq '원격 main..푸시 후보에 머지 커밋이 있다' "$(git rev-list --merges "${R}..${FS}")" ''
    git rev-list --reverse "${R}..${FS}" > "$W/fn-revs" || die rev-list; awk '{print $1, NR}' "$W/fn-revs" > "$W/fn-pos" || die awk
    fsite=" $(ev REFACTOR_SHA) $(ev PP_SHA) $(ev DD_SHA) $(ev PP_FIX_SHA) "; finv=" $(ev INV_LINES_SHA) $(ev INV_FACTS_SHA) $(ev INV_WS_SHA) $(ev INV_D11_SHA) $(ev INV_FIX_SHA) "
    fdd=$(fpos "$(ev DD_SHA)"); fdates=0
    while IFS= read -r fc; do
        trailer "$fc"; ff=$(files "$fc"); fs=0; fo=0; fi_inv=0
        for fp in $ff; do case "$fp" in .planning/*|CLAUDE.md|.claude/CLAUDE.md) fo=1; [ "$fp" = "$INV" ] && fi_inv=1 ;; *) fs=1 ;; esac; done
        [ "$fs" = 1 ] && [ "$fo" = 1 ] && bad "커밋 ${fc:0:12}가 사이트 파일과 다른 파일을 함께 바꿨다"
        if [ "$fs" = 1 ]; then case "$fsite" in *" ${fc} "*) ;; *)
            # 날짜 커밋: DD_SHA 뒤, 제목 fix:, 세 사이트 파일 안
            fbad=0; for fp in $ff; do case "$fp" in "$PP"|"$AR2"|"$DD") ;; *) fbad=1 ;; esac; done
            case "$(git log -1 --format=%s "$fc")" in fix:*) ;; *) fbad=1 ;; esac
            fq=$(fpos "$fc"); { [ -n "$fdd" ] && [ "$fq" -gt "$fdd" ]; } || fbad=1
            if [ "$fbad" = 0 ]; then fdates=$((fdates + 1)); else bad "정하지 않은 사이트 커밋 ${fc:0:12}: $(git log -1 --format=%s "$fc")"; fi ;; esac; fi
        if [ "$fi_inv" = 1 ]; then
            case "$finv" in *" ${fc} "*) ;; *) bad "정하지 않은 데이터 목록 커밋 ${fc:0:12}" ;; esac
            eq "데이터 목록 커밋 ${fc:0:12}의 파일 목록이 데이터 목록 하나가 아니다" "$ff" "$INV"
            case "$(git log -1 --format=%s "$fc")" in docs:*) ;; *) bad "데이터 목록 커밋 ${fc:0:12}의 제목이 docs:로 시작하지 않는다" ;; esac
        fi
    done < "$W/fn-revs"
    printf 'OK 커밋 %s개를 봤다 (날짜 커밋 %s개)\n' "$(awk 'END{print NR}' "$W/fn-revs")" "$fdates"
    # 순서: 리팩터 → 데이터 목록 → 처리방침 → (데이터 목록 D-11) → 삭제 안내 → 운영 문서·원본 맵 문서. 고침 커밋은 INV_FIX → PP_FIX
    forder REFACTOR_SHA INV_LINES_SHA; forder INV_LINES_SHA INV_FACTS_SHA; forder INV_FACTS_SHA INV_WS_SHA; forder INV_WS_SHA PP_SHA
    forder PP_SHA INV_D11_SHA; forder INV_D11_SHA DD_SHA; forder DD_SHA OPS_SHA; forder DD_SHA DOCS_SHA
    if [ "$FIX" = 1 ]; then forder INV_FACTS_SHA INV_FIX_SHA; forder INV_FIX_SHA PP_FIX_SHA; forder PP_SHA PP_FIX_SHA; fi
    # 앞 모드를 다시 돌린다(데이터 목록 D-11 커밋도 inv-facts로 본다)
    refactor "$(ev REFACTOR_SHA)"; invlines "$(ev INV_LINES_SHA)"; invfacts "$(ev INV_FACTS_SHA)"; invfacts "$(ev INV_D11_SHA)"; opsmode "$(ev OPS_SHA)"; docsmode "$(ev DOCS_SHA)"
    # 푸시 후보 빌드를 원격 main 빌드와 비교한다(시행일은 KST 오늘)
    unpack "$R" "$W/fn-osrc"; build "$W/fn-osrc" "$W/fn-o"; unpack "$FS" "$W/fn-src"; build "$W/fn-src" "$W/fn-t"
    fa=$(ev ARCHIVE_SRC); if [ "$fa" != "$R" ]; then   # 보관본을 만든 커밋과 원격 main의 처리방침 본문이 같아야 한다
        unpack "$fa" "$W/fn-asrc"; build "$W/fn-asrc" "$W/fn-a"
        body "$W/fn-a/$PP" "$W/fn-a1" && body "$W/fn-o/$PP" "$W/fn-a2" && same 'ARCHIVE_SRC와 원격 main의 처리방침 본문이 다르다' "$W/fn-a1" "$W/fn-a2"; fi
    pp_body "$W/fn-src" "$W/fn-t" "$W/fn-o" "$FT" > "$W/fn-ppo"; dd_body "$W/fn-src" "$W/fn-t" "$W/fn-o" "$FT" > "$W/fn-ddo"
    grep -hv '^BLOB ' "$W/fn-ppo" "$W/fn-ddo"; grep -h '^BLOB ' "$W/fn-ppo" "$W/fn-ddo" > "$W/fn-blob"
    # 승인 blob에서 시행일 자리의 날짜만 KST 오늘로 바꾼 것과 같다(같은 날이면 그대로 같다)
    for fx in "PP_APPROVED:PP_EFF:pp:${PP}:6" "AR_APPROVED:PP_EFF:pp:${AR2}:1" "DD_APPROVED:DD_EFF:dd:${DD}:1"; do
        IFS=: read -r fan fen fk fp fw <<< "$fx"
        git cat-file blob "$(ev "$fan")" > "$W/fn-rd0" || die "blob 읽기: ${fan}"
        fn=$(redate "$fk" "$W/fn-rd0" "$(ev "$fen")" "$FT" "$W/fn-rd1"); eq "${fan}에서 시행일 자리 ${fn}줄 (기대 ${fw})" "$fn" "$fw"
        fb=$(git rev-parse --verify --quiet "${FS}:${fp}") || fb=
        eq "푸시 후보의 ${fp}가 ${fan}에서 시행일 자리만 바꾼 것과 다르다" "$fb" "$(git hash-object "$W/fn-rd1")"; done
    scripts/check-site.sh "$FS" || bad 'check-site 실패'
    printf '공개될 커밋 %s개\n' "$(git rev-list --count "${R}..${FS}")"; cat "$W/fn-blob"; }
livemode() { # livemode <sha>: 푸시한 커밋. 푸시한 뒤에만 돌린다
    lvS=$1; eq "원격 main이 ${lvS:0:12}가 아니다" "$R" "$lvS"
    lvB=$(gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit') || die 'gh api pages/builds/latest'
    eq "Pages 빌드가 이 커밋으로 끝나지 않았다: ${lvB}" "$lvB" "built ${lvS}"
    unpack "$lvS" "$W/lv-src"; build "$W/lv-src" "$W/lv-site"
    for lvP in "${LIVEP[@]}"; do
        lvC=$(curl -sS -o "$W/lv-l" -w '%{http_code}' "https://runningpencil.com/${lvP}?cb=${lvS}") || die "curl /${lvP}"
        eq "/${lvP} 상태 코드 ${lvC}" "$lvC" 200
        if [ -f "$W/lv-site/${lvP}index.html" ]; then same "/${lvP}가 sha 빌드와 다르다" "$W/lv-site/${lvP}index.html" "$W/lv-l"; else bad "sha 빌드에 /${lvP}index.html이 없다"; fi
    done; printf 'OK 아홉 경로를 봤다\n'; }
# ── 08.1-06 ── 갭 닫기(08.1-06~08)의 공통 함수와 D-30 점검. 새 함수와 임시 파일 이름은 i4·u4·c4로 시작한다
# c4one <sha> <제목 prefix> <앞 커밋의 EVIDENCE 이름> <파일…>: 바꾼 파일이 정확히 주어진 파일이고, 제목이 prefix로 시작하며, trailer가 있고, 그 EVIDENCE 값의 커밋이 sha의 조상이다. 08.1-07·08의 모드도 부른다
c4one() {
    c4s=$1; c4p=$2; c4e=$3; shift 3
    c4w=$(printf '%s\n' "$@" | LC_ALL=C sort | paste -s -d ' ' -); c4f=$(files "$c4s")
    eq "${c4s:0:12}의 파일 목록이 「${c4w}」가 아니다: ${c4f}" "$c4f" "$c4w"
    case "$(git log -1 --format=%s "$c4s")" in "$c4p"*) ;; *) bad "${c4s:0:12}의 제목이 ${c4p}로 시작하지 않는다" ;; esac
    trailer "$c4s"; c4a=$(ev "$c4e")
    if [ "${#c4a}" = 40 ] && [ "$c4a" != "$c4s" ] && git merge-base --is-ancestor "$c4a" "$c4s" 2> /dev/null; then :; else bad "EVIDENCE의 ${c4e}가 ${c4s:0:12}의 조상이 아니다"; fi; }
# c4rows <파일> <출력> <줄 머리>: 그 머리로 시작하는 줄만 꺼낸다(awk의 문자열 비교 대신 index). 줄 수를 C4N에 넣는다
c4rows() { awk -v p="$3" 'index($0,p)==1' "$1" > "$2" || die "awk: ${3}"; C4N=$(awk 'END{print NR}' "$2"); }
# inv4fn <sha>: D-30 데이터 목록 커밋. 줄 머리와 이름은 같은 순서다. 마지막 행(「확인할 것」)은 「17번」만 본다
I4ROWS=('| `feedback/{feedbackId}`' '| 문의 메일 (' '| `feedback` 중 `uid == uid`' '| 의견 REST 삭제의 첫 실행 결과')
I4NAMES=('구간 F 「의견」 행' '구간 F 「문의 메일」 행' '구간 G 「의견」 행' '「확인할 것」의 의견 REST 행')
inv4fn() {
    i4s=$1; invfacts "$i4s"; i4p=$(ev PUSH_SHA)
    if [ "${#i4p}" = 40 ] && git merge-base --is-ancestor "$i4p" "$i4s" 2> /dev/null; then :; else bad "EVIDENCE의 PUSH_SHA가 ${i4s:0:12}의 조상이 아니다"; fi
    git show "${i4s}:${INV}" > "$W/i4inv" || die "데이터 목록 읽기: ${i4s:0:12}"
    count '^개별 삭제 요청 반영 (Phase 08\.1 D-30' "$W/i4inv"; eq "「개별 삭제 요청 반영 (Phase 08.1 D-30」 줄 ${N}줄 (기대 1)" "$N" 1
    i4i=0; while [ "$i4i" -lt "${#I4ROWS[@]}" ]; do
        c4rows "$W/i4inv" "$W/i4row" "${I4ROWS[$i4i]}"
        if [ "$C4N" != 1 ]; then bad "${I4NAMES[$i4i]}이 ${C4N}줄이다 (기대 1)"
        elif [ "$i4i" -lt 3 ]; then need "$W/i4row" "${I4NAMES[$i4i]}" D-30 17번
        else need "$W/i4row" "${I4NAMES[$i4i]}" 17번; fi
        i4i=$((i4i + 1)); done
    printf 'OK D-30 기록 줄과 %s행을 봤다\n' "${#I4ROWS[@]}"; }
# ut4fn <sha>: D-30 절차서 커밋. 작업 13 절만 꺼내 본다
U4F=.planning/baseline/USER-TASKS.md
U4NEED=('17. 요청한 항목만 지우기' '(17번)' '<확인한 계정의 uid>' 'EQUAL' 'stringValue' '<prod 프로젝트 ID>' '계정 없이')
U4GONE=('메일로는 계정 전체 삭제와 「뱃지와 기록 모두 삭제」만 받습니다' '메일로 받지 않고 앱 메뉴를 안내합니다 (11번)')
ut4fn() {
    u4s=$1; c4one "$u4s" docs: INV4_SHA "$U4F"
    git show "${u4s}:${U4F}" > "$W/u4ut" || die "절차서 읽기: ${u4s:0:12}"
    if opsec "$W/u4ut" '작업 13 — 삭제 요청 처리 (운영자)' "$W/u4s13"; then
        need "$W/u4s13" '작업 13' "${U4NEED[@]}"; none "$W/u4s13" '작업 13' "${U4GONE[@]}"
        c4rows "$W/u4s13" "$W/u4done" '**끝났는지 확인:**'
        if [ "$C4N" = 1 ]; then need "$W/u4done" '작업 13 「끝났는지 확인」 줄' 17번; else bad "작업 13 「끝났는지 확인」 줄이 ${C4N}줄이다 (기대 1)"; fi
    fi
    printf 'OK 작업 13의 있을 낱말 %s개와 없을 문장 %s개를 봤다\n' "${#U4NEED[@]}" "${#U4GONE[@]}"; }
# ── 08.1-07 ── 네 번째 개정 원고(처리방침·새 보관본·삭제 안내). 새 함수와 임시 파일 이름은 r4로 시작한다(rev4_body는 08.1-08 final4도 부른다)
AR4=privacy-policy/2026-12-04/index.html
R4OLD=(privacy-policy/2026-12-01-2/index.html privacy-policy/2026-12-01/index.html privacy-policy/2026-11-30/index.html)
# r4pp <T 처리방침 출력> <O 처리방침 출력> <KR 시행일>: D-28·D-31·D-34, 이력 다섯 줄, 이번 개정의 비교 표 두 행, 바꾸지 않을 조항을 보고 FAIL·LIST·OK 줄을 쓴다(본문 글은 찍지 않는다)
r4pp() { ruby -e '
t, o, k = ARGV; out = []; fl = ->(m) { out << "FAIL #{m}" }; ls = ->(m) { out << "LIST #{m}" }
ids = %w[contents purpose items providers children retention destruction third-party processors transfer location security auto-collection rights officer remedies history]
chg = %w[processors location history]
def rd(p) File.read(p, encoding: "UTF-8").lines.map(&:chomp) end
def bodyl(a) i = a.index { |l| l.include?("<div class=\"rp-doc\">") } or abort("본문 시작이 없다"); j = a[(i + 1)..-1].index { |l| l == "                </div>" } or abort("본문 끝이 없다"); [i + 1, a[(i + 1)...(i + 1 + j)]] end
def secs(b) h = {}; cur = nil; b.each_with_index { |l, i| if (m = l.match(/<section id="([^"]+)">/)) then cur = m[1]; h[cur] = [] end; h[cur] << [i, l] if cur; cur = nil if cur && l.include?("</section>") }; h end
def rows(sec) r = []; cur = nil; sec.each { |_, s| x = s.strip; if x == "<tr>" then cur = [] elsif x == "</tr>" then r << cur if cur; cur = nil elsif cur && (m = x.match(/\A<td>(.*)<\/td>\z/)) then cur << m[1] end }; r.reject(&:empty?) end
def lsd(a, b) # 두 줄 목록의 diff(normal): [지운 줄 수, 더한 줄의 b 안 번호(0부터)…]
  require "tempfile"; fa = Tempfile.new("a"); fb = Tempfile.new("b"); fa.write(a.join("\n") + "\n"); fb.write(b.join("\n") + "\n"); fa.close; fb.close
  o = IO.popen(["diff", fa.path, fb.path], &:read).force_encoding("UTF-8"); abort("diff 실패") if $?.exitstatus > 1
  d = 0; add = []; o.each_line { |l| if (m = l.match(/\A(\d+)(?:,(\d+))?([acd])(\d+)(?:,(\d+))?\n?\z/)) then d += (m[2] ? m[2].to_i - m[1].to_i + 1 : 1) if m[3] != "a"; (m[4].to_i..(m[5] || m[4]).to_i).each { |x| add << x - 1 } if m[3] != "d" end }; [d, add] end
ta = rd(t); oa = rd(o); ts, tb = bodyl(ta); _, ob = bodyl(oa); tsec = secs(tb); osec = secs(ob)
st = ->(h, x) { (h[x] || []).map { |_, s| s } }
ids.each { |x| fl.("조항이 없다: ##{x}") unless tsec[x] && osec[x] }
abort("조항이 없어 더 보지 않는다") unless ids.all? { |x| tsec[x] && osec[x] }
(ids - chg).each { |x| fl.("바꾸지 않을 조항이 원격 main과 다르다: ##{x}") if st.(tsec, x) != st.(osec, x) }
it = ->(b) { b.take_while { |s| !s.include?("<section id=") } }; fl.("소개 문단이 원격 main과 다르다") if it.(tb) != it.(ob)
fl.("조항 제목(h2)이 원격 main과 다르다") if tb.grep(/<h2>/) != ob.grep(/<h2>/)
# D-31: #processors는 원격 main에서 Cloud Firestore 업무 한 곳에 「의견」만 더한 것이다
d31a = "회원 정보·코스·기록·뱃지 저장(Cloud Firestore)"; d31b = "회원 정보·코스·기록·뱃지·의견 저장(Cloud Firestore)"
op = st.(osec, "processors"); n = op.sum { |l| l.scan(d31a).size }
if n != 1 then fl.("원격 main #processors의 D-31 자리가 #{n}곳이다 (기대 1)")
else fl.("#processors가 원격 main에서 D-31 한 곳만 바꾼 것과 다르다") if st.(tsec, "processors") != op.map { |l| l.sub(d31a, d31b) } end
# D-28: #location은 「기기 안의 기록 파일:」 li 밖이 원격 main과 같고, 그 li에 서버에 지울 것이 없을 때와 둘러보기·로그아웃 상태가 있다
lab = "<li>기기 안의 기록 파일: "; ol = st.(osec, "location"); tl = st.(tsec, "location")
oi = ol.each_index.select { |i| ol[i].strip.start_with?(lab) }; ti = tl.each_index.select { |i| tl[i].strip.start_with?(lab) }
if oi.size != 1 || ti.size != 1 then fl.("#location의 「기기 안의 기록 파일:」 li가 한 줄이 아니다 (새 #{ti.size}, 원격 #{oi.size})")
else
  fl.("#location에서 「기기 안의 기록 파일:」 li 밖의 줄이 원격 main과 다르다") if ol.reject.with_index { |_, i| i == oi[0] } != tl.reject.with_index { |_, i| i == ti[0] }
  ["하나도 없으면", "회원탈퇴", "둘러보기나 로그아웃"].each { |w| fl.("#location 「기기 안의 기록 파일:」 li에 「#{w}」가 없다") unless tl[ti[0]].include?(w) }
end
["앱을 지우", "앱 삭제"].each { |w| fl.("#location에 「#{w}」가 있다") if tl.any? { |l| l.include?(w) } }
# D-34와 이력: 시행 문장, 두 소개 문단, 이력 다섯 줄, 보관 링크 넷
h = st.(tsec, "history").map(&:strip); ho = st.(osec, "history").map(&:strip)
fl.("#history의 시행 문장이 「이 개인정보처리방침은 #{k}부터 시행합니다.」가 아니다") unless h.count("<p>이 개인정보처리방침은 #{k}부터 시행합니다.</p>") == 1
hp = ho.select { |l| l.start_with?("<p>개인정보처리방침을 바꿀 때는") || l.start_with?("<p>아래 표에는") }
fl.("원격 main #history의 소개 문단이 #{hp.size}개다 (기대 2)") if hp.size != 2
hp.each { |l| fl.("#history의 소개 문단이 원격 main과 다르다") unless h.count(l) == 1 }
uli = ->(a) { i = a.index("<ul>"); j = a.index("</ul>"); i && j && j > i ? a[(i + 1)...j] : [] }
hl = uli.(h); hol = uli.(ho); lt = ->(s) { s.gsub(/(<a href="[^"]*">)[^<]*(<\/a>)/, "\\1\\2") }
if hl.size != 5 then fl.("#history 이력이 #{hl.size}줄이다 (기대 5)")
else
  fl.("#history 이력 첫째 줄이 「#{k} 개정·시행」이 아니다") unless hl[0] == "<li>#{k} 개정·시행</li>"
  fl.("#history 이력 둘째 줄이 정해진 꼴이 아니다") unless hl[1].match?(/\A<li>2026년 12월 4일 개정·시행\(#{Regexp.escape(k)} 개정 전까지 적용, <a href="\/privacy-policy\/2026-12-04\/">[^<]+<\/a>\)<\/li>\z/)
  fl.("#history 이력 셋째~다섯째 줄이 원격 main의 둘째~넷째 줄에서 링크 글만 다른 것이 아니다") unless hol.size == 4 && hl[2, 3].map(&lt) == hol[1, 3].map(&lt)
end
lk = hl.join("\n").scan(/<a href="([^"]*)">([^<]*)<\/a>/); tx = lk.map(&:last)
fl.("#history 보관 링크의 href가 차례대로 2026-12-04/ 2026-12-01-2/ 2026-12-01/ 2026-11-30/이 아니다") unless lk.map(&:first) == %w[2026-12-04 2026-12-01-2 2026-12-01 2026-11-30].map { |x| "/privacy-policy/#{x}/" }
fl.("#history 보관 링크 글에 빈 것이 있다") if tx.any? { |x| x.strip.empty? }
fl.("#history 보관 링크 글 가운데 서로 같은 것이 있다") if tx.uniq.size != tx.size
n = ta.count { |l| l.include?("이전 버전 보기") }; fl.("「이전 버전 보기」 #{n}줄 (기대 0)") if n != 0
ls.("이력 보관 링크 글 #{tx.size}개: #{tx.map { |x| "「#{x}」" }.join(" ")}")
n = ta.count { |l| l.include?("전·후 비교</h3>") }; fl.("「전·후 비교</h3>」 #{n}줄 (기대 1)") if n != 1
fl.("비교 표 제목(h3)이 「#{k} 개정 전·후 비교」가 아니다") unless h.count("<h3>#{k} 개정 전·후 비교</h3>") == 1
fl.("비교 표 figure의 aria-label이 「#{k} 개정 전·후 비교」가 아니다") unless h.count("<figure tabindex=\"0\" aria-label=\"#{k} 개정 전·후 비교\">") == 1
# 비교 표: 두 행, 「항목」은 #processors·#location 차례, 「변경 전」은 원격 main 본문(#history 밖), 「변경 후」는 새 본문(#history 밖)의 한 줄 안 글
hi = tsec["history"].map(&:first); oi2 = osec["history"].map(&:first)
tn = tb.each_with_index.reject { |_, i| hi.include?(i) }.map(&:first); on = ob.each_with_index.reject { |_, i| oi2.include?(i) }.map(&:first)
hk = h.index("<h3>#{k} 개정 전·후 비교</h3>"); cmp = hk ? rows(tsec["history"][hk..-1]) : []
fl.("비교 표가 #{cmp.size}행이다 (기대 2)") if cmp.size != 2
heads = ["<a href=\"#processors\">개인정보 처리의 위탁</a>: ", "<a href=\"#location\">개인위치정보의 처리</a>: "]
cmp.each_with_index { |r, i| q = "비교 표 #{i + 1}행"
  if r.size != 3 then fl.("#{q}의 칸이 셋이 아니다"); next end
  fl.("#{q}에 빈 칸이 있다") if r.any? { |c| c.strip.empty? }
  fl.("#{q}의 「항목」이 정해진 조항 링크(#{i == 0 ? "#processors" : "#location"})와 조항 이름으로 시작하지 않는다") unless heads[i] && r[0].start_with?(heads[i]) && r[0].size > heads[i].size
  fl.("#{q}이 #history를 가리킨다") if r.join(" ").include?("href=\"#history\"")
  fl.("#{q}의 「변경 전」이 원격 main 본문(#history 밖)의 글이 아니다") unless on.any? { |s| s.include?(r[1]) }
  fl.("#{q}의 「변경 후」가 새 본문(#history 밖)의 글이 아니다") unless tn.any? { |s| s.include?(r[2]) }
  fl.("#{q}의 「변경 전」과 「변경 후」가 같다") if r[1] == r[2] }
ls.("비교 표 항목 #{cmp.size}개: #{cmp.map { |r| "「#{r[0].gsub(/<[^>]+>/, "")}」" }.join(" ")}")
# LIST: 원격 main에 없던 새 줄(글이 없는 구조 줄은 빼고), 조항별 바뀐 줄 수
_, add = lsd(ob, tb); nw = add.select { |x| !tb[x].gsub(/<[^>]+>/, "").strip.empty? }.map { |x| ts + x + 1 }
ls.("처리방침에서 원격 main에 없던 새 줄 #{nw.size}개: 출력 #{nw.join(",")}행") unless nw.empty?
ch = ids.map { |x| d, a = lsd(st.(osec, x), st.(tsec, x)); d + a.size > 0 ? "##{x} -#{d} +#{a.size}" : nil }.compact
ls.("처리방침 조항별 바뀐 줄: #{ch.join(", ")}") unless ch.empty?
out << "OK 처리방침 비교 표 #{cmp.size}행과 이력 #{hl.size}줄을 봤다"; puts out' "$1" "$2" "$3" > "$W/r4pp" 2> "$W/r4pp-err" || die "처리방침 점검 ruby(r4pp): $(head -n 1 "$W/r4pp-err")"
    while IFS= read -r l; do case "$l" in FAIL\ *) bad "${l#FAIL }" ;; *) printf '%s\n' "$l" ;; esac; done < "$W/r4pp"; }
# r4dd <T 삭제 안내 출력> <O 삭제 안내 출력> <T 처리방침 출력> <삭제 안내 원본>: D-29·D-30·D-32·D-33을 보고 FAIL·LIST·OK 줄을 쓴다(본문 글은 찍지 않는다)
r4dd() { ruby -e '
t, o, p, src = ARGV; out = []; fl = ->(m) { out << "FAIL #{m}" }; ls = ->(m) { out << "LIST #{m}" }
def rd(x) File.read(x, encoding: "UTF-8").lines.map(&:chomp) end
def bodyl(a) i = a.index { |l| l.include?("<div class=\"rp-doc\">") } or abort("본문 시작이 없다"); j = a[(i + 1)..-1].index { |l| l == "                </div>" } or abort("본문 끝이 없다"); [i + 1, a[(i + 1)...(i + 1 + j)]] end
# 조항 이름은 id가 있으면 id, 없으면 「h2:<제목>」이다
def secs(b) h = {}; buf = nil; key = nil
  b.each { |l| if (m = l.match(/<section(?: id="([^"]+)")?>/)) then buf = []; key = m[1] end
    next unless buf; buf << l; key ||= (x = l.match(/<h2>(.*)<\/h2>/)) && "h2:#{x[1]}"
    if l.include?("</section>") then h[key || "?"] = buf; buf = nil; key = nil end }; h end
def rows(s) r = []; cur = nil; s.each { |x| x = x.strip; if x == "<tr>" then cur = [] elsif x == "</tr>" then r << cur if cur; cur = nil elsif cur && (m = x.match(/\A<td>(.*)<\/td>\z/)) then cur << m[1] end }; r.reject(&:empty?) end
def lsd(a, b) # 두 줄 목록의 diff(normal): [지운 줄 수, 더한 줄 수]
  require "tempfile"; fa = Tempfile.new("a"); fb = Tempfile.new("b"); fa.write(a.join("\n") + "\n"); fb.write(b.join("\n") + "\n"); fa.close; fb.close
  o = IO.popen(["diff", fa.path, fb.path], &:read).force_encoding("UTF-8"); abort("diff 실패") if $?.exitstatus > 1
  d = 0; ad = 0; o.each_line { |l| if (m = l.match(/\A(\d+)(?:,(\d+))?([acd])(\d+)(?:,(\d+))?\n?\z/)) then d += (m[2] ? m[2].to_i - m[1].to_i + 1 : 1) if m[3] != "a"; ad += (m[5] ? m[5].to_i - m[4].to_i + 1 : 1) if m[3] != "d" end }; [d, ad] end
_, tb = bodyl(rd(t)); _, ob = bodyl(rd(o)); tsec = secs(tb); osec = secs(ob)
_, pb = bodyl(rd(p)); ret = (secs(pb)["retention"] or abort("처리방침 #retention이 없다")).join("\n")
fl.("「지워지는 데이터」 조항이 원격 main과 다르다") if tsec["h2:지워지는 데이터"].nil? || tsec["h2:지워지는 데이터"] != osec["h2:지워지는 데이터"]
rr = tsec["h2:남는 데이터"] ? rows(tsec["h2:남는 데이터"]) : []; fl.("「남는 데이터」 표가 없다") if rr.empty?
# D-29: 문의 메일 행 하나, 기간 칸은 처리방침 #retention의 글
mq = rr.select { |r| r[0].include?("문의 메일") }
if mq.size != 1 then fl.("「남는 데이터」 표에 첫 칸에 「문의 메일」이 든 행이 #{mq.size}개다 (기대 1)")
else fl.("「남는 데이터」 표 문의 메일 행의 기간 칸이 처리방침 #retention에 없다") unless mq[0].size == 3 && ret.include?(mq[0][-1]) end
# D-32: Analytics 행의 기간 칸은 처리방침 #retention의 글이고 「최대 14개월」이 아니다
an = rr.select { |r| r[0].include?("Firebase Analytics") }
if an.size != 1 then fl.("「남는 데이터」 표에 첫 칸에 Firebase Analytics가 든 행이 #{an.size}개다 (기대 1)")
else c = an[0][-1]
  fl.("「남는 데이터」 표 Firebase Analytics 행의 기간 칸이 처리방침 #retention에 없다") unless ret.include?(c)
  fl.("「남는 데이터」 표 Firebase Analytics 행의 기간 칸이 「최대 14개월」이다") if c == "최대 14개월"
  %w[2개월 14개월].each { |w| fl.("「남는 데이터」 표 Firebase Analytics 행의 기간 칸에 「#{w}」가 없다") unless c.include?(w) } end
# D-29 #location: 둘러보기·로그아웃 상태
loc = (tsec["location"] || []).join("\n"); %w[둘러보기 로그아웃].each { |w| fl.("#location에 「#{w}」가 없다") unless loc.include?(w) }
# D-30: 옛 문장이 없고, 「일부만 지우기」에 의견·문의 메일·지원 이메일이 함께 든 줄이 있다
fl.("원본에 「지원 이메일로는 계정 전체 삭제와 「뱃지와 기록 모두 삭제」 요청만 받습니다」가 있다") if File.read(src, encoding: "UTF-8").include?("지원 이메일로는 계정 전체 삭제와 「뱃지와 기록 모두 삭제」 요청만 받습니다")
pt = tsec["h2:일부만 지우기"] || []
fl.("「일부만 지우기」 조항에 「의견」·「문의 메일」·「지원 이메일」이 함께 든 줄이 없다") unless pt.any? { |l| ["의견", "문의 메일", "지원 이메일"].all? { |w| l.include?(w) } }
# D-33과 쓰지 않을 말
tbs = tb.join("\n"); ["둘러보기 계정", "정해진 삭제 기한"].each { |w| fl.("삭제 안내 본문에 「#{w}」가 없다") unless tbs.include?(w) }
["앱을 지우", "앱 삭제"].each { |w| fl.("삭제 안내 본문에 「#{w}」가 있다") if tbs.include?(w) }
# LIST: 조항별 바뀐 줄 수
ks = (osec.keys | tsec.keys); ch = ks.map { |x| d, a = lsd(osec[x] || [], tsec[x] || []); d + a > 0 ? "#{x.sub(/\Ah2:/, "")} -#{d} +#{a}" : nil }.compact
ls.("삭제 안내 조항별 바뀐 줄: #{ch.join(", ")}") unless ch.empty?
out << "OK 삭제 안내 「남는 데이터」 표 #{rr.size}행을 봤다"; puts out' "$1" "$2" "$3" "$4" > "$W/r4dd" 2> "$W/r4dd-err" || die "삭제 안내 점검 ruby(r4dd): $(head -n 1 "$W/r4dd-err")"
    while IFS= read -r l; do case "$l" in FAIL\ *) bad "${l#FAIL }" ;; *) printf '%s\n' "$l" ;; esac; done < "$W/r4dd"; }
rev4_body() { # rev4_body <원본 폴더> <빌드 T> <빌드 O> <시행일 YYYY-MM-DD>: 새 출력 T를 원격 main 출력 O와 비교한다. 날짜 자리는 모두 넷째 인자로 본다
    r4s=$1; r4t=$2; r4o=$3; r4k=$(kr "$4")
    for f in "$PP" "$AR4" "$DD" "${R4OLD[@]}"; do [ -f "$r4t/$f" ] || { bad "출력이 없다: ${f}"; return; }; done; [ -f "$r4s/$AR4" ] || { bad "보관본 원본이 없다: ${AR4}"; return; }
    # 출력 차이는 처리방침, 삭제 안내, 새 보관본 폴더 안에만 있고 셋 모두 있다. 기존 보관본 세 개는 원격 main 출력과 같다
    LC_ALL=C diff -rq "$r4o" "$r4t" > "$W/r4q"; rc=$?; [ "$rc" -le 1 ] || die "diff 종료 코드 ${rc}"
    got=$(sed -e "s|^Files ${r4o}/||" -e 's| and .* differ$||' -e "s|^Only in ${r4t}/\(.*\): |+\1/|" -e "s|^Only in ${r4o}/\(.*\): |-\1/|" -e "s|^Only in ${r4t}: |+|" -e "s|^Only in ${r4o}: |-|" "$W/r4q" | LC_ALL=C sort | paste -s -d ' ' -)
    n=0; for x in $got; do case "$x" in "$PP"|"$DD"|+privacy-policy/2026-12-04) ;; *) n=$((n + 1)) ;; esac; done
    eq "출력 차이가 처리방침·새 보관본·삭제 안내 밖에 있다: ${got}" "$n" 0
    for x in "$PP" "$DD" +privacy-policy/2026-12-04; do case " $got " in *" $x "*) ;; *) bad "출력 차이에 ${x#+}가 없다" ;; esac; done
    for f in "${R4OLD[@]}"; do if [ -f "$r4o/$f" ]; then same "기존 보관본 출력이 원격 main과 다르다: ${f}" "$r4o/$f" "$r4t/$f"; else bad "원격 main 출력이 없다: ${f}"; fi; done
    # 새 보관본: 원본 = 정해진 front matter + 안내 줄 + O 본문, 출력 본문 = 안내 줄 + O 본문, 원본에 Liquid 없음
    if body "$r4o/$PP" "$W/r4-ob" && body "$r4t/$AR4" "$W/r4-ab"; then
        { printf '%20s<p>이 문서는 2026년 12월 4일 개정부터 %s 개정 전까지 적용된 이전 버전입니다. 지금 적용되는 내용은 <a href="/privacy-policy/">현행 개인정보처리방침</a>에서 볼 수 있습니다.</p>\n' '' "$r4k"; cat "$W/r4-ob"; } > "$W/r4-x"
        { printf '%s\n' --- 'layout: legal' 'title: "이전 개인정보처리방침(2026년 12월 4일 개정)"' 'description: "2026년 12월 4일 개정으로 시행한 러닝펜슬 개인정보처리방침의 이전 버전입니다."' \
            'eyebrow: "PRIVACY POLICY"' 'heading: "개인정보처리방침"' 'updated: "2026년 12월 4일"' 'noindex: true' ---; cat "$W/r4-x"; } > "$W/r4-s"
        same '새 보관본 원본이 정해진 front matter + 안내 줄 + 원격 main 본문과 다르다' "$W/r4-s" "$r4s/$AR4"; same '새 보관본 출력 본문이 안내 줄 + 원격 main 본문과 다르다' "$W/r4-x" "$W/r4-ab"
    fi
    count -F -e '{%' -e '{{' "$r4s/$AR4"; eq "새 보관본 원본에 Liquid가 있다 (${N}줄)" "$N" 0
    for x in "0:$PP" "1:$AR4" "1:${R4OLD[0]}" "1:${R4OLD[1]}" "1:${R4OLD[2]}"; do count -F '<meta name="robots" content="noindex" />' "$r4t/${x#*:}"; eq "검색 제외 ${N}줄 (기대 ${x%%:*}): ${x#*:}" "$N" "${x%%:*}"; done
    for f in "$PP" "$DD"; do count -F 'class="rp-legal-updated"' "$r4t/$f"; a=$N; count -F "class=\"rp-legal-updated\">최종 업데이트: ${r4k}<" "$r4t/$f"; [ "$a" = 1 ] && [ "$N" = 1 ] || bad "rp-legal-updated 줄에 ${r4k}가 없다: ${f}"; done
    count -F 'name="robots"' "$r4t/$DD"; eq "삭제 안내에 검색 제외 줄이 있다 (${N}줄)" "$N" 0
    r4pp "$r4t/$PP" "$r4o/$PP" "$r4k"
    for x in GPS funnel_; do count -F -- "$x" "$r4t/$PP"; eq "처리방침 출력에 「${x}」 ${N}줄" "$N" 0; done
    for f in "$PP" "$AR4" "$DD"; do count '<figure' "$r4t/$f"; n=$N; count -E '^ *<figure tabindex="0" aria-label="[^"]+">$' "$r4t/$f"; eq "figure 속성: ${f} (${N}/${n})" "$N" "$n"; done
    ddcheck "$r4t/$DD" "$r4o/$DD" "$r4t/$PP"; r4dd "$r4t/$DD" "$r4o/$DD" "$r4t/$PP" "$r4s/$DD"; ddloc "$r4t/$DD" '새 출력'
    # 값을 모두 비운 빌드: 처리방침의 빈 값 분기, 삭제 안내의 #location 번호 범위, 지원 이메일 블록 밖의 새 글
    variant "$r4s" "$W/r4-tv" all; build "$W/r4-tv" "$W/r4-tvo"
    [ -d "$W/r4-osrc" ] || unpack "$R" "$W/r4-osrc"; variant "$W/r4-osrc" "$W/r4-ov" all; build "$W/r4-ov" "$W/r4-ovo"
    lines '모든 값을 비운 빌드' "$W/r4-tvo/$PP" '1:방법을 함께 알려 드립니다.' '0:열람 청구의 접수와 처리는'
    lines '모든 값을 비운 빌드' "$W/r4-tvo/$DD" '0:문의 메일'; ddloc "$W/r4-tvo/$DD" '값을 모두 비운 새 출력'
    count -F '지원 이메일로' "$W/r4-tvo/$DD"; a=$N; count -F '지원 이메일로' "$W/r4-ovo/$DD"
    [ "$a" -le "$N" ] || bad "값을 모두 비운 빌드의 삭제 안내 「지원 이메일로」 ${a}줄이 원격 main ${N}줄보다 많다"
    for f in "$PP" "$AR4" "$DD"; do printf 'BLOB %s %s\n' "$(git hash-object "$r4s/$f")" "$f"; done; }
r4mode() { # r4mode <draft|commit> [sha]: draft는 작업 트리, commit은 DD4_SHA(삭제 안내 커밋)를 빌드한 T를 원격 main 빌드 O와 비교한다
    M=$1; S=${2:-}; E=$(ev REV4_EFF); A=$(ev ARCHIVE4_SRC)
    printf '%s\n' "$E" | grep -qE '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$' || { bad 'EVIDENCE의 REV4_EFF가 날짜 꼴이 아니다'; return; }
    eq 'EVIDENCE의 ARCHIVE4_SRC가 원격 main이 아니다' "$A" "$R"; eq '원격 main이 EVIDENCE의 PUSH_SHA가 아니다' "$R" "$(ev PUSH_SHA)"
    for x in INV4_SHA UT4_SHA; do v=$(ev "$x"); { [ "${#v}" = 40 ] && git merge-base --is-ancestor "$v" HEAD 2> /dev/null; } || bad "EVIDENCE의 ${x}가 HEAD의 조상이 아니다"; done
    unpack "$R" "$W/r4-osrc"; build "$W/r4-osrc" "$W/r4-o"
    if [ "$M" = draft ]; then snap "$W/r4-tsrc"; else
        full PP4_SHA || return
        c4one "$(ev PP4_SHA)" feat: UT4_SHA "$AR4" "$PP"; c4one "$S" fix: PP4_SHA "$DD"
        for x in "PP4_APPROVED:$PP" "AR4_APPROVED:$AR4" "DD4_APPROVED:$DD"; do b=$(git rev-parse --verify --quiet "${S}:${x#*:}") || b=
            eq "커밋한 ${x#*:}의 blob이 EVIDENCE의 ${x%%:*}와 다르다" "$b" "$(ev "${x%%:*}")"; done
        unpack "$S" "$W/r4-tsrc"
    fi
    build "$W/r4-tsrc" "$W/r4-t"
    if [ "$M" = draft ]; then scripts/check-site.sh || bad 'check-site 실패'; else scripts/check-site.sh "$S" || bad 'check-site 실패'; fi
    rev4_body "$W/r4-tsrc" "$W/r4-t" "$W/r4-o" "$E"; }
# ── 08.1-08 ── 원본 맵 문서(docs4). 새 함수와 임시 파일 이름은 d4로 시작하고, 앞 모드 함수가 쓰는 전역 이름과 겹치지 않게 변수도 d4로 시작한다
D4F=(.claude/CLAUDE.md .planning/PROJECT.md .planning/baseline/URLS.md .planning/codebase/ARCHITECTURE.md .planning/codebase/CONCERNS.md .planning/codebase/CONVENTIONS.md
    .planning/codebase/STACK.md .planning/codebase/STRUCTURE.md .planning/codebase/TESTING.md CLAUDE.md)
STALE4='보관본 ?(셋|3 ?개)|\| 셋\. |\) 셋이다|(아홉|9) ?페이지|페이지는? ?(아홉|9) ?개'   # 08.1-08 context. 공통 규칙 13의 STALE도 함께 본다
D4URL='| `https://runningpencil.com/privacy-policy/2026-12-04/` | ko | '
# docs4fn <sha>: 원본 맵·PROJECT·두 CLAUDE.md·URL 대장 문서 커밋 d4K와 그 부모. 내용 실패는 bad로만 알리고 끝까지 본다
docs4fn() {
    d4K=$1; d4P=$(git rev-parse --verify --quiet "${d4K}^1") || die "부모 커밋이 없다: ${d4K:0:12}"
    d4E=$(ev REV4_EFF); printf '%s\n' "$d4E" | grep -qE '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$' || { bad 'EVIDENCE의 REV4_EFF가 날짜 꼴이 아니다'; return 0; }
    d4A=$(ev ARCHIVE4_SRC); [ "${#d4A}" = 40 ] || { bad 'EVIDENCE의 ARCHIVE4_SRC가 전체 해시가 아니다'; return 0; }
    d4F=$(files "$d4K"); d4n=0; for d4x in $d4F; do case " ${D4F[*]} " in *" ${d4x} "*) ;; *) d4n=$((d4n + 1)) ;; esac; done
    eq "문서 커밋이 열 파일 밖을 바꿨다: ${d4F}" "$d4n" 0
    for d4x in CLAUDE.md .claude/CLAUDE.md .planning/codebase/CONVENTIONS.md .planning/baseline/URLS.md; do case " ${d4F} " in *" ${d4x} "*) ;; *) bad "문서 커밋이 ${d4x}를 바꾸지 않았다" ;; esac; done
    case "$(git log -1 --format=%s "$d4K")" in docs:*) ;; *) bad '문서 커밋의 제목이 docs:로 시작하지 않는다' ;; esac; trailer "$d4K"
    d4D=$(ev DD4_SHA); if [ "${#d4D}" = 40 ] && [ "$d4D" != "$d4K" ] && git merge-base --is-ancestor "$d4D" "$d4K" 2> /dev/null; then :; else bad "EVIDENCE의 DD4_SHA가 ${d4K:0:12}의 조상이 아니다"; fi
    # 문서 커밋은 새 시행일을 글자로 담지 않는다(날짜가 밀려도 사이트 파일만 고치도록)
    git diff "${DIFF[@]}" "$d4P" "$d4K" > "$W/d4-diff" || die 'git diff 문서 커밋'
    grep '^+' "$W/d4-diff" > "$W/d4-add"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count -F -e "$d4E" -e "$(kr "$d4E")" "$W/d4-add"; eq "문서 커밋이 새 시행일을 글자로 더했다 (${N}줄)" "$N" 0
    # 방침 구간 두 사본, 생성 밖 구간(skills·workflow·profile), 커밋 사본에서 다시 만든 .claude/CLAUDE.md (docsmode와 같은 awk)
    unpack "$d4K" "$W/d4-src"; git show "${d4P}:.claude/CLAUDE.md" > "$W/d4-cl0" || die 'git show 부모의 .claude/CLAUDE.md'
    d4A1='/^## 이번 마일스톤 방침/{f=1;print;next} f&&(/^## /||/^<!-- GSD/){exit} f{print;n++} END{if(!n)exit 3}'; d4B='/^<!-- GSD:skills-start/{f=1} f{print;n++} END{if(!n)exit 3}'
    aw "$W/d4-a1" '루트 CLAUDE.md 방침 구간이 없다' "$d4A1" "$W/d4-src/CLAUDE.md" && aw "$W/d4-a2" '.claude/CLAUDE.md 방침 구간이 없다' "$d4A1" "$W/d4-src/.claude/CLAUDE.md" \
        && same '두 CLAUDE.md의 방침 구간이 다르다' "$W/d4-a1" "$W/d4-a2"
    aw "$W/d4-s0" 'skills 구간(부모)이 없다' "$d4B" "$W/d4-cl0" && aw "$W/d4-s1" 'skills 구간(커밋)이 없다' "$d4B" "$W/d4-src/.claude/CLAUDE.md" \
        && same 'skills·workflow·profile 구간이 부모와 다르다' "$W/d4-s0" "$W/d4-s1"
    cp -R "$W/d4-src" "$W/d4-gen" || die '복사: d4-gen'
    node "${HOME}/.claude/gsd-core/bin/gsd-tools.cjs" generate-claude-md --project-dir "$W/d4-gen" > /dev/null 2>&1 || die 'generate-claude-md'
    same '커밋 사본에서 .claude/CLAUDE.md를 다시 만들면 달라진다' "$W/d4-src/.claude/CLAUDE.md" "$W/d4-gen/.claude/CLAUDE.md"
    # 낡은 수 표기(STALE, STALE4)
    cat "$W/d4-src/CLAUDE.md" "$W/d4-src/.claude/CLAUDE.md" "$W/d4-src/.planning/PROJECT.md" "$W/d4-src/.planning/codebase/"*.md > "$W/d4-all" || die '문서 모으기'
    count -E -- "$STALE" "$W/d4-all"; eq "두 CLAUDE.md·PROJECT·원본 맵에 낡은 수 표기(STALE)가 ${N}줄 있다" "$N" 0
    count -E -- "$STALE4" "$W/d4-all"; eq "두 CLAUDE.md·PROJECT·원본 맵에 낡은 수 표기(STALE4)가 ${N}줄 있다" "$N" 0
    # 네 번째 보관본의 원본 커밋과 폴더 이름
    count -F "\`${d4A:0:7}\`" "$W/d4-src/.planning/codebase/CONVENTIONS.md"; [ "$N" -ge 1 ] || bad "CONVENTIONS에 보관본 원본 커밋 ${d4A:0:7}이 없다"
    count -F '2026-12-04' "$W/d4-src/.planning/codebase/CONVENTIONS.md"; [ "$N" -ge 1 ] || bad 'CONVENTIONS에 2026-12-04가 없다'
    for d4x in .planning/codebase/ARCHITECTURE.md .planning/codebase/STRUCTURE.md CLAUDE.md; do count -F '2026-12-04/' "$W/d4-src/${d4x}"; [ "$N" -ge 1 ] || bad "${d4x}에 2026-12-04/가 없다"; done
    # URL 대장의 새 보관본 행
    c4rows "$W/d4-src/.planning/baseline/URLS.md" "$W/d4-urow" "$D4URL"
    eq "URL 대장의 2026-12-04 보관본 행이 ${C4N}줄이다 (기대 1)" "$C4N" 1
    [ "$C4N" = 1 ] && need "$W/d4-urow" 'URL 대장의 2026-12-04 보관본 행' '네 번째 개정'
    printf 'OK 문서 커밋 %s를 봤다\n' "${d4K:0:12}"; }
# ── 08.1-08 ── 기록(rec4), 푸시 후보(final4), 라이브(live4). 새 함수와 임시 파일 이름은 c4·f4·l4로 시작하고, 변수도 c4r·f4·l4로 시작한다
C4RD=.planning/phases/08.1-privacy-policy-revision
C4RF=("${C4RD}/08.1-REVIEW-DISPOSITION.md" "${C4RD}/08.1-VERIFICATION.md" "${C4RD}/08.1-VALIDATION.md")
# rec4fn <sha>: 리뷰 처분·VERIFICATION override·VALIDATION 행 기록 커밋 c4rK와 그 부모
rec4fn() {
    c4rK=$1; c4one "$c4rK" docs DOCS4_SHA "${C4RF[@]}"
    full PP4_SHA DD4_SHA || return 0; c4rp=$(ev PP4_SHA); c4rp=${c4rp:0:12}; c4rd=$(ev DD4_SHA); c4rd=${c4rd:0:12}
    # 리뷰 처분: 머리와 표
    git show "${c4rK}:${C4RF[0]}" > "$W/c4r-dis" 2> /dev/null || { bad "커밋에 파일이 없다: ${C4RF[0]}"; return 0; }
    for c4rx in WR-01:fixed WR-02:fixed WR-03:fixed IN-01:deferred IN-02:deferred IN-03:fixed IN-04:fixed IN-05:fixed; do opdisp "$W/c4r-dis" '리뷰 처분' "${c4rx%%:*}" "${c4rx#*:}"; done
    opopen "$W/c4r-dis" '리뷰 처분'; c4rv=$(sed -n 's/^open: //p' "$W/c4r-dis"); eq "리뷰 처분 머리의 open이 ${c4rv:-없음}이다 (기대 0)" "$c4rv" 0
    c4rv=$(sed -n 's/^total: //p' "$W/c4r-dis"); eq "리뷰 처분 머리의 total이 ${c4rv:-없음}이다 (기대 8)" "$c4rv" 8
    for c4rx in "WR-01:warning:${c4rd}" "WR-02:warning:${c4rp}" "WR-03:warning:${c4rd}" "IN-03:info:${c4rd}" "IN-04:info:${c4rd}" "IN-05:info:${c4rp}"; do
        IFS=: read -r c4ri c4rs c4rc <<< "$c4rx"
        count -E "^\| ${c4ri} \| ${c4rs} \| fixed \| ${c4rc} " "$W/c4r-dis"; eq "리뷰 처분 표의 ${c4ri} 행이 fixed·Source ${c4rc}로 시작하지 않는다 (${N}줄)" "$N" 1; done
    count -E "^\| WR-02 \| warning \| fixed \| ${c4rp} .* ${c4rd} " "$W/c4r-dis"; eq "리뷰 처분 표의 WR-02 Source에 DD4_SHA 앞 12자가 없다 (${N}줄)" "$N" 1
    for c4ri in IN-01 IN-02; do count -E "^\| ${c4ri} \| info \| deferred \| .*미룸" "$W/c4r-dis"; eq "리뷰 처분 표의 ${c4ri} 행이 deferred·Source에 「미룸」이 아니다 (${N}줄)" "$N" 1; done
    # VERIFICATION frontmatter(첫 두 --- 사이)의 override 넷. must_have 글은 커밋의 각 PLAN truth 줄에서 읽는다
    git show "${c4rK}:${C4RF[1]}" > "$W/c4r-ver" 2> /dev/null || { bad "커밋에 파일이 없다: ${C4RF[1]}"; return 0; }
    aw "$W/c4r-fm" 'VERIFICATION frontmatter가 없다' 'NR==1&&/^---$/{f=1;next} f&&/^---$/{e=1;exit} f{print} END{if(!e)exit 3}' "$W/c4r-ver" || return 0
    count '^overrides:' "$W/c4r-fm"; eq "VERIFICATION frontmatter의 overrides: 줄이 ${N}줄이다 (기대 1)" "$N" 1
    c4rows "$W/c4r-fm" "$W/c4r-mh" '  - must_have: '; eq "VERIFICATION frontmatter의 must_have 줄이 ${C4N}줄이다 (기대 4)" "$C4N" 4
    for c4rx in 02:5 03:6 05:1 05:4; do
        git show "${c4rK}:${C4RD}/08.1-${c4rx%%:*}-PLAN.md" > "$W/c4r-plan" 2> /dev/null || { bad "커밋에 08.1-${c4rx%%:*}-PLAN.md가 없다"; continue; }
        aw "$W/c4r-t" "08.1-${c4rx%%:*} PLAN에 truth ${c4rx#*:}이 없다" -v n="${c4rx#*:}" 'NR==1&&/^---$/{f=1;next} f&&/^---$/{exit} f&&/^  truths:/{t=1;next} t&&/^  [a-z]/{t=0} t&&/^    - "/{k++; if(k==n){s=substr($0,8); sub(/"$/,"",s); print s; e=1; exit}} END{if(!e)exit 3}' "$W/c4r-plan" || continue
        c4rt=$(cat "$W/c4r-t"); count -xF -- "  - must_have: \"${c4rt}\"" "$W/c4r-mh"; eq "override must_have에 08.1-${c4rx%%:*} truth ${c4rx#*:}의 글이 ${N}줄이다 (기대 1)" "$N" 1; done
    count -E '^    accepted_by: ' "$W/c4r-fm"; c4rv=$N; count -E '^    accepted_by: "[^"]+"$' "$W/c4r-fm"
    { [ "$c4rv" = 4 ] && [ "$N" = 4 ]; } || bad "VERIFICATION frontmatter의 빈 값이 아닌 accepted_by가 4줄이 아니다 (${N}/${c4rv})"
    count -E '^    accepted_at: ' "$W/c4r-fm"; c4rv=$N; count -E '^    accepted_at: "?20[0-9]{2}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z"?$' "$W/c4r-fm"
    { [ "$c4rv" = 4 ] && [ "$N" = 4 ]; } || bad "VERIFICATION frontmatter의 accepted_at이 20YY-MM-DDTHH:MM:SSZ 꼴 4줄이 아니다 (${N}/${c4rv})"
    # VERIFICATION·VALIDATION은 줄을 더하기만 하고, VALIDATION에 새 모드 행이 있다
    for c4rx in 1 2; do
        git diff "${DIFF[@]}" "${c4rK}^1" "$c4rK" -- "${C4RF[$c4rx]}" > "$W/c4r-diff" || die "git diff ${C4RF[$c4rx]}"
        c4rv=$(awk '/^diff --git/{h=1;next} /^@@/{h=0;next} !h&&/^-/{n++} END{print n+0}' "$W/c4r-diff") || die 'awk 지운 줄'
        eq "${C4RF[$c4rx]##*/}에서 지운 줄이 ${c4rv}줄이다 (기대 0)" "$c4rv" 0; done
    awk '/^diff --git/{h=1;next} /^@@/{h=0;next} !h&&/^\+/' "$W/c4r-diff" > "$W/c4r-add" || die 'awk 더한 줄'
    need "$W/c4r-add" 'VALIDATION에 더한 줄' inv4 ut4 rev4 docs4 rec4 final4 live4
    printf 'OK 기록 커밋 %s의 처분 8항목, override 4항목, VALIDATION 새 행을 봤다\n' "${c4rK:0:12}"; }
# redate4 <pp|dd> <원본 파일> <옛 시행일> <새 시행일> <출력>: 네 번째 개정의 시행일 자리 줄에서만 KR(옛)을 KR(새)로 바꾸고, 바꾼 자리 줄 수를 찍는다(redate와 같은 꼴)
#   pp: front matter updated, #history 시행 문장, 이력 첫째 줄, 2026년 12월 4일 이력 줄, 비교 표 h3와 figure aria-label, 새 보관본 안내 줄 / dd: front matter updated
redate4() { ruby -e '
k, src, o, n, out = ARGV
pats = [/\Aupdated: "/]
pats += [/<p>이 개인정보처리방침은 [^<]*부터 시행합니다\.<\/p>/, /\A *<li>[^<(]* 개정·시행<\/li>\z/, /<li>2026년 12월 4일 개정·시행\(/,
  /<h3>[^<]* 개정 전·후 비교<\/h3>/, /<figure tabindex="0" aria-label="[^"]* 개정 전·후 비교">/, /<p>이 문서는 2026년 12월 4일 개정부터 /] if k == "pp"
c = 0
r = File.read(src, encoding: "UTF-8").lines.map { |l| if l.include?(o) && pats.any? { |p| l.chomp.match?(p) } then c += 1; l.gsub(o, n) else l end }
File.write(out, r.join); print c' "$1" "$2" "$(kr "$3")" "$(kr "$4")" "$5" 2> "$W/f4-rd-err" || die "시행일 바꾸기 ruby(redate4): $(head -n 1 "$W/f4-rd-err")"; }
# final4fn <sha>: 네 번째 개정의 푸시 후보 f4S. 앞 모드의 조건은 그 함수를 다시 불러 보고 여기서 다시 적지 않는다
final4fn() {
    f4S=$1; f4T=$(TZ=Asia/Seoul date +%F) || die 'date'
    full PUSH4_BASE PUSH_SHA ARCHIVE4_SRC INV4_SHA UT4_SHA PP4_SHA DD4_SHA DOCS4_SHA REC4_SHA || return 0
    for f4x in PP4_APPROVED AR4_APPROVED DD4_APPROVED; do f4v=$(ev "$f4x"); { [ "${#f4v}" = 40 ] && git cat-file -e "${f4v}^{blob}" 2> /dev/null; } || { bad "EVIDENCE의 ${f4x}가 blob의 전체 해시가 아니다"; return 0; }; done
    f4E=$(ev REV4_EFF); printf '%s\n' "$f4E" | grep -qE '^20[0-9]{2}-[0-9]{2}-[0-9]{2}$' || { bad 'EVIDENCE의 REV4_EFF가 날짜 꼴이 아니다'; return 0; }
    printf 'OK 시행일로 볼 KST 오늘 %s\n' "$f4T"
    # 원격 main = PUSH4_BASE = ARCHIVE4_SRC = PUSH_SHA, 조상 관계, 푸시 후보 뒤에는 .planning/만
    eq '원격 main이 EVIDENCE의 PUSH4_BASE가 아니다' "$R" "$(ev PUSH4_BASE)"; eq '원격 main이 EVIDENCE의 ARCHIVE4_SRC가 아니다' "$R" "$(ev ARCHIVE4_SRC)"
    eq '원격 main이 EVIDENCE의 PUSH_SHA가 아니다' "$R" "$(ev PUSH_SHA)"
    { [ "$R" != "$f4S" ] && git merge-base --is-ancestor "$R" "$f4S"; } || bad '원격 main이 푸시 후보의 조상이 아니다'
    git merge-base --is-ancestor "$f4S" HEAD || bad '푸시 후보가 HEAD의 조상이 아니다'
    { git -c core.quotepath=off log --format= --name-only "${f4S}..HEAD" && git -c core.quotepath=off status --porcelain --untracked-files=all | cut -c4-; } > "$W/f4-after" || die '푸시 후보 뒤 변경 목록'
    grep -v -e '^$' -e '^\.planning/' "$W/f4-after" > "$W/f4-out"; rc=$?; [ "$rc" -le 1 ] || die "grep 종료 코드 ${rc}"
    count '' "$W/f4-out"; eq "푸시 후보 뒤 커밋이나 커밋하지 않은 변경이 .planning/ 밖에 있다 (${N}개)" "$N" 0
    # 커밋 구성: 머지 없음, 모두 trailer, 사이트 파일과 다른 파일을 섞지 않음, 사이트·데이터 목록·절차서 커밋은 정해진 것뿐
    eq '원격 main..푸시 후보에 머지 커밋이 있다' "$(git rev-list --merges "${R}..${f4S}")" ''
    git rev-list --reverse "${R}..${f4S}" > "$W/f4-revs" || die rev-list; awk '{print $1, NR}' "$W/f4-revs" > "$W/fn-pos" || die awk   # fpos·forder가 읽는 꼴
    f4dd=$(fpos "$(ev DD4_SHA)"); f4dates=0
    while IFS= read -r f4c; do
        trailer "$f4c"; f4ff=$(files "$f4c"); f4s=0; f4o=0; f4i=0; f4u=0
        for f4p in $f4ff; do case "$f4p" in .planning/*|CLAUDE.md|.claude/CLAUDE.md) f4o=1; [ "$f4p" = "$INV" ] && f4i=1; [ "$f4p" = "$U4F" ] && f4u=1 ;; *) f4s=1 ;; esac; done
        [ "$f4s" = 1 ] && [ "$f4o" = 1 ] && bad "커밋 ${f4c:0:12}가 사이트 파일과 다른 파일을 함께 바꿨다"
        if [ "$f4s" = 1 ] && [ "$f4c" != "$(ev PP4_SHA)" ] && [ "$f4c" != "$(ev DD4_SHA)" ]; then
            # 날짜 커밋: DD4_SHA 뒤, 제목 fix:, 세 사이트 파일 안
            f4b=0; for f4p in $f4ff; do case "$f4p" in "$PP"|"$AR4"|"$DD") ;; *) f4b=1 ;; esac; done
            case "$(git log -1 --format=%s "$f4c")" in fix:*) ;; *) f4b=1 ;; esac
            f4q=$(fpos "$f4c"); { [ -n "$f4dd" ] && [ "$f4q" -gt "$f4dd" ]; } || f4b=1
            if [ "$f4b" = 0 ]; then f4dates=$((f4dates + 1)); else bad "정하지 않은 사이트 커밋 ${f4c:0:12}: $(git log -1 --format=%s "$f4c")"; fi
        fi
        [ "$f4i" = 1 ] && [ "$f4c" != "$(ev INV4_SHA)" ] && bad "정하지 않은 데이터 목록 커밋 ${f4c:0:12}"
        [ "$f4u" = 1 ] && [ "$f4c" != "$(ev UT4_SHA)" ] && bad "정하지 않은 절차서 커밋 ${f4c:0:12}"
    done < "$W/f4-revs"
    printf 'OK 커밋 %s개를 봤다 (날짜 커밋 %s개)\n' "$(awk 'END{print NR}' "$W/f4-revs")" "$f4dates"
    # 순서: 데이터 목록 → 절차서 → 처리방침 → 삭제 안내 → 원본 맵 문서 → 기록
    forder INV4_SHA UT4_SHA; forder UT4_SHA PP4_SHA; forder PP4_SHA DD4_SHA; forder DD4_SHA DOCS4_SHA; forder DOCS4_SHA REC4_SHA
    # 앞 모드를 다시 돌린다(rev4 commit과 같은 인자의 c4one 두 번과 승인 blob 대조 포함)
    inv4fn "$(ev INV4_SHA)"; ut4fn "$(ev UT4_SHA)"; docs4fn "$(ev DOCS4_SHA)"; rec4fn "$(ev REC4_SHA)"
    f4d=$(ev DD4_SHA); c4one "$(ev PP4_SHA)" feat: UT4_SHA "$AR4" "$PP"; c4one "$f4d" fix: PP4_SHA "$DD"
    for f4x in "PP4_APPROVED:$PP" "AR4_APPROVED:$AR4" "DD4_APPROVED:$DD"; do f4b=$(git rev-parse --verify --quiet "${f4d}:${f4x#*:}") || f4b=
        eq "DD4_SHA의 ${f4x#*:} blob이 EVIDENCE의 ${f4x%%:*}와 다르다" "$f4b" "$(ev "${f4x%%:*}")"; done
    # 푸시 후보 빌드를 원격 main 빌드와 비교한다(시행일은 KST 오늘)
    unpack "$R" "$W/f4-osrc"; build "$W/f4-osrc" "$W/f4-o"; unpack "$f4S" "$W/f4-src"; build "$W/f4-src" "$W/f4-t"
    rev4_body "$W/f4-src" "$W/f4-t" "$W/f4-o" "$f4T" > "$W/f4-body"
    grep -v '^BLOB ' "$W/f4-body"; grep '^BLOB ' "$W/f4-body" > "$W/f4-blob"
    # 승인 blob에서 시행일 자리의 날짜만 KST 오늘로 바꾼 것과 같다(같은 날이면 그대로 같다)
    for f4x in "PP4_APPROVED:pp:${PP}:6" "AR4_APPROVED:pp:${AR4}:1" "DD4_APPROVED:dd:${DD}:1"; do
        IFS=: read -r f4an f4k f4fp f4w <<< "$f4x"
        git cat-file blob "$(ev "$f4an")" > "$W/f4-rd0" || die "blob 읽기: ${f4an}"
        f4n=$(redate4 "$f4k" "$W/f4-rd0" "$f4E" "$f4T" "$W/f4-rd1"); eq "${f4an}에서 시행일 자리 ${f4n}줄 (기대 ${f4w})" "$f4n" "$f4w"
        f4b=$(git rev-parse --verify --quiet "${f4S}:${f4fp}") || f4b=
        eq "푸시 후보의 ${f4fp}가 ${f4an}에서 시행일 자리만 바꾼 것과 다르다" "$f4b" "$(git hash-object "$W/f4-rd1")"; done
    scripts/check-site.sh "$f4S" || bad 'check-site 실패'
    printf '공개될 커밋 %s개\n' "$(git rev-list --count "${R}..${f4S}")"; cat "$W/f4-blob"; }
# live4fn <sha>: 푸시한 커밋. 푸시한 뒤에만 돌린다
LIVEP4=('' privacy-policy/ privacy-policy/2026-12-04/ privacy-policy/2026-12-01-2/ privacy-policy/2026-12-01/ privacy-policy/2026-11-30/ data-deletion/ terms/ location-terms/ support/)
live4fn() {
    l4S=$1; eq "원격 main이 ${l4S:0:12}가 아니다" "$R" "$l4S"
    l4B=$(gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit') || die 'gh api pages/builds/latest'
    eq "Pages 빌드가 이 커밋으로 끝나지 않았다: ${l4B}" "$l4B" "built ${l4S}"
    unpack "$l4S" "$W/l4-src"; build "$W/l4-src" "$W/l4-site"
    for l4P in "${LIVEP4[@]}"; do
        l4C=$(curl -sS -o "$W/l4-l" -w '%{http_code}' "https://runningpencil.com/${l4P}?cb=${l4S}") || die "curl /${l4P}"
        eq "/${l4P} 상태 코드 ${l4C}" "$l4C" 200
        if [ -f "$W/l4-site/${l4P}index.html" ]; then same "/${l4P}가 sha 빌드와 다르다" "$W/l4-site/${l4P}index.html" "$W/l4-l"; else bad "sha 빌드에 /${l4P}index.html이 없다"; fi
    done; printf 'OK 열 경로를 봤다\n'; }
MODE=${1:-}; SHA=${2:-}
case "$MODE" in
    refactor) [ -n "$SHA" ] || SHA=$(ev REFACTOR_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 REFACTOR_SHA를 적는다' ;;
    inv-lines) [ -n "$SHA" ] || SHA=$(ev INV_LINES_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 INV_LINES_SHA를 적는다' ;;
    inv-facts) [ -n "$SHA" ] || SHA=$(ev INV_FACTS_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 INV_FACTS_SHA를 적는다' ;;
    pp) PPM=$SHA; case "$PPM" in
            draft) SHA=draft ;;
            commit) SHA=${3:-}; [ -n "$SHA" ] || SHA=$(ev PP_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 PP_SHA를 적는다' ;;
            *) printf '사용법: 08.1-verify.sh pp draft|commit [sha]\n' >&2; exit 2 ;;
        esac ;;
    dd) DDM=$SHA; case "$DDM" in
            draft) SHA=draft ;;
            commit) SHA=${3:-}; [ -n "$SHA" ] || SHA=$(ev DD_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 DD_SHA를 적는다' ;;
            *) printf '사용법: 08.1-verify.sh dd draft|commit [sha]\n' >&2; exit 2 ;;
        esac ;;
    ops) [ -n "$SHA" ] || SHA=$(ev OPS_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 OPS_SHA를 적는다' ;;
    docs) [ -n "$SHA" ] || SHA=$(ev DOCS_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 DOCS_SHA를 적는다' ;;
    final|live) [ -n "$SHA" ] || SHA=$(ev PUSH_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 PUSH_SHA를 적는다' ;;
    inv4) LEAK+=(':(exclude)privacy-policy/2026-12-04'); [ -n "$SHA" ] || SHA=$(ev INV4_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 INV4_SHA를 적는다' ;;
    ut4) LEAK+=(':(exclude)privacy-policy/2026-12-04'); [ -n "$SHA" ] || SHA=$(ev UT4_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 UT4_SHA를 적는다' ;;
    rev4) LEAK+=(':(exclude)privacy-policy/2026-12-04'); R4M=$SHA; case "$R4M" in draft) SHA=draft ;; commit) SHA=${3:-}; [ -n "$SHA" ] || SHA=$(ev DD4_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 DD4_SHA를 적는다' ;; *) printf '사용법: 08.1-verify.sh rev4 draft|commit [sha]\n' >&2; exit 2 ;; esac ;;
    docs4) LEAK+=(':(exclude)privacy-policy/2026-12-04'); [ -n "$SHA" ] || SHA=$(ev DOCS4_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 DOCS4_SHA를 적는다' ;;
    rec4) LEAK+=(':(exclude)privacy-policy/2026-12-04'); [ -n "$SHA" ] || SHA=$(ev REC4_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 REC4_SHA를 적는다' ;;
    final4|live4) LEAK+=(':(exclude)privacy-policy/2026-12-04'); [ -n "$SHA" ] || SHA=$(ev PUSH4_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 PUSH4_SHA를 적는다' ;;
    *) printf '사용법: 08.1-verify.sh refactor|inv-lines|inv-facts [sha] | pp draft|commit [sha] | dd draft|commit [sha] | ops|docs|final|live|inv4|ut4|docs4|rec4|final4|live4 [sha] | rev4 draft|commit [sha]\n' >&2; exit 2 ;;
esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote; R=${R%%[[:space:]]*}; [ "${#R}" = 40 ] || die '원격 main을 읽지 못했다'
git merge-base --is-ancestor "$R" HEAD || die '원격 main이 HEAD의 조상이 아니다'
leaks
case "$MODE" in
    refactor) refactor "$SHA" ;;
    inv-lines) invlines "$SHA" ;;
    inv-facts) invfacts "$SHA" ;;
    pp) ppmode "$PPM" "$SHA" ;;
    dd) ddmode "$DDM" "$SHA" ;;
    ops) opsmode "$SHA" ;;
    docs) docsmode "$SHA" ;;
    final) finalmode "$SHA" ;;
    live) livemode "$SHA" ;;
    inv4) inv4fn "$SHA" ;;
    ut4) ut4fn "$SHA" ;;
    rev4) r4mode "$R4M" "$SHA" ;;
    docs4) docs4fn "$SHA" ;;
    rec4) rec4fn "$SHA" ;;
    final4) final4fn "$SHA" ;;
    live4) live4fn "$SHA" ;;
esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "$SHA"
