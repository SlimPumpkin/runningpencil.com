#!/usr/bin/env bash
# 푸시 전 점검. 운영(GitHub Pages)과 같은 Jekyll 3.10.0으로 빌드하고 열다섯 가지를 확인한다.
#   1. 빌드가 성공한다
#   2. 빌드 결과에 내부 파일이 없다
#   3. 기존 URL 문서 4개와 지원 페이지(/support/), 위치약관(/location-terms/)이 있고 <title>이 기대값과 같다
#   4. 출력 HTML에 처리되지 않은 Liquid({%, {{)가 없다
#   5. 출력 HTML에 tailwind라는 글자가 없다 (대소문자 무관. Play CDN, @tailwindcss/browser, text/tailwindcss 모두)
#   6. 랜딩·삭제 안내·처리방침·위치약관·이용약관 출력(index.html, data-deletion/index.html, privacy-policy/index.html, location-terms/index.html, terms/index.html)에 출시 범위 밖 기능 이름(포인트·굿즈·코스북·배송지·전자상거래)이 없다
#   7. 지원 페이지(/support/)가 있으면 문의 구간(#contact)에 연락처(mailto)가 있다 (이메일 게이트)
#   8. 삭제 안내(/data-deletion/)가 있으면 요청 방법(#request)에 요청 경로(mailto)가, 본문에 개발자 이름 소개 문단이 있고, 검색 제외와 임시 표시가 없다
#   9. 처리방침(/privacy-policy/)이 있으면 보호책임자 조항(#officer)에 개인정보 보호책임자 줄과 이메일(mailto) 줄이, 개인위치정보 조항(#location)에 위치정보관리책임자 줄과 이메일(mailto) 줄이, 본문에 「(이하 "회사")」 소개 문단이 있고, 검색 제외와 임시 표시가 없다
#   10. 위치약관(/location-terms/)이 있으면 사업자 정보 조항(#operator)에 상호·주소·이메일(mailto) 줄이, 책임자 조항(#manager)에 위치정보관리책임자 줄과 이메일(mailto) 줄이, 권리 조항(#rights)에 지원 이메일(mailto) 문단이, 본문에 「(이하 "회사")」 소개 문단이 있고, 검색 제외와 임시 표시가 없다
#   11. 이용약관(/terms/)이 있으면 본문에 「(이하 "회사")」 소개 문단, 위치약관 링크(/location-terms/, #앵커가 붙어도 된다)와 지원 이메일(mailto)이 있고, 검색 제외와 임시 표시가 없다
#   12. _data/company.yml의 값이 비어 있지 않으면 글자나 숫자가 하나 이상 있고 자리표시 낱말(추후·기재·예시·TBD·TODO·placeholder·lorem·example, 대소문자 무관)이 없다 (원본 값으로 판정해 로캘과 무관하다. 메시지에는 키 이름만 적는다)
#   13. 고정 앵커 62개(이용약관 18·위치약관 16·처리방침 17·삭제 안내 8·지원 페이지 3)가 출력의 <section id>로 있다
#   14. 보관본(privacy-policy/20*/, terms/20*/, location-terms/20*/)마다 검색 제외(noindex)가 있다
#   15. 출력의 모든 HTML 페이지에서 헤더 홈 링크(.rp-brand)에 화면 글자 RunningPencil이 있고(태그를 걷어낸 글자, 대소문자 그대로) 영문 줄이 속성·클래스를 더하지 않은 <span class="rp-brand-en">RunningPencil</span> 꼴이며 홈 링크 블록 안에 HTML 주석이 없고, rp-brand를 선택자에 쓴 규칙에 숨김 선언(display: none, visibility: hidden, font-size: 0, opacity: 0. 대소문자 무관, 0은 단위 없이 쓰거나 px·em·rem·%를 붙인 것과 소수 꼴, 뒤에 !important가 붙어도 잡는다)이 없다. 그 밖의 숨김(rp-brand가 없는 선택자의 규칙, 부모 요소의 속성, 홈 링크 앞 줄에서 시작해 링크 전체를 감싸는 주석, px·em·rem·% 밖의 단위를 붙인 0, clip 등)은 잡지 못하고, 푸터 로고 묶음의 영문 줄은 보지 않는다(요구 NAME-01은 헤더로 채워짐). _data/company.yml의 legal_name_en 값이 있으면 모든 페이지 푸터 사업자 줄(.rp-foot-legal)의 상호 바로 뒤 괄호에 그 값이 있다 (메시지에는 키 이름만 적는다)
# 사용법: scripts/check-site.sh          작업 트리를 빌드해 점검한다
#         scripts/check-site.sh <커밋>   그 커밋의 추적 파일만 내보내 빌드해 점검한다 (pre-push 훅이 이렇게 부른다)
# macOS 기본 /bin/bash 3.2에서도 돌도록 연관 배열·mapfile을 쓰지 않는다.
set -u

# ── 기대값 (이후 단계에서 바뀌면 여기만 고친다) ──
JEKYLL_VERSION='jekyll 3.10.0'
# 처리방침·이용약관·삭제 안내·위치약관·지원 페이지 다섯 URL은 Ground Rule로 경로와 제목을 고정한다(경로를 바꾸지 않고 리디렉션도 걸지 않는다). 랜딩 제목을 바꾸는 단계가 이 값도 고친다.
EXPECTED_TITLES='index.html|러닝펜슬 - 달리고 걷는 길이 아트가 됩니다
privacy-policy/index.html|개인정보처리방침 - 러닝펜슬
terms/index.html|서비스 이용약관 - 러닝펜슬
data-deletion/index.html|데이터 삭제 안내 - 러닝펜슬
support/index.html|고객 지원 - 러닝펜슬
location-terms/index.html|위치기반서비스 이용약관 - 러닝펜슬'
# 빌드 결과에 있으면 안 되는 경로 (D-13). 원본 조각(_includes·_layouts)과 설정 파일도 포함한다.
FORBIDDEN='CLAUDE.md README.md Gemfile Gemfile.lock vendor .planning prepare scripts .githooks _includes _layouts _config.yml'

fail() { printf 'check-site: 실패 — %s\n' "$*" >&2; exit 1; }

