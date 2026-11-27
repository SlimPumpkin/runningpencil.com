---
phase: 07-privacy-policy-rewrite
plan: 04
subsystem: legal-docs
tags: [privacy-policy, draft, liquid, gate-markers, playwright, google-datacenters, remedies]
status: complete

# Dependency graph
requires:
  - phase: 07-privacy-policy-rewrite
    provides: "07-01의 공통 규칙·스크래치 도구($W/lib.sh, p7-check.sh, p7-privacy.mjs)와 보호책임자 Liquid 꼴, 07-03의 데이터 목록 정정(INV_C_SHA=4dfae0811fc1, 구간 A~I)"
provides:
  - "스크래치 원고 $W/draft/privacy-policy.html: 소개 <p> + 「원고 구조」 17개 section(목차 포함), 표 다섯(항목과 처리 근거, 제공자, 보유 기간, 처리 위탁, 국외 이전) 모두 figure 감쌈. 게이트 답이 필요한 자리만 게이트 표식 1·2·3·4·5·8·9와 날짜 표식"
  - "게이트 표식 꼴(@@GATE:<D-28 번호>@@)과 날짜 표식 꼴(@@DATE@@). 07-06~07-10이 채운다"
  - "시험 객체 DRAFT0_OBJ=ca9a21d4c32e(refs/p7-scratch/07-04-draft0)·DRAFT1_OBJ=950e9db36cc2(refs/p7-scratch/07-04-draft1). 둘 다 check-site 통과, p7-check draft PASS, 두 엔진 × 두 폭 PASS privacy와 앵커 68줄"
  - "국외 이전 국가 14개(DC_COUNTRIES, Google 데이터센터 페이지 정적 HTML의 inDevelopment=false 시설, 조회일 DC_CHECKED=2026-11-28)와 DC_URL·DC_FINAL"
  - "구제기관 세 곳의 누리집 조회 REMEDY_kopico·kisa·police=found (번호가 작성지침 값과 같음)"
  - "07-EVIDENCE.md 구간 `## 07-04 원고 골격`·`## 07-04 조회`·`## 07-04 보충`"
  - "보충: 원고 문장 둘(안전성 확보 조치의 해시 범위, 제공자 문단의 제3자 제공 단정)을 고친 시험 객체 DRAFT1R_OBJ=3e796c028490(refs/p7-scratch/07-04-draft1r). 지금 스크래치 원고는 이 객체 blob과 같다"
affects: [07-05, 07-06, 07-07, 07-08, 07-09, 07-10]

# Actuals (#2632)
actuals:
  tokens: 11700    # chars/4: 스크래치 원고 29861자 + EVIDENCE 추가 줄 8909자 + 이 SUMMARY 약 8000자
  tasks: 2
  commits: 0       # 측정값: git rev-list --count plan_head_before..HEAD = 0. 이 계획은 task 커밋이 없고(원고는 저장소 밖 스크래치, D-10), EVIDENCE·SUMMARY는 이 SUMMARY 뒤 문서 커밋 하나로 들어간다
plan_head_before: ee5116a205930d094a395c2af210c67683b67371
plan_head_after: ee5116a205930d094a395c2af210c67683b67371

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "게이트 답이 필요한 문장·칸은 @@GATE:<D-28 번호>@@ 하나로 두고 주변 문장(표 머리, h3 제목, 목록 머리말)은 확정 사실로 쓴다. 판정 낱말(관리적·물리적·거부·이전받는 자)은 표식 밖 제목·열 이름에 둔다"
    - "build가 $W/<이름>을 통째로 지우므로 빌드 뒤 원고를 시험 객체에서 git show로 되살리고, 시험 객체는 refs/p7-scratch/ 아래에 붙인다"
    - "외부 페이지 목록은 화면 요약이 아니라 받은 정적 HTML의 구조화 데이터(데이터센터 지도 레코드의 inDevelopment)로 센다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-04-SUMMARY.md
  modified:
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "처리 근거 칸 열다섯과 동의/동의 없이 구분 문단은 모두 표식 5로 두고, 연구의 처리 근거 제안 표에서 조문 번호를 옮기지 않았다. 원고의 조문 번호는 계획이 정한 셋(제28조의8제1항제3호 가목, 위치정보법 제16조제2항, 「위치정보의 관리적·기술적 보호조치 기준」 제6조제5항)뿐이다"
  - "게이트 번호가 없는 열린 사실(Firebase Authentication 사용자 에이전트 보존 기간, 경로 계산 서버 접속 기록 보존 기간, 둘러보기 계정 보유 기간, 개발용 시험 이벤트)은 짐작도 표식도 넣지 않고 원고에서 뺐다. 07-05·07-09가 다룬다"
  - "국외 이전 국가는 데이터센터 페이지 정적 HTML의 시설 레코드 72개에서 inDevelopment=false인 시설이 있는 나라 14개만 셌다. 개발 중으로만 표시된 인도·태국·스웨덴·오스트리아·노르웨이는 뺐고, 운영 중 시설이 하나 있는 말레이시아는 넣었다"
  - "웨이포인트는 U10 점검 식(포인트)에 걸리므로 원고에서 「지도에서 찍은 점」으로 썼다"

