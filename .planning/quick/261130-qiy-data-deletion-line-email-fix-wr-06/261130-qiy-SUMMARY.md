---
phase: quick-261130-qiy
plan: 01
subsystem: legal-docs
tags: [data-deletion, line, wr-06, legal-docs]
status: complete
requires: [07-UAT 4 결정, 07-REVIEW WR-06, 보관 규칙 a86d8931435e (quick 261130-ot8)]
provides: [삭제 안내 #line 첫 문단을 데이터 목록 구간 B LINE 행과 같은 사실로 고친 fix 커밋 (푸시 대기)]
affects: [Phase 8 선행 작업 ②, Phase 08.1 처리방침 #providers LINE 칸]
tech-stack:
  added: []
  patterns: [교체표 글자를 Edit로만 옮기고 verify 스크립트로 바이트 비교]
key-files:
  created: []
  modified:
    - data-deletion/index.html
decisions:
  - 삭제 안내는 보관 대상이 아니므로 /data-deletion/<날짜>/ 보관본을 만들지 않음 (a86d8931435e)
  - KST 날짜가 updated와 같아(DATE_CHANGE=no) front matter updated는 그대로 둠
requirements: [DEL-07]
metrics:
  completed: 2026-11-30
  duration: 약 5분
actuals:
  tokens: 60
  tasks: 2
  commits: 1
plan_head_before: 2bad90a8e82541a0aae2656e0e4231738c87dcb2
plan_head_after: 428812b7a726571f41b97f7899db8ffefc5c1601
---

# Quick 261130-qiy Plan 01: 삭제 안내 #line LINE 이메일 문장 수정 Summary

삭제 안내 `#line` 첫 문단을 「LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.」로 고쳤습니다. 데이터 목록 구간 B LINE 행(Phase 7 D-28 ②)과 처리방침 `#providers`와 같은 사실입니다. 변경은 `data-deletion/index.html` 한 파일, 한 줄이고 fix 커밋 하나에 들어 있습니다. 아직 푸시하지 않았습니다(Task 3은 오케스트레이터 몫).

FIX_SHA=428812b7a726571f41b97f7899db8ffefc5c1601
FIX12=428812b7a726
DATE_CHANGE=no

## 수행한 작업

### Task 1 (tracer): #line 첫 문단 → fix 커밋 하나

- verify `pre` 통과. KST 오늘과 HEAD의 updated가 같아 교체표 R1만 적용하고 R2(updated)는 적용하지 않았습니다.
- 교체표 R1을 Edit 한 번으로 옮겼습니다. 다른 다섯 제공자 문단의 「(제공에 동의한 경우)」, `#line` 둘째·셋째 문단, 앵커 8개는 그대로입니다.
- 커밋 전 점검(작업 트리) 통과 줄:

check-site: 통과 (작업 트리, jekyll 3.10.0)

- 메시지 파일을 verify `msg`로 블록 M과 비교한 뒤(`RESULT pass msg`) `git commit -F`로 커밋했습니다. 스테이징은 `data-deletion/index.html` 한 경로뿐이었습니다.
- verify t1 판정:

RESULT pass t1

### Task 2: 푸시하지 않고 판정

verify t2 출력 전문입니다(푸시 없음, 작업 트리·인덱스 깨끗함 확인).

```text
OK t1 부모 하나
OK t1 선행 docs 커밋이 부모의 조상
OK t1 라이브 기준이 부모의 조상
OK t1 파일 하나 M data-deletion/index.html
OK t1 updated 꼴 (2026년 11월 30일)
OK t1 updated = 커밋한 날 KST (2026년 11월 30일)
OK t1 파일 = 부모 + (옛 줄 → 새 줄, updated)
OK t1 옛 문장 0
OK t1 새 줄 1
OK t1 동의 괄호 5
OK t1 numstat 1/1 date_change=no
OK t1 앵커 8 그대로
OK t1 처리방침 그대로
OK t1 보관본 없음
OK t1 메시지 = 블록 M
OK t1 fix=428812b7a726571f41b97f7899db8ffefc5c1601
check-site: 통과 (커밋 428812b7a726, jekyll 3.10.0)
OK t2 check-site 통과
OK t2 출력 차이 파일 = data-deletion/index.html 하나
DIFF 276c276
DIFF <                         <p>LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진, 이메일을 받습니다(제공에 동의한 경우).</p>
DIFF ---
DIFF >                         <p>LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.</p>
OK t2 출력 차이 = #line 문단 한 줄
vals emitted=3
OK leak .planning=0
OK leak messages=0
OK leak added=0
OK localpaths 0
OK t2 hook pass
RANGE git log --oneline 7fa681e80df4..428812b7a726
RANGE 428812b fix: 삭제 안내 LINE 섹션의 받는 항목에서 이메일을 뺌
RANGE 2bad90a docs(quick-261130-ot8): 보관 규칙 범위 좁힘 후속 — STATE 할 일 ① 정리, WR-07 fixed
RANGE a86d893 docs: 현행본 보관 규칙 대상을 처리방침·약관과 영문판으로 좁힘
RANGE 9e4ea0c docs(phase-07): Phase 7 완료 전환 — ROADMAP·STATE·PROJECT 갱신
RANGE 7c3714e docs(phase-07): G1 override 추가, UAT 통과로 검증 상태를 passed로 정규화
RANGE 07f1931 docs(roadmap): Phase 08.1 처리방침 개정 단계 추가, Phase 8 선행 작업·Phase 10 VoiceOver 확인 기록
RANGE a49d0c1 docs(phase-07): 단계 목표 재검증 보고서 (human_needed, 58/59, UAT 반영)
RANGE f41cb9b test(07): complete UAT - 7 passed, 0 issues
RANGE a722fbf docs(07): UAT 3 결과 반영 — GA 보관 설정 확인, 보유 기간 공백 override
RANGE baf3aeb docs(07): COVERAGE.md opt-out 사유를 200자 이내로 줄임
RANGE bea4d5a test(07): persist human verification items as UAT
RANGE 02b023b docs(phase-07): 단계 목표 검증 보고서 작성 (human_needed, 39/59, 사람 확인 7건)
RANGE b8d69e0 docs(07): record code review disposition
RANGE bbd2694 docs(07): add code review report
RANGE b615bb0 docs(07): UI audit review
RANGE 54e5de8 docs(phase-07): 위협 완화 검증 결과로 SECURITY 작성 (38건 closed, threats_open 0)
RANGE 90d5a6d docs(phase-07): Nyquist 검증 감사 결과로 VALIDATION 확정 (39/39 verify 통과, 빈틈 0)
RANGE 0ef2ba3 docs(07-14): SUMMARY의 요구 해시 오타와 로컬 기록 커밋 수를 고침
RANGE 6c6891e docs(07-14): 07-14 완료를 STATE·ROADMAP·REQUIREMENTS에 기록
RANGE ea46843 docs(07-14): 마지막 푸시 게시·라이브 확인·Phase 7 성공 기준 재판정 기록과 07-14 완료 요약
RANGE 3147e5c docs(07-14): 마지막 푸시 SHA 승인 기록 (P3_APPROVED)
RANGE 2c281d4 docs(07-14): 마지막 푸시 후보 판정 기록 (범위·출력 불변·9번 점검·누출·훅 경로)
OK t2 범위 commits=22 site-commits=1 (FIX)
OK t2 origin/main=7fa681e80df4 ff=yes
RESULT pass t2
```

## 푸시 대기

Task 1–2는 끝났고 Task 3(`checkpoint:decision`, `gate="blocking-human"`)은 오케스트레이터 몫입니다. 실행자는 푸시하지 않았고 사용자에게 묻지 않았습니다.

- 사용자에게 보일 전체 해시는 위 `FIX_SHA` 줄입니다.
- 푸시 범위(기록 커밋 21개와 FIX, 모두 22개)는 위 t2 코드 블록의 RANGE 줄입니다. 푸시하면 기록 커밋 21개가 공개 저장소에 처음 올라갑니다. 값 누출·로컬 경로 점검은 t2에서 0건이었습니다.
- 라이브 출력 차이는 위 t2 코드 블록의 DIFF 줄(삭제 안내 `#line` 문단 한 줄)입니다.
- check-site·누출·경로·훅 판정도 같은 코드 블록에 있습니다.
- 푸시 직전에는 verify `push-ready`가 KST 오늘과 FIX의 updated(2026년 11월 30일)를 다시 비교합니다. 자정을 넘기면 계획의 「날짜」 절을 따릅니다.

## Task 3 푸시·라이브

- 승인: 사용자가 FIX 전체 해시·범위 22개·출력 차이·판정 줄을 본 뒤 `push`로 답했습니다(2026-11-30 KST). 승인은 이 푸시 한 번에만 썼습니다.
- 푸시 직전 verify `push-ready`가 `RESULT pass push-ready`로 끝났습니다(KST 오늘 = updated, origin/main=7fa681e80df4 ff=yes, HEAD = FIX, 사이트 파일 변경·스테이징 없음).
- 푸시: `git push origin "<FIX_SHA>:refs/heads/main"` 한 번. 푸시 시각 2026-11-30 20:56:36 KST. pre-push 훅의 check-site가 통과했고 원격은 `7fa681e..428812b`로 fast-forward 됐습니다. `--no-verify`·force·두 번째 푸시는 쓰지 않았습니다.

PUSHED_SHA=428812b7a726571f41b97f7899db8ffefc5c1601

- Pages 빌드: `OK 빌드 428812b7a726571f41b97f7899db8ffefc5c1601 built 2026-11-30T11:57:16Z`
- verify live 출력 전문입니다.

```text
OK live origin/main = FIX 428812b7a726
OK 빌드 428812b7a726 built 2026-11-30T11:56:42Z
OK live updated = 빌드한 날 KST (2026년 11월 30일)
OK HTTP /data-deletion/ 200 title=데이터 삭제 안내 - 러닝펜슬 bytes=same
OK HTTP /privacy-policy/ 200 title=개인정보처리방침 - 러닝펜슬 bytes=same
OK HTTP /terms/ 200 title=서비스 이용약관 - 러닝펜슬 bytes=same
OK live #line new=1 old=0
RESULT pass live
```

- 오케스트레이터가 따로 `curl`로 다시 확인했습니다: 세 URL 200, `/data-deletion/` 제목 그대로, 새 문장 1번·옛 문장 0번.

## Deviations from Plan

None - plan executed exactly as written.

- 프런트매터 `status`는 실행자가 Task 2 끝에서 오케스트레이터 지시에 따라 `incomplete`로 두었고, 오케스트레이터가 Task 3 푸시·라이브 확인 뒤 `complete`로 바꿨습니다(계획 본문은 `complete`).

## Known Stubs

없음.

## Self-Check: PASSED

- `data-deletion/index.html` 존재, FIX 커밋 `428812b7a726`가 HEAD이자 로컬 `main`에 있음.
- verify t1·t2 모두 통과, 작업 트리·인덱스 깨끗함(`.planning` 밖).
