#!/usr/bin/env bash
# 261205-p11 검증. Phase 9를 「국문 페이지 영문 이름 표기」로 줄이고 영문판(I18N-01~04)을 v2로 미룬 문서 변경을 본다.
# 쓰는 법 (작업 디렉터리 = 저장소 루트): bash <이 파일> pre|apre|t1|t2|t3|stale|msg|post [인자]
#   pre              편집 전 조건: 대상 열한 파일이 기준 커밋과 같음, 스테이징 없음, 원본 조사 파일 있음, 새 조사 파일 없음,
#                    교체표 옛 글이 대상마다 기준에 하나씩, 모든 행을 차례로 적용할 수 있음, 생성기가 지금 파일을 바꾸지 않음
#   apre             커밋 A 직전: 작업 트리의 새 조사 파일이 「원본 + R01·R02」와 같음, 차단 낱말 0(개수만), prepare/ 경로 없음, 스테이징이 그 파일 하나
#   t1               Task 1 뒤: 커밋 A(새 조사 파일 하나), 열두 파일이 「기준 + T1 행」과 바이트가 같음, 방침 구간 일치, 생성기 재실행 diff 0
#   t2               Task 2 뒤: 열두 파일이 「기준 + T1·T2 행」과 같음, 생성기 재실행 diff 0
#   t3               Task 3 편집·재생성 뒤(커밋 B 전에도 참): 모든 행, 방침 구간 일치, 낡은 문구 0, REQUIREMENTS 셈, ROADMAP 파서, 생성 구간 위치
#   stale            낡은 문구 개수와 자리만 찍는다 (기준값 기록용, 항상 종료 코드 0)
#   msg <파일> A|B   커밋 전에 메시지 파일이 계획의 블록 MA/MB와 같은지 본다
#   post <A> <B>     커밋 뒤: t3 + 커밋 A·B 구성과 내용, 메시지, 차단 낱말 0(개수만), prepare/ 경로 안 늘어남, 사이트 파일 없음, 푸시 안 함
# 읽기 전용이다. 저장소 파일을 고치지 않는다(생성기는 임시 폴더 사본에만 쓴다). 차단 낱말은 개수만 찍고 낱말 자체는 찍지 않는다.
# 실패가 하나라도 있으면 종료 코드 1.
set -u

BASE=1d09f13c1b42          # 계획 시점 HEAD (편집 전 기준)
QD=.planning/quick/261205-p11-phase9-english-names-scope/
Q="${QD}261205-p11-PLAN.md"
GSD="${HOME}/.claude/gsd-core/bin/gsd-tools.cjs"

fails=0
ok()  { printf 'OK %s\n' "$*"; }
bad() { printf 'FAIL %s\n' "$*"; fails=$((fails + 1)); }

mode="${1:-}"
case "${mode}" in
    pre|apre|t1|t2|t3|stale|msg|post) ;;
    *) printf 'usage: bash %s pre|apre|t1|t2|t3|stale | msg <메시지 파일> A|B | post <A> <B>\n' "$0" >&2; exit 2 ;;
esac

[ -f "${Q}" ] || { printf 'FAIL 계획 파일이 없습니다: %s (저장소 루트에서 실행)\n' "${Q}" >&2; exit 2; }
git rev-parse --verify --quiet "${BASE}^{commit}" >/dev/null || { printf 'FAIL 기준 커밋이 없습니다: %s\n' "${BASE}" >&2; exit 2; }

