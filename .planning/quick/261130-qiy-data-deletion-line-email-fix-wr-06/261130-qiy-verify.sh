#!/usr/bin/env bash
# 261130-qiy 검증. 삭제 안내 #line 첫 문단의 LINE 이메일 문장을 데이터 목록 구간 B에 맞춘 fix 커밋과 그 푸시를 본다.
# 쓰는 법 (어느 하위 폴더에서 불러도 저장소 루트로 옮겨 돈다): bash <이 파일> pre | msg <메시지 파일> | t1 <FIX> | t2 <FIX> | push-ready <FIX> | live <FIX> | docs <FIX>
#   pre   편집 전 조건 (선행 docs 커밋, origin/main = 계획 시점 라이브, 사이트 파일 깨끗함, 옛 문장 1·새 문장 0, 앵커 8개, 보관본 폴더 없음)
#   msg   커밋 전에 메시지 파일이 계획의 블록 M과 같은지 본다
#   t1    fix 커밋 내용 (파일 하나, 옛 줄 → 새 줄, updated는 커밋한 날 KST, 앵커 8개, 처리방침 그대로, 보관본 없음, 메시지 = 블록 M)
#   t2    t1 + check-site(그 커밋의 사본) + 라이브 기준 대비 출력 차이 + 값 누출·로컬 경로(커밋별 패치) + pre-push 훅 모의 + 범위. 푸시하지 않는다
#   push-ready  푸시 직전: KST 오늘 = FIX의 updated, origin/main = 라이브 기준이고 FIX의 조상, HEAD = FIX, 인덱스·사이트 파일 깨끗함
#   live  푸시 뒤: origin/main = FIX, Pages 빌드 built, updated = 빌드한 날 KST, 라이브 세 URL 200·제목·바이트, #line 새 문장
#   docs  기록 커밋 직전: 스테이징이 .planning뿐, FIX가 HEAD의 조상, 스테이징 diff에 값·경로 누출 없음
# 읽기 전용이다. 작업 트리·인덱스·ref를 바꾸지 않는다(git fetch가 원격 추적 ref만 갱신). 임시 파일은 mktemp 폴더에만 쓰고 끝나면 지운다.
# 마지막 줄은 「RESULT pass <모드>」 또는 「RESULT fail <모드>」. 실패가 하나라도 있으면 종료 코드 1.
set -u
PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"   # pre-push 훅과 같은 이유: Homebrew Ruby를 앞에 둔다

TOP=$(git rev-parse --show-toplevel 2>/dev/null) || { printf 'FAIL 저장소 안에서 실행하세요\n' >&2; exit 2; }
cd "${TOP}" || exit 2

BASE_LIVE=7fa681e80df489c7001d68697041df6bd43ba570   # 계획 시점 origin/main (07-14 푸시). 출력 차이와 범위의 기준
RULE=a86d8931435e7b11a24f53b26cbb0de801e9b4ba        # 보관 규칙을 처리방침·약관으로 좁힌 docs 커밋 (선행 조건)
QD=.planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06
PLAN="${QD}/261130-qiy-PLAN.md"
F=data-deletion/index.html
IND='                        '   # 24칸 들여쓰기
OLD_S='LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진, 이메일을 받습니다(제공에 동의한 경우).'
NEW_S='LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.'
OLD_L="${IND}<p>${OLD_S}</p>"
NEW_L="${IND}<p>${NEW_S}</p>"
CONSENT='(제공에 동의한 경우)'
ANCHORS='request location google apple facebook kakao naver line'
UPD_RE='^[0-9]{4}년 [1-9][0-9]?월 [1-9][0-9]?일$'
# 06-01 LPX(실제 경로·토큰 모양)에 macOS 임시 폴더 두 모양을 더한 것. 모양 정규식 글자 자체는 맞지 않는다(경로 뒤가 「[」).
LPX='(/Users/[A-Za-z0-9._-]+|/private/var/[A-Za-z0-9._-]+|/private/tmp/[A-Za-z0-9._-]+|/var/folders/[A-Za-z0-9._-]+|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,})'
LP="^\\+.*${LPX}"
TITLE_DD='데이터 삭제 안내 - 러닝펜슬'
TITLE_PP='개인정보처리방침 - 러닝펜슬'
TITLE_TM='서비스 이용약관 - 러닝펜슬'
M='fix: 삭제 안내 LINE 섹션의 받는 항목에서 이메일을 뺌

