#!/usr/bin/env bash
# 261130-ot8 검증. 「법적 문서 개정 때 현행본 보관」 규칙 대상을 처리방침·이용약관·위치기반서비스 이용약관과 그 영문판으로 좁힌 결과를 본다.
# 쓰는 법 (작업 디렉터리 = 저장소 루트): bash <이 파일> pre|t1|t2|t3 [커밋]
#   pre  편집 전 조건 (네 파일이 기준 커밋과 같음, 스테이징 없음, 교체표 옛 줄이 정해진 줄에 하나씩, 생성기가 지금 파일을 바꾸지 않음)
#   t1   두 CLAUDE.md 글머리, CONVENTIONS 절, .claude/CLAUDE.md 생성 구간 (편집·재생성 뒤 계속 참)
#   t2   PROJECT.md 두 행 (편집 뒤 계속 참)
#   msg  커밋 전에 메시지 파일이 계획의 블록 M과 같은지 본다: bash <이 파일> msg <메시지 파일>
#   t3   커밋 뒤에만 참: t1·t2 + 커밋 파일 네 개, 커밋 내용, 메시지, 공개 금지 글자, 사이트 파일 없음, 생성기 재실행 diff 0, 푸시 안 함. 커밋을 주지 않으면 HEAD
# 읽기 전용이다. 저장소 파일을 고치지 않는다(생성기는 임시 사본에만 쓴다). 실패가 하나라도 있으면 종료 코드 1.
set -u

BASE=9e4ea0c84fc5          # 계획 시점 HEAD (편집 전 기준)
QD=.planning/quick/261130-ot8-archive-rule-scope/
Q="${QD}261130-ot8-PLAN.md"
GSD="${HOME}/.claude/gsd-core/bin/gsd-tools.cjs"
FILES=(CLAUDE.md .claude/CLAUDE.md .planning/codebase/CONVENTIONS.md .planning/PROJECT.md)

fails=0
ok()  { printf 'OK %s\n' "$*"; }
bad() { printf 'FAIL %s\n' "$*"; fails=$((fails + 1)); }

mode="${1:-}"
case "${mode}" in
    pre|t1|t2|t3|msg) ;;
    *) printf 'usage: bash %s pre|t1|t2|t3 [커밋] | msg <메시지 파일>\n' "$0" >&2; exit 2 ;;
esac

[ -f "${Q}" ] || { printf 'FAIL 계획 파일이 없습니다: %s (저장소 루트에서 실행)\n' "${Q}" >&2; exit 2; }
git rev-parse --verify --quiet "${BASE}^{commit}" >/dev/null || { printf 'FAIL 기준 커밋이 없습니다: %s\n' "${BASE}" >&2; exit 2; }

# gen_probe <이름> <내용 파일>: 내용 파일을 임시 폴더의 CLAUDE.md로 복사해 생성기를 돌리고, 바이트가 그대로인지 본다
# (생성기는 출력 파일 확장자를 본다. 확장자 없는 임시 파일에 쓰면 빈 줄을 지워 거짓 실패가 나므로 이름을 CLAUDE.md로 둔다)
gen_probe() {
    local name="$1" src="$2" tdir
    tdir=$(mktemp -d "${TMPDIR:-/tmp}/ot8-gen.XXXXXX") || { bad "${name}: mktemp 실패"; return; }
    cp "${src}" "${tdir}/CLAUDE.md"
    if node "${GSD}" generate-claude-md --output "${tdir}/CLAUDE.md" >/dev/null 2>&1; then
        if cmp -s "${src}" "${tdir}/CLAUDE.md"; then
            ok "${name}: 생성기 재실행 diff 0"
        else
            bad "${name}: 생성기를 다시 돌리면 바뀜"
            diff "${src}" "${tdir}/CLAUDE.md" | head -n 20
        fi
    else
        bad "${name}: generate-claude-md 실행 실패"
    fi
    rm -rf "${tdir}"
}