# gen_probe <이름> <내용 파일>: 내용 파일을 임시 폴더의 CLAUDE.md로 복사해 생성기를 돌리고 바이트가 그대로인지 본다
# (생성기는 출력 파일 확장자를 본다. 이름을 CLAUDE.md로 두어야 거짓 실패가 나지 않는다 — quick 261130-ot8에서 확인)
gen_probe() {
    local name="$1" src="$2" tdir
    tdir=$(mktemp -d "${TMPDIR:-/tmp}/p11-gen.XXXXXX") || { bad "${name}: mktemp 실패"; return; }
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

# py <모드> [인자...]: 내용 검사를 python으로 한다
py() {
    python3 -I - "${BASE}" "${Q}" "${GSD}" "$@" <<'PY'
import json, re, subprocess, sys

BASE, Q, GSD, mode = sys.argv[1:5]
ARGS = sys.argv[5:]
R, C = 'CLAUDE.md', '.claude/CLAUDE.md'
PJ, RM, RQ = '.planning/PROJECT.md', '.planning/ROADMAP.md', '.planning/REQUIREMENTS.md'
URLS, NAMES = '.planning/baseline/URLS.md', '.planning/baseline/NAMES.md'
DEC, UT = '.planning/baseline/DECISIONS.md', '.planning/baseline/USER-TASKS.md'
CONV, TEST = '.planning/codebase/CONVENTIONS.md', '.planning/codebase/TESTING.md'
NEW = '.planning/research/SITE-LANGUAGE-REQUIREMENTS.md'
SRC = 'prepare/research-20261205-site-language-requirements.md'
DENY = 'prepare/publish-deny.txt'
ELEVEN = [R, C, PJ, RM, RQ, URLS, NAMES, DEC, UT, CONV, TEST]
TWELVE = ELEVEN + [NEW]
TRAILER = 'Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>'
TASKS = {'T1': 1, 'T2': 2, 'T3': 3}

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
def rd(f):
    try:
        with open(f, encoding='utf-8') as h:
            return h.read()
    except OSError:
        return None

# ── 교체표 파싱: 「## 교체표」부터 「## 하지 않는 것」 앞까지. 「#### Rnn · Tn · 설명」 머리, 「손:」「생성:」 줄, 「옛 글:」「새 글:」「메시지:」 라벨, ```text 블록 ──
rows, msgs = {}, {}
cur, lab, cap, on = None, None, None, False
for ln in (rd(Q) or '').split('\n'):
    if cap is not None:
        if ln == '```':
            (msgs if cur in ('MA', 'MB') else rows)[cur][lab] = '\n'.join(cap)
            cap = None
        else:
            cap.append(ln)
        continue
    if ln == '## 교체표':
        on = True
        continue
    if ln.startswith('## 하지 않는 것'):
        on = False
    if not on:
        continue
    m = re.match(r'^#### (R\d{2}) · (T[123]) · ', ln)
    if m:
        cur, lab = m.group(1), None
        rows[cur] = {'task': TASKS[m.group(2)], 'hand': [], 'gen': []}
        continue
    m = re.match(r'^#### (MA|MB) · ', ln)
    if m:
        cur, lab = m.group(1), None
        msgs[cur] = {}
        continue
    if cur in rows and ln.startswith('손: '):
        rows[cur]['hand'] = [x for x in ln[3:].split() if x != '-']
        continue
    if cur in rows and ln.startswith('생성: '):
        rows[cur]['gen'] = [x for x in ln[4:].split() if x != '-']
        continue
    if ln in ('옛 글:', '새 글:', '메시지:'):
        lab = ln
        continue
    if ln == '```text' and cur and lab:
        cap = []

def table_ok():
    good = len(rows) > 0 and set(msgs) == {'MA', 'MB'}
    for rid, r in rows.items():
        if '옛 글:' not in r or '새 글:' not in r or not (r['hand'] or r['gen']) or r['옛 글:'] == r['새 글:']:
            print('  교체표 행 모양이 틀림: ' + rid)
            good = False
        for f in r['hand'] + r['gen']:
            if f not in TWELVE:
                print('  교체표 행 대상이 목록 밖: %s %s' % (rid, f))
                good = False
    for k in ('MA', 'MB'):
        if not msgs.get(k, {}).get('메시지:'):
            good = False
    return good

def base(f):
    return rd(SRC) if f == NEW else show(BASE, f)

def expected(f, upto):
    t = base(f)
    if t is None:
        return None, '기준 내용 없음'
    for rid in sorted(rows):
        r = rows[rid]
        if r['task'] <= upto and (f in r['hand'] or f in r['gen']):
            n = t.count(r['옛 글:'])
            if n != 1:
                return None, '%s 옛 글이 %d번' % (rid, n)
            t = t.replace(r['옛 글:'], r['새 글:'], 1)
    return t, ''

def compare_all(upto):
    for f in TWELVE:
        e, why = expected(f, upto)
        got = rd(f)
        chk(e is not None and got == e, '%s: 기준 + T1~T%d 행과 바이트가 같음%s' % (f, upto, (' (' + why + ')') if why else ''))

def policy(t):
    out, on = [], False
    for l in t.split('\n'):
        if not on and l == '## 이번 마일스톤 방침 (2026-11 결정)':
            on = True
        if on:
            out.append(l)
            if '사용자 작업 절차서' in l:
                return out
    return []

def policy_check():
    pr, pc = policy(rd(R) or ''), policy(rd(C) or '')
    chk(len(pr) > 20 and pr == pc, '두 CLAUDE.md의 「이번 마일스톤 방침」 구간이 같음 (%d줄)' % len(pr))

# ── 낡은 문구: 영문판을 Phase 9에서 낸다는 약속. 역사(완료 단계 본문, Key Decisions 근거 칸, v2 구간, 999.2 블록)는 빼고 본다 ──
STALE = [r'Phase 9 영문판', r'영문판을 병행', r'한국어와 영어를 함께', r'`/en/` 5개', r'I18N-0[1-4] \| Phase 9',
         r'영문판\(Phase 9\)', r'Phase 9 \(`/en/`', r'Phase 9에서 `/en/`', r'영문판은 Phase 9', r'Phase 9 `hreflang`',
         r'Phase 9부터 이 꼴', r'\| en \| 없음 \| Phase 9 \|', r'언어판', r'번역 → 제출', r'Phase 9: 영문판',
         r'9\. 영문판 \(English Versions\)']
LIVE = [R, C, PJ, RQ, RM, '.planning/codebase/ARCHITECTURE.md', '.planning/codebase/CONCERNS.md', CONV,
        '.planning/codebase/INTEGRATIONS.md', '.planning/codebase/STACK.md', '.planning/codebase/STRUCTURE.md', TEST,
        '.planning/baseline/DATA-INVENTORY.md', DEC, NAMES, URLS, UT]

def scoped_lines(f, t):
    lines = t.split('\n')
    keep = []
    skip = False
    sect = ''
    for i, l in enumerate(lines, 1):
        if f == RM:
            if l.startswith('### Phase 1:') or l.startswith('### Phase 999.2:'):
                skip = True
            elif l.startswith('### ') or l.startswith('## '):
                skip = False
        if f == RQ:
            if l.startswith('## v2 Requirements'):
                skip = True
            elif l.startswith('## '):
                skip = False
        if f == PJ:
            if l.startswith('## '):
                sect = l
            if sect == '## Key Decisions' and l.startswith('| '):
                cells = l.split(' | ')
                if len(cells) >= 3:
                    l = ' | '.join([cells[0]] + cells[2:])   # 근거 칸(둘째 칸)은 역사라 뺀다
        if not skip:
            keep.append((i, l))
    return keep

def stale_hits():
    hits = []
    for f in LIVE:
        t = rd(f)
        if t is None:
            continue
        for i, l in scoped_lines(f, t):
            for p in STALE:
                if re.search(p, l):
                    hits.append('%s:%d [%s]' % (f, i, p))
    return hits

def req_counts():
    t = rd(RQ) or ''
    v1 = t.split('## v1 Requirements', 1)[-1].split('\n## ', 1)[0]
    ids1 = re.findall(r'^- \[[ x]\] \*\*([A-Z0-9]+-\d+)\*\*', v1, re.M)
    tr = t.split('## Traceability', 1)[-1]
    rowsr = re.findall(r'^\| ([A-Z0-9]+-\d+) \| (Phase [0-9.]+) \| ', tr, re.M)
    idsr = [a for a, _ in rowsr]
    m1 = re.search(r'^- v1 requirements: (\d+) total$', t, re.M)
    m2 = re.search(r'^- Mapped to phases: (\d+)$', t, re.M)
    n1, n2 = (int(m1.group(1)) if m1 else -1), (int(m2.group(1)) if m2 else -1)
    chk(len(ids1) == len(set(ids1)) and len(idsr) == len(set(idsr)), 'REQUIREMENTS: v1·추적 표에 겹친 ID 없음')
    chk(set(ids1) == set(idsr), 'REQUIREMENTS: v1 목록과 추적 표의 ID가 같음')
    chk(len(ids1) == n1 == n2, 'REQUIREMENTS: 셈 %d = Coverage 「v1 requirements」 %d = 「Mapped to phases」 %d' % (len(ids1), n1, n2))
    chk([x for x in ids1 if x.startswith('NAME-')] == ['NAME-01', 'NAME-02', 'NAME-03'], 'REQUIREMENTS: v1에 NAME-01~03')
    chk(not [x for x in ids1 + idsr if x.startswith('I18N-')], 'REQUIREMENTS: v1·추적 표에 I18N 없음')
    chk([p for a, p in rowsr if a.startswith('NAME-')] == ['Phase 9'] * 3, 'REQUIREMENTS: NAME-01~03이 Phase 9에 매핑')
    v2 = t.split('## v2 Requirements', 1)[-1].split('\n## ', 1)[0]
    chk(re.findall(r'^- \*\*(I18N-\d+)\*\*:', v2, re.M) == ['I18N-01', 'I18N-02', 'I18N-03', 'I18N-04'], 'REQUIREMENTS: v2에 I18N-01~04 (체크 칸 없는 꼴)')

def roadmap_parse():
    def gp(n):
        r = subprocess.run(['node', GSD, 'roadmap', 'get-phase', n], capture_output=True, text=True)
        try:
            return json.loads(r.stdout)
        except ValueError:
            return {}
    d9, d10 = gp('9'), gp('10')
    chk(d9.get('found') and d9.get('phase_name') == '영문 이름 표기 (English Names on Korean Pages)', 'roadmap get-phase 9: 새 이름')
    chk('**Requirements**: NAME-01, NAME-02, NAME-03' in (d9.get('section') or ''), 'roadmap get-phase 9: 요구사항 NAME-01~03')
    chk(len(d9.get('success_criteria') or []) == 5, 'roadmap get-phase 9: 성공 기준 5개 (%d)' % len(d9.get('success_criteria') or []))
    chk('IN-07' in (d9.get('section') or ''), 'roadmap get-phase 9: Notes에 IN-07 메모가 남음 (STATE.md가 이 자리를 가리킴)')
    chk(d10.get('found') and len(d10.get('success_criteria') or []) == 5, 'roadmap get-phase 10: 그대로 읽히고 성공 기준 5개')
    t = rd(RM) or ''
    blk = t.split('### Phase 999.2: 영문판 (English Versions) (BACKLOG)\n', 1)
    chk(len(blk) == 2 and 'I18N-01' in blk[1] and 'IN-07' in blk[1] and 'source_updated' in blk[1], 'ROADMAP: 백로그 999.2 블록에 옛 Phase 9 내용(I18N, IN-07, source_updated)')

def gen_location():
    bt, ct = show(BASE, C) or '', rd(C) or ''
    def block(t, name):
        out, on = [], False
        for l in t.split('\n'):
            if l.startswith('<!-- GSD:' + name + '-start'):
                on = True
            if on:
                out.append(l)
                if l == '<!-- GSD:' + name + '-end -->':
                    break
        return out
    for name in ('stack', 'architecture', 'skills', 'workflow', 'profile'):
        b = block(bt, name)
        chk(len(b) > 0 and b == block(ct, name), '.claude/CLAUDE.md 생성 구간 ' + name + ' 이 기준과 같음')

def leaks(text, label):
    pats = [l for l in (rd(DENY) or '').split('\n') if l.strip() and not l.startswith('#')]
    n = sum(1 for l in text.split('\n') if any(p in l for p in pats))
    chk(len(pats) > 0, label + ': 차단 낱말 목록을 읽음 (%d개)' % len(pats))
    chk(n == 0, label + ': 차단 낱말이 있는 줄 %d개' % n)

def t_common(upto):
    compare_all(upto)
    policy_check()

def pre():
    tok = table_ok()
    chk(tok, '교체표 행 %d개와 메시지 블록 MA·MB의 모양' % len(rows))
    if not tok:
        return
    for rid in sorted(rows):
        r = rows[rid]
        for f in r['hand'] + r['gen']:
            b = base(f)
            n = -1 if b is None else b.count(r['옛 글:'])
            chk(n == 1, '%s 옛 글이 %s 기준에 하나 (%d)' % (rid, f, n))
    for f in TWELVE:
        e, why = expected(f, 3)
        chk(e is not None, '%s: 모든 행을 차례로 적용할 수 있음%s' % (f, (' (' + why + ')') if why else ''))
    for f in ELEVEN:
        chk(rd(f) == show(BASE, f), f + ': 작업 트리가 기준 커밋과 같음')
    chk(rd(SRC) is not None, '원본 조사 파일이 있음')
    chk(rd(NEW) is None and show('HEAD', NEW) is None, '새 조사 파일이 아직 없음 (작업 트리·HEAD)')
    leaks(rd(SRC) or '', '원본 조사 파일')

def commit_a(a):
    st = [x for x in git('show', '--name-status', '--format=', a).stdout.split('\n') if x]
    chk(st == ['A\t' + NEW], '커밋 A는 새 조사 파일 하나만 더함 (%s)' % st)
    e, _ = expected(NEW, 3)
    chk(show(a, NEW) == e, '커밋 A의 조사 파일이 「원본 + 교체 행」과 같음')
    msg = git('log', '-1', '--format=%B', a).stdout.rstrip('\n')
    chk(msg == msgs['MA']['메시지:'].rstrip('\n'), '커밋 A 메시지가 블록 MA와 같음')
    chk(show(a, NEW).count('prepare/') == 0, '조사 파일에 prepare/ 경로 없음')
    leaks(show(a, NEW) or '', '커밋 A 조사 파일')

def apre():
    e, why = expected(NEW, 1)
    got = rd(NEW)
    chk(e is not None and got == e, NEW + ': 작업 트리가 「원본 + R01·R02」와 바이트가 같음 (커밋 A 전)%s' % ((' (' + why + ')') if why else ''))
    chk(got is not None and got.count('prepare/') == 0, '새 조사 파일에 prepare/ 경로 없음')
    leaks(got or '', '커밋 A 전 새 조사 파일')
    staged = [x for x in git('diff', '--cached', '--name-only').stdout.split('\n') if x]
    chk(staged == [NEW], '스테이징이 새 조사 파일 하나뿐 (%s)' % staged)
    chk(git('diff', '--quiet', '--', NEW).returncode == 0, '새 조사 파일에 스테이징하지 않은 변경 없음')
    chk(find_a() is None, '커밋 A가 아직 없음')

def find_a():
    out = [x for x in git('log', '--format=%H', BASE + '..HEAD', '--', NEW).stdout.split('\n') if x]
    return out[-1] if out else None

def t1():
    a = find_a()
    chk(a is not None, '기준 뒤 새 조사 파일을 더한 커밋 A가 있음')
    if a:
        commit_a(a)
    t_common(1)

def t2():
    t_common(2)

def t3():
    t_common(3)
    h = stale_hits()
    chk(not h, '낡은 문구 0 (%d)' % len(h))
    for x in h[:30]:
        print('  ' + x)
    req_counts()
    roadmap_parse()
    gen_location()
    for f in ELEVEN:
        b, w = (show(BASE, f) or '').count('prepare/'), (rd(f) or '').count('prepare/')
        chk(w <= b, '%s: prepare/ 경로가 늘지 않음 (%d→%d)' % (f, b, w))

def post():
    a, b = ARGS[0], ARGS[1]
    t3()
    commit_a(a)
    chk(git('merge-base', '--is-ancestor', a, b).returncode == 0, '커밋 A가 커밋 B의 조상')
    touched = [x for x in git('log', '--format=%H', BASE + '..' + b, '--', *TWELVE).stdout.split('\n') if x]
    chk(touched == [b, a], '기준 뒤 열두 파일을 건드린 커밋이 B·A 둘뿐 (%d)' % len(touched))
    st = sorted(x for x in git('show', '--name-status', '--format=', b).stdout.split('\n') if x)
    chk(st == sorted('M\t' + f for f in ELEVEN), '커밋 B는 열한 파일만 고침 (%d)' % len(st))
    for f in ELEVEN:
        e, _ = expected(f, 3)
        chk(show(b, f) == e, f + ': 커밋 B 내용이 기대 파일과 같음')
    msg = git('log', '-1', '--format=%B', b).stdout.rstrip('\n')
    chk(msg == msgs['MB']['메시지:'].rstrip('\n'), '커밋 B 메시지가 블록 MB와 같음')
    EM = re.compile(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}')
    for c in (a, b):
        m = git('log', '-1', '--format=%B', c).stdout.rstrip('\n')
        chk(m.split('\n')[-1] == TRAILER and m.split('\n')[0].startswith('docs: '), c[:12] + ': 제목이 docs: 이고 끝 줄이 트레일러')
        body = '\n'.join(m.split('\n')[:-1])
        added = '\n'.join(l[1:] for l in git('show', '--format=', '-U0', c).stdout.split('\n') if l.startswith('+') and not l.startswith('+++'))
        chk(not EM.search(body) and '/Users/' not in m, c[:12] + ': 메시지에 이메일 꼴(트레일러 제외)·홈 경로 없음')
        chk(not EM.search(added) and '/Users/' not in added, c[:12] + ': 더한 줄에 이메일 꼴·홈 경로 없음')
        leaks(added + '\n' + m, c[:12] + ' 더한 줄과 메시지')
    site = re.compile(r'(\.html$|^_includes/|^_layouts/|^_data/|^scripts/|^_config\.yml$|^favicon/|^images/|^CNAME$|^Gemfile)')
    names = [x.split('\t')[-1] for x in st]
    chk(not [n for n in names if site.search(n)], '커밋 B에 사이트 파일 없음')
    chk(git('diff', '--quiet', b, '--', *TWELVE).returncode == 0, '작업 트리의 열두 파일이 커밋 B와 같음')
    if git('rev-parse', '--verify', '--quiet', 'origin/main').returncode == 0:
        chk(git('merge-base', '--is-ancestor', b, 'origin/main').returncode != 0, '커밋 B가 origin/main에 없음 (푸시 안 함)')

def msgcheck():
    got = rd(ARGS[0])
    k = 'M' + (ARGS[1] if len(ARGS) > 1 else '')
    if got is None or k not in msgs:
        no('메시지 파일이나 블록을 찾지 못함: %s %s' % (ARGS[0], k))
        return
    want = msgs[k]['메시지:'].rstrip('\n')
    got = got.rstrip('\n')
    chk(got == want, '메시지 파일이 블록 %s와 같음' % k)
    if got != want:
        g, w = got.split('\n'), want.split('\n')
        for i in range(max(len(g), len(w))):
            x = g[i] if i < len(g) else '<없음>'
            y = w[i] if i < len(w) else '<없음>'
            if x != y:
                print('  첫 차이 %d행: 파일=%r 블록=%r' % (i + 1, x, y))
                break

if mode == 'pre':
    pre()
elif mode == 'apre':
    apre()
elif mode == 't1':
    t1()
elif mode == 't2':
    t2()
elif mode == 't3':
    t3()
elif mode == 'stale':
    h = stale_hits()
    print('STALE %d' % len(h))
    for x in h:
        print('  ' + x)
elif mode == 'msg':
    msgcheck()
elif mode == 'post':
    post()
sys.exit(1 if fails else 0)
PY
}

case "${mode}" in
    pre)
        if git diff --cached --quiet; then ok '스테이징 없음'; else bad '스테이징된 변경이 있음'; fi
        py pre || fails=$((fails + 1))
        gen_probe '편집 전 .claude/CLAUDE.md' .claude/CLAUDE.md
        ;;
    apre)
        py apre || fails=$((fails + 1))
        ;;
    t1|t2|t3)
        py "${mode}" || fails=$((fails + 1))
        gen_probe "작업 트리 .claude/CLAUDE.md (${mode})" .claude/CLAUDE.md
        ;;
    stale)
        py stale
        exit 0
        ;;
    msg)
        if [ -n "${2:-}" ] && [ -n "${3:-}" ]; then
            py msg "$2" "$3" || fails=$((fails + 1))
        else
            bad 'msg 모드에는 메시지 파일 경로와 A|B가 필요함'
        fi
        ;;
    post)
        A=$(git rev-parse --verify --quiet "${2:-}^{commit}") || A=''
        B=$(git rev-parse --verify --quiet "${3:-}^{commit}") || B=''
        if [ -z "${A}" ] || [ -z "${B}" ]; then
            bad "커밋을 찾을 수 없음: A=${2:-} B=${3:-}"
        else
            py post "${A}" "${B}" || fails=$((fails + 1))
            tmpc=$(mktemp "${TMPDIR:-/tmp}/p11-commit.XXXXXX") || tmpc=''
            if [ -n "${tmpc}" ] && git show "${B}:.claude/CLAUDE.md" > "${tmpc}"; then
                gen_probe '커밋 B의 .claude/CLAUDE.md' "${tmpc}"
            else
                bad '커밋 B의 .claude/CLAUDE.md를 꺼내지 못함'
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
