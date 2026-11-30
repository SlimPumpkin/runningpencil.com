---
phase: quick-261130-ot8
plan: 01
subsystem: docs
tags: [legal-docs, archive-rule, claude-md, conventions]
status: complete
requires: [07-UAT 5 결정 (가), 07-REVIEW WR-07]
provides: [좁힌 현행본 보관 규칙 (처리방침·이용약관·위치기반서비스 이용약관과 그 영문판)]
affects: [Phase 8, Phase 9, 07-UAT 4 삭제 안내 #line 커밋]
tech-stack:
  added: []
  patterns: [원본 CONVENTIONS 수정 뒤 generate-claude-md로 생성 구간 재생성]
key-files:
  created: []
  modified:
    - CLAUDE.md
    - .claude/CLAUDE.md
    - .planning/codebase/CONVENTIONS.md
    - .planning/PROJECT.md
decisions:
  - 보관 대상은 처리방침·이용약관·위치기반서비스 이용약관과 그 영문판이고, 삭제 안내·지원 페이지는 보관하지 않음 (이전 판은 공개 git 이력)
requirements: [PRIV-11]
metrics:
  completed: 2026-11-30
  duration: 약 7분
actuals:
  tokens: 4900
  tasks: 3
  commits: 1
plan_head_before: 9e4ea0c84fc5b0d0256198074da794ad0f8c9d04
plan_head_after: a86d8931435e7b11a24f53b26cbb0de801e9b4ba
---

# Quick 261130-ot8 Plan 01: 현행본 보관 규칙 대상 좁힘 Summary

「법적 문서 개정 때 현행본 보관」 규칙의 주어를 맨 「법적 문서」에서 처리방침·이용약관·위치기반서비스 이용약관과 그 영문판으로 바꾸었습니다. 삭제 안내·지원 페이지는 안내문이라 보관하지 않는다는 점과 그 근거(표준 개인정보 보호지침 제21조·작성지침 §24가 처리방침 조항)도 적었습니다. 두 CLAUDE.md 사본, CONVENTIONS 원본, 생성 구간, PROJECT Key Decisions 두 행에 반영했고 커밋은 docs 한 건입니다.

RULE_COMMIT=a86d8931435e

## 수행한 작업

| Task | 내용 | 결과 |
|---|---|---|
| 1 (tracer) | CONVENTIONS에 교체표 R2·R3 적용 → 두 CLAUDE.md에 R1 적용 → `generate-claude-md` 재생성 (결과가 R2g·R3과 같음, 다른 생성 구간 변화 없음) | `RESULT pass t1`, 커밋 없음 |
| 2 | PROJECT.md 129행(R4)·134행(R5) 교체 | `RESULT pass t2`, 커밋 없음 |
| 3 | 커밋 전 점검, 네 파일 docs 커밋 하나, 커밋 뒤 검증 | 커밋 `a86d8931435e`, `RESULT pass t3` |

## 검증 결과

- precondition: `RESULT pass pre`
- 커밋 전: `RESULT pass t1`, `RESULT pass t2`, `RESULT pass msg`
- check-site 작업 트리: `check-site: 통과 (작업 트리, jekyll 3.10.0)`
- check-site 커밋: `check-site: 통과 (커밋 a86d8931435e, jekyll 3.10.0)`
- 커밋 뒤: `RESULT pass t3`
- 커밋 파일은 정확히 네 개(`CLAUDE.md`, `.claude/CLAUDE.md`, `.planning/codebase/CONVENTIONS.md`, `.planning/PROJECT.md`). 사이트 파일 없음, 삭제된 파일 없음
- 푸시하지 않음 (t3: 커밋이 origin/main에 없음)

## Deviations from Plan

없음. 계획대로 실행했습니다. 커밋 가드: `main`은 `.planning/config.json`의 `git.allow_default_branch_commits: true` 설정에 따라 보호 브랜치로 판정되지 않았습니다(`git.base-branch --is-protected main` → `false`).

## 후속 작업 (오케스트레이터 몫, 이 계획 범위 밖)

- `.planning/STATE.md` Pending Todos ① 삭제와 379행 수정
- `07-REVIEW-DISPOSITION.md` WR-07을 fixed로 (출처 RULE_COMMIT)
- ROADMAP Phase 8 Notes ① 문구 정리
- 07-UAT 4 삭제 안내 `#line` 내용 커밋 (별도 커밋)
- 이 SUMMARY·PLAN·verify.sh 커밋

## Known Stubs

없음 (문서만 고친 작업).

## Self-Check: PASSED

- FOUND: CLAUDE.md, .claude/CLAUDE.md, .planning/codebase/CONVENTIONS.md, .planning/PROJECT.md
- FOUND: a86d8931435e (HEAD의 조상, `git rev-list --count 9e4ea0c84fc5..HEAD` = 1)
