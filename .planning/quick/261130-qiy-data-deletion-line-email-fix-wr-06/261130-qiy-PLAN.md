---
phase: quick-261130-qiy
plan: 01
type: execute
wave: 1
depends_on: []
files_modified:
  - data-deletion/index.html
autonomous: false
requirements: [DEL-07]

estimate:
  tokens: 35000
  raw_tokens: 35000
  tasks: 3
  confidence: low

must_haves:
  truths:
    # (a) Task 1–2 뒤 로컬에서 확인하는 것. FIX = SUMMARY의 FIX_SHA
    - "fix 커밋 FIX 하나가 `data-deletion/index.html` 한 파일만 바꾼다(상태 M). 부모 대비 numstat은 `1 1`이고, 커밋한 날(KST)이 부모의 updated와 다를 때만 `2 2`다. FIX의 파일은 부모 파일에 교체표 R1(#line 첫 문단 한 줄)과, 날짜가 바뀐 경우의 R2(front matter updated)만 적용한 것과 바이트가 같다 (verify t1)"
    - "FIX의 `data-deletion/index.html`에는 「LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.」가 교체표 새 줄로 한 번 있고 옛 문장은 0번이다. 「(제공에 동의한 경우)」는 다른 다섯 제공자 문단에만 남아 5번이다. 앵커 8개(request·location·google·apple·facebook·kakao·naver·line)는 순서까지 그대로다. data-deletion 아래 보관본 폴더가 없고, privacy-policy/는 라이브 기준 7fa681e80df4와 같다. #providers LINE 칸은 Phase 08.1 몫이다 (07-UAT 4, 07-REVIEW WR-06, 보관 규칙 a86d8931435e)"
    - "FIX의 front matter updated는 FIX를 커밋한 날(KST)이고 꼴은 「YYYY년 M월 D일」이다"
    - "FIX의 커밋 메시지는 교체표 블록 M과 글자 그대로 같다. fix: prefix, 한국어 제목·본문, Co-Authored-By 트레일러가 있고 사업자 값과 로컬 경로가 없다"
    - "check-site가 FIX에서 통과한다(그 커밋의 사본으로 돌림). 라이브 기준 7fa681e80df4와 FIX를 production으로 빌드해 비교하면 차이는 `data-deletion/index.html` 하나다. 그 안의 차이는 #line 문단 한 줄이고, 날짜가 바뀐 경우에만 「최종 업데이트」 줄 하나가 더 있다 (verify t2의 DIFF 줄)"
    - "범위 7fa681e80df4..FIX에서 사이트 파일을 건드린 커밋은 FIX 하나다. 값 누출 점검(.planning·메시지·더한 줄)은 0건, 로컬 경로·토큰 꼴은 0건이다. 실제 pre-push 훅 경로로 모의해도 통과한다. 이 판정을 Task 2가 SUMMARY에 `RESULT pass t2`로 남겼다"
    # (b) Task 3(오케스트레이터 푸시) 뒤에만 확인하는 것. 검증자는 푸시와 라이브 확인 뒤에 돈다
    - "`git fetch origin main` 뒤 `origin/main`이 FIX와 같다. 사용자가 그 전체 해시를 보고 승인했고, 그 해시를 한 번 fast-forward로 푸시했다. Pages 빌드 기록에 FIX가 built로 있고, FIX의 updated는 그 빌드를 만든 날(KST)과 같다 (verify live)"
    - "라이브 `/data-deletion/`·`/privacy-policy/`·`/terms/`가 모두 HTTP 200이다. 제목은 check-site EXPECTED_TITLES와 같고, 본문은 FIX 로컬 빌드와 바이트가 같다. 라이브 `/data-deletion/`에는 새 줄이 한 번 있고 옛 문장이 0번이다 (verify live, `?cb=<FIX 12자리>`)"
    # 기록 갱신(STATE ②, 07-REVIEW-DISPOSITION WR-06)은 검증 뒤 오케스트레이터의 docs 커밋이라 검증 대상이 아니다. Task 3 7단계의 마감 자기 점검이 본다
  artifacts:
    - path: "data-deletion/index.html"
      provides: "삭제 안내 #line 첫 문단 (데이터 목록 구간 B LINE 행과 같은 사실)"
      contains: "프로필 사진을 받습니다. 이메일은 지금 받지 않습니다."
    - path: ".planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh"
      provides: "읽기 전용 검증 스크립트 (pre, msg, t1, t2, push-ready, live, docs). 계획할 때 만들었고 ref 없는 시험 객체로 t2 전체를 미리 돌려 통과함. 실행자는 고치지 않는다"
    - path: ".planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md"
      provides: "FIX_SHA(40자리), DATE_CHANGE, verify t2 출력 전문(check-site 줄, DIFF 줄, RANGE 줄, 누출·경로·훅 판정)"
      contains: "RESULT pass t2"
  key_links:
    - from: "data-deletion/index.html"
      to: ".planning/baseline/DATA-INVENTORY.md"
      via: "#line 첫 문단이 구간 B LINE 행의 「필수: 회원번호, 이름, 프로필 사진. 이메일: 지금 받지 않음」(Phase 7 D-28 ②)과 같은 사실을 적음"
      pattern: "이메일은 지금 받지 않습니다"
    - from: "data-deletion/index.html"
      to: "privacy-policy/index.html"
      via: "삭제 안내 #line과 처리방침 #providers LINE 행(「이메일: 지금 받지 않음」)이 같은 사실을 적음. 처리방침은 이번에 바꾸지 않음 (verify t1 「처리방침 그대로」)"
      pattern: "<section id=\"line\">"
    - from: ".githooks/pre-push"
      to: "scripts/check-site.sh"
      via: "main 푸시마다 푸시하는 커밋으로 check-site를 돌림. verify t2가 같은 훅 경로로 모의하고, Task 3의 실제 푸시도 이 훅을 거침 (--no-verify 금지)"
      pattern: "check-site.sh\" \"\\$local_sha\""
---

<objective>
삭제 안내 `data-deletion/index.html`의 `#line` 첫 문단(177행)이 LINE 이메일을 받는다고 적고 있다. 이 문장을 데이터 목록(`.planning/baseline/DATA-INVENTORY.md`) 구간 B LINE 행과 같은 사실로 고친다. 그 행은 「필수: 회원번호, 이름, 프로필 사진. 이메일: 지금 받지 않음」이고, 근거는 Phase 7 D-28 ②(LINE Email address permission 미신청)다. 결정 출처는 07-UAT 테스트 4와 07-REVIEW WR-06이다. 이 수정은 라이브 출력을 바꾸는 내용 커밋이다. 보관 규칙(a86d8931435e, quick 261130-ot8)이 대상을 처리방침·약관과 그 영문판으로 좁혔으므로 `/data-deletion/<날짜>/` 보관본은 만들지 않는다.