# ── 도구 확인 ──
command -v git >/dev/null 2>&1 || fail 'git이 없습니다.'
TOP=$(git rev-parse --show-toplevel 2>/dev/null) || fail '저장소 안에서 실행하세요.'
command -v bundle >/dev/null 2>&1 || fail 'bundle 명령이 없습니다. Homebrew Ruby(brew install ruby)를 설치하고 PATH에 넣은 뒤 bundle install 하세요.'

# gem을 찾을 체크아웃: 지금 체크아웃에 .bundle/config가 없으면(새 worktree) 메인 체크아웃의 것을 쓴다
COMMON=$(git rev-parse --path-format=absolute --git-common-dir)
GEMROOT=$TOP
[ -f "$TOP/.bundle/config" ] || GEMROOT=$(dirname "$COMMON")
[ -f "$GEMROOT/Gemfile" ] || fail "Gemfile이 없습니다: $GEMROOT/Gemfile"
export BUNDLE_GEMFILE="$GEMROOT/Gemfile"

got=$(bundle exec jekyll -v 2>/dev/null) || fail "bundle exec jekyll 실행 실패. ruby=$(command -v ruby) bundle=$(command -v bundle) ($(bundle -v 2>&1 | head -n 1)). Homebrew Ruby가 PATH 앞에 있는지 확인하고 '$GEMROOT'에서 bundle install 하세요."
[ "$got" = "$JEKYLL_VERSION" ] || fail "Jekyll 버전이 다릅니다: '$got' (기대: '$JEKYLL_VERSION')"

# ── 빌드할 원본 준비 ──
WORK=$(mktemp -d "${TMPDIR:-/tmp}/rp-check.XXXXXX") || fail '임시 폴더를 만들 수 없습니다.'
trap 'rm -rf "${WORK:?}"' EXIT
# macOS의 /var/folders는 /private/var의 심볼릭 링크다. --safe 빌드는 실제 경로가 원본 밖이면 include를 거부하므로 실제 경로로 바꾼다.
WORK=$(cd "$WORK" && pwd -P) || fail '임시 폴더 경로 확인 실패'
if [ $# -ge 1 ]; then
    rev=$(git rev-parse --verify --quiet "$1^{commit}") || fail "커밋을 찾을 수 없습니다: $1"
    mkdir "$WORK/src" && git archive --format=tar "$rev" | tar -x -C "$WORK/src" || fail 'git archive 실패'
    SRC="$WORK/src"; label="커밋 ${rev:0:12}"
else
    SRC="$TOP"; label='작업 트리'
fi
DEST="$WORK/site"

# ── 1. 빌드 ──
if ! JEKYLL_ENV=production bundle exec jekyll build --safe -s "$SRC" -d "$DEST" > "$WORK/build.log" 2>&1; then
    grep -v '^[[:space:]]*from ' "$WORK/build.log" | tail -n 15 >&2
    fail "Jekyll 빌드 실패 ($label)"
fi

errors=0
problem() { printf 'check-site: %s\n' "$*" >&2; errors=$((errors + 1)); }

# ── 2. 내부 파일 ──
for p in $FORBIDDEN; do
    [ -e "$DEST/$p" ] && problem "내부 파일이 출력에 있습니다: /$p"
done
leaked=$(cd "$DEST" && find . \( -name '*.md' -o -name '.*' -o -name '_*' \) ! -name . -print)
[ -n "$leaked" ] && problem "공개되면 안 되는 파일: $(printf '%s ' $leaked)"
[ -e "$SRC/.nojekyll" ] && problem '.nojekyll이 있습니다: GitHub Pages가 Jekyll을 건너뛰어 include 원문과 내부 문서(CLAUDE.md 등)가 그대로 공개됩니다. Ground Rule이 .nojekyll을 금지합니다.'

# ── 3. 기존 URL 문서와 제목 ──
while IFS='|' read -r path want; do
    [ -n "$path" ] || continue
    if [ ! -f "$DEST/$path" ]; then problem "문서가 없습니다: /$path"; continue; fi
    have=$(sed -n 's:.*<title>\(.*\)</title>.*:\1:p' "$DEST/$path" | head -n 1)
    [ "$have" = "$want" ] || problem "제목이 다릅니다: /$path → '$have' (기대: '$want')"
done <<TITLES
$EXPECTED_TITLES
TITLES

# ── 4. 처리되지 않은 Liquid ──
# {% raw %}로 일부러 내보내는 {{ 가 생기면 이 검사가 걸린다. 그때는 예외 규칙을 여기에 더한다.
# grep 종료 코드 2 이상은 오류다. grep -r는 찾은 파일을 찍으면서 2로 끝날 수도 있으므로 종료 코드를 먼저 보고, 오류를 「못 찾음」으로 여기지 않는다 (03-REVIEW IN-04).
raw=$(grep -rlF -e '{%' -e '{{' --include='*.html' "$DEST"); raw_rc=$?
if [ "$raw_rc" -gt 1 ]; then problem "점검 4번 grep이 실패했습니다 (종료 코드 ${raw_rc})"
elif [ -n "$raw" ]; then problem "Liquid가 처리되지 않은 출력: ${raw//$DEST/}"
fi

# ── 5. Tailwind 없음 (대소문자 무관, 03-REVIEW WR-02) ──
# 법적 페이지는 정적 CSS(_includes/css/legal.css)로 그린다. 런타임 스크립트가 다시 들어오면 막는다.
# Play CDN 주소만 보면 @tailwindcss/browser 스크립트나 <style type="text/tailwindcss">로 들어오는 Tailwind를 놓친다. 그래서 낱말 전체를 대소문자와 상관없이 막는다.
# 4번과 같은 이유로 grep 종료 코드 2 이상은 실패로 센다 (03-REVIEW IN-04).
tw=$(grep -rliF -e 'tailwind' --include='*.html' "$DEST"); tw_rc=$?
if [ "$tw_rc" -gt 1 ]; then problem "점검 5번 grep이 실패했습니다 (종료 코드 ${tw_rc})"
elif [ -n "$tw" ]; then problem "Tailwind가 출력에 남아 있습니다 (대소문자 무관): ${tw//$DEST/}"
fi

# ── 6. 랜딩·삭제 안내·처리방침·위치약관·이용약관에 출시 범위 밖 기능 이름 없음 ──
# 이번 마일스톤의 출시 앱에 없는 기능 이름(U10, SITE-01)이 랜딩·삭제 안내·처리방침·위치약관·이용약관에 다시 들어오면 막는다.
# 삭제 안내는 Phase 6, 처리방침은 Phase 7에서 다시 썼고 Phase 8에서 위치약관을 새로 쓰고 이용약관을 다시 써서 다섯 문서를 함께 본다. 코스북이 앱에 들어오면 이 항목을 고친다.
# 줄 단위가 아니라 낱말 단위로 센다. 「체크포인트」처럼 기능 이름이 아닌 낱말은 빼되, 같은 줄의 맨 「포인트」는 그대로 잡는다.
# 허용 낱말(「○○포인트」)의 앞부분은 U10_ALLOW_PREFIX 한 곳에만 둔다. 잡는 쪽과 빼는 쪽이 이 값을 함께 쓴다.
# 값은 구두점·공백 없는 낱말을 |로 이은 모양만 받는다. 비우거나 빈 항목(||, 앞뒤의 |)을 넣거나 . * ^ $ ( [ 같은 구두점이 들어가면
# 정규식 뜻이 바뀌어 점검이 무력해지므로 막는다. 예외를 모두 없애려면 이 항목의 grep 두 줄을 단순한 형태로 바꾼다.
U10_ALLOW_PREFIX='체크|엔드'
case "|${U10_ALLOW_PREFIX}|" in *'||'*) fail "U10_ALLOW_PREFIX 형식이 잘못되었습니다: '${U10_ALLOW_PREFIX}'" ;; esac
case "${U10_ALLOW_PREFIX//|/}" in *[[:punct:][:space:]]*) fail "U10_ALLOW_PREFIX 형식이 잘못되었습니다: '${U10_ALLOW_PREFIX}'" ;; esac
for f in index.html data-deletion/index.html privacy-policy/index.html location-terms/index.html terms/index.html; do
    # 출력이 없으면 3번 항목이 「문서가 없습니다」로 이미 셌으므로 그 파일은 건너뛴다.
    [ -f "$DEST/$f" ] || continue
    # grep 종료 코드 0은 찾음, 1은 못 찾음(정상), 2 이상은 오류다. 오류를 「못 찾음」으로 여기면 점검이 조용히 통과하므로 실패로 다룬다.
    u10_hits=$(grep -o -E "(${U10_ALLOW_PREFIX})?포인트|굿즈|코스북|배송지|전자상거래" "$DEST/$f"); u10_rc=$?
    if [ "$u10_rc" -gt 1 ]; then
        problem "점검 6번 grep이 실패했습니다 (종료 코드 ${u10_rc}, /${f}, U10_ALLOW_PREFIX='${U10_ALLOW_PREFIX}')"
    else
        u10=$(printf '%s\n' "$u10_hits" | grep -v -x -E "(${U10_ALLOW_PREFIX})포인트" | grep -c .)
        [ "${u10:-0}" -eq 0 ] || problem "출시 범위 밖 기능 이름이 있습니다: /${f} ${u10}곳 (포인트·굿즈·코스북·배송지·전자상거래, U10)"
    fi
