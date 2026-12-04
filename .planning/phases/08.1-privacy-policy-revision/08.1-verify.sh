#!/usr/bin/env bash
# Phase 08.1 점검. 저장소와 원격을 바꾸지 않는다. 저장소 루트에서 bash로 실행한다 (macOS bash 3.2 가능).
#   refactor [sha]: D-12 리팩터 커밋(sha가 없으면 EVIDENCE의 REFACTOR_SHA). 파일·제목·trailer, 부모와 출력 비교, 빈 값 사본 빌드 두 개
#   inv-lines [sha]: 08.1-02 데이터 목록 재기준 커밋(sha가 없으면 EVIDENCE의 INV_LINES_SHA). 파일·제목·trailer, 머리 줄, 재기준 기록, 인용 풀이·범위·빈 줄, 옛 인용 대조(LIST)
#   inv-facts [sha]: 08.1-02 새 처리 반영 커밋(sha가 없으면 EVIDENCE의 INV_FACTS_SHA). 파일·제목·trailer, INV_LINES_SHA가 조상, 인용 풀이·범위·빈 줄, 꼭 있을 낱말, 없어야 할 표기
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
MODE=${1:-}; SHA=${2:-}
case "$MODE" in
    refactor) [ -n "$SHA" ] || SHA=$(ev REFACTOR_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 REFACTOR_SHA를 적는다' ;;
    inv-lines) [ -n "$SHA" ] || SHA=$(ev INV_LINES_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 INV_LINES_SHA를 적는다' ;;
    inv-facts) [ -n "$SHA" ] || SHA=$(ev INV_FACTS_SHA); [ "${#SHA}" = 40 ] && git cat-file -e "${SHA}^{commit}" 2> /dev/null || die '커밋의 전체 해시를 주거나 EVIDENCE에 INV_FACTS_SHA를 적는다' ;;
    *) printf '사용법: 08.1-verify.sh refactor|inv-lines|inv-facts [sha]\n' >&2; exit 2 ;;
esac
R=$(git ls-remote origin refs/heads/main) || die ls-remote; R=${R%%[[:space:]]*}; [ "${#R}" = 40 ] || die '원격 main을 읽지 못했다'
git merge-base --is-ancestor "$R" HEAD || die '원격 main이 HEAD의 조상이 아니다'
leaks
case "$MODE" in
    refactor) refactor "$SHA" ;;
    inv-lines) invlines "$SHA" ;;
    inv-facts) invfacts "$SHA" ;;
esac
[ "$ERR" -eq 0 ] || { printf 'RESULT fail %s %s건\n' "$MODE" "$ERR"; exit 1; }
printf 'RESULT pass %s %s\n' "$MODE" "$SHA"