이 계획은 세 task로 나뉜다.
1. 실행자(Task 1): fix 커밋 하나를 만든다. `data-deletion/index.html` 한 파일만 담는다.
2. 실행자(Task 2): 그 커밋을 푸시하지 않고 판정한 뒤, 판정을 SUMMARY에 적고 돌아온다.
3. 오케스트레이터(Task 3, `checkpoint:decision` `gate="blocking-human"`): 사용자에게 그 전체 해시의 승인을 받는다. 승인되면 한 번만 fast-forward로 푸시하고 라이브를 확인한다. 검증 뒤 기록을 별도 docs 커밋으로 갱신한다. 이 docs 커밋은 푸시하지 않는다.
   - Task 3을 `checkpoint:human-verify`가 아니라 `checkpoint:decision`으로 둔 까닭은 설정에 있다. 이 저장소는 `workflow.human_verify_mode: end-of-phase`라서, 계획에 둔 human-verify checkpoint는 실행 중에 멈추지 않고 단계 끝으로 미뤄진다(`checkpoints.md` #3309). decision checkpoint는 이 설정의 영향을 받지 않는다. 또 `gate="blocking-human"`은 어떤 모드에서도 자동 승인되지 않는다. 푸시 승인은 일을 막는 결정이므로 이 꼴이 맞다(07-01 푸시 규칙과 같음).

Purpose: 라이브 문서 둘(처리방침 #providers와 삭제 안내 #line)이 LINE 이메일을 서로 다르게 적는다. 심사자는 사이트 문서끼리, 그리고 문서와 앱이 맞는지 본다. 이 어긋남은 Phase 8 시작 전에 끝내기로 한 일 ②다(ROADMAP Phase 8 Notes).
Output:
- fix 커밋 FIX 하나
- `261130-qiy-SUMMARY.md`: FIX_SHA와 verify t2 출력 전문
- (Task 3 뒤) 라이브 반영과 docs 커밋 하나
</objective>

<execution_context>
@~/.claude/gsd-core/workflows/execute-plan.md
@~/.claude/gsd-core/templates/summary.md
</execution_context>

<context>
@CLAUDE.md
@.planning/STATE.md
@.planning/baseline/DATA-INVENTORY.md
@.planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md
@.planning/quick/261130-ot8-archive-rule-scope/261130-ot8-PLAN.md

계획 시점(2026-11-30 19시대 KST)에 확인한 사실이다. 실행할 때는 verify `pre`가 다시 확인한다.
- 선행 조건: 보관 규칙을 좁힌 docs 커밋 `a86d8931435e`가 HEAD의 조상이다. 계획 시점 HEAD는 `2bad90a8e825`이고 작업 트리는 깨끗했다. 이 조건이 거짓이면 아무것도 고치지 않고 멈춘다.
- `origin/main`은 `7fa681e80df4`이다. 07-14에서 푸시한 커밋이고 지금의 라이브다. 검증 스크립트는 이 해시를 라이브 기준 `BASE_LIVE`로 고정해 두었다. 그래서 푸시한 뒤 다시 돌려도 같은 판정이 나온다. 로컬 `main`은 `origin/main`보다 기록 커밋 21개만큼 앞서 있다. 그 21개 가운데 `.planning` 밖을 건드리는 것은 `CLAUDE.md`와 `.claude/CLAUDE.md`뿐이고, 둘 다 사이트 출력에서 빠진다. 따라서 푸시 범위는 기록 커밋 21개와 FIX를 더한 22개다. 기록 커밋은 아직 공개된 적이 없고, 저장소는 공개 저장소다.
- `updated`는 HEAD와 `origin/main`에서 모두 이미 `"2026년 11월 30일"`이다. 그러므로 2026-11-30 KST 안에 푸시하면 updated는 바뀌지 않고, 출력 차이는 #line 문단 한 줄이다. 실행하거나 푸시하는 날짜가 달라지면 아래 「날짜」 규칙을 따른다.
- 앵커 8개(`request`, `location`, `google`, `apple`, `facebook`, `kakao`, `naver`, `line`)는 바꾸지 않는다. 「(제공에 동의한 경우)」는 지금 6번 나온다. LINE 문단에서 빠지므로 고친 뒤에는 5번이다.
- `git config core.hooksPath`는 `.githooks`다. pre-push 훅은 푸시하는 SHA로 `scripts/check-site.sh`를 돌린다.
- `workflow.use_worktrees=false`다. 실행자는 메인 작업 트리에서 차례로 돈다. 이 PLAN과 검증 스크립트는 오케스트레이터의 마지막 docs 커밋 전까지 추적하지 않는 파일로 남는다.
- 검증 스크립트 `261130-qiy-verify.sh`는 계획 시점에 만들었다. 다음 셋을 미리 돌려 보았다.
  - ref 없는 시험 객체(`git commit-tree`. ref·인덱스·작업 트리는 그대로)로 `msg`와 `t2`를 돌렸고 `RESULT pass t2`가 나왔다. check-site 통과, 출력 차이 한 줄, vals 3건과 누출 0, localpaths 0, 훅 통과, 범위 22커밋에 사이트 커밋 1, ff=yes였다.
  - 날짜를 바꾼 시험 객체로 돌렸더니 출력 차이가 「최종 업데이트」 줄과 #line 줄 두 덩어리로 나왔다.
  - 지금 라이브로 `live`를 돌렸더니 빌드·HTTP 세 줄·bytes=same은 통과했다. #line 새 문장만 아직 없어서 실패했다.
- 계획 시점 오케스트레이터 기여 판정: 외부 API 통합·스키마·AI 통합은 감지되지 않았다. 패키지 설치도 없다. 보안 기여(`security_enforcement: true`)는 적용하며, 아래에 `<threat_model>`이 있다.
</context>

## 교체표 (글자의 원본)

옛 줄과 새 줄은 각각 한 줄 전체다. R1은 24칸 들여쓰기를 포함한다. 실행자는 이 글자를 손으로 다시 치지 않는다. 그대로 복사해 Edit의 old_string과 new_string으로 쓴다. 검증 스크립트는 같은 글자를 상수로 가지고 있고, verify `pre`는 아래 R1 새 줄이 스크립트 상수와 같은지도 본다.

#### R1. `data-deletion/index.html` 177행 — `#line` 첫 문단 (사용자 요청 문장 그대로)

옛 줄:
```text
                        <p>LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진, 이메일을 받습니다(제공에 동의한 경우).</p>
```

새 줄:
```text
                        <p>LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.</p>
```

#### R2. `data-deletion/index.html` 7행 — front matter `updated` (verify `pre`가 `DATE_CHANGE=yes`를 찍을 때만 적용)

옛 줄은 `pre`가 찍은 `UPDATED_HEAD` 값으로 만든 `updated: "<UPDATED_HEAD>"` 한 줄이다. 새 줄은 `pre`가 찍은 `KST_TODAY` 값으로 만든 `updated: "<KST_TODAY>"` 한 줄이다. 꼴은 「YYYY년 M월 D일」(월·일 앞에 0 없음)이고 큰따옴표로 감싼다. `DATE_CHANGE=no`이면 이 줄을 건드리지 않는다.

#### M. 커밋 메시지 (글자 그대로. verify `msg`·`t1`이 바이트 단위로 비교한다)

```text
fix: 삭제 안내 LINE 섹션의 받는 항목에서 이메일을 뺌

삭제 안내 #line 첫 문단은 LINE 이메일을 받는다고 적었다. 데이터 목록
구간 B LINE 행과 처리방침 #providers는 이메일을 지금 받지 않는다고
적는다(Phase 7 D-28 ②, LINE Email address permission 미신청).
받는 항목을 회원번호, 이름, 프로필 사진으로 적고 이메일은 지금 받지
않는다고 밝힌다. 07-UAT 테스트 4, 07-REVIEW WR-06.

보관 규칙(a86d8931435e)에 따라 삭제 안내 보관본은 만들지 않는다.
front matter updated는 게시하는 날(KST)이다.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
```

어느 줄도 「#」로 시작하지 않는다. 「#」로 시작하는 줄은 `git commit`의 기본 정리가 지운다. 날짜가 바뀐 경우에도 메시지는 같다.

## 날짜 (updated = 푸시하는 날 KST)

- Task 1: verify `pre`가 `DATE_CHANGE=yes`이면 R2도 함께 적용한다. 이때 numstat은 `2 2`가 된다. t1은 FIX의 updated가 FIX를 커밋한 날(KST)과 같은지 본다. 편집과 커밋 사이에 자정을 넘겨 t1이 날짜로 실패하면, 고치지 않고 멈춰 보고한다.
- Task 3: 푸시 직전에 verify `push-ready`가 `TZ=Asia/Seoul` 오늘 날짜(「YYYY년 M월 D일」 꼴)와 FIX의 updated를 비교한다. 다르면 푸시하지 않는다(자정을 넘김).
  - 이때는 깨끗한 길이 없다. 「fix 한 건」 요구와, 이력을 고치지 않는다는 이 저장소의 관행(ot8·07-01: amend·rebase·reset 금지)이 부딪친다. 그래서 오케스트레이터는 멈추고 사용자에게 사실과 선택지를 보인다.
  - 선택지 (가): 아직 원격에 없는 로컬 FIX를 버리고(`git reset --keep "${FIX}^"`) Task 1·2를 새 날짜로 다시 한다. 새 SHA가 나오므로 판정과 승인도 새로 받는다. 이력 조작이라 사용자가 명시적으로 허락해야 한다.
  - 선택지 (나): 보류한다.
  - 날짜를 그대로 둔 채 푸시하는 길과 사이트 커밋을 하나 더 얹는 길은 사용자 요청과 어긋나므로 선택지로 내지 않는다. 사용자가 먼저 제안하면 그때 다룬다.

## 하지 않는 것 (실행자 금지 사항)

- 푸시하지 않는다. `git push`는 어떤 꼴로도 돌리지 않는다. 푸시는 Task 3에서 오케스트레이터만 한다.
- 사용자에게 승인을 묻지 않는다. Task 2를 마치면 SUMMARY를 쓰고 Task 3 checkpoint로 돌아온다.
- 커밋은 이 작업 전체에서 Task 1의 fix 한 건뿐이다. Task 2에서는 커밋하지 않는다. 이 규칙이 quick 실행 지시의 「task마다 커밋」을 대신한다.
- fix 커밋에는 `data-deletion/index.html` 하나만 넣는다. 모두 스테이징하는 옵션과 커밋할 때 자동으로 스테이징하는 옵션은 쓰지 않는다.
- `privacy-policy/index.html`을 고치지 않는다. `#providers` LINE 칸은 Phase 08.1 몫이다.
- `/data-deletion/<날짜>/` 보관본을 만들지 않는다.
- R1·R2 말고는 다른 문장, 앵커 8개, 다른 파일을 바꾸지 않는다.
- `.planning`에서 고칠 수 있는 파일은 자기 SUMMARY 하나뿐이다. `.planning/STATE.md`, `07-REVIEW-DISPOSITION.md`, ROADMAP, 이 PLAN, 검증 스크립트는 고치지 않는다.
- `--no-verify`, force, 이력 수정(amend·rebase·reset)을 쓰지 않는다. t1·t2가 실패해도 고쳐 맞추지 않고 멈춰 보고한다.
- 사업자 값(`representative`·`biz_reg_no`·`address`·`phone`의 값), 지원 이메일 주소, 로컬 홈 경로, 임시 폴더의 실제 경로를 SUMMARY·커밋 메시지에 쓰지 않는다. verify 출력은 상대 경로와 건수만 찍으므로 그대로 옮기면 된다.
- 커밋은 메시지 파일과 `git commit -F`로 직접 한다. `gsd-tools query commit`은 트레일러를 붙이지 않으므로 쓰지 않는다.
- `sed -i`나 줄 번호로 덮어쓰는 도구를 쓰지 않는다. 교체표 글자를 Edit로만 옮긴다.

<tasks>

<task type="tracer">
  <name>Task 1 (tracer): #line 첫 문단 원본 → fix 커밋 하나 — 교체표 R1(과 날짜가 바뀌면 R2) 적용과 커밋</name>
  <files>data-deletion/index.html</files>
  <precondition>`bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh pre`가 `RESULT pass pre`로 끝난다. 이는 다음 다섯을 뜻한다. 하나라도 아니면 편집하지 않고 멈춰 보고한다. 특히 선행 docs 커밋 줄이 FAIL이면 사용자 요청의 「없으면 멈춤」이다.
  - 선행 docs 커밋 `a86d8931435e`가 HEAD의 조상이다.
  - `origin/main`이 계획 시점 라이브 `7fa681e80df4`이다.
  - 사이트 파일 변경과 스테이징이 없다.
  - 옛 줄이 1번, 새 문장이 0번, 동의 괄호가 6번, 앵커가 8개다.
  - 보관본 폴더가 없다.</precondition>
  <read_first>
    - 이 계획의 「교체표」 R1·R2·M, 「날짜」, 「하지 않는 것」
    - `data-deletion/index.html` 1–10행(front matter)과 174–180행(`#line` 섹션)
    - `.planning/baseline/DATA-INVENTORY.md` 222행(구간 B LINE 행)
  </read_first>
  <action>
    1. precondition 명령을 돌린다. `RESULT pass pre`인지 확인하고, 찍힌 `KST_TODAY`·`UPDATED_HEAD`·`DATE_CHANGE` 줄을 적어 둔다.
    2. 교체표 R1을 Edit 한 번으로 `data-deletion/index.html`에 적용한다. old_string은 R1 옛 줄 한 줄 전체(24칸 들여쓰기 포함)이고 new_string은 R1 새 줄 한 줄 전체다. 새 문장은 사용자 요청 글자 그대로이고 데이터 목록 구간 B LINE 행의 사실과 같다(07-UAT 4, WR-06). 다른 다섯 제공자 문단의 「(제공에 동의한 경우)」, `#line`의 둘째·셋째 문단, 앵커는 건드리지 않는다.
    3. `DATE_CHANGE=yes`일 때만 교체표 R2를 Edit 한 번으로 적용한다. 그러면 updated가 KST 오늘이 된다. `DATE_CHANGE=no`이면 updated를 그대로 둔다.
    4. 커밋 전 점검을 한다. 이 저장소에서는 `bash scripts/check-site.sh`(인자 없음, 작업 트리)가 전역 규칙의 「커밋 전 린터」를 대신한다. `check-site: 통과 (작업 트리, jekyll 3.10.0)`이 아니면 커밋하지 않고 멈춘다.
    5. `git diff --cached --quiet`로 스테이징이 비었는지 본다. 비어 있지 않으면 멈춘다. 이어서 `git add -- data-deletion/index.html`로 한 경로만 스테이징하고, `git diff --cached --name-only`가 정확히 `data-deletion/index.html` 한 줄인지 본다.
    6. 블록 M을 글자 그대로 Write 도구로 저장소 밖 자기 임시 폴더의 파일에 쓴다. 그 파일로 `bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh msg <그 파일>`을 돌려 `RESULT pass msg`를 확인한다. 커밋한 뒤에는 amend가 금지라 메시지를 고칠 수 없으므로, 여기서 파일을 맞춘다. 확인이 끝나면 `git commit -F <그 파일>`로 커밋한다.
    7. `git rev-parse HEAD`로 FIX(40자리)를 얻고 아래 verify를 돌린다. 실패하면 amend·reset으로 고치지 않고 멈춰 보고한다. 커밋은 아직 로컬에만 있으므로 처리는 사용자가 정한다.
  </action>
  <verify>
    <automated>bash -c 'bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh t1 HEAD'</automated>
    <later_check>이 명령과 아래 수용 기준의 HEAD는 실행자가 커밋한 직후의 HEAD, 곧 FIX다. 오케스트레이터의 docs 커밋이 들어간 뒤에 검증하는 사람은 HEAD 자리에 SUMMARY의 `FIX_SHA`를 넣는다.</later_check>
    <fails_when>exit가 0이 아니면 실패다. 다음 가운데 하나라도 해당하면 exit가 0이 아니다.
    - 부모가 하나가 아니다.
    - 선행 docs 커밋이나 라이브 기준이 부모의 조상이 아니다.
    - 커밋 파일이 `M data-deletion/index.html` 한 줄이 아니다.
    - FIX 파일이 「부모 + R1 (+ 날짜가 바뀌면 R2)」와 바이트가 다르다.
    - updated가 「YYYY년 M월 D일」 꼴이 아니거나 커밋한 날 KST와 다르다.
    - 옛 문장이 남았거나, 새 줄이 1이 아니거나, 동의 괄호가 5가 아니다.
    - numstat이 `1 1`(날짜가 바뀐 경우 `2 2`)이 아니다.
    - 앵커 8개가 다르다.
    - privacy-policy/가 라이브 기준과 다르다.
    - data-deletion 아래에 다른 파일이 있다.
    - 메시지가 블록 M과 다르다.</fails_when>
  </verify>
  <acceptance_criteria>
    - `bash -c "bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh t1 HEAD | grep -c -x -F 'RESULT pass t1'"`이 1이다 [HEAD=0 EXPECT==1 @2bad90a8e825]
    - `bash -c "X=\$(git show HEAD:data-deletion/index.html) || exit 2; printf '%s\n' \"\$X\" | grep -c -F '이메일은 지금 받지 않습니다.'"`이 1이다 [HEAD=0 EXPECT==1 @2bad90a8e825]
    - `bash -c "X=\$(git show HEAD:data-deletion/index.html) || exit 2; printf '%s\n' \"\$X\" | grep -c -F 'LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진, 이메일을 받습니다(제공에 동의한 경우).'"`이 0이다 [HEAD=1 EXPECT==0 @2bad90a8e825]
    - `bash -c "X=\$(git show HEAD:data-deletion/index.html) || exit 2; printf '%s\n' \"\$X\" | grep -c -F '(제공에 동의한 경우)'"`가 5다 [HEAD=6 EXPECT==5 @2bad90a8e825 GUARD MUTATION: 다른 제공자 문단의 괄호까지 지우면 5보다 작음]
    - `bash -c "X=\$(git show --name-only --format= HEAD) || exit 2; printf '%s\n' \"\$X\" | grep -c ."`이 1이다 (fix 커밋 파일은 하나) [HEAD=6 EXPECT==1 @2bad90a8e825]
    - `bash -c "X=\$(git log -1 --format=%s HEAD) || exit 2; printf '%s\n' \"\$X\" | grep -c -x -F 'fix: 삭제 안내 LINE 섹션의 받는 항목에서 이메일을 뺌'"`이 1이다 [HEAD=0 EXPECT==1 @2bad90a8e825]
    - `bash -c "X=\$(git diff --name-only 7fa681e80df4 HEAD -- privacy-policy) || exit 2; printf '%s' \"\$X\" | grep -c ."`이 0이다 (처리방침은 라이브 기준 그대로) [HEAD=0 EXPECT==0 @2bad90a8e825 GUARD MUTATION: 처리방침 #providers를 함께 고치면 1]
  </acceptance_criteria>
  <done>`data-deletion/index.html`의 `#line` 첫 문단이 새 문장이다. 날짜가 바뀐 경우에만 updated도 KST 오늘로 바뀌었다. 이 변경이 fix 커밋 하나(FIX)에 들어 있고, 그 커밋에는 이 파일 하나만 있다. check-site(작업 트리)와 verify t1이 통과했다. 푸시하지 않았다.</done>
</task>

<task type="auto">
  <name>Task 2: FIX를 푸시하지 않고 판정 — check-site, 라이브 기준 대비 출력 차이, 값 누출, 로컬 경로, pre-push 훅 모의, 범위. SUMMARY를 쓰고 돌아옴</name>
  <files>.planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md</files>
  <read_first>
    - 이 계획의 「하지 않는 것」과 must_haves (a)
    - `.planning/quick/261130-ot8-archive-rule-scope/261130-ot8-SUMMARY.md` (SUMMARY 꼴의 선례)
  </read_first>
  <action>
    1. `bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh t2 <FIX 40자리>`를 돌린다. 이 명령은 다음을 한 번에 판정하고 푸시는 하지 않는다. 걸리는 시간은 10초 안팎이다.
       - t1 전체.
       - FIX의 사본 check-site로 FIX를 점검한다.
       - 라이브 기준 `7fa681e80df4`와 FIX를 production `--safe`로 각각 빌드하고 `diff -r`로 비교한다. 비교는 스크립트의 mktemp 폴더 안에서 상대 경로로 하고, 끝나면 그 폴더를 지운다.
       - 값 누출을 본다(07-01 「값 누출 점검」 (a)(b)와 범위의 더한 줄. 기준은 `7fa681e80df4`). 더한 줄은 순 diff가 아니라 커밋별 패치(`git log -p 7fa681e80df4..FIX`)에서 본다.
       - 로컬 경로·토큰 꼴을 본다(06-01 `LPX`·`LP`에 macOS 임시 폴더 두 모양을 더함). 이것도 커밋별 패치에서 본다. 중간 커밋에서 더했다 지운 줄도 공개 이력에 남기 때문이다.
       - 실제 훅 경로 `.githooks/pre-push`에 `refs/heads/main <FIX> refs/heads/main <라이브 기준>` 한 줄을 넣어 모의한다.
       - `git log --oneline 7fa681e80df4..FIX` 범위와 그 안의 사이트 커밋 수를 본다.
       - `git fetch origin main` 뒤 fast-forward가 되는지 본다.
    2. `RESULT pass t2`가 아니면 SUMMARY에 출력 전문과 실패 줄을 적고 멈춰 보고한다. 이때는 Task 3으로 넘기지 않는다. 걸린 값 누출은 파일 이름만 찍히므로 그대로 적어도 된다.
    3. `git diff --quiet HEAD -- . ':(exclude).planning' && git diff --cached --quiet`로 작업 트리와 인덱스가 깨끗한지 본다.
    4. `261130-qiy-SUMMARY.md`를 쓴다. front matter는 ot8 SUMMARY 꼴을 따르고 `status: complete`로 둔다. Tasks 1–2가 끝났고 Task 3은 오케스트레이터 몫이라는 것을 본문 「푸시 대기」 절에 적는다. 본문에는 다음을 둔다.
       - `FIX_SHA=<40자리>` 한 줄, `FIX12=<12자리>` 한 줄, `DATE_CHANGE=no|yes` 한 줄. 모두 0열에서 시작하고 SUMMARY 전체에서 한 번씩만 나온다. 검증 스크립트 출력에는 이 세 이름으로 시작하는 줄이 없다(t1은 해시를 `OK t1 fix=<40자리>`로 찍는다). 그러니 이 세 줄은 손으로 한 번만 쓴다. `pre` 출력은 SUMMARY에 붙이지 않는다(`DATE_CHANGE=`가 겹친다).
       - check-site 작업 트리 통과 줄(Task 1) 한 줄과 `RESULT pass t1` 한 줄. t1의 판정 줄 전문은 t2 출력에 이미 들어 있으므로 따로 붙이지 않는다.
       - verify t2 출력 전문을 코드 블록 하나에 그대로 넣는다. 이 블록은 SUMMARY에 한 번만 있다. 다음 줄들이 들어 있다.
         - `check-site: 통과 (커밋 …)` 줄
         - `DIFF …` 줄
         - `vals emitted=…`와 `OK leak …` 줄
         - `OK localpaths 0`, `OK t2 hook pass`
         - `RANGE …` 줄 전부(기록 커밋 21개와 FIX)
         - `OK t2 범위 …`, `OK t2 origin/main=… ff=yes`
         - `RESULT pass t2`
       - 「푸시 대기」 절. 오케스트레이터가 사용자에게 보일 세 가지(전체 해시, 범위, 출력 차이)는 위 `FIX_SHA` 줄과 t2 코드 블록을 가리키는 말로만 적는다. `DIFF`·`RANGE`·`OK`·`RESULT`·`check-site:` 줄을 이 절에 다시 옮겨 적지 않는다(SUMMARY 줄 수를 세는 수용 기준이 어긋난다). 푸시하면 기록 커밋 21개가 처음 공개된다는 사실도 이 절에 적는다.
       - 사업자 값, 지원 이메일 주소, 홈 경로, 임시 폴더 실제 경로는 쓰지 않는다.
    5. SUMMARY를 커밋하지 않는다. 그다음 Task 3 checkpoint로 돌아온다. 돌려주는 글에는 FIX 전체 해시, RANGE 줄, DIFF 줄, `RESULT pass t2`를 담는다(돌려주는 글은 SUMMARY가 아니므로 줄을 옮겨도 된다). 사용자에게 직접 묻지 않는다.
  </action>
  <verify>
    <automated>bash -c 'Q=.planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06; FIX=$(sed -nE "s/^FIX_SHA=([0-9a-f]{40})$/\1/p" "${Q}/261130-qiy-SUMMARY.md" | head -n 1); test -n "${FIX}" && bash "${Q}/261130-qiy-verify.sh" t2 "${FIX}"'</automated>
    <later_check>푸시 뒤에 다시 돌려도 같은 판정이 나온다. 출력 차이와 범위는 고정한 라이브 기준 `7fa681e80df4`로 보기 때문이다. origin 줄은 `pushed`로 바뀌어도 통과다.</later_check>
    <fails_when>exit가 0이 아니면 실패다. 다음 가운데 하나라도 해당하면 exit가 0이 아니다.
    - SUMMARY에 `FIX_SHA`가 없다.
    - t1이 실패한다.
    - FIX에서 check-site가 실패한다.
    - 출력 차이 파일이 `data-deletion/index.html` 하나가 아니다.
    - 차이 줄이 #line 문단 한 쌍이 아니다(날짜가 바뀐 경우 「최종 업데이트」 한 쌍이 더 있을 수 있다).
    - 값 누출이 1건 이상이다.
    - 로컬 경로·토큰 꼴이 1건 이상이다.
    - 훅 모의가 실패한다.
    - 범위의 사이트 커밋이 FIX 하나가 아니다.
    - origin/main이 라이브 기준과 다르면서 FIX도 포함하지 않는다.</fails_when>
  </verify>
  <acceptance_criteria>
    - `bash -c "grep -c -x -F 'RESULT pass t2' .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md"`이 1이다 [HEAD=error:2 EXPECT==1 @2bad90a8e825]
    - `bash -c "grep -c -E '^FIX_SHA=[0-9a-f]{40}$' .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md"`이 1이다 [HEAD=error:2 EXPECT==1 @2bad90a8e825]
    - `bash -c "grep -c -E '^DIFF [<>] ' .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md"`이 2다(`DATE_CHANGE=yes`이면 4) [HEAD=error:2 EXPECT==2 @2bad90a8e825]
    - `bash -c "grep -c -x -F 'OK localpaths 0' .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md"`이 1이다 [HEAD=error:2 EXPECT==1 @2bad90a8e825]
    - `bash -c "grep -c -E '/Users/[A-Za-z0-9._-]+|/private/(var|tmp)/[A-Za-z0-9._-]+|/var/folders/[A-Za-z0-9._-]+' .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md"`가 0이다 [HEAD=error:2 EXPECT==0 @2bad90a8e825 GUARD MUTATION: 임시 폴더 실제 경로나 홈 경로를 SUMMARY에 옮기면 1 이상]
    - `bash -c "grep -c -E '^OK t2 origin/main=7fa681e80df4 ff=yes$' .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md"`이 1이다 (Task 2 때 아직 푸시하지 않았다는 기록. 푸시 뒤에 다시 봐도 같음) [HEAD=error:2 EXPECT==1 @2bad90a8e825 GUARD MUTATION: 실행자가 판정 전에 푸시했으면 그 줄이 `pushed`라 0]
  </acceptance_criteria>
  <done>FIX는 푸시하지 않은 상태로 판정을 모두 통과했다: check-site, 출력 차이 한 줄, 누출 0, 경로 0, 훅 모의, 범위의 사이트 커밋 1, ff 가능. SUMMARY에 FIX_SHA와 t2 출력 전문이 있다. 실행자는 커밋을 더하지 않고 Task 3 checkpoint로 돌아왔다.</done>
</task>

<task type="checkpoint:decision" gate="blocking-human">
  <name>Task 3 (오케스트레이터 전용): FIX 전체 해시 푸시 승인 → 한 번 fast-forward 푸시 → Pages 빌드 → 라이브 확인 → 검증 뒤 별도 docs 커밋</name>
  <files>.planning/STATE.md, .planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md, .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md</files>
  <decision>Task 1–2가 판정한 fix 커밋 FIX(전체 해시)를 `main`에 한 번 fast-forward로 푸시해 라이브에 올릴지 정한다</decision>
  <context>
    이 task는 실행자가 아니라 오케스트레이터가 한다. 실행자는 Task 2 끝에서 이 checkpoint로 돌아온다. FIX는 아직 로컬에만 있다. SUMMARY에는 FIX_SHA, 범위(RANGE), 출력 차이(DIFF), `RESULT pass t2`가 있다.
    오케스트레이터는 사용자에게 다음 넷을 보인다.
    - FIX 전체 해시(40자리).
    - `git log --oneline 7fa681e80df4..<FIX>` 전부. 기록 커밋 21개와 FIX다. 이 기록 커밋들이 공개 저장소에 처음 올라간다는 사실도 함께 적는다.
    - 출력 차이(SUMMARY의 DIFF 줄).
    - check-site·누출·경로·훅 판정 줄.
    그 정확한 SHA의 푸시를 승인하는지 묻는다. 권고를 낸다면 오케스트레이터 의견이라고 밝히고 선택지 글에는 붙이지 않는다. 승인은 이 푸시 한 번에만 쓴다.
  </context>
  <options>
    <option id="push">
      <name>그 전체 해시를 한 번 fast-forward로 푸시</name>
      <pros>라이브 처리방침 #providers와 삭제 안내 #line이 LINE 이메일을 같은 사실로 적게 된다. Phase 8 선행 작업 ②가 끝난다</pros>
      <cons>기록 커밋 21개가 공개 저장소에 처음 올라간다(값 누출·로컬 경로 점검은 t2에서 0건)</cons>
    </option>
    <option id="hold">
      <name>보류 (푸시하지 않음)</name>
      <pros>범위나 차이를 더 볼 시간이 생긴다. FIX는 로컬에 그대로 남는다</pros>
      <cons>라이브 두 문서가 계속 다르게 적는다. 날짜를 넘기면 「날짜」 절의 처리가 필요하다</cons>
    </option>
  </options>
  <resume-signal>사용자가 FIX 전체 해시를 보고 push(또는 그 SHA를 적은 승인)나 hold로 답한다. hold·stop이면 푸시하지 않고 끝낸다.</resume-signal>
  <after-approval>
    push 답을 받은 뒤의 순서다.
    2. 푸시 직전에 `bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh push-ready "${FIX}"`를 돌린다. `RESULT pass push-ready`가 아니면 푸시하지 않고 멈춰 보고한다. 이 명령은 다음을 본다.
       - KST 오늘이 FIX의 updated와 같다. 다르면 「날짜」 절대로 멈춘다.
       - `git fetch` 뒤 origin/main이 `7fa681e80df4`이고 FIX의 조상이다.
       - HEAD가 FIX이다.
       - 인덱스와 사이트 파일이 깨끗하다.
    3. `git push origin "${FIX}:refs/heads/main"`을 딱 한 번 돌린다. 전체 해시를 쓰고, `${FIX}`처럼 중괄호를 붙인다(zsh `:r` 수식자 함정). pre-push 훅이 check-site를 돈다. `--no-verify`, force, 두 번째 푸시는 쓰지 않는다. 거부되면(훅 실패, non-fast-forward) 다시 시도하지 않고 멈춰 보고한다.
    4. Pages 빌드를 기다린다. `gh api repos/SlimPumpkin/runningpencil.com/pages/builds/latest`를 읽어 `.commit`이 FIX이고 `.status`가 `built`일 때까지 본다. 간격은 20초, 최대 10분이다. 기다리는 방법은 하네스가 허용하는 것(백그라운드 실행이나 until-loop)을 쓴다. `errored`이거나 시간을 넘기면 멈춰 보고한다.
    5. `bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh live "${FIX}"`를 돌린다. `RESULT pass live`여야 한다. 이 명령은 다음을 본다(GitHub Pages는 max-age 600이라 URL에 `?cb=<FIX 12자리>`를 붙인다).
       - origin/main = FIX.
       - FIX의 Pages 빌드가 built이고, updated가 빌드한 날 KST와 같다.
       - `/data-deletion/`·`/privacy-policy/`·`/terms/`가 200이고, 제목이 check-site EXPECTED_TITLES와 같고, 본문이 FIX 로컬 빌드와 bytes=same이다.
       - `/data-deletion/`에서 #line 새 줄이 1번, 옛 문장이 0번이다.
       FAIL이면 멈추고 사용자에게 보고한다. 되돌리기(`git revert` 커밋을 새 승인으로 푸시)는 사용자가 승인할 때만 한다.
    6. 라이브가 OK이면 SUMMARY 끝에 「Task 3 푸시·라이브」 절을 더한다. 넣을 것은 다음 넷이다.
       - 승인 사실과 `PUSHED_SHA=<40자리>`.
       - 빌드 줄 `OK 빌드 … built …`.
       - verify live 출력 전문(t2 코드 블록과 다른 코드 블록. live 줄은 Task 2 수용 기준이 세는 줄과 겹치지 않는다).
       - 푸시 시각(KST).
       그다음 quick 흐름대로 검증자(VERIFICATION.md)를 돈다.
    7. 검증 뒤 기록을 별도 docs 커밋 하나로 갱신한다. 내용 커밋과 섞지 않는다. 고칠 곳은 글자로 찾고 줄 번호로 찾지 않는다.
       - `.planning/STATE.md` `### Pending Todos`: 「Phase 8 시작 전 ②: 삭제 안내 `#line`을」로 시작하는 글머리를 지운다. 남는 항목이 없으면 절 머리는 두고 「없음」 한 줄을 둔다.
       - `.planning/STATE.md` 「Phase 7 후속」의 첫 글머리: 「코드 리뷰 처분 9건 open」을 「코드 리뷰 처분 8건 open」으로 바꾼다. 「WR-06(LINE 이메일)은 Pending Todos ②로 처리 예정.」은 「WR-06(LINE 이메일)은 fixed (`<FIX12>`, quick 261130-qiy).」로 바꾼다. 같은 줄의 WR-07 문구는 그대로 둔다.
       - `.planning/STATE.md` `### Quick Tasks Completed` 표에 행을 더한다. 꼴은 261130-ot8 행과 같다. ID 칸은 `261130-qiy`이고, 설명 칸은 「삭제 안내 #line LINE 이메일 문장을 데이터 목록 구간 B에 맞춤 (07-UAT 4, WR-06), 푸시·라이브 확인」이다. 날짜, FIX 앞 7자리, `Verified`, 폴더 링크 `[261130-qiy-data-deletion-line-email-fix-wr-06](./quick/261130-qiy-data-deletion-line-email-fix-wr-06/)`을 넣는다. `Last activity` 줄과 front matter의 last_activity 값은 quick 흐름대로 갱신한다.
       - `.planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md`: 머리말 WR-06의 `disposition: open`을 `disposition: fixed`로, `open: 9`를 `open: 8`로 바꾼다. 표의 「| WR-06 | warning | open | - |」 행은 Disposition을 `fixed`로 바꾸고 Source 칸을 WR-07 행과 같은 꼴로 채운다. 넣을 글은 「`<FIX12>` — 07-UAT 4 결정대로 삭제 안내 #line을 데이터 목록 구간 B와 같은 사실로 고침(LINE 이메일은 지금 받지 않음). 처리방침 #providers 「받는 항목」 칸은 Phase 08.1 개정 때 (quick 261130-qiy)」이다. Source 칸에 「|」를 쓰지 않는다. `recorded`와 다른 행은 그대로 둔다.
       - quick 산출물: 이 PLAN, 검증 스크립트, SUMMARY, VERIFICATION.md.
       - ROADMAP은 고치지 않는다(ot8 때 Phase 8 Notes ①도 그대로 두었다).
       - 커밋 전에 경로를 이름으로 주어 스테이징한다. 그다음 `bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh docs "${FIX}"`가 `RESULT pass docs`인지 본다. 이 명령은 다음 넷을 본다. 이어서 작업 트리 `bash scripts/check-site.sh`가 통과하는지 본다.
         - 스테이징이 모두 `.planning`이다.
         - FIX가 HEAD의 조상이다.
         - 스테이징 diff에 값 누출이 0이다.
         - 스테이징 diff에 로컬 경로가 0이고 HOME이 0이다.
       - 메시지: `docs(quick-261130-qiy): 삭제 안내 #line 수정 후속 — STATE 할 일 ② 정리, WR-06 fixed`와 본문 몇 줄, 그리고 Co-Authored-By 트레일러다. 「#」로 시작하는 줄을 쓰지 않고, `git commit -F`로 커밋한다.
       - 이 docs 커밋은 푸시하지 않는다. 푸시는 한 번이라는 규칙 때문이다. STATE 「Phase 7 후속」의 「`.planning/` 기록 커밋이 원격에 없음 … 다음 사이트 푸시 때 함께 올라감」 줄은 그대로 맞으므로 둔다.
       - 마감 자기 점검(docs 커밋 뒤, 오케스트레이터가 돌림. 검증자가 도는 시점에는 아직 거짓이라 must_haves에 넣지 않았다). 다섯 줄이 모두 맞아야 한다. 하나라도 아니면 사용자에게 보고한다.
         - `bash -c "grep -c -E '^- Phase 8 시작 전 ②' .planning/STATE.md"`가 0이다 [HEAD=1 EXPECT==0 @2bad90a8e825]
         - `bash -c "grep -c -F 'Pending Todos ②로 처리 예정' .planning/STATE.md"`가 0이다 [HEAD=1 EXPECT==0 @2bad90a8e825]
         - `bash -c "grep -c -x -F 'open: 8' .planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md"`이 1이다 [HEAD=0 EXPECT==1 @2bad90a8e825]
         - `bash -c "grep -c -x -F '| WR-06 | warning | open | - |' .planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md"`이 0이다 [HEAD=1 EXPECT==0 @2bad90a8e825]
         - `bash -c "X=\$(git show --name-only --format= HEAD) || exit 2; printf '%s\n' \"\$X\" | grep -c -v '^\.planning/'"`이 0이다 (docs 커밋은 .planning만) [HEAD=0 EXPECT==0 @2bad90a8e825]
  </after-approval>
  <verify>
    <automated>bash -c 'Q=.planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06; FIX=$(sed -nE "s/^FIX_SHA=([0-9a-f]{40})$/\1/p" "${Q}/261130-qiy-SUMMARY.md" | head -n 1); test -n "${FIX}" && bash "${Q}/261130-qiy-verify.sh" live "${FIX}"'</automated>
    <later_check>`live`는 origin/main이 FIX와 정확히 같기를 요구한다. 그래서 푸시 직후와 그 뒤의 검증자에게 맞다. 뒤에 다른 사이트 푸시가 생긴 다음 다시 볼 때는 그 줄 대신 `git merge-base --is-ancestor "${FIX}" origin/main`으로 본다.</later_check>
    <fails_when>exit가 0이 아니면 실패다. 다음 가운데 하나라도 해당하면 exit가 0이 아니다.
    - origin/main이 FIX가 아니다.
    - FIX의 Pages built 기록이 없다.
    - updated가 빌드한 날 KST와 다르다.
    - 세 URL 가운데 하나라도 200이 아니거나, 제목이 다르거나, 바이트가 FIX 로컬 빌드와 다르다.
    - 라이브 `/data-deletion/`에 새 줄이 1번이 아니거나 옛 문장이 남았다.</fails_when>
  </verify>
  <acceptance_criteria>
    - `bash -c "Q=.planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06; FIX=\$(sed -nE 's/^FIX_SHA=([0-9a-f]{40})\$/\\1/p' \"\${Q}/261130-qiy-SUMMARY.md\" | head -n 1); bash \"\${Q}/261130-qiy-verify.sh\" live \"\${FIX}\" | grep -c -x -F 'RESULT pass live'"`이 1이다 (계획 시점 라이브 7fa681e80df4로 돌리면 #line 줄만 FAIL) [HEAD=0 EXPECT==1 @2bad90a8e825]
  </acceptance_criteria>
  <done>사용자가 승인한 FIX 하나를 한 번 fast-forward로 푸시했다. Pages 빌드가 built이고, 라이브 세 URL이 200이며 제목이 같고 FIX 빌드와 바이트가 같다. 라이브 `#line`에 새 문장이 있다. 검증 뒤 기록 갱신은 별도 docs 커밋으로 했고(마감 자기 점검 다섯 줄 통과), 그 커밋은 푸시하지 않았다.</done>
</task>

</tasks>

<threat_model>
## Trust Boundaries

| Boundary | Description |
|----------|-------------|
| 로컬 저장소 → 공개 원격(main = 배포) | 푸시하면 FIX와 아직 공개되지 않은 기록 커밋 21개가 공개 저장소와 라이브 사이트에 함께 올라간다 |
| 사이트 문서 → 심사자·이용자 | 삭제 안내 본문은 소셜 로그인 제공자·스토어 심사가 읽는 법적 안내다. 데이터 목록과 다른 사실을 적으면 심사와 신뢰를 해친다 |
| 실행자 → 오케스트레이터·사용자 | 푸시 승인은 사용자만 한다. 실행자가 대신 승인하거나 푸시하면 이 경계가 무너진다 |

## STRIDE Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation Plan |
|-----------|----------|-----------|----------|-------------|-----------------|
| T-qiy-01 | Information Disclosure | 푸시 범위 `7fa681e80df4..FIX`(기록 커밋 21개 + FIX)와 SUMMARY·docs 커밋 | high | mitigate | verify t2가 `_data/company.yml`의 `representative`·`biz_reg_no`·`address`·`phone` 값으로 세 곳을 본다: `.planning` 트리(`git grep`), 범위 메시지, 범위의 커밋별 패치(`git log -p`)에서 더한 줄. 값은 찍지 않고 건수만 낸다. 같은 커밋별 패치의 더한 줄은 06-01 LPX에 임시 폴더 두 모양을 더한 정규식으로도 본다. Task 3 docs 커밋 직전에는 verify docs가 스테이징 diff를 같은 방식과 HOME 문자열로 본다. 사용자는 승인 전에 RANGE 전부를 본다 |
| T-qiy-02 | Tampering | `data-deletion/index.html` 라이브 출력 | medium | mitigate | t1이 FIX 파일을 「부모 + 교체표」 기대 파일과 바이트 단위로 비교한다. 앵커 8개, 동의 괄호 5, 처리방침 불변, 보관본 없음도 본다. t2는 라이브 기준과 FIX를 production으로 빌드해 차이가 #line 문단 한 줄(날짜가 바뀌면 「최종 업데이트」 한 줄 더)인지 본다 |
| T-qiy-03 | Elevation of Privilege | 푸시 권한 (실행자 푸시, 승인 없는 SHA, 두 번 푸시, 훅 우회) | high | mitigate | 실행자 금지 사항에 푸시와 승인 요청을 넣었다. 푸시는 오케스트레이터가 사용자가 본 전체 해시 하나로 `git push origin "${FIX}:refs/heads/main"` 한 번만 한다. `--no-verify`와 force는 금지다. Task 2 수용 기준은 실행자가 판정할 때 origin/main이 라이브 기준 그대로였다는 기록(`OK t2 … ff=yes` 줄)을 본다. Task 3은 `checkpoint:decision` `gate="blocking-human"`이라 어떤 모드에서도 자동 승인되지 않는다. verify live는 origin/main = FIX를 본다 |
| T-qiy-04 | Repudiation | front matter updated와 게시일 | low | mitigate | t1은 updated = 커밋한 날 KST를 본다. Task 3은 푸시 직전 KST 날짜를 다시 확인하고, 자정을 넘겼으면 푸시하지 않고 사용자에게 묻는다. verify live는 updated = Pages 빌드한 날 KST를 본다 |
| T-qiy-05 | Denial of Service | 깨진 빌드나 배포가 라이브에 올라감 | medium | mitigate | 다음 네 단계를 거친다: check-site(작업 트리, 그리고 FIX의 사본), 실제 훅 경로 모의, 푸시 때의 실제 훅, Pages built 확인. 그 뒤 세 URL의 200·제목·바이트를 본다. 라이브가 FAIL이면 멈춰 보고하고, 되돌리기(`git revert`와 새 승인 푸시)는 사용자 승인 뒤에만 한다 |
| T-qiy-06 | Tampering | 법적 본문 사실 (데이터 목록 밖 내용) | low | mitigate | 새 문장은 사용자 요청 글자 그대로이고 구간 B LINE 행(Phase 7 D-28 ②)과 같은 사실이다. 처리방침은 이번에 바꾸지 않는다(08.1 몫, t1 「처리방침 그대로」) |
| T-qiy-SC | Tampering | npm/pip/cargo installs | high | mitigate | 이 작업은 패키지를 설치하지 않는다 |
</threat_model>

<verification>
- [ ] `bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh t2 <FIX_SHA>`가 `RESULT pass t2`로 끝난다 (t1 포함, 푸시 뒤 다시 돌려도 같음)
- [ ] `bash .planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-verify.sh live <FIX_SHA>`가 `RESULT pass live`로 끝난다 (Task 3 뒤)
- [ ] 범위 `7fa681e80df4..FIX`에서 사이트 파일을 건드린 커밋은 FIX 하나이고, FIX는 `data-deletion/index.html` 하나만 담았다 (t1·t2). 기록 갱신 docs 커밋은 검증 뒤에 생기므로 여기서 보지 않는다(Task 3 마감 자기 점검)
</verification>

<success_criteria>
- 라이브 삭제 안내 `#line` 첫 문단이 「LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.」이고, 처리방침 #providers와 데이터 목록 구간 B LINE 행과 사실이 같다
- 출력 차이는 그 문단 한 줄뿐이다. 날짜가 바뀐 경우에만 「최종 업데이트」 줄이 더 바뀐다. 앵커 8개와 다른 문서는 그대로다. 보관본은 없다
- 사용자가 승인한 FIX 하나를 한 번 fast-forward로 푸시했다. 라이브 `/data-deletion/`·`/privacy-policy/`·`/terms/`가 200이고 제목이 그대로다
- (검증 뒤 오케스트레이터 docs 커밋) 07-REVIEW WR-06은 fixed이고 open은 8건이다. STATE의 할 일 ②는 지워졌다
</success_criteria>

<output>
실행자는 Task 2 끝에 `.planning/quick/261130-qiy-data-deletion-line-email-fix-wr-06/261130-qiy-SUMMARY.md`를 만든다. front matter는 `status: complete`이고, 본문에는 `FIX_SHA=<40자리>` 줄과 verify t2 출력 전문을 둔다. 실행자는 SUMMARY, 이 PLAN, 검증 스크립트, STATE.md를 커밋하지 않는다. Task 3 뒤 오케스트레이터가 SUMMARY에 「Task 3 푸시·라이브」 절을 더한다. 그리고 VERIFICATION.md와 함께 별도 docs 커밋 하나로 처리한다.
</output>