done

# ── 본문 블록·조항을 뽑는 함수 ──
# 법적 레이아웃 출력에서 본문 블록(.rp-doc)을 찍는다: extract_doc_body <파일>. 8·9·10·11번이 쓴다.
# 본문 블록: <div class="rp-doc"> 다음 줄부터 16칸 들여쓴 </div> 한 줄 앞까지. 시작이나 끝을 찾지 못하면 awk가 1로 끝난다.
# 푸터에도 16칸 들여쓴 </div>가 있다. 본문의 끝이 없을 때 그 줄을 끝으로 보지 않도록, 먼저 카드(</article>)나 </main>이 닫히면 끝을 찾지 못한 것으로 본다.
# 함수의 종료 코드는 awk의 종료 코드다(2 이상은 awk 오류).
extract_doc_body() {
    awk '/^ *<div class="rp-doc">$/{f=1;next} f && /<\/(article|main)>/{exit} f && /^                <\/div>$/{ok=1;exit} f{print} END{exit !ok}' "$1"
}

# 법적 레이아웃 출력에서 조항 하나(<section id="…"> … </section>)를 찍는다: extract_section <파일> <조항 id>. 7·8번이 바로, 9·10번이 check_row를 거쳐 쓴다.
# 시작을 찾지 못하거나, </section> 전에 다른 조항이 시작되거나 파일이 끝나면 awk가 1로 끝난다.
# 함수의 종료 코드는 awk의 종료 코드다(2 이상은 awk 오류).
extract_section() {
    awk -v start="<section id=\"$2\">" 'f && /<section/{exit} index($0,start){f=1} f{print} f && /<\/section>/{ok=1;exit} END{exit !ok}' "$1"
}

# 조항 하나를 뽑아 필수 줄이 있는지 확인한다:
#   check_row <파일> <점검 번호> <문서 이름> <URL 경로> <조항 id> <조항 이름> <줄 머리> <줄 머리 다음 정규식> [줄을 감싼 요소, 기본 li]
# 첫 글자가 공백이면 빈 값으로 본다(로캘에 따라 다르다, 12번 참고). grep·awk 종료 코드 2 이상은 「못 찾음」이 아니라 실패로 센다. 메시지에는 줄 머리만 적고 값은 적지 않는다.
check_row() {
    local sec rc
    sec=$(extract_section "$1" "$5"); rc=$?
    if [ "$rc" -gt 1 ]; then problem "점검 ${2}번 awk가 실패했습니다 (종료 코드 ${rc}, #${5})"; return
    elif [ "$rc" -eq 1 ]; then problem "${3} ${6}(#${5})의 시작이나 끝을 찾지 못해 「${7}」 줄을 확인할 수 없습니다: ${4}"; return
    fi
    printf '%s\n' "$sec" | grep -qE "^[[:space:]]*<${9:-li}>${7}${8}"; rc=$?
    if [ "$rc" -gt 1 ]; then problem "점검 ${2}번 grep이 실패했습니다 (종료 코드 ${rc}, #${5})"
    elif [ "$rc" -eq 1 ]; then problem "${3} ${6}(#${5})에 「${7}」 줄이 없거나 값이 비어 있습니다: ${4}"
    fi
}