삭제 안내 #line 첫 문단은 LINE 이메일을 받는다고 적었다. 데이터 목록
구간 B LINE 행과 처리방침 #providers는 이메일을 지금 받지 않는다고
적는다(Phase 7 D-28 ②, LINE Email address permission 미신청).
받는 항목을 회원번호, 이름, 프로필 사진으로 적고 이메일은 지금 받지
않는다고 밝힌다. 07-UAT 테스트 4, 07-REVIEW WR-06.

보관 규칙(a86d8931435e)에 따라 삭제 안내 보관본은 만들지 않는다.
front matter updated는 게시하는 날(KST)이다.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>'

fails=0
ok()  { printf 'OK %s\n' "$*"; }
bad() { printf 'FAIL %s\n' "$*"; fails=$((fails + 1)); }

W=$(mktemp -d "${TMPDIR:-/tmp}/qiy-verify.XXXXXX") || { printf 'FAIL mktemp\n' >&2; exit 2; }
trap 'rm -rf "${W:?}"' EXIT
W=$(cd "${W}" && pwd -P) || exit 2   # --safe 빌드는 실제 경로가 필요하다 (check-site와 같음)

# 「YYYY년 M월 D일」 꼴의 KST 날짜. 인자가 없으면 지금, 있으면 epoch 초
kst_date() {
    local y m d
    if [ $# -ge 1 ]; then
        y=$(TZ=Asia/Seoul date -r "$1" +%Y); m=$(TZ=Asia/Seoul date -r "$1" +%m); d=$(TZ=Asia/Seoul date -r "$1" +%d)
    else
        y=$(TZ=Asia/Seoul date +%Y); m=$(TZ=Asia/Seoul date +%m); d=$(TZ=Asia/Seoul date +%d)
    fi
    printf '%s년 %d월 %d일\n' "${y}" "$((10#${m}))" "$((10#${d}))"
}
# 파일의 front matter updated 값
upd_of() { sed -nE 's/^updated: "(.*)"$/\1/p' "$1"; }
# 파일의 <section id="…"> 순서 (공백으로 이음)
anchors_of() { grep -o -E '<section id="[a-z-]+">' "$1" | sed -E 's/^<section id="([a-z-]+)">$/\1/' | tr '\n' ' ' | sed -E 's/ $//'; }
# 정확한 줄 개수 (grep 종료 코드 2 이상은 오류로 -1)
cnt_x() { local n; n=$(grep -c -x -F -e "$1" "$2"); [ $? -ge 2 ] && n=-1; printf '%s\n' "${n}"; }
cnt_f() { local n; n=$(grep -c -F -e "$1" "$2"); [ $? -ge 2 ] && n=-1; printf '%s\n' "${n}"; }

resolve_fix() {
    FIX=$(git rev-parse --verify --quiet "${1:-}^{commit}") || { bad "커밋을 찾을 수 없음: ${1:-(없음)}"; return 1; }
    FIX12=$(printf '%s' "${FIX}" | cut -c1-12)
    return 0
}

# 커밋 하나를 check-site와 같은 방식으로 빌드한다: build_rev <커밋> <이름> → ${W}/site-<이름>
build_rev() {
    local rev=$1 name=$2 gemroot
    gemroot=${TOP}
    [ -f "${TOP}/.bundle/config" ] || gemroot=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
    mkdir -p "${W}/src-${name}" || return 1
    git archive --format=tar "${rev}" | tar -x -C "${W}/src-${name}" || return 1
    BUNDLE_GEMFILE="${gemroot}/Gemfile" JEKYLL_ENV=production bundle exec jekyll build --safe \
        -s "${W}/src-${name}" -d "${W}/site-${name}" > "${W}/build-${name}.log" 2>&1
}

# 값 누출 패턴 파일 (07-01 「값 누출 점검」: representative·biz_reg_no·address·phone 가운데 값이 있는 것). 값은 찍지 않는다
make_vals() {
    VALS="${W}/vals"
    ruby -ryaml -e 'd = YAML.safe_load(File.read(ARGV[1])); d = {} unless d.is_a?(Hash); ARGV[0].split(" ").each { |k| v = d[k].to_s.gsub(/\s*\n\s*/, " ").strip; puts v unless v.empty? }' \
        'representative biz_reg_no address phone' _data/company.yml > "${VALS}" || { bad 'vals company.yml을 읽지 못함'; return 1; }
    VALS_N=$(grep -c . "${VALS}")
    printf 'vals emitted=%s\n' "${VALS_N}"
    return 0
}

do_pre() {
    local here br o sd n a u k
    here=$(git rev-parse --path-format=absolute --git-dir); br=$(git symbolic-ref --short HEAD 2>/dev/null)
    if [ "${here}" = "$(git rev-parse --path-format=absolute --git-common-dir)" ] && [ "${br}" = main ]; then ok 'pre 메인 체크아웃 main'; else bad "pre 메인 체크아웃 main 아님 (branch=${br:-detached})"; fi
    if git merge-base --is-ancestor "${RULE}" HEAD; then ok "pre 선행 docs 커밋 ${RULE:0:12} 조상"; else bad "pre 선행 docs 커밋 ${RULE:0:12}이 HEAD의 조상이 아님 — 멈춤"; fi
    if git fetch -q origin main; then
        o=$(git rev-parse origin/main)
        if [ "${o}" = "${BASE_LIVE}" ]; then ok "pre origin/main=${BASE_LIVE:0:12}"; else bad "pre origin/main=${o:0:12}가 계획 시점 ${BASE_LIVE:0:12}와 다름 — 다시 계획"; fi
    else bad 'pre git fetch 실패'; fi
    if git diff --quiet HEAD -- . ':(exclude).planning' && git diff --cached --quiet; then ok 'pre 사이트 파일 변경·스테이징 없음'; else bad 'pre 작업 트리나 인덱스에 변경이 있음'; fi
    sd=$(git diff --name-only "${BASE_LIVE}" HEAD -- . ':(exclude).planning' ':(exclude)CLAUDE.md' ':(exclude).claude/CLAUDE.md')
    if [ $? -eq 0 ] && [ -z "${sd}" ]; then ok 'pre HEAD 사이트 파일 = 라이브 기준'; else bad "pre HEAD 사이트 파일이 라이브 기준과 다름: ${sd}"; fi
    n=$(cnt_x "${OLD_L}" "${F}"); [ "${n}" = 1 ] && ok 'pre 옛 줄 1' || bad "pre 옛 줄 ${n} (기대 1)"
    n=$(cnt_f "${NEW_S}" "${F}"); [ "${n}" = 0 ] && ok 'pre 새 문장 0' || bad "pre 새 문장 ${n} (기대 0)"
    n=$(cnt_f "${CONSENT}" "${F}"); [ "${n}" = 6 ] && ok 'pre 동의 괄호 6' || bad "pre 동의 괄호 ${n} (기대 6)"
    a=$(anchors_of "${F}"); [ "${a}" = "${ANCHORS}" ] && ok "pre 앵커 8 (${a})" || bad "pre 앵커 다름: ${a}"
    u=$(upd_of "${F}")
    if printf '%s\n' "${u}" | grep -q -E "${UPD_RE}"; then ok "pre updated 꼴 (${u})"; else bad "pre updated 꼴이 아님: ${u}"; fi
    if [ -z "$(find data-deletion -mindepth 1 -type d)" ]; then ok 'pre 삭제 안내 보관본 폴더 없음'; else bad 'pre data-deletion 아래 폴더가 있음'; fi
    if [ -f "${PLAN}" ] && [ "$(cnt_x "${NEW_L}" "${PLAN}")" = 1 ]; then ok 'pre PLAN 교체표 새 줄 = 스크립트 새 줄'; else bad 'pre PLAN 교체표 새 줄이 스크립트와 다름'; fi
    k=$(kst_date)
    printf 'KST_TODAY=%s\nUPDATED_HEAD=%s\n' "${k}" "${u}"
    if [ "${k}" = "${u}" ]; then printf 'DATE_CHANGE=no\n'; else printf 'DATE_CHANGE=yes\n'; fi
}

do_msg() {
    local f=${1:-} a
    [ -f "${f}" ] || { bad "msg 파일이 없음: ${f}"; return; }
    a=$(cat "${f}")
    if [ "${a}" = "${M}" ]; then ok 'msg 블록 M과 같음'; else bad 'msg 블록 M과 다름'; fi
    if grep -q '^#' "${f}"; then bad 'msg 「#」로 시작하는 줄이 있음 (git commit이 지움)'; else ok 'msg 「#」 시작 줄 없음'; fi
}

do_t1() {
    resolve_fix "${1:-}" || return
    local p np ns up ux cday n a ap e stat
    np=$(git rev-list --parents -n 1 "${FIX}" | wc -w | tr -d ' ')
    [ "${np}" = 2 ] && ok 't1 부모 하나' || bad "t1 부모 수 $((np - 1))"
    p=$(git rev-parse "${FIX}^")
    git merge-base --is-ancestor "${RULE}" "${p}" && ok 't1 선행 docs 커밋이 부모의 조상' || bad 't1 선행 docs 커밋이 부모의 조상이 아님'
    git merge-base --is-ancestor "${BASE_LIVE}" "${p}" && ok 't1 라이브 기준이 부모의 조상' || bad 't1 라이브 기준이 부모의 조상이 아님'
    ns=$(git diff-tree --no-commit-id -r --name-status "${p}" "${FIX}")
    [ "${ns}" = "$(printf 'M\t%s' "${F}")" ] && ok "t1 파일 하나 M ${F}" || bad "t1 커밋 파일이 다름: ${ns}"
    git show "${p}:${F}" > "${W}/p.html" && git show "${FIX}:${F}" > "${W}/x.html" || { bad 't1 git show 실패'; return; }
    up=$(upd_of "${W}/p.html"); ux=$(upd_of "${W}/x.html")
    printf '%s\n' "${ux}" | grep -q -E "${UPD_RE}" && ok "t1 updated 꼴 (${ux})" || bad "t1 updated 꼴이 아님: ${ux}"
    cday=$(kst_date "$(git log -1 --format=%ct "${FIX}")")
    [ "${ux}" = "${cday}" ] && ok "t1 updated = 커밋한 날 KST (${cday})" || bad "t1 updated(${ux}) ≠ 커밋한 날 KST(${cday})"
    OLD_L="${OLD_L}" NEW_L="${NEW_L}" UX="${ux}" awk '
        $0 == ENVIRON["OLD_L"] { print ENVIRON["NEW_L"]; next }
        /^updated: "/ && !u { print "updated: \"" ENVIRON["UX"] "\""; u = 1; next }
        { print }' "${W}/p.html" > "${W}/e.html"
    cmp -s "${W}/e.html" "${W}/x.html" && ok 't1 파일 = 부모 + (옛 줄 → 새 줄, updated)' || bad 't1 파일이 부모 + 교체와 다름'
    n=$(cnt_f "${OLD_S}" "${W}/x.html"); [ "${n}" = 0 ] && ok 't1 옛 문장 0' || bad "t1 옛 문장 ${n}"
    n=$(cnt_x "${NEW_L}" "${W}/x.html"); [ "${n}" = 1 ] && ok 't1 새 줄 1' || bad "t1 새 줄 ${n}"
    n=$(cnt_f "${CONSENT}" "${W}/x.html"); [ "${n}" = 5 ] && ok 't1 동의 괄호 5' || bad "t1 동의 괄호 ${n} (기대 5)"
    if [ "${up}" = "${ux}" ]; then e=$(printf '1\t1\t%s' "${F}"); DATE_CHANGED=no; else e=$(printf '2\t2\t%s' "${F}"); DATE_CHANGED=yes; fi
    stat=$(git diff --numstat "${p}" "${FIX}")
    [ "${stat}" = "${e}" ] && ok "t1 numstat $(printf '%s' "${stat}" | cut -f1-2 | tr '\t' '/') date_change=${DATE_CHANGED}" || bad "t1 numstat 다름: ${stat}"
    a=$(anchors_of "${W}/x.html"); ap=$(anchors_of "${W}/p.html")
    [ "${a}" = "${ANCHORS}" ] && [ "${a}" = "${ap}" ] && ok 't1 앵커 8 그대로' || bad "t1 앵커 다름: ${a}"
    git diff --quiet "${BASE_LIVE}" "${FIX}" -- privacy-policy && ok 't1 처리방침 그대로' || bad 't1 처리방침이 바뀜'
    n=$(git ls-tree -r --name-only "${FIX}" -- data-deletion)
    [ "${n}" = "${F}" ] && ok 't1 보관본 없음' || bad "t1 data-deletion 아래 파일: ${n}"
    a=$(git log -1 --format=%B "${FIX}")
    [ "${a}" = "${M}" ] && ok 't1 메시지 = 블록 M' || bad 't1 메시지가 블록 M과 다름'
    ok "t1 fix=${FIX}"   # SUMMARY의 독립 FIX_SHA= 줄과 겹치지 않게 접두어를 다르게 둔다
}

