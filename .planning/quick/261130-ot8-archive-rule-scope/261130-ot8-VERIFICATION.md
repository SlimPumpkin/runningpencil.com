---
phase: quick-261130-ot8
verified: 2026-11-30T09:26:08Z
status: passed
score: 6/6 must-haves verified
covered_files:
  - .claude/CLAUDE.md
  - .planning/PROJECT.md
  - .planning/codebase/CONVENTIONS.md
  - .planning/quick/261130-ot8-archive-rule-scope/261130-ot8-PLAN.md
  - .planning/quick/261130-ot8-archive-rule-scope/261130-ot8-SUMMARY.md
  - CLAUDE.md
covered_digest: "v4:sha256:6ef1d26e018583e4e69805da7fb26caf62cd9a9d57057ed31596bcd74c995cc1"
behavior_unverified: 0
overrides_applied: 0
---

# Quick 261130-ot8 검증 보고서: 현행본 보관 규칙 대상 좁힘

**작업 목표:** 「법적 문서 개정 때 현행본 보관」 규칙의 대상을 처리방침·이용약관·위치기반서비스 이용약관과 그 영문판으로 좁힌다. 삭제 안내와 지원 페이지는 보관하지 않고 이전 판은 공개 git 이력에 남는다고 적고, 근거(표준 개인정보 보호지침 제21조·작성지침 §24가 처리방침 조항)를 적는다. 출처는 07-UAT 테스트 5 결정 (가)와 07-REVIEW WR-07이다.
**검증 시각:** 2026-11-30
**상태:** passed
**재검증 여부:** 아니오 (첫 검증)
**대상 커밋:** `a86d8931435e` (부모 `9e4ea0c84fc5`, 로컬에만 있음)
**범위 밖:** STATE.md Pending Todo ① 삭제와 07-REVIEW-DISPOSITION.md WR-07 fixed 처리는 이 검증 뒤 오케스트레이터가 별도 docs 커밋으로 한다. 공백(gap)으로 세지 않았다.

## 목표 달성

### 관찰 가능한 사실 (Observable Truths)

