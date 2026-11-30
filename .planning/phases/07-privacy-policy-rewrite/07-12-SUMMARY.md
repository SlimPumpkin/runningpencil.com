---
phase: 07-privacy-policy-rewrite
plan: 12
subsystem: build-check
tags: [check-site, pre-push, jekyll, bash, guard, privacy-policy]

requires:
  - phase: 07-privacy-policy-rewrite (07-10)
    provides: "라이브 처리방침 PP_SHA=54e3bc9d12d8 (LIVE_PP=OK)"
  - phase: 07-privacy-policy-rewrite (07-11)
    provides: "라이브 삭제 안내 보정 DD_SHA=e95432b9c76b (LIVE_DD=OK), origin/main 끝"
provides:
  - "main의 build 커밋 B1_SHA=28520f62d05e (scripts/check-site.sh 한 파일, 아직 푸시 안 함. 푸시는 07-14)"
  - "점검 6번 대상에 privacy-policy/index.html, 새 9번 「처리방침 본문」 (본문 mailto·개인정보 보호책임자 줄·위치정보관리책임자 줄, 파일 전체 검색 제외·임시 표시 없음)"
  - "07-EVIDENCE.md ## 07-12 점검 (GUARD9=OK, NEG9_* 다섯)·## 07-12 훅 (HOOK9=OK, HNEG9_* 둘)"
affects: [07-13 원본 맵·CLAUDE.md의 점검 수(여덟→아홉), 07-14 마지막 푸시·단계 재판정, Phase 8 약관 재작성 때 6번 대상 확장]

actuals:
  tokens: 2783       # chars/4: 4fc031270d80부터 작업 트리까지 scripts/check-site.sh·07-EVIDENCE.md·이 SUMMARY의 더해진 줄 글자 수
  tasks: 2
  commits: 1            # 측정: git rev-list --count 4fc031270d80..HEAD (SUMMARY 작성 때). 이 SUMMARY 문서 커밋과 STATE·ROADMAP 커밋은 뒤에 더해짐
plan_head_before: 4fc031270d80f5d88916f48d9ca70690328fbdae
plan_head_after: 28520f62d05efc88f194451ab97b9bb43c34ae50

tech-stack:
  added: []
  patterns:
    - "점검 항목을 더할 때는 후보 스크립트 사본으로 지금 HEAD(양성)와 ref 없는 시험 객체(mkobj, 음성)를 같은 사본으로 끝까지 판정한 뒤 스크립트 한 파일만 build 커밋한다 (Phase 6 45f1958과 같은 모양)"
    - "음성 판정은 종료 코드 1과 기대 문구를 함께 본다. 한 시험 객체가 다른 항목에도 걸릴 수 있으므로(mail은 7·8·9번) 종료 코드만으로 판정하지 않는다"
    - "pre-push 훅 경로 확인은 훅에 표준 입력(refs/heads/main <SHA> refs/heads/main <origin/main>)만 주고, 앞뒤로 origin/main이 그대로인지 본다"

key-files:
  created:
    - .planning/phases/07-privacy-policy-rewrite/07-12-SUMMARY.md
  modified:
    - scripts/check-site.sh
    - .planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md

key-decisions:
  - "9번은 8번과 같은 구조로 쓴다: 본문 블록(awk, <div class=\"rp-doc\"> 다음 줄부터 16칸 </div> 앞까지)에서 mailto·「개인정보 보호책임자: 」·「위치정보관리책임자: 」를 grep -qF로, 검색 제외(name=\"robots\")·임시 표시(임시 게시본)는 파일 전체에서 보고, grep·awk 종료 코드 2 이상은 실패로 센다"
  - "Task 2의 B1 위 음성 객체는 Task 1의 NEG9_*와 이름이 겹치지 않게 HNEG9_ROBOTS·HNEG9_REP로 적었다 (verify가 head -n 1로 표식을 읽으므로 같은 이름을 두 번 쓰지 않음)"
  - "CLAUDE.md·STACK·CONVENTIONS의 「여덟 가지」 점검 수는 이 계획에서 고치지 않았다. build 커밋은 스크립트 한 파일만 담아야 하고(Ground Rule), 문서 갱신은 07-13 몫이다"

patterns-established:
  - "처리방침 회귀 점검: 대표자·지원 이메일 값이 비어 책임자 조항·연락처가 빠진 처리방침, 검색 제외·임시 표시가 돌아온 처리방침, U10 낱말이 들어간 처리방침은 pre-push에서 멈춘다"

requirements-completed: [PRIV-01, PRIV-07, BIZ-06]

coverage:
  - id: D1
    description: "점검 6번이 처리방침 출력의 U10 낱말을 막고, 새 9번이 처리방침 본문 mailto·두 책임자 줄과 검색 제외·임시 표시 없음을 본다. 후보 사본이 지금 main을 통과시키고 시험 객체 다섯을 각각 해당 문구로 거부한다"
    requirement: "PRIV-07"
    verification:
      - kind: integration
        ref: "07-12-PLAN.md Task 1 <verify><automated> (B1 사본으로 B1 점검 + ## 07-12 점검의 OK guard9 줄 여섯)"
        status: pass
    human_judgment: false
  - id: D2
    description: "실제 pre-push 훅 경로가 B1을 통과시키고 B1 위의 검색 제외 되살림·대표자 빈 값 객체를 거부한다. 원격 main은 DD_SHA 그대로"
    requirement: "BIZ-06"
    verification:
      - kind: integration
        ref: "07-12-PLAN.md Task 2 <verify><automated> (## 07-12 훅의 OK hook 줄과 HOOK9=OK)"
        status: pass
    human_judgment: false