do_t2() {
    do_t1 "${1:-}"
    [ -n "${FIX:-}" ] || return
    local cs out rc dq dt nl ng gl o line n sc
    # check-site (그 커밋의 사본)
    cs="${W}/check-site.sh"
    git show "${FIX}:scripts/check-site.sh" > "${cs}" || { bad 't2 check-site 사본 실패'; return; }
    out=$(bash "${cs}" "${FIX}" < /dev/null 2>&1); rc=$?
    line=$(printf '%s\n' "${out}" | grep -E '^check-site: ')
    printf '%s\n' "${line}"
    [ "${rc}" -eq 0 ] && printf '%s\n' "${line}" | grep -q -x -F "check-site: 통과 (커밋 ${FIX12}, jekyll 3.10.0)" && ok 't2 check-site 통과' || bad "t2 check-site rc=${rc}"
    # 출력 차이 (라이브 기준 대 FIX)
    if build_rev "${BASE_LIVE}" base && build_rev "${FIX}" fix; then
        dq=$(cd "${W}" && diff -rq site-base site-fix)
        [ "${dq}" = "Files site-base/data-deletion/index.html and site-fix/data-deletion/index.html differ" ] && ok 't2 출력 차이 파일 = data-deletion/index.html 하나' || bad "t2 출력 차이 파일: ${dq}"
        dt=$(cd "${W}" && diff site-base/data-deletion/index.html site-fix/data-deletion/index.html)
        printf '%s\n' "${dt}" | sed 's/^/DIFF /'
        nl=$(printf '%s\n' "${dt}" | grep -c '^< '); ng=$(printf '%s\n' "${dt}" | grep -c '^> ')
        if [ "${DATE_CHANGED:-no}" = no ]; then
            [ "${nl}" = 1 ] && [ "${ng}" = 1 ] \
              && printf '%s\n' "${dt}" | grep -q -x -F "< ${OLD_L}" && printf '%s\n' "${dt}" | grep -q -x -F "> ${NEW_L}" \
              && ok 't2 출력 차이 = #line 문단 한 줄' || bad "t2 출력 차이 줄이 다름 (<${nl} >${ng})"
        else
            [ "${nl}" = 2 ] && [ "${ng}" = 2 ] \
              && printf '%s\n' "${dt}" | grep -q -x -F "< ${OLD_L}" && printf '%s\n' "${dt}" | grep -q -x -F "> ${NEW_L}" \
              && [ "$(printf '%s\n' "${dt}" | grep -c -E '^[<>] +<p class="rp-legal-updated">최종 업데이트: ')" = 2 ] \
              && ok 't2 출력 차이 = #line 문단 + 최종 업데이트 줄' || bad "t2 출력 차이 줄이 다름 (<${nl} >${ng}, 날짜 바뀜)"
        fi
    else
        bad 't2 기준·후보 빌드 실패'
    fi
    # 값 누출 (07-01 (a)(b), 범위 BASE_LIVE..FIX, 커밋별 패치의 더한 줄 포함)
    if make_vals; then
        if [ "${VALS_N}" -eq 0 ]; then
            printf 'leak=skip(no values)\n'
        else
            gl=$(git grep -l -F -f "${VALS}" "${FIX}" -- .planning); rc=$?
            if [ "${rc}" -eq 1 ]; then ok 'leak .planning=0'; elif [ "${rc}" -eq 0 ]; then bad "leak .planning 걸린 파일: ${gl}"; else bad "leak git grep rc=${rc}"; fi
            out=$(git log --format=%B "${BASE_LIVE}..${FIX}"); rc=$?
            n=$(printf '%s\n' "${out}" | grep -c -F -f "${VALS}")
            [ "${rc}" -eq 0 ] && [ "${n}" = 0 ] && ok 'leak messages=0' || bad "leak messages rc=${rc} n=${n}"
            out=$(git log -p --format= "${BASE_LIVE}..${FIX}" -- . ':(exclude)_data/company.yml'); rc=$?
            n=$(printf '%s\n' "${out}" | grep '^+' | grep -c -F -f "${VALS}")
            [ "${rc}" -eq 0 ] && [ "${n}" = 0 ] && ok 'leak added=0' || bad "leak added rc=${rc} n=${n}"
        fi
    fi
    # 로컬 경로·토큰 꼴 (06-01 LPX·LP, 범위 BASE_LIVE..FIX 커밋별 패치의 더한 줄. 순 diff로는 중간 커밋에서 더했다 지운 줄을 놓친다)
    out=$(git log -p --format= "${BASE_LIVE}..${FIX}"); rc=$?
    if [ "${rc}" -ne 0 ]; then bad "localpaths git-log rc=${rc}"; else
        n=$(printf '%s\n' "${out}" | grep -c -E "${LP}"); rc=$?
        if [ "${rc}" -ge 2 ]; then bad "localpaths grep rc=${rc}"; elif [ "${n}" = 0 ]; then ok 'localpaths 0'; else bad "localpaths ${n} (걸린 줄은 git log -p ${BASE_LIVE:0:12}..${FIX12}에서 확인)"; fi
    fi
    # pre-push 훅 모의 (실제 훅 경로, 푸시 없음)
    if printf 'refs/heads/main %s refs/heads/main %s\n' "${FIX}" "${BASE_LIVE}" | "${TOP}/.githooks/pre-push" origin origin > "${W}/hook.log" 2>&1; then
        ok 't2 hook pass'; else bad 't2 hook fail'; sed 's/^/HOOK /' "${W}/hook.log" | tail -n 5; fi
    # 범위: 사이트 파일을 건드린 커밋은 FIX 하나
    printf 'RANGE %s\n' "git log --oneline ${BASE_LIVE:0:12}..${FIX12}"
    git log --oneline "${BASE_LIVE}..${FIX}" | sed 's/^/RANGE /'
    n=$(git rev-list --count "${BASE_LIVE}..${FIX}")
    sc=$(git log --format=%H "${BASE_LIVE}..${FIX}" -- . ':(exclude).planning' ':(exclude)CLAUDE.md' ':(exclude).claude/CLAUDE.md')
    [ "${sc}" = "${FIX}" ] && ok "t2 범위 commits=${n} site-commits=1 (FIX)" || bad "t2 사이트 커밋이 FIX 하나가 아님: ${sc}"
    # origin: 아직 푸시 전이면 origin/main = 라이브 기준이고 FIX로 fast-forward 가능, 푸시 뒤에 다시 돌리면 FIX가 origin/main의 조상
    if git fetch -q origin main; then
        o=$(git rev-parse origin/main)
        if [ "${o}" = "${BASE_LIVE}" ] && git merge-base --is-ancestor "${o}" "${FIX}"; then ok "t2 origin/main=${o:0:12} ff=yes"
        elif git merge-base --is-ancestor "${FIX}" "${o}"; then ok "t2 origin/main=${o:0:12} pushed"
        else bad "t2 origin/main=${o:0:12}: 라이브 기준과 다르고 FIX도 포함하지 않음 — 멈춤"; fi
    else bad 't2 git fetch 실패'; fi
}

