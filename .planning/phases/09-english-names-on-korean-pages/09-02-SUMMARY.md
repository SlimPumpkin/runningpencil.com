---
phase: 09-english-names-on-korean-pages
plan: 02
subsystem: shared-footer-and-checks
tags: [english-legal-name, footer, company-data, check-site, verify-script]
status: complete

requires:
  - "09-01: 두 줄 워드마크(STYLE_SHA), 09-verify.sh 공통부(mkobj·setkey·synth·pages·leaks)"
provides:
  - "scripts/check-site.sh 15번: 모든 페이지 헤더 홈 링크의 화면 글자 RunningPencil과 숨김 선언 없음, legal_name_en 값이 있으면 모든 페이지 푸터 사업자 줄에 그 값 (build 커밋 c1a8699)"
  - "_data/company.yml 새 키 legal_name_en(값은 사용자가 대화로 줌)과 머리 주석 한 줄"
  - "_includes/footer.html 상호 <span> 안 상호 값 바로 뒤 괄호의 영문 법인명 (render-if-present, feat 커밋 48bd05f)"
  - "09-verify.sh 모드 check15, buildc, feat value|draft|commit"
  - "09-EVIDENCE.md 값 BUILD_SHA, VALUE_RECEIVED, NAME_MATCH, FEAT_SHA"
affects: [09-03, 09-04, 10-console-checklist]

actuals:
  tokens: 8727
  tasks: 3
  commits: 4
plan_head_before: 8b4ad1e9dd75f6a051cda41d3ee42646cb8e2b06
plan_head_after: 75a9e6585f99cca0fffaeacfd043e716134c05ff

tech-stack:
  added: []
  patterns:
    - "사실값을 그리는 틀은 줄 안 분기 `{% if <키>.size > 0 %}…{% endif %}`로 상호 <span> 안에 두어, 상호가 없으면 영문 법인명도 그리지 않는다"
    - "값이 든 커밋은 부모 빌드와 바이트 비교로 판정한다: 상호 <span> 자리만 괄호 하나가 들어간 것과 같고, 그 커밋에서 값만 빈 글자로 바꾼 사본은 부모 빌드와 diff -r로 같다"
    - "판정 함수마다 음성 대조를 함께 둔다(괄호 없는 출력은 ins에서, 값이 든 출력은 hidden에서 모든 페이지가 걸림)"

key-files:
  created:
    - .planning/phases/09-english-names-on-korean-pages/09-02-SUMMARY.md
  modified:
    - scripts/check-site.sh
    - _data/company.yml
    - _includes/footer.html
    - .planning/phases/09-english-names-on-korean-pages/09-verify.sh
    - .planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md

key-decisions:
  - "영문 법인명은 새 키 legal_name_en에 두고 store_developer_name과 따로 둔다. 값은 사용자가 2026-12-05 대화로 줬고, store_developer_name과 글자가 같다(NAME_MATCH same, D-03과 일치)"
  - "푸터에는 상호 값 바로 뒤 괄호로만 그리고 이름표·조사를 붙이지 않는다. 상호가 비면 영문 법인명도 그리지 않으며, 그때 15번 ②가 푸시를 멈추는 것은 일부러 둔 동작이다(재량)"

patterns-established:
  - "값 checkpoint 뒤 사이트 커밋은 두 파일만 담고, 점검 스크립트와 기록은 따로 docs 커밋으로 낸 뒤 commit 모드를 다시 돌려 기록 커밋도 유출 점검에 넣는다"

duration: 15min
completed: 2026-12-05
---

# Phase 9 Plan 02: 점검 15번과 영문 법인명 Summary

푸시 전 점검에 15번(헤더 화면 글자 RunningPencil, 푸터 영문 법인명)을 `build:` 커밋으로 더하고, 사용자가 대화로 준 영문 법인명을 새 키 `legal_name_en`에 넣어 모든 페이지 푸터 사업자 줄의 상호 바로 뒤 괄호에 그리게 했다 (NAME-03, D-10·D-11·D-12).

## Performance

- 시작: 2026-12-05 22:44 KST (09-01 기록 커밋 뒤), 끝: 2026-12-05 23:08 KST. 이 실행자(이어 받은 Task 3)는 23:00쯤부터 23:08까지
- Tasks: 3 (Task 1 점검 15번과 build 커밋, Task 2 값 받기 checkpoint (b), Task 3 푸터 틀과 feat 커밋)
- 바뀐 사이트 파일: 3 (`scripts/check-site.sh`, `_data/company.yml`, `_includes/footer.html`)

## Accomplishments

- `scripts/check-site.sh` 15번: 모든 HTML 페이지의 헤더 홈 링크에서 태그를 걷어낸 글자에 RunningPencil이 있는지, `rp-brand` 규칙에 숨김 선언이 없는지, `legal_name_en` 값이 있으면 푸터 사업자 줄에 escape 한 값이 있는지 본다. 망가뜨린 사본 넷(M1·M2a·M2b·M3)이 각각 10건(페이지마다 한 건)으로 실패하고 M2c는 통과했다
- `_includes/footer.html`: 상호 `<span>` 안, 상호 출력 태그 바로 뒤에 `{% if site.data.company.legal_name_en.size > 0 %}({{ site.data.company.legal_name_en | escape }}){% endif %}` 하나만 넣었다. 다른 줄과 끝 줄바꿈 없음은 그대로다
- `_data/company.yml`: 머리 주석의 `store_developer_name` 줄 다음에 `legal_name_en` 설명 한 줄을 더했다. 키 줄은 값 받기 (b)에서 넣은 그대로다
- `feat commit` 결과: 부모 빌드 대비 HTML 10개 페이지 모두 상호 뒤 괄호 하나만 바뀜, `legal_name_en`만 빈 글자로 바꾼 사본의 출력이 부모 빌드와 `diff -r`로 같음, check-site 통과(15번 ② 포함), `NAME_MATCH same`, 유출 점검 통과(원격 main 뒤 커밋 16개)
- `feat draft` 결과: V0(빈 값) 출력 동일, V1(`&`·`'`가 든 시험 값) 10개 페이지 괄호 삽입과 check-site 통과, V2(상호 빈 글자) 10개 페이지 어디에도 영문 법인명 없음, 음성 대조 둘 모두 10개 페이지 걸림