# ── 7. 지원 페이지 문의 구간의 연락처 (이메일 게이트, Phase 5 D-04, 05-REVIEW WR-01) ──
# 게이트 전에는 /support/ 문서가 없으므로 이 항목은 그냥 지나간다. 지원 페이지가 없으면 3번이 실패로 센다.
# 보류 묶음의 커밋이 main에 섞이면(연락처 없는 지원 페이지) 여기서 푸시가 멈춘다.
# 공유 푸터에도 mailto가 있다. 파일 전체를 보면 문의 구간의 연락처가 빠져도 푸터 때문에 거짓 통과하므로 문의 조항(#contact)만 뽑아서 본다.
# 앵커(#contact)가 있는지는 13번이 본다. grep·awk 종료 코드 2 이상은 「못 찾음」이 아니라 실패로 센다.
sp="$DEST/support/index.html"
if [ -f "$sp" ]; then
    sp_sec=$(extract_section "$sp" contact); sp_rc=$?
    if [ "$sp_rc" -gt 1 ]; then problem "점검 7번 awk가 실패했습니다 (종료 코드 ${sp_rc}, #contact)"
    elif [ "$sp_rc" -eq 1 ]; then problem '지원 페이지 문의(#contact)의 시작이나 끝을 찾지 못해 연락처(mailto)를 확인할 수 없습니다: /support/'
    else
        printf '%s\n' "$sp_sec" | grep -qE '<a href="mailto:[^[:space:]"]'; sp_rc=$?
        if [ "$sp_rc" -gt 1 ]; then problem "점검 7번 grep이 실패했습니다 (종료 코드 ${sp_rc}, #contact)"
        elif [ "$sp_rc" -eq 1 ]; then problem '지원 페이지 문의(#contact)에 연락처(mailto)가 없습니다: 이메일 게이트 전의 /support/는 배포하지 않습니다 (D-04)'
        fi
    fi
fi

# ── 8. 삭제 안내 (요청 방법의 요청 경로·본문의 개발자 이름, 검색 제외·임시 표시 없음, Phase 6, 06-REVIEW WR-01·WR-02) ──
# 공유 푸터와 본문 끝의 문의처 조항에도 mailto가 있다. 그 링크로 거짓 통과하지 않게 요청 경로는 요청 방법 조항(#request)만 뽑아서 본다.
# 개발자 이름 소개 문단은 section 밖 최상위 <p>라서 조항으로는 닿지 않는다. 본문 블록(.rp-doc)을 extract_doc_body로 뽑아서 보고, 본문의 시작이나 끝을 찾지 못하면 실패로 센다.
# 지원 이메일이나 개발자 이름 값을 지우면 요청 경로와 소개 문단이 함께 사라지므로 여기서 푸시가 멈춘다.
# 6·7번과 같은 이유로 grep·awk 종료 코드 2 이상은 「못 찾음」이 아니라 실패로 센다.
dd="$DEST/data-deletion/index.html"
if [ -f "$dd" ]; then
    dd_sec=$(extract_section "$dd" request); dd_rc=$?
    if [ "$dd_rc" -gt 1 ]; then problem "점검 8번 awk가 실패했습니다 (종료 코드 ${dd_rc}, #request)"
    elif [ "$dd_rc" -eq 1 ]; then problem '삭제 안내 요청 방법(#request)의 시작이나 끝을 찾지 못해 지원 이메일 경로(mailto)를 확인할 수 없습니다: /data-deletion/'
    else
        printf '%s\n' "$dd_sec" | grep -qE '<a href="mailto:[^[:space:]"]'; dd_rc=$?
        if [ "$dd_rc" -gt 1 ]; then problem "점검 8번 grep이 실패했습니다 (종료 코드 ${dd_rc}, #request)"
        elif [ "$dd_rc" -eq 1 ]; then problem '삭제 안내 요청 방법(#request)에 지원 이메일 경로(mailto)가 없습니다: /data-deletion/ (D-20)'
        fi
    fi
    dd_body=$(extract_doc_body "$dd"); dd_rc=$?
    if [ "$dd_rc" -gt 1 ]; then problem "점검 8번 awk가 실패했습니다 (종료 코드 ${dd_rc}, 본문)"
    elif [ "$dd_rc" -eq 1 ]; then problem '삭제 안내 본문(.rp-doc)의 시작이나 끝을 찾지 못해 개발자 이름 소개 문단을 확인할 수 없습니다: /data-deletion/'
    else
        printf '%s\n' "$dd_body" | grep -qF '러닝펜슬(개발자 '; dd_rc=$?
        if [ "$dd_rc" -gt 1 ]; then problem "점검 8번 grep이 실패했습니다 (종료 코드 ${dd_rc}, 소개 문단)"
        elif [ "$dd_rc" -eq 1 ]; then problem '삭제 안내 본문에 개발자 이름 소개 문단이 없습니다: /data-deletion/ (D-18)'
        fi
    fi
    grep -qF 'name="robots"' "$dd"; dd_rc=$?
    if [ "$dd_rc" -gt 1 ]; then problem "점검 8번 grep이 실패했습니다 (종료 코드 ${dd_rc})"
    elif [ "$dd_rc" -eq 0 ]; then problem '삭제 안내에 검색 제외(noindex)가 남아 있습니다: /data-deletion/ (U14)'
    fi
    grep -qF '임시 게시본' "$dd"; dd_rc=$?
    if [ "$dd_rc" -gt 1 ]; then problem "점검 8번 grep이 실패했습니다 (종료 코드 ${dd_rc})"
    elif [ "$dd_rc" -eq 0 ]; then problem '삭제 안내에 임시 표시가 남아 있습니다: /data-deletion/ (U14)'
    fi
fi