do_push_ready() {
    resolve_fix "${1:-}" || return
    local k ux o h
    git show "${FIX}:${F}" > "${W}/x.html" || { bad 'push-ready git show 실패'; return; }
    ux=$(upd_of "${W}/x.html"); k=$(kst_date)
    [ "${ux}" = "${k}" ] && ok "push-ready KST 오늘 = updated (${k})" || bad "push-ready KST 오늘(${k}) ≠ FIX updated(${ux}) — 자정을 넘김, 푸시하지 않음"
    if git fetch -q origin main; then
        o=$(git rev-parse origin/main)
        [ "${o}" = "${BASE_LIVE}" ] && git merge-base --is-ancestor "${o}" "${FIX}" && ok "push-ready origin/main=${o:0:12} ff=yes" || bad "push-ready origin/main=${o:0:12}가 라이브 기준이 아니거나 FIX의 조상이 아님"
    else bad 'push-ready git fetch 실패'; fi
    h=$(git rev-parse HEAD)
    [ "${h}" = "${FIX}" ] && ok "push-ready HEAD = FIX ${FIX12}" || bad "push-ready HEAD=${h:0:12} ≠ FIX ${FIX12}"
    git diff --quiet HEAD -- . ':(exclude).planning' && git diff --cached --quiet && ok 'push-ready 사이트 파일 변경·스테이징 없음' || bad 'push-ready 작업 트리나 인덱스에 변경이 있음'
    printf 'PUSH_CMD=git push origin "%s:refs/heads/main"\n' "${FIX}"
}