patterns-established:
  - "07-06~07-08은 표식 자리만 바꾸고 같은 판정(check-site → build → p7-check draft → p7-privacy)을 다시 돌린다. 07-10은 날짜 표식과 final 모드를 맡는다"

requirements-completed: []

coverage:
  - id: D1
    description: "데이터 목록 사실과 게이트 표식으로 쓴 17개 조항 처리방침 원고가 시험 객체로 check-site, p7-check draft, 두 엔진 × 두 폭 화면 판정을 끝까지 통과"
    requirement: "PRIV-01"
    verification:
      - kind: other
        ref: "07-04-PLAN.md Task 1 <verify> (bash 임시 파일로 실행, tracer 확인과 Task 2 뒤 다시 실행, 모두 exit 0)"
        status: pass
      - kind: automated_ui
        ref: "$W/pw/p7-privacy.mjs http://127.0.0.1:4703 (Chromium·WebKit × 375·1280, PASS privacy, 앵커 68줄 ok, 캡처 $W/cap/draft0/)"
        status: pass
    human_judgment: false
  - id: D2
    description: "국외 이전 표의 Google 데이터센터 운영 국가 14개 전부와 조회일, 구제기관 세 곳의 번호 조회 결과가 원고와 EVIDENCE에 들어감"
    requirement: "PRIV-04"
    verification:
      - kind: other
        ref: "07-04-PLAN.md Task 2 <verify> (bash 임시 파일로 실행, exit 0)"
        status: pass
    human_judgment: false
  - id: D3
    description: "원고 문장이 데이터 목록 사실과 일치하고 표현이 심사용 문서로 알맞은지"
    verification: []
    human_judgment: true
    rationale: "문장 표현과 사실 대조는 07-09 원고 승인에서 사용자가 본다. 자동 판정은 낱말과 구조만 본다"

# Metrics
duration: 6min
completed: 2026-11-28
---

# Phase 7 Plan 04: 처리방침 원고 골격과 공식 페이지 조회 Summary

**게이트 자리만 @@GATE:n@@ 표식으로 남긴 17개 조항 처리방침 원고(표 다섯, 보호책임자·위치정보관리책임자·지원 이메일은 `_data` Liquid)가 시험 객체로 check-site, p7-check draft, Chromium·WebKit 두 폭 화면 판정을 통과했고, 국외 이전 국가 14개와 구제기관 번호를 공식 페이지에서 조회해 넣었다**

## Performance

- **Duration:** 6 min
- **Started:** 2026-11-27T15:42:25Z
- **Completed:** 2026-11-27T15:48:30Z
- **Tasks:** 2
- **Files modified:** 1 (EVIDENCE) + 이 SUMMARY. 원고는 저장소 밖 스크래치

## Accomplishments

