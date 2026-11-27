---
phase: 07-privacy-policy-rewrite
plan: 01
subsystem: testing
tags: [baseline, playwright, privacy-policy, anchors, negative-control, positive-control, scratch-tools]
status: complete

# Dependency graph
requires:
  - phase: 06-data-deletion-rewrite
    provides: "Phase 6 스크래치의 lib.sh(복사해 고침)와 승인된 pw/ 사본(playwright 1.59.1·pngjs 7.0.0), p6-deletion.mjs"
provides:
  - "07-EVIDENCE.md 머리 규칙(공개 저장소 규칙, 표식 줄·보류 규칙)과 `## 07-01 기준`: BASE_SHA=256fa25e26d5, BASE_LIVE=a7e96c9c4201, APP_BASE=86f88157b3dc, check-site 통과, OK HTTP 다섯 줄, OK base privacy robots=1 temp=1 u10=15 docmailto=0 ids=0 srcvalues=1, appcheck7 줄(iOS 세 필드 포함), vals filled=3 emitted=3, leak 0, OK site-clean 07-01-t1"
  - "07-EVIDENCE.md `## 07-01 도구`: PW_VERSION=1.59.1, PW_SOURCE=copy-p6, 기준 음성(FAIL pp draft, FAIL privacy), FIX_OBJ=0c2ee926fd31·NEG_OBJ=d07c3dd21897, 양성 PASS pp fixture·PASS privacy(OK 네 줄, 앵커 68줄), 음성 FAIL pp fixture·FAIL privacy, TOOLS_BASE=OK, OK site-clean 07-01-t3"
  - "스크래치 $W(저장소 옆 -p7-scratch, 커밋 안 함): lib.sh(함수 열넷), p7-check.sh, pw/(복사본, p7-privacy.mjs, p6-deletion.mjs), fix/privacy-policy.html·fix/privacy-neg.html, 기준 빌드 $W/base, 시험 빌드 $W/fix·$W/neg"
  - "스크래치 ref refs/p7-scratch/07-01-fix·07-01-neg (시험 객체 gc 방지, 푸시 안 함)"
affects: [07-02, 07-03, 07-04, 07-05, 07-06, 07-07, 07-08, 07-09, 07-10, 07-11, 07-12, 07-13, 07-14]

# Actuals (#2632)
actuals:
  tokens: 3651     # chars/4 over 07-EVIDENCE.md (이 계획이 만든 저장소 파일, 14605자. SUMMARY 제외). 스크래치 도구 셋(lib.sh·p7-check.sh·p7-privacy.mjs, 39118자 ≈ 9780)은 저장소 밖이라 넣지 않음
  tasks: 3
  commits: 0       # 측정값: git rev-list --count plan_head_before..HEAD. 기록 전용 계획이라 task 커밋이 없고, EVIDENCE와 이 SUMMARY는 바로 뒤 docs 커밋 하나로, STATE·ROADMAP은 그 뒤 기록 커밋으로 들어간다 (Phase 6 06-01과 같은 방식)
plan_head_before: 256fa25e26d5b1b0a9592d88b6ef4b65f33030ff
plan_head_after: 256fa25e26d5b1b0a9592d88b6ef4b65f33030ff

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "처리방침 grep 판정은 p7-check.sh 하나로: structure·rules·figures·markers·요구사항(PRIV-01~11, D-30, D-34, D-31)·source 줄, 끝 줄 PASS pp <모드> / FAIL pp <모드>, 종료 코드 0/1. fixture 모드는 structure·rules·figures·markers·PRIV-07·D-30 책임자 줄·source만 보고 나머지는 skip"
    - "처리방침 화면 판정은 p7-privacy.mjs 하나로: 두 엔진 × 375·1280에서 문서 한 줄(title·h1·robots·ids 17 순서·toc 16·figures·overflow)과 앵커 열일곱 줄(ok/ok-end), 끝 줄 PASS privacy / FAIL privacy"
    - "markers 줄은 `OK pp markers gates=<본문 수> date=<본문 수> gate-ids=<본문·원본 번호 합집합> src-gates=<n> src-date=<n> file-gates=<n> file-date=<n>` 한 줄이다. front matter `updated`의 날짜 표식은 본문 밖이라 `date`에 들지 않는다(07-08 date=2). final은 여섯 수가 모두 0"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md
    - .planning/phases/07-privacy-policy-rewrite/07-01-SUMMARY.md
  modified: []