## Task Commits

1. **Task 1: 점검 15번과 build 커밋** — `c1a8699` (build: 푸시 전 점검에 영문 이름 표기 확인(15번)을 더함), `a5da07a` (docs(09-02): 점검 15번 모드와 기록). 앞 실행자가 냈다
2. **Task 2: `legal_name_en` 값 받기 (b)** — 오케스트레이터 checkpoint. 사용자가 2026-12-05 대화로 값을 줬고, 작업 트리에만 넣었다(커밋은 Task 3)
3. **Task 3: 푸터 틀과 feat 커밋** — `48bd05f` (feat: 푸터 사업자 줄의 상호 뒤에 영문 법인명 표기), `75a9e65` (docs(09-02): 영문 법인명 모드와 기록)

## Files Created/Modified

- `scripts/check-site.sh` — 15번 블록과 머리 주석, 2행 「열다섯 가지」
- `_data/company.yml` — 새 키 `legal_name_en`과 머리 주석 한 줄
- `_includes/footer.html` — 상호 `<span>` 안 영문 법인명 괄호
- `.planning/phases/09-english-names-on-korean-pages/09-verify.sh` — 모드 `check15`, `buildc`, `feat value|draft|commit`
- `.planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md` — `BUILD_SHA`, `VALUE_RECEIVED`, `NAME_MATCH`, `FEAT_SHA`와 결과 기록

## Decisions Made

- `feat:` 커밋은 `_data/company.yml`·`_includes/footer.html` 두 파일만 담았다. 값은 그 커밋의 `_data/company.yml`에만 있고 커밋 메시지·기록에는 없다.
- NAME-03은 아직 완료로 표시하지 않는다. 라이브에 올라간 뒤(09-04) 표시한다. 09-01이 NAME-01을 미룬 것과 같다.
- `CLAUDE.md`와 원본 맵은 이 계획에서 고치지 않았다. 문서 반영은 09-03·09-04 계획이 맡는다(두 계획에 `CLAUDE.md`가 나온다).

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - 검증 보강] `feat draft`에 음성 대조 둘을 더함**
- **Found during:** Task 3
- **Issue:** 계획의 `featcheck`는 맞는 경우만 판정해, 판정이 헛돌아도(늘 통과해도) 드러나지 않는다
- **Fix:** `featrun`(판정만)과 `featneg`(모든 페이지가 걸려야 통과)를 두고, 괄호 없는 V0 출력을 ins로, 값이 든 V1 출력을 상호만 비운 yml로 hidden 판정해 둘 다 10개 페이지 모두 걸리는지 본다. `featcheck`의 ins는 두 값이 다 있어야, hidden은 상호가 빈 글자이고 영문 법인명이 있어야 판정한다
- **Files modified:** `09-verify.sh`
- **Commit:** `75a9e65`

**2. [Rule 3 - 기록] 이어 받은 실행자의 커밋 기준점**
- **Found during:** Task 3 시작
- **Issue:** 09-02의 계획 커밋 기준점 파일이 없었다
- **Fix:** Task 1 build 커밋의 부모(09-01 기록 커밋)로 두었다. 그래서 `commits: 4`는 이 계획의 커밋 넷(build, docs, feat, docs)을 센다
- **Commit:** 없음 (git 디렉터리 안 파일)

**3. 오케스트레이터 지시: EVIDENCE 낡은 말 하나** — `## 09-02 점검 15번` 절 음성 대조 줄의 「(HEAD판)」을 지웠다. 그 절의 다른 글은 고치지 않았다 (`75a9e65`).

`feat draft`는 계획에 적힌 것 말고 `feat value`도 함께 돌린다(커밋 전 판정을 한 번에 보려고). `feat value`의 동작은 바꾸지 않았다.

## Issues Encountered

- `_data/company.yml` 주석 줄을 처음 넣을 때 도구 설정 탓에 한국어 글자가 깨져 들어갔다. 커밋 전에 그 줄을 지우고 다시 넣었고, 커밋된 파일과 차이 모양은 `feat draft`·`feat commit`의 `featshape`로 확인했다. 키 줄은 건드리지 않았다(`feat value`가 커밋 전후 같은 판정).

## Known Stubs

None.

## Next Phase Readiness

- 09-03이 `09-verify.sh`에 모드를 더해 문서(`CLAUDE.md` 등)를 반영한다. 09-04가 푸시 SHA 승인과 라이브 확인을 한다.
- 아직 푸시하지 않았다.

## Self-Check: PASSED

- FOUND: `scripts/check-site.sh`, `_data/company.yml`, `_includes/footer.html`, `09-verify.sh`, `09-EVIDENCE.md`
- FOUND: 커밋 `c1a8699`, `a5da07a`, `48bd05f`, `75a9e65` (HEAD의 조상)
- `feat commit` → `RESULT pass feat 48bd05f9f3686b227757a944d1139cca77d76ead` (문서 커밋 뒤 재실행)
- docs(09-02) 영문 법인명 커밋 파일 목록 점검 통과(두 파일만)
- 수락 기준: `^legal_name_en: "` 1, `^# - legal_name_en ` 1, footer의 `legal_name_en.size > 0` 1