| # | 사실 | 상태 | 근거 |
|---|---|---|---|
| 1 | 두 CLAUDE.md 사본(루트 31행, `.claude/CLAUDE.md` 27행)의 보관 규칙 글머리가 같은 글이고, 두 사본의 「이번 마일스톤 방침」 구간 전체가 같다. 규칙은 여전히 글머리 하나다 | ✓ VERIFIED | `git show a86d893`에서 두 파일의 `-`/`+` 줄이 글자 그대로 같다. verify.sh t3에서 「방침 구간이 같음 (31줄)」, 「CLAUDE.md 31행이 R1 새 줄」, 「.claude/CLAUDE.md 27행이 R1 새 줄」, 「CLAUDE.md numstat 1 1」이 나왔다. 두 사본을 고친 커밋이 하나뿐이다 |
| 2 | 새 규칙 글이 보관 대상(처리방침·이용약관·위치기반서비스 이용약관과 그 영문판), 제외 대상(삭제 안내·지원 페이지는 안내문이라 보관하지 않음), 이전 판이 공개 git 이력에 남는다는 점, 근거(제21조·§24가 처리방침 조항)를 적는다. 주어가 맨 「법적 문서」가 아니다 | ✓ VERIFIED | 새 글을 직접 읽었다. CLAUDE.md:31은 「처리방침(`/privacy-policy/`)·이용약관(`/terms/`)·위치기반서비스 이용약관(`/location-terms/`)과 그 영문판을 개정할 때는…」으로 시작한다. 이어서 「삭제 안내(`/data-deletion/`)와 지원 페이지(`/support/`)는 안내문이라 보관하지 않고, 이전 판은 공개 git 이력에 남습니다」, 「이 규칙의 근거인 표준 개인정보 보호지침 제21조와 작성지침 2026.4 §24가 처리방침 조항이기 때문입니다(07-UAT 5, 2026-11-30)」가 나온다. CONVENTIONS 절의 첫 글머리도 같은 내용이고, 출처로 07-REVIEW WR-07까지 적었다. 세 파일 모두 옛 주어 「법적 문서를 개정할 때는」이 0건이다 |
| 3 | D-18 문장은 글자 그대로이고 처리방침만 말한다. CLAUDE.md 69행과 CONVENTIONS 81행의 「법적 문서(처리방침·약관·삭제 안내)」 정의, 절 제목은 그대로다 | ✓ VERIFIED | 커밋 전체 diff의 덩어리(hunk)는 CLAUDE.md 28~34, .claude/CLAUDE.md 24~30·197~208, CONVENTIONS 102~112, PROJECT 126~137에만 있다. 따라서 69·81행과 D-18 줄은 diff 밖이거나 바뀌지 않은 맥락 줄이다. `sed -n 69p CLAUDE.md`의 출력은 「**법적 본문 작성 규칙** — 법적 문서(처리방침·약관·삭제 안내), 지원 페이지…」로 바뀌지 않았다. diff에서 D-18 줄은 바뀌지 않은 맥락 줄이다. t3에서 「CONVENTIONS D-18 글머리가 기준과 같고 약관을 말하지 않음」, 「절 제목이 하나씩」이 나왔다 |
| 4 | `.claude/CLAUDE.md` conventions 생성 구간은 고친 CONVENTIONS에서 generate-claude-md로 만든 것이고, 생성기를 다시 돌려도 바이트가 같다. 다른 생성 구간은 기준과 같다 | ✓ VERIFIED | 검증자가 따로 확인했다. `.claude/CLAUDE.md`를 scratchpad 임시 폴더의 `CLAUDE.md`로 복사해 `generate-claude-md --output`을 돌렸고, 종료 코드 0과 `cmp` 결과 「GEN_IDENTICAL」을 얻었다. 실제 파일에는 쓰지 않았다. 생성 구간에서 제목 아래 빈 줄이 빠진 것은 생성기의 출력이고, 다시 돌려도 같은 결과가 나온다. t3에서 project·stack·architecture·skills·workflow·profile 구간이 기준 커밋과 같다고 나왔다 |
| 5 | PROJECT Key Decisions 129행(보관 규칙)은 좁힌 대상과 「처리방침의」 임시 게시본을 적는다. 134행 Outcome은 Pending에서 완료로 바뀌었다 | ✓ VERIFIED | 129행은 「처리방침·이용약관·위치기반서비스 이용약관과 그 영문판을 개정하면…처리방침의 첫 시행본 이전 임시 게시본은 보관하지 않음」으로 시작하고, Outcome에 「삭제 안내·지원 페이지는 보관하지 않음 (2026-11-30)」을 더했다. 134행 Outcome은 「✓ 2026-11-30 문서 커밋 (quick 261130-ot8): …」로 바뀌었고, 그 줄에서 `Pending`을 찾으면 0건이다 |
| 6 | 변경이 docs 커밋 하나에만 있고, 사이트 파일이 없으며, check-site가 작업 트리와 커밋에서 통과하고, 푸시하지 않았다 | ✓ VERIFIED | `git diff --name-only 9e4ea0c84fc5 a86d8931435e`가 낸 파일은 `.claude/CLAUDE.md`, `.planning/PROJECT.md`, `.planning/codebase/CONVENTIONS.md`, `CLAUDE.md` 네 개다. HTML·`_includes`·`_layouts`·`_data`·`scripts` 파일은 없다. 커밋 제목은 `docs: 현행본 보관 규칙 대상을 처리방침·약관과 영문판으로 좁힘`이다. `bash scripts/check-site.sh a86d8931435e` 결과는 「통과 (커밋 a86d8931435e, jekyll 3.10.0)」이고, 작업 트리에서 돌린 `bash scripts/check-site.sh` 결과는 「통과 (작업 트리, jekyll 3.10.0)」다. `git branch -r --contains a86d893` 결과가 비어 있고 origin/main은 `7fa681e`에 있으므로 푸시하지 않았다 |

**점수:** 6/6 사실 확인 (행동 미검증 0)

### 필수 산출물 (Required Artifacts)