key-decisions:
  - "Playwright는 설치하지 않고 Phase 6 스크래치의 승인된 1.59.1 사본(package.json·pnpm-lock.yaml·node_modules)을 cp -pR로 복사했다 (T-07-SC). node_modules의 링크는 상대 경로라 사본 안에서 풀린다"
  - "vals는 Phase 6과 달리 기준 커밋에 이미 있던 값을 빼지 않는다(네 키는 _data/company.yml에만 있으므로 빼면 emitted=0이 된다). 지금 값이 있는 키는 셋(phone 빈 값)이라 vals filled=3 emitted=3"
  - "p7-check.sh의 목차 대조(toc=<링크 수>/<맞은 수>)는 출력의 실제 id 가운데 목차 뒤 16개와 순서대로 맞춘다. 대상이 빠진 링크도 잡는다(음성 toc=16/15)"
  - "PRIV-06의 본문 mailto 최소 수는 draft·final 모드에서 2(환경 변수 P7_MAILTO_MIN으로 바꿀 수 있음). 실제 값 빌드만 이 두 모드로 돌린다는 전제"
  - "요구사항 BIZ-06·PRIV-07은 완료 처리하지 않았다. 이 계획은 기준과 판정 도구만 만들고, 처리방침 재작성과 _data 연결 확인은 뒤 계획(07-09~07-11) 몫이다"

patterns-established:
  - "뒤 계획들은 후보 빌드마다 `bash \"$W/p7-check.sh\" <출력 HTML> <원본 HTML> <draft|final>`와 `pnpm --dir \"$W/pw\" exec node p7-privacy.mjs http://127.0.0.1:<포트>`를 돌린다"
  - "스크래치 build는 $W/<이름>을 통째로 지우므로 원고 파일을 빌드 이름 폴더에 두면 빌드 뒤 시험 객체에서 되살리거나 다른 폴더에 둔다"

requirements-completed: []

coverage:
  - id: D1
    description: "기준 커밋·원격 main·앱 HEAD 기록, 기준을 운영과 같은 빌드로 서빙해 다섯 URL 200·기대 제목, 기준 처리방침 robots=1 temp=1 u10=15 docmailto=0 ids=0 srcvalues=1, appcheck7, 값 누출 0"
    requirement: "BIZ-06"
    verification:
      - kind: integration
        ref: "07-01-PLAN.md Task 1 <verify> (Task 3 뒤 다시 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D2
    description: "Playwright 1.59.1을 설치 없이 Phase 6 사본에서 복사, p7-check.sh·p7-privacy.mjs가 기준 처리방침에서 FAIL(종료 코드 1)"
    verification:
      - kind: integration
        ref: "07-01-PLAN.md Task 2 <verify> (exit 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "양성 시험 객체에서 PASS pp fixture·PASS privacy(두 엔진 × 두 폭 OK, 앵커 68줄), 음성 시험 객체에서 FAIL pp fixture·FAIL privacy, 보호책임자 줄 officer=1(_data에서 옴)"
    requirement: "PRIV-07"
    verification:
      - kind: e2e
        ref: "07-01-PLAN.md Task 3 <verify> (exit 0)"
        status: pass
    human_judgment: false

duration: 약 25분
completed: 2026-11-27
---

# Phase 7 Plan 01: 처리방침 기준·판정 도구 Summary

**사이트 파일을 고치기 전 HEAD `256fa25e26d5`를 기준으로 운영과 같은 빌드·서빙·제목·처리방침 개수까지 기록하고, 처리방침 판정 도구 `p7-check.sh`(grep)와 `p7-privacy.mjs`(Playwright 1.59.1 사본)가 기준·음성에서는 FAIL, 17개 구간 양성 시험 객체에서는 PASS를 내는 것을 세 대조로 증명했다**

## Performance

- **Duration:** 약 25분 (계획 읽기 포함)
- **Started:** 2026-11-27T14:17:35Z
- **Completed:** 2026-11-27T14:30Z 무렵
- **Tasks:** 3
- **Files modified:** 저장소 2개(07-EVIDENCE.md 새로 만듦, 이 SUMMARY), 사이트 파일 0개

## Accomplishments