duration: 3min
completed: 2026-11-30
status: complete
---

# Phase 7 Plan 12: 처리방침 푸시 전 점검 보강 Summary

**`scripts/check-site.sh` 6번을 처리방침까지 넓히고 9번 「처리방침 본문」(본문 mailto, 개인정보 보호책임자·위치정보관리책임자 줄, 검색 제외·임시 표시 없음)을 더한 build 커밋 `28520f62d05e`. 음성 시험 객체 다섯과 실제 pre-push 훅 경로로 거부를 증명했다.**

## Performance

- **Duration:** 3 min (작업 시작 기록 01:17:56Z부터 SUMMARY 작성 직전까지. Jekyll 빌드 열 번 포함)
- **Started:** 2026-11-30T01:17:56Z
- **Completed:** 2026-11-30T01:21Z 무렵
- **Tasks:** 2
- **Files modified:** 2 (scripts/check-site.sh, 07-EVIDENCE.md) + 이 SUMMARY

## Accomplishments

- 점검 9번: 대표자(`representative`) 값이 비면 보호책임자 조항과 위치정보관리책임자 줄이 통째로 빠지는 구조(D-03)를 푸시 전에 잡는다. 지원 이메일(`support_email`)이 비어 본문 연락처가 사라지는 경우, 검색 제외·임시 표시가 돌아오는 경우도 잡는다.
- 점검 6번: 처리방침 출력에서도 포인트·굿즈·코스북·배송지·전자상거래(U10)를 막는다. 6번 구획 주석은 「약관은 Phase 8이 다시 쓴 뒤 더한다」로 바뀌었다.
- 양성: 후보 사본이 HEAD `4fc031270d80`을 통과시켰다(Homebrew bash와 `/bin/bash` 3.2 둘 다). 음성: `NEG9_ROBOTS`·`NEG9_TEMP`·`NEG9_REP`·`NEG9_MAIL`·`NEG9_U10`이 모두 종료 코드 1과 기대 문구로 거부됐다.
- 훅: `origin/main`이 `DD_SHA`이고, 훅이 B1을 통과시키고 B1 위의 `HNEG9_ROBOTS`·`HNEG9_REP`를 거부했다. 아무것도 푸시하지 않았다(확인 뒤에도 `origin/main`이 그대로).

## Task Commits

1. **Task 1 (tracer): 6번 대상 확장과 9번 항목, 양성·음성 판정 뒤 build 커밋** - `28520f62d05e` (build)
2. **Task 2: pre-push 훅 경로 확인** - 커밋 없음 (기록은 07-EVIDENCE.md, 계획 끝 문서 커밋에 들어감)

**Plan metadata:** 이 SUMMARY와 07-EVIDENCE.md의 문서 커밋, 이어 STATE·ROADMAP 커밋 (07-11과 같은 순서)

## Files Created/Modified

- `scripts/check-site.sh` - 머리 주석 「아홉 가지」와 9번 설명, 6번 대상에 `privacy-policy/index.html`, 새 9번 구획(변수 `pp`·`pp_body`·`pp_rc`)
- `.planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md` - `## 07-12 점검`(B1_SHA, NEG9_* 다섯, GUARD9=OK), `## 07-12 훅`(HNEG9_* 둘, HOOK9=OK)

## Decisions Made

- 9번은 8번 구조를 그대로 따랐다(본문 블록 awk, `grep -qF`, 종료 코드 0/1/2 이상 분기, 문구는 계획 context 그대로).
- Task 2 음성 객체는 새 표식 이름 `HNEG9_*`로 적었다. Task 1의 `NEG9_*`와 겹치면 `head -n 1`로 읽는 verify가 엉뚱한 값을 읽는다.
- 문서의 점검 수(여덟→아홉) 갱신은 07-13에 맡겼다. build 커밋은 스크립트 한 파일이어야 한다.

## Deviations from Plan

None - plan executed exactly as written.

(Task 1 기록에 `check-site:` 꼴로 쓴 설명 한 줄을 실제 출력과 헷갈리지 않게 문서 커밋 전에 `- 참고:` 설명 줄로 바꿨다. 기록 형식만 고친 것이라 deviation이 아니다.)

## Issues Encountered

None

## Known Stubs

None. 이 계획은 사이트 출력을 바꾸지 않는다.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- 07-13: 원본 맵(`.planning/codebase/STACK.md`·`CONVENTIONS.md`·`ARCHITECTURE.md`)과 두 `CLAUDE.md`의 점검 설명을 「아홉 가지」·9번 항목으로 고친다. 지금 문서는 여덟 가지라고 적고 있다.
- 07-14: B1(`28520f62d05e`)과 그 뒤 문서 커밋을 푸시 승인 checkpoint로 한 번에 올린다. 푸시 때 훅이 새 9번을 탄다.
- 시험 객체(NEG9_*·HNEG9_*)는 ref 없는 객체라 gc 전까지만 남는다. verify는 이 객체를 다시 읽지 않는다.

---
*Phase: 07-privacy-policy-rewrite*
*Completed: 2026-11-30*

## Self-Check: PASSED

- 파일: scripts/check-site.sh, 07-EVIDENCE.md, 07-12-SUMMARY.md 있음
- 커밋: 28520f62d05e가 HEAD의 조상
- Task 1·2 verify 명령 다시 돌림: 둘 다 exit 0
- 계획 verification: B1_SHA가 DD_SHA 뒤에 있고 origin/main에 없음(푸시 안 함)