do_live() {
    resolve_fix "${1:-}" || return
    local o slug ca cs ck ux p name t code got n
    if git fetch -q origin main; then
        o=$(git rev-parse origin/main)
        [ "${o}" = "${FIX}" ] && ok "live origin/main = FIX ${FIX12}" || bad "live origin/main=${o:0:12} ≠ FIX ${FIX12}"
    else bad 'live git fetch 실패'; fi
    slug=$(git remote get-url origin | sed -E 's#^(https://github\.com/|git@github\.com:|ssh://git@github\.com/)##; s#\.git$##')
    ca=$(gh api "repos/${slug}/pages/builds?per_page=100" --jq "[.[] | select(.commit == \"${FIX}\" and .status == \"built\")] | .[0].created_at // empty" 2>/dev/null)
    if [ -n "${ca}" ]; then ok "빌드 ${FIX12} built ${ca}"; else bad "빌드 ${FIX12} built 기록 없음"; fi
    git show "${FIX}:${F}" > "${W}/x.html" || { bad 'live git show 실패'; return; }
    ux=$(upd_of "${W}/x.html")
    if [ -n "${ca}" ]; then
        cs=$(date -j -u -f '%Y-%m-%dT%H:%M:%SZ' "${ca}" +%s 2>/dev/null)
        ck=$(kst_date "${cs}")
        [ "${ux}" = "${ck}" ] && ok "live updated = 빌드한 날 KST (${ck})" || bad "live updated(${ux}) ≠ 빌드한 날 KST(${ck})"
    fi
    build_rev "${FIX}" fix || { bad 'live FIX 빌드 실패'; return; }
    for p in data-deletion privacy-policy terms; do
        case "${p}" in data-deletion) t=${TITLE_DD} ;; privacy-policy) t=${TITLE_PP} ;; terms) t=${TITLE_TM} ;; esac
        git show "${FIX}:scripts/check-site.sh" | grep -q -x -F "${p}/index.html|${t}" || bad "live 제목 ${p}가 check-site EXPECTED_TITLES와 다름"
        code=$(curl -sS -o "${W}/live-${p}.html" -w '%{http_code}' "https://runningpencil.com/${p}/?cb=${FIX12}")
        got=$(grep -o -m 1 '<title>[^<]*</title>' "${W}/live-${p}.html" | sed -E 's#</?title>##g')
        if [ "${code}" = 200 ] && [ "${got}" = "${t}" ] && cmp -s "${W}/live-${p}.html" "${W}/site-fix/${p}/index.html"; then
            ok "HTTP /${p}/ 200 title=${got} bytes=same"
        else bad "HTTP /${p}/ ${code} title=${got} (bytes 비교 포함)"; fi
    done
    n=$(cnt_x "${NEW_L}" "${W}/live-data-deletion.html"); got=$(cnt_f "${OLD_S}" "${W}/live-data-deletion.html")
    [ "${n}" = 1 ] && [ "${got}" = 0 ] && ok "live #line new=1 old=0" || bad "live #line new=${n} old=${got}"
}