- 스크래치 원고 `$W/draft/privacy-policy.html`: 소개 문단과 「원고 구조」 17개 `section`(앵커·`h2` 그대로, 목차는 `ul` 16링크), 처리 목적 `li` 여덟, 항목·제공자·보유 기간·처리 위탁·국외 이전 표 다섯. 처리방침 커밋을 막는 게이트 자리는 표식 서른여덟 개(번호 1·2·3·4·5·8·9)와 날짜 표식 셋(front matter 하나, 본문 둘)이다.
- 판정: `DRAFT0_OBJ`·`DRAFT1_OBJ` 모두 `check-site: 통과`, `p7-check.sh` draft 모드 요구사항 줄 전부 OK(`figures 5/5`, `mailto=3`, `officer=1`, `locofficer=1`, `source values=0 refs=19`)와 `PASS pp draft`, 두 엔진 × 두 폭 `overflow=0`, 앵커 68줄, `PASS privacy`. 사이트 파일 차이는 `privacy-policy/index.html` 한 파일뿐이다.
- 국외 이전: Firebase 개인정보 문서가 가리키는 데이터센터 주소(302 → `datacenters.google/locations/`, 200)의 정적 HTML에서 운영 중인 나라 14개를 세어 원고 국가 칸에 모두 적고 조회일(2026년 11월 28일)과 링크를 붙였다. 「~등」 축약 0.
- 구제기관: 분쟁조정위원회·침해 신고센터·경찰청 누리집 세 곳 모두 작성지침 번호(1833-6972, 118, 182)를 페이지 글에서 찾았다(`REMEDY_*=found`).

## Task Commits

이 계획에는 task 커밋이 없다. 원고는 게이트 전 커밋 금지(D-10)라 저장소 밖 스크래치와 ref 없는 시험 객체에만 있고, 계획 출력 규칙대로 `07-EVIDENCE.md`와 이 SUMMARY를 문서 커밋 하나로 넣는다.

1. **Task 1: 17개 조항 원고와 끝까지 판정(tracer)** - 커밋 없음 (시험 객체 `ca9a21d4c32e`, EVIDENCE `## 07-04 원고 골격`)
2. **Task 2: 데이터센터 국가와 구제기관 조회, 다시 판정** - 커밋 없음 (시험 객체 `950e9db36cc2`, EVIDENCE `## 07-04 조회`)

**Plan metadata:** 이 SUMMARY와 EVIDENCE의 문서 커밋 (docs(07-04))

## Files Created/Modified

- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - 구간 `## 07-04 원고 골격`(DRAFT0_OBJ, 판정 출력 전체, 표식 자리 목록, 원고에서 뺀 열린 사실)과 `## 07-04 조회`(DC_URL·DC_FINAL·DC_COUNTRIES·DC_CHECKED, REMEDY 셋, DRAFT1_OBJ, 다시 판정)
- `.planning/phases/07-privacy-policy-rewrite/07-04-SUMMARY.md` - 이 문서
- 저장소 밖(커밋 안 함): `$W/draft/privacy-policy.html`(원고), `$W/draft/site/`(빌드), `$W/cap/draft0/`(캡처 네 장), ref `refs/p7-scratch/07-04-draft0`·`07-04-draft1`

## Decisions Made

- 처리 근거는 모두 표식 5로 두고 연구 제안 표의 조문 번호를 옮기지 않았다(D-28 ⑤ 전에 법적 구분을 짐작하지 않음).
- 게이트 번호가 없는 열린 사실 넷은 원고에서 뺐다(아래 「Next Phase Readiness」).
- 데이터센터 국가는 정적 HTML의 `inDevelopment` 값으로 셌다. 페이지가 화면에 보이는 「(in development)」 글 34번도 같은 HTML에 있다.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] 빌드가 원고 파일을 지우는 문제**
- **Found during:** Task 1 (3번 판정)
- **Issue:** `build draft`는 `$W/draft`를 통째로 지운 뒤 다시 만들어, 원고 `$W/draft/privacy-policy.html`이 사라진다(p7-check 원본 인자와 verify의 `test -f`가 이 파일을 본다).
- **Fix:** 원고를 `$W/draft-src.html`에 복사해 `mkobj`에 넘기고, 빌드 뒤 `git show "${D0}:privacy-policy/index.html"`로 같은 경로에 되살렸다(07-01 Task 3과 같은 방법). 내용은 시험 객체 blob과 같다.
- **Files modified:** 스크래치만
- **Verification:** Task 1·2 verify의 `test -f` 통과
- **Committed in:** 해당 없음 (스크래치)