| 산출물 | 기대 | 상태 | 세부 |
|---|---|---|---|
| `CLAUDE.md` | 작업 규칙의 보관 규칙 글머리 (좁힌 대상, 제외 페이지, 근거) | ✓ VERIFIED | 31행 한 줄만 바뀜 (`@@ -31 +31 @@`) |
| `.claude/CLAUDE.md` | 같은 글머리와 다시 만든 conventions 생성 구간 | ✓ VERIFIED | 차이는 27행과 conventions 표식 안(200·205행)에만 있음 |
| `.planning/codebase/CONVENTIONS.md` | 「법적 문서 개정과 이전 버전 보관 (Phase 7)」 절의 보관 대상 글머리 | ✓ VERIFIED | 절 맨 앞에 대상·제외·근거 글머리를 새로 둠. D-16 글머리 주어를 「보관 대상 문서」로, 약관·영문판 글머리를 「이용약관·위치기반서비스 이용약관은 Phase 8, 영문판은 Phase 9부터」로 고침 |
| `.planning/PROJECT.md` | Key Decisions 129·134행 (`contains: "✓ 2026-11-30 문서 커밋 (quick 261130-ot8)"`) | ✓ VERIFIED | 줄 수는 그대로이고 두 행만 바뀜 |
| `.planning/quick/261130-ot8-archive-rule-scope/261130-ot8-verify.sh` | 읽기 전용 검증 스크립트 | ✓ VERIFIED | 있음. 실행자가 고치지 않았음(파일은 커밋되지 않은 계획 산출물) |

`gsd-tools query verify.artifacts` 결과는 5/5 통과(종료 코드 0)다.

### 연결 확인 (Key Link Verification)

계획 frontmatter `must_haves.key_links`에 선언된 네 개를 확인했다 (`gsd-tools query verify.key-links` → 3/4, 종료 코드 1). 실패한 1번은 도구 쪽의 거짓 음성(false negative)이다. 도구는 `^…$` 닻(anchor)이 붙은 패턴을 파일 전체에 대고 맞춰 보는 것으로 보인다. 같은 패턴을 줄 단위 `grep -E`로 찾으면 두 파일 모두에서 나온다(CLAUDE.md:5, .claude/CLAUDE.md:1). 두 방침 구간을 잘라 `diff`로 비교해도 차이가 없다(POLICY_SECTIONS_IDENTICAL).

| From | To | Via | 상태 | 세부 |
|---|---|---|---|---|
| `CLAUDE.md` | `.claude/CLAUDE.md` | 「이번 마일스톤 방침」 구간 두 사본이 바이트 단위로 같음 | WIRED | 도구는 「Pattern not found」를 냈지만 위 설명대로 거짓 음성이다. 직접 grep과 구간 diff 0으로 확인했고, verify.sh t3도 「방침 구간이 같음 (31줄)」을 냈다 |
| `.planning/codebase/CONVENTIONS.md` | `.claude/CLAUDE.md` | generate-claude-md가 conventions 생성 구간으로 옮김 | WIRED | 도구 verified. 생성기를 다시 돌려도 바이트가 같다 |
| `CLAUDE.md` | `.planning/codebase/CONVENTIONS.md` | 맺음 문단이 「앞 두 규칙의 원본」으로 절 이름을 가리킴 | WIRED | 도구 verified. 절 제목은 바뀌지 않았다 |
| `.planning/PROJECT.md` | `.planning/codebase/CONVENTIONS.md` | 134행 Outcome이 같은 절 이름을 가리킴 | WIRED | 도구 verified |

### 데이터 흐름 추적 (Level 4)

해당 없음. 문서만 바꾼 작업이라 그리는 동적 데이터가 없다.

### 행동 점검 (Behavioral Spot-Checks)