- `07-EVIDENCE.md`를 만들고 머리 규칙과 `## 07-01 기준`을 적었다. 기준 `BASE_SHA=256fa25e26d5`와 원격 main `BASE_LIVE=a7e96c9c4201`의 `.planning/` 밖 트리가 같다. 기준 빌드의 다섯 문서가 200·기대 제목이고, 기준 처리방침 개수가 계획 때 센 값(robots=1 temp=1 u10=15 docmailto=0 ids=0 srcvalues=1)과 같다
- 앱 저장소는 읽기만 했다. `APP_BASE=86f88157b3dc`, `appcheck7` 줄은 Facebook·Analytics 키 다섯이 모두 0, `ios-min=15.6 ios-tracking-desc=0 ios-att-refs=0` (D-07 앱 작업 전 상태)
- 값 누출 기준: `representative`·`biz_reg_no`·`address` 값이 `.planning/`과 커밋 메시지에 0건 (`leak .planning=0 messages=0`)
- 스크래치 `$W/lib.sh`(함수 열넷: Phase 6 열에 `vals` 새 사양, `allvals`·`sect`·`appcheck7`), `$W/p7-check.sh`, `$W/pw/p7-privacy.mjs`를 만들었다
- 세 대조: 기준 `FAIL pp draft`·`FAIL privacy` → 양성 `PASS pp fixture`·`PASS privacy` → 음성(`class="x"`, `history` 삭제) `FAIL pp fixture`·`FAIL privacy`. `TOOLS_BASE=OK`

## Task Commits

이 계획은 기록 전용이라 task별 커밋이 없다. 세 task의 결과는 모두 `07-EVIDENCE.md`에 쌓이고, 계획 `<output>`대로 EVIDENCE와 이 SUMMARY를 docs 커밋 하나로, STATE·ROADMAP은 그 뒤 기록 커밋으로 넣는다 (Phase 6 06-01과 같은 방식).

1. **Task 1: 기준·앱 상태·값 누출 기준 (tracer)** — docs 커밋에 포함. tracer 게이트: Task 1 verify를 다시 돌려 exit 0, 펼침 진행
2. **Task 2: Playwright 사본 복사, 두 도구 작성, 기준 음성 판정** — docs 커밋에 포함
3. **Task 3: 양성·음성 시험 객체 판정** — docs 커밋에 포함

**Plan metadata:** `b6d3251` (EVIDENCE·SUMMARY docs), `3a2be42` (STATE·ROADMAP 기록. 실행 시작 때 이미 고쳐져 있던 STATE.md의 「Phase 07 execution started」 변경도 같은 파일이라 함께 들어감), 그 뒤 보충 docs 커밋 하나(도구 보정 기록, Deviation 4)

## Files Created/Modified

- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` — Phase 7 판정 기록 (머리 규칙, `## 07-01 기준`, `## 07-01 도구`)
- `.planning/phases/07-privacy-policy-rewrite/07-01-SUMMARY.md` — 이 문서
- 저장소 밖 스크래치(커밋 안 함): `$W/lib.sh`, `$W/p7-check.sh`, `$W/pw/p7-privacy.mjs`, `$W/pw/p6-deletion.mjs`(복사본), `$W/fix/privacy-policy.html`, `$W/fix/privacy-neg.html`, 빌드 `$W/base`·`$W/fix`·`$W/neg`

## Decisions Made

- frontmatter `key-decisions` 다섯 줄과 같다. 요약: 설치 없이 복사, `vals`는 기준 값 제외를 하지 않음, 목차 대조는 실제 id 기준, PRIV-06 mailto 최소 2(draft·final), BIZ-06·PRIV-07은 뒤 계획에서 완료

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] `build fix`가 시험 원고 폴더를 지움**
- **Found during:** Task 3
- **Issue:** 계획은 시험 원고를 `$W/fix/privacy-policy.html`·`$W/fix/privacy-neg.html`에 두고 `build fix`를 부르는데, `build`는 `$W/fix`를 통째로 지운다. 그대로면 뒤의 `p7-check.sh … "$W/fix/privacy-policy.html" fixture`가 원본을 찾지 못한다
- **Fix:** 두 시험 객체를 먼저 만든 뒤 `build fix`를 하고, 두 원고를 시험 객체에서 `git show`로 같은 경로에 되살렸다(내용은 객체 blob과 같다). 경로는 계획 그대로다
- **Files modified:** 스크래치만
- **Verification:** Task 3 verify exit 0, `PASS pp fixture`
- **Committed in:** 해당 없음 (스크래치), EVIDENCE에 적음