# py <모드> [커밋]: 파일 내용 검사(교체표 기대 파일 비교 등)를 python으로 한다
py() {
    python3 -I - "$1" "${BASE}" "${Q}" "${2:-}" <<'PY'
import re, subprocess, sys

mode, BASE, Q, S = sys.argv[1:5]
R, C, V, P = 'CLAUDE.md', '.claude/CLAUDE.md', '.planning/codebase/CONVENTIONS.md', '.planning/PROJECT.md'
FOUR = [R, C, V, P]
fails = 0
def ok(m): print('OK ' + m)
def no(m):
    global fails
    fails += 1
    print('FAIL ' + m)
def chk(cond, m): (ok if cond else no)(m)
def git(*a): return subprocess.run(['git', *a], capture_output=True, text=True)
def show(rev, f):
    r = git('show', rev + ':' + f)
    return r.stdout if r.returncode == 0 else None
def wt(f):
    with open(f, encoding='utf-8') as h: return h.read()

# ── 교체표 파싱: 「#### Rn.」/「#### M.」 머리, 「옛 줄:」「새 줄:」「메시지:」 라벨, ```text 블록 ──
blocks, cur, lab, cap = {}, None, None, None
for ln in wt(Q).split('\n'):
    if cap is not None:
        if ln == '```':
            blocks.setdefault(cur, {})[lab] = cap
            cap = None
        else:
            cap.append(ln)
        continue
    m = re.match(r'^#### (R\d+g?|M)\. ', ln)
    if m:
        cur, lab = m.group(1), None
        continue
    if ln in ('옛 줄:', '새 줄:', '메시지:'):
        lab = ln
        continue
    if ln == '```text' and cur and lab:
        cap = []

# 기준 커밋에서 옛 줄(여러 줄이면 첫 줄)이 있는 줄 번호 (1부터)
# R2g는 손으로 적용하지 않는다. 생성기가 .claude/CLAUDE.md conventions 구간에 만드는 결과(제목 아래 빈 줄이 빠짐)를 적은 것이다.
TARGETS = {'R1': {R: 31, C: 27}, 'R2': {V: 105}, 'R2g': {C: 200}, 'R3': {V: 109, C: 205}, 'R4': {P: 129}, 'R5': {P: 134}}
APPLY = {R: ['R1'], C: ['R1', 'R2g', 'R3'], V: ['R2', 'R3'], P: ['R4', 'R5']}
SHAPE = {'R1': (1, 1), 'R2': (1, 2), 'R2g': (2, 2), 'R3': (1, 1), 'R4': (1, 1), 'R5': (1, 1)}

def table_ok():
    good = True
    for rid, (no_old, no_new) in SHAPE.items():
        b = blocks.get(rid, {})
        if len(b.get('옛 줄:', [])) != no_old or len(b.get('새 줄:', [])) != no_new:
            good = False
    if good:
        # R2g 새 줄은 R2 새 줄과 같고, R2g 옛 줄은 빈 줄 + R2 옛 줄이어야 한다
        good = blocks['R2g']['새 줄:'] == blocks['R2']['새 줄:'] and blocks['R2g']['옛 줄:'] == [''] + blocks['R2']['옛 줄:']
    return good and len(blocks.get('M', {}).get('메시지:', [])) > 0

def find_seq(lines, seq):
    return [i for i in range(len(lines) - len(seq) + 1) if lines[i:i + len(seq)] == seq]

def expected(f):
    lines = show(BASE, f).split('\n')
    for rid in APPLY[f]:
        old, new = blocks[rid]['옛 줄:'], blocks[rid]['새 줄:']
        idx = find_seq(lines, old)
        if len(idx) != 1:
            return None
        lines[idx[0]:idx[0] + len(old)] = new
    return '\n'.join(lines)

def section(text, start_re, stop_re):
    out, on = [], False
    for l in text.split('\n'):
        if not on and re.match(start_re, l):
            on = True
        elif on and re.match(stop_re, l):
            break
        if on:
            out.append(l)
    while out and out[-1] == '':
        out.pop()
    return out

def policy_root(t): return section(t, r'^## 이번 마일스톤 방침 \(2026-11 결정\)$', r'^## Repository purpose$')
def policy_dot(t):
    out = []
    for l in t.split('\n'):
        if l.startswith('<!-- GSD:project-start'):
            break
        out.append(l)
    while out and out[-1] == '':
        out.pop()
    return out

def gsd_block(t, name):
    s = section(t, r'^<!-- GSD:' + name + r'-start', r'^<!-- GSD:' + name + r'-end -->$')
    return s

def hunks(rev, f, wtree=True):
    args = ['diff', '-U0', BASE] + ([] if wtree else [rev]) + ['--', f]
    out = git(*args).stdout
    hs = []
    for l in out.split('\n'):
        m = re.match(r'^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@', l)
        if m:
            hs.append((int(m.group(1)), int(m.group(3)), m.group(0)))
    return hs

TOKENS = ['위치기반서비스 이용약관', '영문판', '삭제 안내', '지원 페이지', 'git 이력', '제21조', '§24']
D18_KO = '현행 처리방침의 첫 시행본 이전 임시 게시본은 보관하지 않습니다(D-18).'
OLD_SUBJ = '법적 문서를 개정할 때는'
HEAD_V = '### 법적 문서 개정과 이전 버전 보관 (Phase 7)'

def t1():
    for f in (R, C, V):
        e = expected(f)
        chk(e is not None and wt(f) == e, f + ': 기준 커밋 + 교체표 ' + '·'.join(APPLY[f]) + ' 와 바이트가 같음')
    rt, ct, vt = wt(R), wt(C), wt(V)
    pr, pc = policy_root(rt), policy_dot(ct)
    chk(len(pr) > 20 and pr == pc, '두 CLAUDE.md의 「이번 마일스톤 방침」 구간이 같음 (%d줄)' % len(pr))
    new1 = blocks['R1']['새 줄:'][0]
    bl = [l for l in rt.split('\n') if l == new1]
    chk(len(bl) == 1 and rt.split('\n')[30] == new1, 'CLAUDE.md 31행이 R1 새 줄 (규칙은 글머리 하나)')
    chk(ct.split('\n')[26] == new1, '.claude/CLAUDE.md 27행이 R1 새 줄')
    chk(not new1.startswith('- 법적 문서'), '새 글머리의 주어가 맨 「법적 문서」가 아님')
    miss = [t for t in TOKENS if t not in new1]
    chk(not miss, '새 글머리에 필수 낱말 있음' + (' (빠짐: ' + ', '.join(miss) + ')' if miss else ''))
    chk(new1.endswith('. ' + D18_KO) and new1.count('D-18') == 1, '새 글머리 끝 D-18 문장이 글자 그대로이고 하나뿐')
    sec = section(vt, r'^' + re.escape(HEAD_V) + r'$', r'^### ')
    st = '\n'.join(sec)
    miss = [t for t in TOKENS if t not in st]
    chk(not miss, 'CONVENTIONS 절에 필수 낱말 있음' + (' (빠짐: ' + ', '.join(miss) + ')' if miss else ''))
    d18 = [l for l in sec if '(D-18)' in l]
    base_d18 = show(BASE, V).split('\n')[109]
    chk(len(d18) == 1 and d18[0] == base_d18 and '약관' not in d18[0], 'CONVENTIONS D-18 글머리가 기준과 같고 약관을 말하지 않음')
    chk(vt.split('\n').count(HEAD_V) == 1 and ct.split('\n').count(HEAD_V) == 1, '절 제목이 CONVENTIONS와 .claude/CLAUDE.md에 하나씩')
    l69 = show(BASE, R).split('\n')[68]
    l81 = show(BASE, V).split('\n')[80]
    chk(l69.startswith('**법적 본문 작성 규칙** — 법적 문서(처리방침·약관·삭제 안내)') and rt.split('\n').count(l69) == 1, 'CLAUDE.md 69행 정의 그대로')
    chk(l81.startswith('- 법적 문서(처리방침·약관·삭제 안내), 지원 페이지') and vt.split('\n').count(l81) == 1, 'CONVENTIONS 81행 정의 그대로')
    for f, t in ((R, rt), (C, ct), (V, vt)):
        chk(t.count(OLD_SUBJ) == 0, f + ': 옛 주어 문구 0개')
    bt = show(BASE, C)
    for name in ('project', 'stack', 'architecture', 'skills', 'workflow', 'profile'):
        b = gsd_block(bt, name)
        chk(len(b) > 0 and b == gsd_block(ct, name), '.claude/CLAUDE.md 생성 구간 ' + name + ' 가 기준과 같음')
    ns = git('diff', '--numstat', BASE, '--', R).stdout.strip()
    chk(ns == '1\t1\tCLAUDE.md', 'CLAUDE.md numstat 1 1 (%r)' % ns)
    hr = hunks(None, R)
    chk(len(hr) == 1 and hr[0][0] == 31 and hr[0][1] == 31, 'CLAUDE.md 차이는 31행 한 덩어리 (%s)' % [h[2] for h in hr])
    cl = ct.split('\n')
    cs = [i + 1 for i, l in enumerate(cl) if l.startswith('<!-- GSD:conventions-start')]
    ce = [i + 1 for i, l in enumerate(cl) if l == '<!-- GSD:conventions-end -->']
    hc = hunks(None, C)
    inside = bool(cs and ce) and all(h[1] == 27 or cs[0] < h[1] < ce[0] for h in hc)
    chk(inside and len(hc) >= 2, '.claude/CLAUDE.md 차이 덩어리가 27행과 conventions 표식 안에만 있음 (%s)' % [h[2] for h in hc])

def t2():
    e = expected(P)
    pt = wt(P)
    chk(e is not None and pt == e, P + ': 기준 커밋 + 교체표 R4·R5 와 바이트가 같음')
    pl = pt.split('\n')
    r134 = [l for l in pl if l.startswith('| 「법적 문서 개정 때 현행본 보관」 규칙의 대상을')]
    chk(len(r134) == 1 and r134[0].split(' | ')[-1].startswith('✓ 2026-11-30 문서 커밋 (quick 261130-ot8)') and 'Pending' not in r134[0], '134행 Outcome이 완료 표시이고 보류 표시 없음')
    r129 = blocks['R4']['새 줄:'][0]
    chk(pl.count(r129) == 1 and '처리방침의 첫 시행본 이전 임시 게시본' in r129 and '위치기반서비스 이용약관' in r129, '129행이 좁힌 대상과 처리방침 한정 D-18을 적음')
    chk(len(pl) == len(show(BASE, P).split('\n')), 'PROJECT.md 줄 수 그대로')

def t3():
    names = sorted(x for x in git('show', '--name-only', '--format=', S).stdout.split('\n') if x)
    chk(names == sorted(FOUR), '커밋 파일이 정확히 네 개 (%s)' % names)
    for f in FOUR:
        e = expected(f)
        chk(e is not None and show(S, f) == e, f + ': 커밋 내용이 기대 파일과 같음')
    chk(git('diff', '--quiet', BASE, S + '~1', '--', *FOUR).returncode == 0, '커밋의 부모에서 네 파일이 기준과 같음')
    touched = [x for x in git('log', '--format=%H', BASE + '..' + S, '--', *FOUR).stdout.split('\n') if x]
    chk(len(touched) == 1, '기준 뒤 네 파일을 건드린 커밋이 하나 (%d)' % len(touched))
    msg = git('log', '-1', '--format=%B', S).stdout.rstrip('\n')
    want = '\n'.join(blocks['M']['메시지:']).rstrip('\n')
    chk(msg == want, '커밋 메시지가 블록 M과 같음')
    subj = msg.split('\n')[0]
    chk(subj.startswith('docs: ') and re.search('[가-힣]', subj) is not None, '제목이 docs: 로 시작하고 한국어')
    chk(msg.split('\n')[-1] == 'Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>', '마지막 줄이 트레일러')
    EM = re.compile(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}')
    body = '\n'.join(msg.split('\n')[:-1])
    added = '\n'.join(l[1:] for l in git('show', '--format=', '-U0', S).stdout.split('\n') if l.startswith('+') and not l.startswith('+++'))
    chk(not EM.search(body) and '/Users/' not in msg, '메시지에 이메일 꼴(트레일러 제외)·홈 경로 없음')
    chk(not EM.search(added) and '/Users/' not in added, '더한 줄에 이메일 꼴·홈 경로 없음')
    site = re.compile(r'(\.html$|^_includes/|^_layouts/|^_data/|^scripts/|^_config\.yml$|^favicon/|^images/|^CNAME$|^Gemfile)')
    chk(not [n for n in names if site.search(n)], '커밋에 사이트 파일 없음')
    chk(git('diff', '--quiet', S, '--', *FOUR).returncode == 0, '작업 트리의 네 파일이 커밋과 같음')
    if git('rev-parse', '--verify', '--quiet', 'origin/main').returncode == 0:
        chk(git('merge-base', '--is-ancestor', S, 'origin/main').returncode != 0, '커밋이 origin/main에 없음 (푸시 안 함)')

def pre():
    tok = table_ok()
    chk(tok, '교체표 R1–R5·R2g 옛/새 줄 수, R2g와 R2의 관계, 메시지 블록')
    if not tok:
        return
    for rid, tg in TARGETS.items():
        old = blocks[rid]['옛 줄:']
        for f, n in tg.items():
            bl = show(BASE, f).split('\n')
            chk(find_seq(bl, old) == [n - 1], '%s 옛 줄이 %s %d행에 하나' % (rid, f, n))
    for f in FOUR:
        chk(wt(f) == show(BASE, f), f + ': 작업 트리가 기준 커밋과 같음')

def msgcheck():
    try:
        got = wt(S).rstrip('\n')
    except OSError:
        no('메시지 파일을 읽지 못함: ' + S)
        return
    want = '\n'.join(blocks['M']['메시지:']).rstrip('\n')
    chk(got == want, '메시지 파일이 블록 M과 같음')
    if got != want:
        g, w = got.split('\n'), want.split('\n')
        for i in range(max(len(g), len(w))):
            a = g[i] if i < len(g) else '<없음>'
            b = w[i] if i < len(w) else '<없음>'
            if a != b:
                print('  첫 차이 %d행: 파일=%r 블록=%r' % (i + 1, a, b))
                break

if mode == 'pre':
    pre()
elif mode == 'msg':
    msgcheck()
elif mode == 't1':
    t1()
elif mode == 't2':
    t2()
elif mode == 't3':
    t1(); t2(); t3()
sys.exit(1 if fails else 0)
PY
}