| 행동 | 명령 | 결과 | 상태 |
|---|---|---|---|
| 계획 검증 스크립트 (커밋 뒤) | `bash .planning/quick/261130-ot8-archive-rule-scope/261130-ot8-verify.sh t3 a86d8931435e` | OK 47건, `RESULT pass t3`, 종료 코드 0 | ✓ PASS |
| 커밋 시점 사이트 점검 | `bash scripts/check-site.sh a86d8931435e` | 통과 (jekyll 3.10.0), 종료 코드 0 | ✓ PASS |
| 작업 트리 사이트 점검 | `bash scripts/check-site.sh` | 통과 (jekyll 3.10.0), 종료 코드 0 | ✓ PASS |
| 생성기 멱등성 (검증자가 따로 돌림) | scratchpad 임시 사본에 `generate-claude-md --output` 실행 후 `cmp` | GEN_IDENTICAL | ✓ PASS |
| 커밋 파일 목록 | `git diff --name-only 9e4ea0c84fc5 a86d8931435e` | 네 문서 파일. 사이트 파일 없음 | ✓ PASS |
| 푸시 여부 | `git branch -r --contains a86d8931435e` | 출력 없음 (origin/main = 7fa681e) | ✓ PASS |

### 프로브 실행 (Probe Execution)

해당 없음. 계획에 `probe-*.sh`가 없다. 계획 전용 검증 스크립트(verify.sh)는 위 행동 점검에서 돌렸다.

### 요구사항 범위 (Requirements Coverage)

| 요구사항 | 출처 계획 | 설명 | 상태 | 근거 |
|---|---|---|---|---|
| PRIV-11 | 261130-ot8-PLAN.md | 「처리방침에 시행일과 변경 이력이 있고, 개정하면 이전 버전이 고정 URL에 보관된다」(REQUIREMENTS.md:75, Phase 7 Complete) | ✓ SATISFIED | 이번 작업은 보관 대상을 좁혔지만 처리방침은 계속 보관 대상의 첫 항목이다. 그래서 PRIV-11의 약속이 그대로 유지된다(사실 2, 3) |
| 07-UAT 5 결정 (가) | 사용자 결정 2026-11-30 | 두 CLAUDE.md 방침 구간과 CONVENTIONS를 고치고 생성 구간을 다시 만듦. 테스트 4 삭제 안내 내용 커밋과 섞지 않음 | ✓ SATISFIED | 커밋에 `data-deletion/` 파일이 없음 |

### 안티패턴 (Anti-Patterns)

| 파일 | 줄 | 패턴 | 심각도 | 영향 |
|---|---|---|---|---|
| (없음) | — | 더한 줄에서 TBD/FIXME/XXX 0건 | — | — |

참고(ℹ️ Info):
- 새 규칙은 아직 없는 경로 `/location-terms/`를 보관 대상으로 적는다. 이 경로는 Phase 8에서 생기는 문서이고 사용자 요청 문구에도 「위치기반서비스 이용약관」이 들어 있으므로 문제가 아니다.
- 근거 문장(「제21조·§24가 처리방침 조항이기 때문」)은 이용약관이 보관 대상에 남는 이유까지 설명하지는 않는다. 사용자가 이 문장을 그대로 요구했고 결정 (가)의 범위(처리방침·약관)와도 맞으므로 공백으로 보지 않았다.
- 저장소 `.md` 파일 가운데 phases·quick 기록을 빼면 옛 문구(「법적 문서를 개정할 때는」, 「약관(Phase 8)과 영문판」)는 0건이다.

### 사람 확인 필요 (Human Verification Required)

없음. 계획에는 `must_haves.prohibitions`도 `<verify><human-check>` 블록도 없다 (`grep -n -E "prohibitions:|verification: *(test|judgment)|<human-check>"` 결과 0건). 따라서 걸러 낼 금지 사항도, 거둘 사람 확인 항목도 없다.

### 공백 요약 (Gaps Summary)

공백이 없다. 사용자가 지정한 네 곳이 모두 반영되었다. ① 두 CLAUDE.md 작업 규칙 글머리를 같은 커밋에서 똑같이 고쳤다. ② CONVENTIONS 원본 절을 고쳤다. ③ `.claude/CLAUDE.md` 생성 구간을 생성기로 다시 만들었고, 다시 돌려도 바이트가 같다. ④ PROJECT Key Decisions 두 행을 맞췄다. 새 글에는 대상, 제외, git 이력, 근거가 모두 들어 있다. 69행 정의와 D-18 문장은 그대로다. 사이트 파일을 건드리지 않았고, check-site가 두 경우 모두 통과했다. docs 커밋 하나이고 푸시하지 않았다.

---

_검증: 2026-11-30_
_검증자: Claude (gsd-verifier)_