**2. [Rule 1 - Bug] `p7-check.sh` 목차 대조가 빠진 대상을 못 잡음**
- **Found during:** Task 3 음성 판정
- **Issue:** 처음 구현은 목차 링크를 기대 목록과만 맞춰, `history`가 빠진 음성에서도 `toc=16/16`이 나왔다
- **Fix:** 출력의 실제 id(목차 뒤)와 순서대로 맞추도록 고쳤다. 음성 `toc=16/15`, 기준 structure 줄은 그대로
- **Files modified:** `$W/p7-check.sh` (스크래치)
- **Verification:** 양성·음성·기준 다시 실행, EVIDENCE에 기록
- **Committed in:** 해당 없음 (스크래치)

**3. [Rule 2 - Missing Critical] 시험 객체를 `refs/p7-scratch/*`에 붙임**
- **Found during:** Task 3
- **Issue:** `FIX_OBJ`·`NEG_OBJ`는 Task 3 verify가 다시 읽는 브랜치 밖 객체라 gc로 사라지면 verify가 재현되지 않는다
- **Fix:** scratch_contract 「스크래치 ref」 규칙대로 `refs/p7-scratch/07-01-fix`·`refs/p7-scratch/07-01-neg`에 붙였다(푸시 안 함)
- **Verification:** `git cat-file -e` 통과

**4. [Rule 1 - Bug] 계획 끝 검토에서 찾은 도구 결함 셋 (docs 커밋 `b6d3251` 뒤 보정)**
- **Found during:** 계획 끝 검토
- **Issue:** (가) `p7-check.sh`의 `$(occ …)`가 하위 셸이라 grep 오류(종료 코드 2 이상)가 사라지고 0으로 읽혀 통과 쪽으로 기울었다. (나) markers 줄이 본문과 원본 가운데 큰 수를 찍어, 07-04 원고(front matter `updated`에도 날짜 표식)에서 07-08이 기대하는 `date=2` 대신 3이 나올 수 있었다. (다) `appcheck7`은 경로가 없을 때도 `git grep` 1(없음)을 0으로 읽었다
- **Fix:** (가) 오류를 스크래치 오류 파일에 남겨 끝에서 `tool-error`로 셈, `extra-elements`·`u10` 둘째 grep도 종료 코드 확인 (나) `gates`·`date`는 본문 블록 수, 원본·출력 파일 전체 수는 `src-*`·`file-*`로 같은 줄 끝에, final은 여섯 수 모두 0 (다) 네 경로가 그 커밋에 있는지 먼저 보고 없으면 `FAIL appcheck7 missing=<경로>`
- **Files modified:** `$W/p7-check.sh`, `$W/lib.sh` (스크래치)
- **Verification:** 잘못된 정규식 시험 `occ-test n=0 errlines=1`, 일회 표식 시험 객체 `gates=1 date=2 … src-date=3`·final FAIL, 기준·양성·음성 재실행 판정 그대로, Task 1~3 verify 다시 exit 0. EVIDENCE `### 도구 보정 (계획 끝 검토 뒤)`
- **Committed in:** 보충 docs 커밋 (EVIDENCE·SUMMARY)

---

**Total deviations:** 4 auto-fixed (Rule 1 둘, Rule 2 하나, Rule 3 하나)
**Impact on plan:** 모두 스크래치 안의 일이고 저장소 파일·판정 기준은 바뀌지 않았다.

## Issues Encountered

- 앱 HEAD가 계획 때(`645a5b4efa9e`, iOS 세 필드는 `bdaff01f9f53`)보다 앞선 `86f88157b3dc`였다. 받은 값을 그대로 적었고 iOS 세 필드는 계획 때 값과 같다. `privacy-url=0`, `collection-calls=0`(D-07 앱 작업 전)
- 관찰(07-09 참고): 0열 `{% comment %}` 줄 뒤 줄을 `{%- if`로 시작해도 `officer` 출력의 `h2` 다음에 빈 줄이 하나 생긴다(주석 앞 텍스트의 줄바꿈은 지워지지 않음). 판정에는 영향이 없다

## User Setup Required

None - 외부 서비스 설정이 필요 없다.

## Next Phase Readiness

- 07-02 이후 계획은 첫 task에서 「스크래치 재확인」 (가)~(라)를 보면 된다: lib.sh 함수 열넷, Playwright 1.59.1, 두 도구, `$W/base/TREE` = `BASE_SHA` 트리
- 막힌 것 없음

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-27*

## Self-Check: PASSED