do_docs() {
    resolve_fix "${1:-}" || return
    local names out rc n
    git merge-base --is-ancestor "${FIX}" HEAD && ok 'docs FIX가 HEAD의 조상' || bad 'docs FIX가 HEAD의 조상이 아님'
    git diff --quiet HEAD -- . ':(exclude).planning' && ok 'docs 사이트 파일 변경 없음' || bad 'docs 작업 트리에 .planning 밖 변경이 있음'
    names=$(git diff --cached --name-only)
    if [ -n "${names}" ] && [ -z "$(printf '%s\n' "${names}" | grep -v '^\.planning/')" ]; then ok "docs 스테이징 $(printf '%s\n' "${names}" | grep -c .)개 모두 .planning"; else bad "docs 스테이징이 비었거나 .planning 밖이 있음: ${names}"; fi
    out=$(git diff --cached); rc=$?
    [ "${rc}" -eq 0 ] || { bad "docs git diff --cached rc=${rc}"; return; }
    n=$(printf '%s\n' "${out}" | grep -c -E "${LP}"); [ "${n}" = 0 ] && ok 'docs localpaths 0' || bad "docs localpaths ${n}"
    n=$(printf '%s\n' "${out}" | grep '^+' | grep -c -F -e "${HOME}"); [ "${n}" = 0 ] && ok 'docs HOME 0' || bad "docs HOME ${n}"
    if make_vals; then
        if [ "${VALS_N}" -eq 0 ]; then printf 'leak=skip(no values)\n'; else
            n=$(printf '%s\n' "${out}" | grep '^+' | grep -c -F -f "${VALS}"); [ "${n}" = 0 ] && ok 'docs leak staged=0' || bad "docs leak staged=${n}"
        fi
    fi
}

mode=${1:-}
case "${mode}" in
    pre)  do_pre ;;
    msg)  do_msg "${2:-}" ;;
    t1)   do_t1 "${2:-}" ;;
    t2)   do_t2 "${2:-}" ;;
    push-ready) do_push_ready "${2:-}" ;;
    live) do_live "${2:-}" ;;
    docs) do_docs "${2:-}" ;;
    *) printf 'usage: bash %s pre | msg <파일> | t1|t2|push-ready|live|docs <FIX>\n' "$0" >&2; exit 2 ;;
esac
if [ "${fails}" -eq 0 ]; then printf 'RESULT pass %s\n' "${mode}"; exit 0; fi
printf 'RESULT fail %s\n' "${mode}"; exit 1