# ── 9. 처리방침 (책임자 조항의 책임자·이메일 줄, 본문 블록, 검색 제외·임시 표시 없음, Phase 7, 07-REVIEW WR-01·WR-02) ──
# 공유 푸터와 다른 조항(#rights 등)에도 mailto가 있다. 그 줄로 거짓 통과하지 않게 본문 전체가 아니라 보호책임자 조항(#officer)과 개인위치정보 조항(#location)을 하나씩 뽑아 책임자 줄과 이메일 줄을 본다(PRIV-07, D-03, D-30, BIZ-06).
# 대표자(representative) 값을 지우면 책임자 줄이, 지원 이메일(support_email) 값을 지우면 이메일 줄이 사라지므로 여기서 푸시가 멈춘다.
# 「회사」를 정의한 소개 문단은 section 밖 최상위 <p>라서 조항으로는 닿지 않는다. 본문 블록(.rp-doc)을 extract_doc_body로 뽑아서 보고(07-REVIEW WR-05), 본문의 시작이나 끝을 찾지 못하면 실패로 센다.
# 소개 문단은 상호(trade_name) 값이 있을 때만 그리므로 그 값을 지우면 소개 문단이 사라지고 여기서 푸시가 멈춘다.
# 6·7·8번과 같은 이유로 grep·awk 종료 코드 2 이상은 「못 찾음」이 아니라 실패로 센다. 메시지에는 줄 머리만 적고 값은 적지 않는다.
pp="$DEST/privacy-policy/index.html"
if [ -f "$pp" ]; then
    check_row "$pp" 9 처리방침 /privacy-policy/ officer '보호책임자 조항' '개인정보 보호책임자: ' '[^[:space:]<(]'
    check_row "$pp" 9 처리방침 /privacy-policy/ officer '보호책임자 조항' '이메일: ' '<a href="mailto:[^[:space:]"]'
    check_row "$pp" 9 처리방침 /privacy-policy/ location '개인위치정보 조항' '위치정보관리책임자: ' '[^[:space:]<(]'
    check_row "$pp" 9 처리방침 /privacy-policy/ location '개인위치정보 조항' '이메일: ' '<a href="mailto:[^[:space:]"]'
    pp_body=$(extract_doc_body "$pp"); pp_rc=$?
    if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 awk가 실패했습니다 (종료 코드 ${pp_rc}, 본문)"
    elif [ "$pp_rc" -eq 1 ]; then problem '처리방침 본문(.rp-doc)의 시작이나 끝을 찾지 못해 「(이하 "회사")」 소개 문단을 확인할 수 없습니다: /privacy-policy/'
    else
        printf '%s\n' "$pp_body" | grep -qF '(이하 "회사")'; pp_rc=$?
        if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 grep이 실패했습니다 (종료 코드 ${pp_rc}, 소개 문단)"
        elif [ "$pp_rc" -eq 1 ]; then problem '처리방침 본문에 「(이하 "회사")」 소개 문단이 없습니다: /privacy-policy/'
        fi
    fi
    grep -qF 'name="robots"' "$pp"; pp_rc=$?
    if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 grep이 실패했습니다 (종료 코드 ${pp_rc})"
    elif [ "$pp_rc" -eq 0 ]; then problem '처리방침에 검색 제외(noindex)가 남아 있습니다: /privacy-policy/ (U14)'
    fi
    grep -qF '임시 게시본' "$pp"; pp_rc=$?
    if [ "$pp_rc" -gt 1 ]; then problem "점검 9번 grep이 실패했습니다 (종료 코드 ${pp_rc})"
    elif [ "$pp_rc" -eq 0 ]; then problem '처리방침에 임시 표시가 남아 있습니다: /privacy-policy/ (U14)'
    fi
fi

# ── 10. 위치약관 (사업자 정보·책임자 줄, 검색 제외·임시 표시 없음, Phase 8) ──
# 책임자 조항(#manager)과 공유 푸터에도 이메일과 사업자 값이 있다. 그 줄로 통과하지 않게 본문 전체가 아니라 조항 하나씩만 뽑아서 본다.
# 상호·주소·지원 이메일·대표자 값을 지우면 그 줄이 사라지므로 여기서 푸시가 멈춘다. 전화(phone)는 필수가 아니다 (D-51).
# 출력의 첫 글자가 공백이면 여기서도 막지만 로캘에 따라 다르다(LC_ALL=C에서는 전각 공백·줄바꿈 없는 공백을 놓치고, 폭 없는 공백은 늘 놓친다). 글자나 숫자가 없는 값은 12번이 원본 값으로 막는다.
# 8·9번과 같은 이유로 grep·awk 종료 코드 2 이상은 「못 찾음」이 아니라 실패로 센다. 메시지에는 줄 머리만 적고 값은 적지 않는다.
lt="$DEST/location-terms/index.html"
# 위치약관 조항 하나의 필수 줄을 확인하는 감싸개: check_lt_row <조항 id> <조항 이름> <줄 머리> <줄 머리 다음 정규식> [줄을 감싼 요소, 기본 li]. 본체는 check_row(함수 구획)다.
check_lt_row() {
    check_row "$lt" 10 위치약관 /location-terms/ "$@"
}
if [ -f "$lt" ]; then
    check_lt_row operator '사업자 정보 조항' '상호: ' '[^[:space:]<]'
    check_lt_row operator '사업자 정보 조항' '주소: ' '[^[:space:]<]'
    check_lt_row operator '사업자 정보 조항' '이메일: ' '<a href="mailto:[^[:space:]"]'
    check_lt_row manager '책임자 조항' '위치정보관리책임자: ' '[^[:space:]<(]'
    check_lt_row manager '책임자 조항' '이메일: ' '<a href="mailto:[^[:space:]"]'
    check_lt_row rights '권리 조항' '지원 이메일: ' '<a href="mailto:[^[:space:]"]' p
    # 「회사」를 정의한 소개 문단은 section 밖 최상위 <p>라서 check_lt_row로는 닿지 않는다. 본문 블록에서 찾는다.
    lt_body=$(extract_doc_body "$lt"); lt_rc=$?
    if [ "$lt_rc" -gt 1 ]; then problem "점검 10번 awk가 실패했습니다 (종료 코드 ${lt_rc}, 본문)"
    elif [ "$lt_rc" -eq 1 ]; then problem '위치약관 본문(.rp-doc)의 시작이나 끝을 찾지 못해 「(이하 "회사")」 소개 문단을 확인할 수 없습니다: /location-terms/'
    else
        printf '%s\n' "$lt_body" | grep -qF '(이하 "회사")'; lt_rc=$?
        if [ "$lt_rc" -gt 1 ]; then problem "점검 10번 grep이 실패했습니다 (종료 코드 ${lt_rc}, 소개 문단)"
        elif [ "$lt_rc" -eq 1 ]; then problem '위치약관 본문에 「(이하 "회사")」 소개 문단이 없습니다: /location-terms/'
        fi
    fi
    grep -qF 'name="robots"' "$lt"; lt_rc=$?
    if [ "$lt_rc" -gt 1 ]; then problem "점검 10번 grep이 실패했습니다 (종료 코드 ${lt_rc})"
    elif [ "$lt_rc" -eq 0 ]; then problem '위치약관에 검색 제외(noindex)가 있습니다: /location-terms/ (U14)'
    fi
    grep -qF '임시 게시본' "$lt"; lt_rc=$?
    if [ "$lt_rc" -gt 1 ]; then problem "점검 10번 grep이 실패했습니다 (종료 코드 ${lt_rc})"
    elif [ "$lt_rc" -eq 0 ]; then problem '위치약관에 임시 표시가 있습니다: /location-terms/ (U14)'
    fi