case "${mode}" in
    pre)
        if git diff --cached --quiet; then ok '스테이징 없음'; else bad '스테이징된 변경이 있음'; fi
        py pre || fails=$((fails + 1))
        gen_probe '편집 전 .claude/CLAUDE.md' .claude/CLAUDE.md
        ;;
    t1)
        py t1 || fails=$((fails + 1))
        gen_probe '작업 트리 .claude/CLAUDE.md' .claude/CLAUDE.md
        ;;
    t2)
        py t2 || fails=$((fails + 1))
        ;;
    msg)
        if [ -n "${2:-}" ]; then
            py msg "$2" || fails=$((fails + 1))
        else
            bad 'msg 모드에는 메시지 파일 경로가 필요함'
        fi
        ;;
    t3)
        S=$(git rev-parse --verify --quiet "${2:-HEAD}^{commit}") || { bad "커밋을 찾을 수 없음: ${2:-HEAD}"; S=''; }
        if [ -n "${S}" ]; then
            py t3 "${S}" || fails=$((fails + 1))
            tmpc=$(mktemp "${TMPDIR:-/tmp}/ot8-commit.XXXXXX") || tmpc=''
            if [ -n "${tmpc}" ] && git show "${S}:.claude/CLAUDE.md" > "${tmpc}"; then
                gen_probe '커밋한 .claude/CLAUDE.md' "${tmpc}"
            else
                bad '커밋한 .claude/CLAUDE.md를 꺼내지 못함'
            fi
            [ -n "${tmpc}" ] && rm -f "${tmpc}"
            if git diff --cached --quiet; then ok '커밋 뒤 스테이징 없음'; else bad '커밋 뒤 스테이징된 변경이 남음'; fi
        fi
        ;;
esac

if [ "${fails}" -eq 0 ]; then
    printf 'RESULT pass %s\n' "${mode}"
    exit 0
fi
printf 'RESULT fail %s (%d)\n' "${mode}" "${fails}"
exit 1