**2. [Rule 2 - Missing Critical] 시험 객체 gc 방지**
- **Found during:** Task 1
- **Issue:** 브랜치 밖 시험 객체는 verify가 다시 읽는데 ref가 없으면 gc로 사라질 수 있다.
- **Fix:** scratch_contract의 스크래치 ref 규칙대로 `refs/p7-scratch/07-04-draft0`·`07-04-draft1`에 붙였다(푸시 안 함, `git branch -a --contains`는 0줄).
- **Committed in:** 해당 없음

**3. [Rule 1 - Bug] 원고 문장 둘의 과잉 단정 (완료 뒤 검토)**
- **Found during:** 계획 끝 검토 (첫 문서 커밋 뒤)
- **Issue:** `security` 기술적 조치의 해시 문장이 원고 전체에 대한 말로 읽혔고(이메일과 로그인 접속 IP는 처리함), `providers` 문단의 「제3자에게 제공하지 않습니다」가 게이트 ⑤(연결 해제의 법적 구분)를 앞질렀다.
- **Fix:** 해시 문장을 「요청 횟수 제한 기록에는」으로 좁히고, 제공자 문단은 제3자 제공 조항 링크만 남겼다. 고친 원고로 `DRAFT1R_OBJ`를 만들어 같은 판정을 다시 돌렸다(PASS).
- **Files modified:** 스크래치 원고, `07-EVIDENCE.md` `## 07-04 보충`
- **Committed in:** 보충 문서 커밋

---

**Total deviations:** 3 auto-fixed (1 blocking, 1 missing critical, 1 bug)
**Impact on plan:** 둘 다 스크래치 절차 보강이고 판정 기준과 원고 내용은 바뀌지 않았다.

## Issues Encountered

- 화면 판정은 `pnpm exec` 대신 `$W/pw` 안에서 `node p7-privacy.mjs`로 돌렸다(같은 복사본 `node_modules`를 씀, 설치 없음).
- 분쟁조정위원회와 침해 신고센터 첫 화면은 스크립트 이동 페이지라 번호가 없었다. 스크립트가 가리키는 주소(`/main/main.do`, `/main.do`)를 받아 번호를 찾았다.
- 계획 밖으로 `DRAFT1_OBJ`의 화면 판정도 한 번 더 돌려 국가 칸이 길어져도 `overflow=0`인지 봤다(PASS).

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- 07-05~07-08: 표식 자리만 바꾸고 같은 판정을 다시 돌리면 된다. 표식 자리 목록은 EVIDENCE `## 07-04 원고 골격`에 있다.
- 07-05·07-09가 다룰 열린 사실(원고에 넣지 않음): Firebase Authentication 사용자 에이전트의 보존 기간(`NOTE ua-retention unclear`), 경로 계산 서버 접속 기록의 보존 기간, 둘러보기(익명) 계정의 보유 기간(prod 자동 정리 상한 없음), 개발용 시험 이벤트의 출시 빌드 노출 여부. 지원 이메일 문의 메일 자체는 데이터 목록 항목이 아니어서 항목 표에 행이 없다.
- 07-10 주의: `p7-check.sh` `final` 모드의 `D-31` 줄은 `transfer`에서 `DC_CHECKED` 값(`YYYY-MM-DD`)을 글자 그대로 찾는데, 이 계획의 원고 표기는 「YYYY년 M월 D일 조회」다. 게시 직전 재조회 때 원고 표기나 도구 비교 꼴을 맞춰야 `final`이 통과한다.
- 07-09 원고 승인 때 볼 것(`## 07-04 보충`): `support_email` 조건 밖의 「지원 이메일」 글 두 곳, 항목 표에 이름을 따로 적지 않은 데이터 목록 필드 목록.
- 요구사항(PRIV-01·02·04·06·09·11, BIZ-06)은 원고가 커밋되지 않아 완료로 표시하지 않았다.

## Self-Check: PASSED

- FOUND: `$W/draft/privacy-policy.html`, `$W/cap/draft0/` 캡처 네 장
- FOUND: 시험 객체 `ca9a21d4c32e`·`950e9db36cc2`·`3e796c028490`(각 `refs/p7-scratch/` 아래, 브랜치 밖)
- Task 1·2 verify bash 실행 exit 0, 두 깨끗함 줄의 해시가 같음(`ee5116a20593`, 이 계획 동안 `.planning/` 밖 변경 0)

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-28*