fi

# ── 11. 이용약관 (본문의 위치약관 링크·지원 이메일, 검색 제외·임시 표시 없음, Phase 8) ──
# 공유 푸터에도 위치약관 링크와 mailto가 있다. 푸터의 링크로 통과하지 않게 두 링크는 본문 블록(.rp-doc, _layouts/legal.html)에서만 찾는다.
# 지원 이메일(support_email) 값을 지우면 본문의 연락처가 사라지므로 여기서 푸시가 멈춘다.
# 출력의 첫 글자가 공백이면 여기서도 막지만 로캘에 따라 다르다(LC_ALL=C에서는 전각 공백·줄바꿈 없는 공백을 놓치고, 폭 없는 공백은 늘 놓친다). 글자나 숫자가 없는 값은 12번이 원본 값으로 막는다.
# 10번과 같은 이유로 grep·awk 종료 코드 2 이상은 「못 찾음」이 아니라 실패로 센다. 메시지에 값은 적지 않는다.
tm="$DEST/terms/index.html"
if [ -f "$tm" ]; then
    grep -qF 'name="robots"' "$tm"; tm_rc=$?
    if [ "$tm_rc" -gt 1 ]; then problem "점검 11번 grep이 실패했습니다 (종료 코드 ${tm_rc}, 검색 제외)"
    elif [ "$tm_rc" -eq 0 ]; then problem '이용약관에 검색 제외(noindex)가 남아 있습니다: /terms/'
    fi
    grep -qF '임시 게시본' "$tm"; tm_rc=$?
    if [ "$tm_rc" -gt 1 ]; then problem "점검 11번 grep이 실패했습니다 (종료 코드 ${tm_rc}, 임시 표시)"
    elif [ "$tm_rc" -eq 0 ]; then problem '이용약관에 임시 표시가 남아 있습니다: /terms/'
    fi
    # 본문 블록은 extract_doc_body(7번 앞 함수 구획)로 뽑는다. 시작이나 끝을 찾지 못하면 1로 끝난다.
    tm_body=$(extract_doc_body "$tm"); tm_rc=$?
    if [ "$tm_rc" -gt 1 ]; then problem "점검 11번 awk가 실패했습니다 (종료 코드 ${tm_rc})"
    elif [ "$tm_rc" -eq 1 ]; then problem '이용약관 본문(.rp-doc)의 시작이나 끝을 찾지 못해 위치약관 링크와 지원 이메일을 확인할 수 없습니다: /terms/'
    else
        printf '%s\n' "$tm_body" | grep -qF '(이하 "회사")'; tm_rc=$?
        if [ "$tm_rc" -gt 1 ]; then problem "점검 11번 grep이 실패했습니다 (종료 코드 ${tm_rc}, 소개 문단)"
        elif [ "$tm_rc" -eq 1 ]; then problem '이용약관 본문에 「(이하 "회사")」 소개 문단이 없습니다: /terms/'
        fi
        # 위치약관의 특정 조항으로 가는 링크(/location-terms/#service 등)도 받는다. 앵커가 있는지는 13번이 고정 앵커로 본다.
        printf '%s\n' "$tm_body" | grep -qE '<a href="/location-terms/(#[a-z0-9-]+)?"'; tm_rc=$?
        if [ "$tm_rc" -gt 1 ]; then problem "점검 11번 grep이 실패했습니다 (종료 코드 ${tm_rc}, 위치약관 링크)"
        elif [ "$tm_rc" -eq 1 ]; then problem '이용약관 본문에 위치약관 링크가 없습니다: /terms/'
        fi
        printf '%s\n' "$tm_body" | grep -qE '<a href="mailto:[^[:space:]"]'; tm_rc=$?
        if [ "$tm_rc" -gt 1 ]; then problem "점검 11번 grep이 실패했습니다 (종료 코드 ${tm_rc}, 지원 이메일)"
        elif [ "$tm_rc" -eq 1 ]; then problem '이용약관 본문에 지원 이메일(mailto)이 없습니다: /terms/'
        fi
    fi
fi

# ── 12. 사실값 글자·자리표시 (_data/company.yml 원본 값, 로캘과 무관, 08-REVIEW WR-01·05-REVIEW IN-04) ──
# 출력의 첫 글자를 보는 10·11번은 로캘에 따라 전각 공백(U+3000)·줄바꿈 없는 공백(U+00A0)을 놓치고 폭 없는 공백(U+200B)은 늘 놓친다.
# 그래서 원본 값을 UTF-8로 읽어, 빈 문자열이 아니면서 글자나 숫자([[:alnum:]])가 하나도 없는 키를 찾는다.
# 같은 ruby 한 번으로 자리표시 낱말(추후·기재·예시·TBD·TODO·placeholder·lorem·example, 대소문자 무관)이 든 키도 찾는다. 「추후 기재」 같은 자리표시 값을 쓰지 않는다는 규칙을 막는다.
# LC_ALL=C에서는 ruby -e 원본이 US-ASCII로 읽혀 한국어 글자를 그대로 쓰면 오류가 나므로, 한국어 낱말은 \u escape로 쓴다.
# ruby는 「blank 키」나 「placeholder 키」처럼 ASCII 표시와 키 이름만 찍고 값은 찍지 않는다. 메시지에도 낱말 목록과 값을 넣지 않는다.
# 빈 값("")은 render-if-present로 행째 숨기므로 여기서 보지 않는다. 빠지면 안 되는 줄은 지금처럼 10·11번이 본다.
# 출력이 아니라 원본만 보므로 3번이 문서를 찾지 못해도 이 항목은 늘 돈다.
facts=$(ruby -ryaml -e 'd = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")); ph = /\u{CD94}\u{D6C4}|\u{AE30}\u{C7AC}|\u{C608}\u{C2DC}|TBD|TODO|placeholder|lorem|example/i; d.each { |k, v| s = v.to_s; next if s == ""; puts "blank #{k}" if s !~ /[[:alnum:]]/; puts "placeholder #{k}" if s =~ ph }' "$SRC/_data/company.yml"); facts_rc=$?
if [ "$facts_rc" -ne 0 ]; then
    problem "점검 12번 ruby가 실패했습니다 (종료 코드 ${facts_rc})"
