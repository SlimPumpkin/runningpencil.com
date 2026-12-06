---
status: complete
phase: 09-english-names-on-korean-pages
source: [09-VERIFICATION.md]
started: 2026-12-06T00:55:00+09:00
updated: 2026-12-05T16:06:08.227Z
---

## Current Test

[testing complete]

## Tests

### 1. 승인과 전달 기록 확인: (1) 09-01 화면 승인(1280·375 캡처, `WORDMARK_APPROVED`) 뒤에 `style:` 커밋을 냈는지, (2) `legal_name_en` 값을 커밋 직전에 대화로 줬고 다른 키에서 옮기지 않았는지, (3) `ead9cda` 푸시를 승인했고 pre-push 훅이 돌았는지 EVIDENCE 09-01·09-02·09-04 절을 읽고 실제와 같은지 확인한다
expected: 세 기록이 실제와 같다
result: pass
note: EVIDENCE 세 절의 요약(승인 「approve (권고)」 → `0d50c46`, 값은 대화로 받음·`NAME_MATCH same`, 「push (권고)」 → 23:47:09 KST 한 번 푸시·훅 통과)과 검증자 확인(blob 일치, 두 키 분리, GitHub 푸시 한 번, `core.hooksPath` = `.githooks`)을 보이고 사용자가 실제와 같다고 답함

### 2. Play 쪽 이름 확인: Play Console 계정 세부정보의 개발자 이름이 지금도 `store_developer_name` 값과 같은지 보고, Play 등록정보를 기본 언어 한국어·제목 「러닝펜슬」로 만들 계획(D-02)이 그대로인지 확인한다
expected: 개발자 이름이 같고 D-02가 그대로다. 그러면 처리방침(푸터의 `legal_name_en` 괄호와 소개 문장 「러닝펜슬 앱」)과 삭제 안내(소개 문장의 개발자 이름)가 성공 기준 2·3을 채운다
result: pass
note: 2026-12-06 Claude in Chrome(관리자 계정 브라우저)으로 Play Console을 읽기만 함(저장 없음). 계정 관리 › 계정 세부정보의 개발자 이름이 `store_developer_name`·`legal_name_en` 값과 글자까지 같음(값은 스크립트로 참·거짓만 비교). 앱 「러닝펜슬」이 이미 있고(내부 테스트, 2026-12-04 업데이트), 기본 스토어 등록정보 초안의 기본 언어가 한국어 – ko-KR, 앱 이름 칸이 「러닝펜슬」이라 D-02와 같음. 대시보드의 「스토어 등록정보 설정」 할 일은 아직 끝나지 않아 게시 전이다. 검증 보고서의 「Play 등록정보가 아직 없다」는 초안이 있는 지금과 조금 다르고, 제출 때 대조는 그대로 Phase 10이 한다 바로잡음 (2026-12-06, Phase 10 D-32): 같은 날 Phase 10 콘솔 읽기(10-03)에서는 스토어 등록정보 화면에 「기본 스토어 등록정보 만들기」만 있어 기본 스토어 등록정보를 아직 만들지 않은 상태로 기록했다. Play 등록정보 상태는 그 기록(Phase 10 체크리스트 Google Play Console 절)을 따른다

### 3. 판단 단계 금지 사항 11건(frontmatter `prohibitions.items`)을 하나씩 읽고 지켜졌는지 정한다
expected: 11건 모두 지켜졌다
result: pass
note: 11건 모두 지켜짐으로 정함. 검증자가 「판정할 수 없음」으로 둔 승인 순서·값 출처·푸시 승인과 훅은 이 UAT 1번으로 확인했고, `docs:` 커밋 amend 여부는 로컬 reflog로 확인함(실행 시작 `e76dee2`부터 `ea4ddc1`까지 34개 모두 보통 commit, amend·reset·rebase 없음. 마지막 amend는 실행 전 계획 커밋 `d6a072b`). 1·2·9·10번은 이 세션에서 파일과 git으로 다시 확인함(`rp-brand` 규칙에 숨김 없음, `0d50c46` 세 파일, `e3ccbde` 열한 파일에 REQUIREMENTS·PROJECT 없음, `.planning` 밖을 바꾼 `docs:` 커밋 하나, 커밋 메시지에 사실값 없음)

### 4. 코드 리뷰 처분 정하기: 09-REVIEW의 WR-01(점검 15번이 `hidden` 속성·인라인 style·글자 크기 0 숨김을 통과시킴)과 IN-01~04가 모두 `open`이다. 각각 fixed·deferred·skipped 가운데 무엇으로 둘지 정한다
expected: 다섯 항목에 처분과 이유가 적힌다
result: pass
note: 사용자가 권고를 듣고 받아들인 답. WR-01·IN-01·IN-04는 고침, IN-03은 고침(15번 주석에 푸터 로고의 영문 줄은 보지 않는다고 적어 범위를 밝힘), IN-02는 미룸(지금 헤더 없는 정적 HTML이 없고 D-12가 「모든 HTML 페이지」로 정함, Phase 10에서 소유권 확인용 HTML 파일을 더할 때 예외 목록을 둠). 고칠 넷은 UAT 뒤 quick 작업 하나에서 `build:` 커밋(`scripts/check-site.sh`만, 망가뜨린 사본으로 다시 시험)과 `docs:` 커밋(문서의 「숨기는 규칙이 없음」 문구를 실제로 막는 범위로, `.claude/CLAUDE.md`는 원본 맵을 고친 뒤 다시 생성)으로 고치고, 커밋이 생기면 09-REVIEW-DISPOSITION.md의 처분을 fixed로 바꾼다

## Summary

total: 4
passed: 4
issues: 0
pending: 0
skipped: 0
blocked: 0

## Gaps

[none yet]