else
    blank=$(printf '%s\n' "$facts" | sed -n 's/^blank //p')
    placeholder=$(printf '%s\n' "$facts" | sed -n 's/^placeholder //p')
    [ -z "$blank" ] || problem "글자가 없는 사실값이 있습니다 (_data/company.yml): $(printf '%s' "$blank" | tr '\n' ' ')"
    [ -z "$placeholder" ] || problem "자리표시로 보이는 사실값이 있습니다 (_data/company.yml): $(printf '%s' "$placeholder" | tr '\n' ' ')"
fi

# ── 13. 고정 앵커 62개 (콘솔·영문판·앱이 씀, D-22·Phase 5 D-13·Phase 8 D-62·D-63) ──
# 게시한 뒤 바꾸지 않기로 한 앵커가 출력의 <section id="…">로 있는지 본다. 목차·본문의 링크가 함께 바뀌어도 바깥(콘솔·앱·영문판)의 링크는 끊기므로 막는다.
# 문서가 없으면 3번이 이미 셌으므로 건너뛴다. 6번과 같은 이유로 grep 종료 코드 2 이상은 「못 찾음」이 아니라 실패로 센다.
# 앵커를 더하거나(새 조항) 문서를 더하면 여기 목록도 고친다.
check_anchors() {
    local f="$1" a rc; shift
    [ -f "$DEST/$f" ] || return
    for a in "$@"; do
        grep -qF "<section id=\"${a}\">" "$DEST/$f"; rc=$?
        if [ "$rc" -gt 1 ]; then problem "점검 13번 grep이 실패했습니다 (종료 코드 ${rc}, /${f%index.html})"
        elif [ "$rc" -eq 1 ]; then problem "고정 앵커가 없습니다: /${f%index.html}#${a}"
        fi
    done
}
check_anchors terms/index.html contents purpose definitions changes service account withdrawal courses user-duties reports map-data location privacy safety service-changes disclaimer governing-law history
check_anchors location-terms/index.html contents purpose changes service fees retention records third-party rights children manager damages disclaimer disputes operator history
check_anchors privacy-policy/index.html contents purpose items providers children retention destruction third-party processors transfer location security auto-collection rights officer remedies history
check_anchors data-deletion/index.html request location google apple facebook kakao naver line
check_anchors support/index.html contact report faq

# ── 14. 보관본 검색 제외 (Phase 7 D-17) ──
# 보관본은 현행본을 바탕으로 만들고 현행본에는 검색 제외가 없으므로, 보관할 때 빠뜨리지 않게 막는다. 맞는 파일이 없는 패턴은 건너뛴다.
# 영문판 보관본(/en/…/<시행일>/)이 생기면 그 패턴도 여기에 더한다.
for f in "$DEST"/privacy-policy/20*/index.html "$DEST"/terms/20*/index.html "$DEST"/location-terms/20*/index.html; do
    [ -f "$f" ] || continue
    ar_path=${f#"$DEST"}; ar_path=${ar_path%index.html}
    grep -qF 'name="robots" content="noindex"' "$f"; ar_rc=$?
    if [ "$ar_rc" -gt 1 ]; then problem "점검 14번 grep이 실패했습니다 (종료 코드 ${ar_rc}, ${ar_path})"
    elif [ "$ar_rc" -eq 1 ]; then problem "보관본에 검색 제외(noindex)가 없습니다: ${ar_path}"
    fi
done

# ── 15. 영문 이름 (Phase 9 D-12) ──
# ① 출력의 모든 HTML 페이지에서 헤더 홈 링크(<a class="rp-brand" 줄부터 처음 나오는 </a> 줄까지)의 화면 글자에 대소문자 그대로의 RunningPencil이 있는지 본다.
#    접근 이름(aria-label)에도 RunningPencil이 있으므로(D-13) 속성만으로 통과하지 않게, 태그를 걷어낸 글자로 본다.
#    화면 글자를 보기 전에 홈 링크 블록 안에 HTML 주석(<!--)이 있는지 본다. 태그를 걷어내는 sed는 주석을 지우지 못해(<!--부터 첫 >까지만 지움) 주석으로 감싼 영문 줄이 화면 글자와 span 꼴 확인을 모두 통과하기 때문이다. 주석이 있으면 화면 글자와 span 꼴은 보지 않으므로 페이지마다 한 건만 센다 (09-REVIEW WR-02).
#    화면 글자가 있으면 영문 줄이 속성·클래스를 더하지 않은 <span class="rp-brand-en">RunningPencil</span> 꼴인지도 본다. hidden 속성, 인라인 style, 덧붙인 클래스(sr-only 등)를 막는다.
#    화면 글자가 없을 때는 이 꼴을 보지 않으므로 페이지마다 한 건만 센다 (09-REVIEW WR-01).
#    선택자에 rp-brand가 든 규칙의 선언 블록 안 숨김 선언 넷(display: none, visibility: hidden, font-size: 0, opacity: 0)도 막는다. 대소문자를 가리지 않고(grep -i) 찾는다. 0은 단위 없이 쓰거나 px·em·rem·%를 붙인 것과 소수 꼴(0.0, .0)을 보고, 0 뒤에 ;·}·공백·!·줄 끝이 오면 잡는다. 0.75em·0.5·letter-spacing: 0은 걸리지 않는다 (09-REVIEW IN-05).
#    「공통」은 규칙 하나를 한 줄에 쓰므로 줄 단위로 보되, 선언 블록({…}) 하나 안에서만 찾으므로 같은 줄의 다른 규칙(860px 미디어 줄의 메뉴 숨김)은 잡지 않는다.
#    잡지 못하는 것: rp-brand가 없는 선택자의 규칙, .rp-brand-text나 홈 링크 자체의 속성·인라인 style, <a class="rp-brand" 줄 앞 줄에서 시작해 링크 전체를 감싸는 주석, clip, px·em·rem·% 밖의 단위를 붙인 0(0pt·0vw 등).
#    푸터 로고 묶음의 영문 줄은 보지 않는다(요구 NAME-01은 헤더로 채워짐, 09-REVIEW IN-03).
# ② _data/company.yml의 legal_name_en 값이 있으면 모든 페이지 푸터 사업자 줄(<div class="rp-foot-legal"> 줄부터 처음 나오는 </div> 줄까지)에서 상호 span 끝까지 묶은 「(값)</span>」을 찾는다.
#    그래서 상호 뒤 괄호가 빠지고 블록의 다른 줄에 같은 글자가 있어도 통과하지 않는다 (09-REVIEW IN-04).
#    값은 실행할 때 원본에서 읽어 Liquid escape와 같은 CGI.escapeHTML로 바꾼 뒤 셸 변수에만 담아 비교하고, 화면에 찍지 않는다. ruby 원본에는 한국어를 쓰지 않는다(12번 주석의 이유).
#    ruby는 cgi/escape만 부른다(Ruby 4.0에서 cgi 라이브러리가 빠짐, 09-REVIEW IN-01).
#    키가 없거나 빈 값이면 ②를 건너뛴다. 새 키의 빈 글자·자리표시는 12번이 이미 본다.
#    영문 법인명은 상호 <span> 안에서만 그리므로, 상호를 비우고 영문 법인명만 남기면 ②가 푸시를 멈춘다. 그때 다시 정한다(Phase 9 재량 「상호 없이 영문 법인명만 있을 때」).
# 페이지마다 같은 종류의 실패는 한 건만 센다. grep·awk 종료 코드 2 이상, find·ruby의 0이 아닌 종료 코드는 「못 찾음」이 아니라 실패로 센다.
EN_HIDE='rp-brand[^{}]*[{][^{}]*(display: *none|visibility: *hidden|font-size: *0+(\.0*)?(px|em|rem|%)?([;} !]|$)|opacity: *0*\.?0+%?([;} !]|$))'
EN_SPAN='<span class="rp-brand-en">RunningPencil</span>'
en_legal=$(ruby -rcgi/escape -ryaml -e 'd = YAML.safe_load(File.read(ARGV[0], encoding: "UTF-8")) || {}; v = d["legal_name_en"].to_s; print CGI.escapeHTML(v) unless v.empty?' "$SRC/_data/company.yml"); en_rc=$?
if [ "$en_rc" -ne 0 ]; then problem "점검 15번 ruby가 실패했습니다 (종료 코드 ${en_rc})"; en_legal=''; fi
find "$DEST" -type f -name '*.html' > "$WORK/en-found"; en_rc=$?
if [ "$en_rc" -ne 0 ]; then
    problem "점검 15번 find가 실패했습니다 (종료 코드 ${en_rc})"
else
    LC_ALL=C sort "$WORK/en-found" > "$WORK/en-pages"
    [ -s "$WORK/en-pages" ] || problem '점검 15번: 출력에 HTML 페이지가 없습니다'
    while IFS= read -r f; do
        en_path=${f#"$DEST"}
        en_a=$(awk 'index($0, "<a class=\"rp-brand\""){f=1} f{print} f && index($0, "</a>"){ok=1;exit} END{exit !ok}' "$f"); en_rc=$?
        if [ "$en_rc" -gt 1 ]; then problem "점검 15번 awk가 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
        elif [ "$en_rc" -eq 1 ]; then problem "헤더 홈 링크(.rp-brand)를 찾지 못했습니다: ${en_path}"
        else
            printf '%s\n' "$en_a" | grep -qF '<!--'; en_rc=$?
            if [ "$en_rc" -gt 1 ]; then problem "점검 15번 grep이 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
            elif [ "$en_rc" -eq 0 ]; then problem "헤더 홈 링크(.rp-brand) 안에 HTML 주석이 있습니다: ${en_path}"
            else
                printf '%s\n' "$en_a" | sed 's/<[^>]*>//g' | grep -qF RunningPencil; en_rc=$?
                if [ "$en_rc" -gt 1 ]; then problem "점검 15번 grep이 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
                elif [ "$en_rc" -eq 1 ]; then problem "헤더 홈 링크(.rp-brand)에 화면 글자 RunningPencil이 없습니다: ${en_path}"
                else
                    printf '%s\n' "$en_a" | grep -qF "$EN_SPAN"; en_rc=$?
                    if [ "$en_rc" -gt 1 ]; then problem "점검 15번 grep이 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
                    elif [ "$en_rc" -eq 1 ]; then problem "헤더 홈 링크(.rp-brand)의 영문 줄이 정해진 꼴(<span class=\"rp-brand-en\">RunningPencil</span>, 속성·클래스 없음)이 아닙니다: ${en_path}"
                    fi
                fi
            fi
        fi
        grep -qiE "$EN_HIDE" "$f"; en_rc=$?
        if [ "$en_rc" -gt 1 ]; then problem "점검 15번 grep이 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
        elif [ "$en_rc" -eq 0 ]; then problem "헤더 홈 링크(.rp-brand)를 숨기는 규칙이 있습니다: ${en_path}"
        fi
        [ -n "$en_legal" ] || continue
        en_l=$(awk 'index($0, "<div class=\"rp-foot-legal\">"){f=1} f{print} f && index($0, "</div>"){ok=1;exit} END{exit !ok}' "$f"); en_rc=$?
        if [ "$en_rc" -gt 1 ]; then problem "점검 15번 awk가 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
        elif [ "$en_rc" -eq 1 ]; then problem "푸터 사업자 줄(.rp-foot-legal)을 찾지 못했습니다: ${en_path}"
        else
            printf '%s\n' "$en_l" | grep -qF -- "(${en_legal})</span>"; en_rc=$?
            if [ "$en_rc" -gt 1 ]; then problem "점검 15번 grep이 실패했습니다 (종료 코드 ${en_rc}, ${en_path})"
            elif [ "$en_rc" -eq 1 ]; then problem "푸터 사업자 줄(.rp-foot-legal)에 legal_name_en 값이 없습니다: ${en_path}"
            fi
        fi
    done < "$WORK/en-pages"
fi

[ "$errors" -eq 0 ] || fail "${errors}건 (${label})"
printf 'check-site: 통과 (%s, %s)\n' "$label" "$got"
