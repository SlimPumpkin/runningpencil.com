---
phase: 09-english-names-on-korean-pages
verified: 2026-12-05T19:50:17Z
status: passed
score: 25/25 must-haves verified (성공 기준 5/5, 계획 truth 20/20. FAILED 0, UNCERTAIN 0)
covered_files:
  - ".claude/CLAUDE.md"
  - ".githooks/pre-push"
  - ".planning/REQUIREMENTS.md"
  - ".planning/ROADMAP.md"
  - ".planning/baseline/DECISIONS.md"
  - ".planning/baseline/NAMES.md"
  - ".planning/codebase/ARCHITECTURE.md"
  - ".planning/codebase/CONCERNS.md"
  - ".planning/codebase/CONVENTIONS.md"
  - ".planning/codebase/STACK.md"
  - ".planning/codebase/STRUCTURE.md"
  - ".planning/codebase/TESTING.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-01-PLAN.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-01-SUMMARY.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-02-PLAN.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-02-SUMMARY.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-03-PLAN.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-03-SUMMARY.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-04-PLAN.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-04-SUMMARY.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-CONTEXT.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-EVIDENCE.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-REVIEW-DISPOSITION.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-REVIEW.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-SECURITY.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-UAT.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-UI-REVIEW.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-VALIDATION.md"
  - ".planning/phases/09-english-names-on-korean-pages/09-verify.sh"
  - "CLAUDE.md"
  - "README.md"
  - "_data/company.yml"
  - "_includes/css/common.css"
  - "_includes/footer.html"
  - "_includes/header.html"
  - "scripts/check-site.sh"
covered_digest: "v4:sha256:dad5244c21ba2625c8e983989e4e70274184b35dfa5bd3c3190e24ca61568c95"
behavior_unverified: 0
overrides_applied: 0
re_verification:
  previous_status: human_needed
  previous_score: 19/25
  previous_verified: 2026-12-05T15:33:34Z
  gaps_closed: []
  human_items_resolved:
    - "사람 확인 1 (승인과 전달 기록) → 09-UAT 1 pass (5c8e231)"
    - "사람 확인 2 (Play 쪽 이름) → 09-UAT 2 pass (5c8e231, Play Console 2026-12-06 읽기)"
    - "사람 확인 3 (판단 단계 금지 사항 11건) → 09-UAT 3 pass (5c8e231)"
    - "사람 확인 4 (코드 리뷰 처분) → 09-UAT 4 pass (5c8e231), quick 261206-1mq·261206-2u9로 open 0"
  gaps_remaining: []
  regressions: []
deferred:
  - truth: "Play 기본 스토어 등록정보 초안(기본 언어 한국어 ko-KR, 앱 이름 「러닝펜슬」)을 게시하고, 제출할 때 등록정보의 앱 이름·개발자 이름을 처리방침·삭제 안내의 글자와 마지막으로 대조한다"
    addressed_in: "Phase 10"
    evidence: "Phase 10 성공 기준 1: 「운영자는 … App Store·Google Play 콘솔별 체크리스트에서 필드마다 넣을 URL·이름·로고·설명 문구·담당 이메일·도메인 인증 절차를 보고, 필수 사실값과 이메일 게이트가 충족됐는지 항목별로 확인한다」. 09-CONTEXT Deferred에도 같은 확인이 있다"
decision_coverage:
  honored: 13
  total: 13
  not_honored: []
  source: "이전 검증(2026-12-05T15:33:34Z)의 check.decision-coverage-verify 결과를 이어 씀. 이번에 같은 도구는 인자 꼴 문제로 「CONTEXT.md missing」을 내며 건너뛰었다. 09-CONTEXT.md와 사이트 원본(_includes·_data·_layouts·index.html·favicon)은 이전 보고서 커밋 21b7942 뒤로 바뀌지 않았다 [실행 git diff]"
prohibitions:
  total: 11
  tier: judgment
  test_tier: 0
  resolved_by_human: 11
  flagged_open: 0
  human_resolution: "09-UAT 3 (pass, 5c8e231): 사용자가 11건 모두 지켜졌다고 정함. 이전 보고서가 「판정할 수 없음」으로 둔 승인 순서·값 출처·푸시 승인과 훅은 09-UAT 1로, `docs:` 커밋 amend 여부는 로컬 reflog(실행 시작 e76dee2부터 ea4ddc1까지 amend·reset·rebase 없음)로 확인함"
  items:
    - plan: "09-01"
      statement: "MUST NOT 영문 워드마크 줄을 어느 화면 폭에서든(860px 이하 포함) 숨긴다 (D-05)"
      resolution: "지켜짐 (사람 판정, 09-UAT 3)"
    - plan: "09-01"
      statement: "MUST NOT 워드마크 시각 변경 커밋에 사실값, 법적 본문, 문서 제목·공유 메타·매니페스트 변경을 섞는다 (D-07, D-08, D-09)"
      resolution: "지켜짐 (사람 판정, 09-UAT 3)"
    - plan: "09-01"
      statement: "MUST NOT 사용자가 넓은 화면·좁은 화면 캡처로 승인하기 전에 `style:` 커밋을 만든다 (D-05)"
      resolution: "지켜짐 (사람 판정, 09-UAT 1·3)"
    - plan: "09-02"
      statement: "MUST NOT `legal_name_en` 값을 `store_developer_name`이나 다른 파일에서 옮기거나 추측해 채운다 (D-03)"
      resolution: "지켜짐 (사람 판정, 09-UAT 1·3)"
    - plan: "09-02"
      statement: "MUST NOT 사실값을 PLAN·SUMMARY·EVIDENCE·커밋 메시지·점검 스크립트 글자·점검 출력에 적는다 (Phase 5 D-02)"
      resolution: "지켜짐 (사람 판정, 09-UAT 3). 이번 재검증에서도 ead9cda..HEAD 순증 0, 커밋 메시지 0건 [실행]"
    - plan: "09-02"
      statement: "MUST NOT 값이 없을 때 자리표시나 빈 괄호를 그린다 (NAME-03, render-if-present)"
      resolution: "지켜짐 (사람 판정, 09-UAT 3)"
    - plan: "09-03"
      statement: "MUST NOT `.claude/CLAUDE.md`의 project·stack·conventions·architecture 생성 구간을 손으로 고치거나, 문서에 사실값을 새로 적는다(파일마다 값이 든 줄 수를 늘린다)"
      resolution: "지켜짐 (사람 판정, 09-UAT 3). 이번 재검증에서 HEAD 사본으로 다시 만든 `.claude/CLAUDE.md`가 바이트까지 같음 [실행]"
    - plan: "09-03"
      statement: "MUST NOT 사실값 점검을 피하려고 전부터 있던 운영 회사 이름 문장(루트 `CLAUDE.md` Content language 절)을 지우거나 고쳐 쓰거나 다른 줄로 옮긴다"
      resolution: "지켜짐 (사람 판정, 09-UAT 3)"
    - plan: "09-03"
      statement: "MUST NOT 이 단계의 문서 커밋에서 REQUIREMENTS.md 체크 칸이나 PROJECT.md의 Phase 9 줄을 고친다(검증과 단계 전환이 고친다)"
      resolution: "지켜짐 (사람 판정, 09-UAT 3)"
    - plan: "09-03"
      statement: "MUST NOT 문서 동기화를 `docs:` 커밋 둘 이상으로 나누거나, 커밋한 뒤 amend로 고친다"
      resolution: "지켜짐 (사람 판정, 09-UAT 3, reflog 확인). 범위는 단계 실행(PUSH_BASE..ead9cda)이다. 그 뒤의 `docs:` 커밋 def84a6·5a9c959는 UAT 뒤 quick 작업의 리뷰 처분 커밋이라 이 금지 사항의 대상이 아니다"
    - plan: "09-04"
      statement: "MUST NOT 승인받지 않은 SHA를 푸시하거나, 두 번 이상 푸시하거나, pre-push 훅을 건너뛴다"
      resolution: "지켜짐 (사람 판정, 09-UAT 1·3). 원격 main은 지금도 ead9cda다 [실행]"
---

# Phase 9: 영문 이름 표기 (English Names on Korean Pages) Verification Report

**Phase Goal:** Google·Google Play가 콘솔·스토어의 영문 이름(RunningPencil, 영문 법인명)을 사이트와 대조할 때 국문 페이지에서 같은 글자를 찾는다. 국문 URL과 `lang="ko"`는 그대로다
**Verified:** 2026-12-05T19:50:17Z (2026-12-06 04:50 KST)
**Status:** passed
**Re-verification:** Yes — 이전 보고서(human_needed 19/25, 2026-12-05T15:33:34Z)가 덮는 파일이 바뀌어 낡았으므로 다시 검증함

## 요약

단계 목표는 이루어졌다. 라이브 열 경로(`/`, 다섯 고정 URL, 처리방침 보관본 넷)에서 헤더 홈 링크의 화면 글자가 「러닝펜슬 RunningPencil」이고, 푸터 사업자 줄의 상호 바로 뒤 괄호에 `legal_name_en` 값이 있다. 열 경로 모두 `lang="ko"`이고 제목이 그대로이며 `/en/`은 404다. 이전 보고서에서 사람 확인으로 남긴 네 항목은 09-UAT(4/4 pass, `5c8e231`)가 모두 답했다. 그래서 UNCERTAIN이던 truth 여섯이 VERIFIED가 되었다.

이전 검증 뒤에 바뀐 것은 다음과 같다.

- **UAT 완료:** 09-UAT 1~4가 이전 보고서의 사람 확인 1~4에 하나씩 맞는다. 모두 pass다.
- **리뷰 처분 실행:** quick 261206-1mq(`193a84c` build, `def84a6` docs, `31e9156` 처분)와 재리뷰 `c77649f` 뒤 quick 261206-2u9(`fa815ed` build, `5a9c959` docs, `d63f8ce` 처분)가 `scripts/check-site.sh` 15번과 그 설명 글을 고쳤다. `09-REVIEW-DISPOSITION.md`는 open 0, fixed 6, deferred 1(IN-02)이다.
- **사이트 출력은 그대로다:** `ead9cda`와 HEAD(`2443df3`)를 Jekyll 3.10.0 production으로 각각 빌드하고 `diff -r`로 비교했더니 같았다 [실행]. `ead9cda..HEAD`에서 `.planning/` 밖으로 바뀐 파일은 `scripts/check-site.sh`·`CLAUDE.md`·`.claude/CLAUDE.md` 셋뿐이고, 셋 다 `_site`로 나가지 않는다.
- **아직 푸시하지 않았다:** 원격 main은 `ead9cda`이고 그 뒤 로컬 커밋은 26개다. 라이브는 `ead9cda`와 바이트까지 같다(`09-verify.sh live` 통과).

검증자가 이번에 직접 한 일은 다음과 같다. 시각은 KST, 2026-12-06 새벽이다.

- `bash scripts/check-site.sh`(작업 트리)와 `bash scripts/check-site.sh HEAD`(커밋 `2443df3`)를 돌렸고 둘 다 통과, 종료 코드 0이었다.
- `09-verify.sh check15`로 기존 망가뜨린 사본(M1·M2a·M2b·M3 각 10건 실패, M2c 통과)을 지금 15번에 다시 돌렸고 `RESULT pass`였다.
- 리뷰에서 고친 항목을 따로 시험했다. 저장소 밖 임시 worktree(HEAD)에서 사본 여덟 개를 만들어 `scripts/check-site.sh`를 돌렸다(아래 Behavioral Spot-Checks 표). 고친 항목마다 페이지 10곳이 모두 실패했고, 손대지 않은 사본은 통과했다. 임시 worktree는 지웠다.
- `09-verify.sh live`는 `RESULT pass live ead9cda…`였다(열 경로 200, sha 빌드와 바이트까지 같음, 6초). `curl`로 열 경로와 `/en/`·`/en/privacy-policy/`를 직접 받아 상태 코드·제목·`lang`·헤더 글자·푸터 괄호도 따로 봤다.
- `09-verify.sh final`은 `RESULT fail final 1건`이었다. 실패는 `FAIL sha 뒤 커밋이나 커밋하지 않은 변경이 .planning/ 밖에 있다 (6개)` 하나뿐이다. 6개는 quick 커밋 네 개가 바꾼 세 파일의 횟수다(check-site.sh 2, 두 CLAUDE.md 각 2). 이 모드는 `PUSH_SHA`(`ead9cda`)에 묶인 푸시 전 모드라서, 그 뒤 커밋이 있으면 일부러 실패한다(09-VALIDATION 재감사 메모). 나머지 하위 점검(유출, 커밋 25개 분류, 출력 비교, 음성 대조, M1~M3·M2c, build·feat·docs 커밋 점검, `lang="ko"` 10/10, name02와 그 음성 대조, 라이브에서 볼 내용)은 모두 OK였다. 회귀가 아니다.
- 사실값 순증: `ead9cda..HEAD`에서 바뀐 23개 파일(`_data/company.yml` 제외)에서 값이 있는 키 일곱의 값이 든 줄 수를 `ead9cda`와 비교했다. 161쌍 모두 늘지 않았다. 같은 범위의 커밋 메시지에도 값이 없다 [실행]. `09-verify.sh`의 `leaks`도 커밋 26개를 보고 통과했다.
- `store_developer_name`과 `legal_name_en`의 글자 비교는 `same`이다(값은 찍지 않음). 라이브 `/data-deletion/`에 「러닝펜슬(개발자 」 바로 뒤에 escape한 `store_developer_name` 값이 오는 글이 1곳 있다 [실행].
- HEAD 사본에서 `generate-claude-md`로 다시 만든 `.claude/CLAUDE.md`가 저장소 것과 바이트까지 같다. 두 `CLAUDE.md`의 「이번 마일스톤 방침」 구간(제목부터 다음 `##` 제목이나 GSD 표식 앞까지, 31줄)도 `diff`로 같다 [실행].
- `verify.artifacts` 09-01 5/5, 09-02 4/4, 09-03 3/3, 09-04 1/1, `verify.key-links` 3/3·3/3·2/2·2/2. 모두 종료 코드 0이다 [실행].
- reflog: `ea4ddc1` 뒤로 amend·reset·rebase가 없다. 마지막 amend는 실행 전 계획 커밋 `d6a072b`다 [실행].

근거 표기는 **[실행]**(이번에 명령·빌드·요청으로 확인), **[읽음]**(파일이나 git 객체를 읽음), **[UAT n]**(09-UAT의 사람 확인)이다.

## Goal Achievement

### Observable Truths — 로드맵 성공 기준 (계약)

| # | Truth | Status | Evidence |
|---|---|---|---|
| SC1 | 홈페이지(`/`)에 Google 동의 화면의 앱 이름으로 쓸 `RunningPencil`이 화면에 보이는 글자로 있다 | ✓ VERIFIED | [실행] 라이브 `/` 헤더 홈 링크에서 태그를 걷어낸 글자가 「러닝펜슬 RunningPencil」이다. [읽음] `_includes/css/common.css` 10~14행의 `rp-brand` 규칙에 숨김 선언이 없다. `.rp-brand-en`은 `font-size: 12px; font-weight: 700; letter-spacing: 0`뿐이다. [실행] 지금 15번은 영문 줄에 속성·클래스를 더하는 것, 홈 링크 안의 HTML 주석, 대소문자·단위가 붙은 0 숨김까지 막는다(아래 Spot-Checks A~F). 화면에 보이는지는 이전 보고서가 연 09-UI-REVIEW 라이브 캡처(1280·375)에 기댄다. 그 뒤 헤더·CSS·출력은 바뀌지 않았다(출력 `diff -r` 같음) |
| SC2 | 처리방침에 Google Play 등록정보에 보이는 그대로의 앱 이름이나 개발자 이름이 있다 | ✓ VERIFIED | [실행] 라이브 `/privacy-policy/` 본문에 「러닝펜슬 앱(이하 "서비스")」이 1곳 있고, 푸터 상호 바로 뒤 괄호에 `legal_name_en` 값이 있다. [UAT 2] 2026-12-06 Play Console(읽기만)에서 계정 세부정보의 개발자 이름이 `store_developer_name`·`legal_name_en` 값과 글자까지 같았다. 같은 날 기본 스토어 등록정보 초안의 기본 언어는 한국어 ko-KR, 앱 이름 칸은 「러닝펜슬」이었다(D-02와 같음, 게시 전) |
| SC3 | 삭제 안내에 Google Play 등록정보에 보이는 그대로의 앱 이름이나 개발자 이름이 있다 | ✓ VERIFIED | [실행] 라이브 `/data-deletion/` 본문에 「러닝펜슬(개발자 」 바로 뒤에 `store_developer_name` 값이 오는 글이 1곳 있고, 푸터에도 `legal_name_en`이 있다. `final`의 name02와 그 음성 대조가 OK다. 콘솔 쪽은 SC2와 같다 [UAT 2] |
| SC4 | 영문 법인명은 `_data/company.yml` 한 곳에서 읽고, 값이 없으면 자리표시 없이 그리지 않는다 | ✓ VERIFIED | [읽음] `_includes/footer.html`의 상호 span 안 `{% if site.data.company.legal_name_en.size > 0 %}(… \| escape){% endif %}` 한 곳이고 `trade_name.size > 0` 분기 안에 있다. [실행] `final` 안 V0(빈 값 사본)의 출력이 기준과 같다. 라이브 열 경로에 빈 괄호가 없다. 이전 보고서의 키를 지운 사본 확인 뒤로 footer·company.yml은 바뀌지 않았다 |
| SC5 | `/en/` 페이지를 만들지 않고, 다섯 고정 URL과 `lang="ko"`가 그대로이며 `scripts/check-site.sh`가 통과한다 | ✓ VERIFIED | [실행] `/en/`·`/en/privacy-policy/` 404. 다섯 고정 URL 200, 제목 그대로(「개인정보처리방침 - 러닝펜슬」 등). 열 경로 `lang="ko"`. check-site는 작업 트리, HEAD(`2443df3`), 원격과 같은 `ead9cda`에서 모두 통과했다 [실행] |

### Observable Truths — 계획 09-01 must_haves (7건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | 모든 HTML 페이지(열 개)의 헤더 홈 링크 화면 글자에 `RunningPencil` 한 번 | ✓ VERIFIED | [실행] 라이브 열 경로 모두 「러닝펜슬 RunningPencil」. check-site 15번 ① 통과 |
| 2 | 두 줄 워드마크, 푸터 로고 묶음도 같은 두 줄 | ✓ VERIFIED | [읽음] header·footer 모두 `.rp-brand-text` > `.rp-brand-name` + 공백 + `.rp-brand-en`이고, `.rp-brand-text`는 세로 flex다 |
| 3 | 두 이름 사이 공백 하나, textContent가 「러닝펜슬 RunningPencil」 | ✓ VERIFIED | [실행] 라이브 헤더 글자. [읽음] header 6행 |
| 4 | `rp-brand` 규칙에 숨김 없음, 승인한 세 blob = style 커밋 blob | ✓ VERIFIED | 숨김 없음은 SC1. 이전 보고서가 `WORDMARK_APPROVED` 세 해시 = `0d50c46`의 blob을 [실행]으로 봤다. 사용자가 캡처를 보고 승인한 뒤 커밋했다는 것은 [UAT 1] |
| 5 | 헤더 홈 링크 접근 이름 「러닝펜슬 RunningPencil 홈」, 푸터 로고는 접근 이름 없음 | ✓ VERIFIED | [읽음] `_includes/header.html` 4행 `aria-label`. `.rp-foot-logo`는 `div`이고 `aria-label`이 없다 |
| 6 | `style:` 커밋은 세 파일만, 사실값 없음, 출력 차이는 `rp-brand`·`rp-foot-logo` 줄뿐 | ✓ VERIFIED | [읽음] `0d50c46` 세 파일. `wordmark commit`은 이전 보고서의 [실행] 기록이고, 그 뒤 이 커밋은 바뀌지 않았다(reflog에 rebase 없음) |
| 7 | `scripts/check-site.sh <STYLE_SHA>` 통과 | ✓ VERIFIED | 이전 보고서 [실행]. 커밋 내용은 그대로다 |

### Observable Truths — 계획 09-02 must_haves (6건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | check-site 15번 ①②, 기대값은 실행할 때 읽고 메시지는 키 이름만 | ✓ VERIFIED | [읽음] `scripts/check-site.sh` 371행부터. ruby(`-rcgi/escape`)가 실행할 때 `legal_name_en`을 읽어 `CGI.escapeHTML`하고 셸 변수에만 담는다. 메시지는 「legal_name_en 값이 없습니다」 꼴이다. 리뷰 처분 뒤에도 ①②의 뜻은 같고 더 엄격해졌다. [실행] Ruby 4.0.10에서 `-rcgi/escape` 동작 |
| 2 | 망가뜨린 사본 넷이 페이지마다 한 건씩 실패, M2c 통과, `build:` 커밋 따로 | ✓ VERIFIED | [실행] 지금 스크립트로 `check15`: M1·M2a·M2b·M3 각 10건, M2c 통과. [읽음] `c1a8699`, 리뷰 처분의 `193a84c`·`fa815ed`도 각각 `scripts/check-site.sh` 한 파일만 바꾼 `build:` 커밋이다 |
| 3 | `legal_name_en` 새 키, 값은 대화로 받았고 `store_developer_name`을 복사하지 않음, 두 키 따로, 머리 주석 한 줄 | ✓ VERIFIED | [읽음] 키 여덟 가운데 두 키가 따로 있고, 글자 비교 결과는 `same`이다(D-03이 예상한 상태). 값을 대화로 받았다는 것은 [UAT 1] |
| 4 | 상호 뒤 괄호, `escape`·`.size > 0`, 빈 값이면 출력 동일, 상호가 비면 그리지 않음 | ✓ VERIFIED | SC4. [실행] 라이브 열 경로 모두 `(값)</span>` 꼴 1곳 |
| 5 | `feat:` 커밋은 두 파일만, 출력 차이는 상호 span 안 괄호뿐 | ✓ VERIFIED | [실행] `final` 안 「feat 커밋 48bd05f: 부모 빌드 대비 바뀐 페이지 10개」, 「두 파일의 차이 모양」 OK |
| 6 | `&`·`'`가 든 시험 값에서도 escape한 값과 같고 15번 통과 | ✓ VERIFIED | 이전 보고서의 저장소 밖 사본 ⓒ [실행]. 그 뒤 footer는 바뀌지 않았다. 15번 ②가 비교하는 값은 지금도 `CGI.escapeHTML`이다 [읽음] |

### Observable Truths — 계획 09-03 must_haves (4건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | 두 `CLAUDE.md` 방침 구간 같음, 두 행이 Phase 9 적용 상태, 생성 구간은 다시 만든 것과 같음 | ✓ VERIFIED | [실행] 방침 구간 31줄이 `diff`로 같다. HEAD 사본으로 다시 만든 `.claude/CLAUDE.md`가 바이트까지 같다. `final` 안 「대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다」 OK |
| 2 | `STALE14`·`STALE9` 0줄, 점검 열다섯과 15번 | ✓ VERIFIED | [실행] HEAD의 README·두 `CLAUDE.md`·원본 맵(`.planning/codebase/*.md`)에 `09-verify.sh`의 `STALE14`·`STALE9` 패턴이 각각 0줄이다. 「열다섯」은 남아 있다. quick 커밋 뒤 15번 설명은 실제로 막는 범위로 고쳐졌다 |
| 3 | 이름 표 영문 법인명 행이 `legal_name_en`, U11 결정됨, 사실값 순증 없음, 운영 회사 이름 문장 그대로 | ✓ VERIFIED | [실행] `git diff --name-only ead9cda HEAD -- .planning/baseline/`가 비어 있다(이전 보고서가 [읽음]으로 본 `NAMES.md` 20행·`DECISIONS.md` 25행 그대로). [실행] `ead9cda..HEAD` 순증 0(161쌍) |
| 4 | 문서 동기화는 `docs:` 커밋 하나, 열한 파일만 | ✓ VERIFIED | [읽음] 범위는 단계 실행(`PUSH_BASE..ead9cda`)이고, 그 안에서 `.planning/` 밖을 바꾼 `docs:` 커밋은 `e3ccbde` 하나다. HEAD에는 `.planning/` 밖을 바꾼 `docs:` 커밋 `def84a6`·`5a9c959`가 더 있다. 둘은 UAT 4 처분을 실행한 quick 작업의 커밋이라 이 truth의 대상이 아니다 |

### Observable Truths — 계획 09-04 must_haves (3건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | 처리방침 「러닝펜슬 앱(이하 "서비스")」, 삭제 안내 「러닝펜슬(개발자 …) 앱의」 문장이 그대로 있고, D-02 전제로 성공 기준 2·3을 채움 | ✓ VERIFIED | [실행] 두 문장이 라이브에 각 1곳이다. D-02 전제(Play 기본 언어 한국어, 앱 이름 「러닝펜슬」)는 등록정보 초안에서 확인했다 [UAT 2] |
| 2 | 원격 main..푸시 후보에서 `.planning/` 밖은 여덟 파일뿐, style → build → feat → docs | ✓ VERIFIED | 범위는 `ac87a93..ead9cda`다(이전 보고서 [실행], 그 커밋들은 바뀌지 않음). `final`은 「사이트 커밋 4개」를 다시 셌다 [실행]. 그 뒤 커밋은 아직 푸시하지 않았다 |
| 3 | 승인한 전체 SHA를 한 번 fast-forward 푸시, 라이브 열 경로 200·바이트 동일, 여섯 제목 그대로, 헤더·푸터 글자 | ✓ VERIFIED | [실행] 원격 main = `ead9cda`, `live` 통과(바이트 동일, 여섯 제목, `/` 헤더, 열 경로 푸터 값). 푸시 한 번은 이전 보고서가 GitHub 활동 기록으로 봤다. 사용자 승인과 훅 실행은 [UAT 1] |

**Score:** 25/25 truths verified (0 present, behavior-unverified). coincidental-reliance 항목 없음.

### Deferred Items

| # | Item | Addressed In | Evidence |
|---|------|-------------|----------|
| 1 | Play 기본 스토어 등록정보 초안(ko-KR, 「러닝펜슬」)을 게시하고, 제출할 때 등록정보의 이름을 처리방침·삭제 안내와 마지막으로 대조 | Phase 10 | 성공 기준 1(콘솔별 체크리스트에서 필드마다 넣을 이름을 보고 항목별로 확인) |

이전 보고서는 「Play 등록정보가 아직 없다」고 적었다. 이 문장은 이제 맞지 않다. 2026-12-06 Play Console에 앱 「러닝펜슬」(내부 테스트)과 기본 스토어 등록정보 초안이 있다(기본 언어 한국어 ko-KR, 앱 이름 「러닝펜슬」). 초안은 아직 게시하지 않았다(대시보드의 「스토어 등록정보 설정」 할 일이 끝나지 않음, UAT 2). 이 단계의 성공 기준 2·3은 계정 단위의 개발자 이름 일치로 채워진다. 등록정보를 게시한 뒤의 마지막 대조는 Phase 10이 맡는다.

바로잡음 (2026-12-06, Phase 10 D-32): 같은 날 Phase 10 콘솔 읽기(10-03)에서는 스토어 등록정보 화면에 「기본 스토어 등록정보 만들기」만 있어 기본 스토어 등록정보를 아직 만들지 않은 상태였다. 이 보고서에서 Play 등록정보를 「초안」으로 적은 곳(위 문단, 표와 frontmatter의 같은 말)은 이 바로잡음을 따르고, Play 등록정보 상태는 Phase 10 체크리스트 Google Play Console 절을 따른다.

### Required Artifacts

| Artifact | Expected | Status | Details |
|---|---|---|---|
| `_includes/header.html` | 두 줄 워드마크와 D-13 접근 이름 | ✓ VERIFIED | 이전 검증 뒤 바뀌지 않음 |
| `_includes/footer.html` | 로고 묶음 워드마크, 상호 뒤 영문 법인명 괄호 | ✓ VERIFIED | 이전 검증 뒤 바뀌지 않음 |
| `_includes/css/common.css` | `.rp-brand-text`·`.rp-brand-en` | ✓ VERIFIED | 13·14행, 숨김 선언 없음 |
| `_data/company.yml` | 새 키 `legal_name_en`과 머리 주석 한 줄 | ✓ VERIFIED | 키 여덟, 값이 있는 키 일곱 |
| `scripts/check-site.sh` | 15번 항목 | ✓ VERIFIED | 리뷰 처분으로 더 엄격해짐(WR-01·WR-02·IN-01·IN-03·IN-04·IN-05) |
| `.planning/baseline/NAMES.md` | 영문 법인명 행 `legal_name_en` | ✓ VERIFIED | 바뀌지 않음 |
| `CLAUDE.md` | Phase 9 적용 상태와 점검 열다섯 | ✓ VERIFIED | 15번 문구가 실제로 막는 범위로 바뀜, 두 사본 같음 |
| `09-verify.sh` | 모드 wordmark·check15·buildc·feat·docs·final·live | ✓ VERIFIED | check15·live 통과, final은 위 설명대로 예상한 실패 하나 |
| `09-EVIDENCE.md` | `WORDMARK_APPROVED`…`LIVE` 값 | ✓ VERIFIED | `ev`가 읽어 `final`·`live`가 돌았다 |

`verify.artifacts`: 09-01 5/5, 09-02 4/4, 09-03 3/3, 09-04 1/1 [실행].

### Key Link Verification

| From | To | Via | Status | Details |
|---|---|---|---|---|
| `_includes/header.html` | `_includes/css/common.css` | `.rp-brand-text`·`.rp-brand-en` | ✓ WIRED | 두 클래스 모두 규칙 있음 |
| `_layouts/legal.html` | `_includes/header.html` | include | ✓ WIRED | 아홉 법적 레이아웃 페이지 라이브에 헤더 워드마크 [실행] |
| `_includes/footer.html` | `_data/company.yml` | `site.data.company.legal_name_en` | ✓ WIRED | 라이브 열 경로 푸터에 값 [실행] |
| `scripts/check-site.sh` | `_data/company.yml` | 15번 ②가 실행할 때 읽음 | ✓ WIRED | M3 10건, 괄호를 뺀 사본 G 10건 실패 [실행] |
| `.githooks/pre-push` | `scripts/check-site.sh` | `main` 푸시마다 | ✓ WIRED | `core.hooksPath` = `.githooks` [실행]. 이번 푸시에서 돈 것은 [UAT 1] |
| `09-verify.sh` | `09-EVIDENCE.md` | `ev`가 SHA·승인 값을 읽음 | ✓ WIRED | `final`·`live`·`check15`가 돌았다 [실행] |

`verify.key-links`: 09-01 3/3, 09-02 3/3, 09-03 2/2, 09-04 2/2 [실행].

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|---|---|---|---|---|
| 푸터 사업자 줄 괄호 | `site.data.company.legal_name_en` | `_data/company.yml` | 예. 라이브 열 경로에 값, 빈 값이면 출력 없음(V0) | ✓ FLOWING |
| check-site 15번 ② 기대값 | `en_legal` | ruby가 `_data/company.yml`을 읽어 escape | 예. M3·G 사본 10건 실패 | ✓ FLOWING |
| 헤더 영문 줄 | 정적 글자 `RunningPencil` | `_includes/header.html` | D-01이 정한 고정 브랜드 글자 | ✓ 해당 없음(의도한 정적 값) |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|---|---|---|---|
| 작업 트리 점검 | `bash scripts/check-site.sh` | 통과, 종료 코드 0 | ✓ PASS |
| HEAD 커밋 점검 | `bash scripts/check-site.sh HEAD` | 「통과 (커밋 2443df3d5f20, jekyll 3.10.0)」 | ✓ PASS |
| 사이트 출력 불변 | `ead9cda`·HEAD production 빌드 `diff -r` | 같음(HTML 10개) | ✓ PASS |
| 15번 기존 망가뜨린 사본 | `09-verify.sh check15` | M1·M2a·M2b·M3 각 10건, M2c 통과 | ✓ PASS |
| A: 영문 span에 `hidden` 속성 (WR-01) | 임시 worktree 사본 + check-site | 종료 1, 「정해진 꼴이 아닙니다」 10건 | ✓ PASS |
| B: 인라인 `style="display:none"` (WR-01) | 같음 | 종료 1, 10건 | ✓ PASS |
| B2: 덧붙인 클래스 `sr-only` (WR-01) | 같음 | 종료 1, 10건 | ✓ PASS |
| C: 영문 span을 HTML 주석으로 감쌈 (WR-02) | 같음 | 종료 1, 「안에 HTML 주석이 있습니다」 10건 | ✓ PASS |
| D: `.rp-brand-en`에 `opacity: 0!important` (IN-05) | 같음 | 종료 1, 「숨기는 규칙이 있습니다」 10건 | ✓ PASS |
| E: `.rp-brand-en`에 `DISPLAY: NONE` (IN-05) | 같음 | 종료 1, 10건 | ✓ PASS |
| F: `.rp-brand-en`에 `font-size: 0px` (WR-01·IN-05) | 같음 | 종료 1, 10건 | ✓ PASS |
| G: 푸터에서 영문 법인명 괄호를 뺌 (IN-04) | 같음 | 종료 1, 「legal_name_en 값이 없습니다」 10건 | ✓ PASS |
| 손대지 않은 사본 | 같음 | 통과, 종료 0 | ✓ PASS |
| 라이브와 sha 빌드 일치 | `09-verify.sh live` | `RESULT pass live ead9cda…` | ✓ PASS |
| 라이브 화면 글자·푸터·언어 | `curl` 열 경로 + `/en/` 둘 | 열 곳 200·`lang="ko"`·「러닝펜슬 RunningPencil」·괄호 값 1곳, `/en/` 둘 404 | ✓ PASS |
| 푸시 전 종합 점검 | `09-verify.sh final` | 실패는 「sha 뒤 … .planning/ 밖 (6개)」 하나, 나머지 하위 점검 OK | ✓ 예상한 결과 (회귀 아님) |

### Probe Execution

`scripts/*/tests/probe-*.sh`가 없고, 계획도 probe를 선언하지 않았다. 단계 점검 스크립트(`09-verify.sh`)는 위 Spot-Checks에서 검증자가 직접 돌렸다.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|---|---|---|---|---|
| NAME-01 | 09-01, 09-02, 09-03, 09-04 | 홈페이지(`/`)에서 `RunningPencil`을 화면에 보이는 글자로 찾는다 | ✓ SATISFIED | SC1. 라이브 `/` 헤더 글자 [실행] |
| NAME-02 | 09-04 | 처리방침과 삭제 안내에서 Play 등록정보에 보이는 그대로의 앱 이름이나 개발자 이름을 찾는다 | ✓ SATISFIED | SC2·SC3. 사이트 쪽 [실행], 콘솔의 개발자 이름 일치와 등록정보 초안 [UAT 2]. 게시 뒤 마지막 대조는 Phase 10 |
| NAME-03 | 09-02, 09-03, 09-04 | 영문 법인명은 `_data/company.yml` 한 곳에서 읽고 값이 없으면 그리지 않는다 (U11) | ✓ SATISFIED | SC4 |

REQUIREMENTS.md가 Phase 9에 둔 ID는 NAME-01~03 셋이고, 모두 계획 frontmatter에 있다. 고아 요구사항은 없다. REQUIREMENTS.md는 세 줄을 `[x]`·Complete로 적었고, 이번 재검증으로 NAME-02의 사람 확인도 끝났으므로 이 표기가 맞다.

### Decision Coverage

| Decision | 내용 | 지켜짐 | 근거 |
|---|---|---|---|
| D-01 | 동의 화면 앱 이름 `RunningPencil` | ✓ | 헤더 글자 대소문자 그대로 |
| D-02 | Play 기본 언어 한국어·제목 「러닝펜슬」 | ✓ | 등록정보 초안 ko-KR·「러닝펜슬」 [UAT 2] |
| D-03 | 새 키, 같은 값, `store_developer_name`은 그대로 | ✓ | 두 키 따로, `same` |
| D-04 | 헤더 워드마크에 붙임 | ✓ | 공유 헤더 |
| D-05 | 두 줄, 좁은 화면에서도 숨기지 않음, 커밋 전 화면 확인 | ✓ | CSS, 승인 [UAT 1] |
| D-06 | 푸터 로고 같은 모양 | ✓ | footer 마크업 |
| D-07 | 워드마크는 시각 변경 커밋 따로 | ✓ | `0d50c46` 세 파일 |
| D-08 | `<title>`·`og:*`·매니페스트 그대로 | ✓ | 여섯 제목 같음, 출력 불변 |
| D-09 | 다섯 문서 본문·front matter 그대로 | ✓ | 페이지 파일 변경 없음 |
| D-10 | 상호 바로 뒤 괄호, 이름표·조사 없음, `.size > 0`·`escape` | ✓ | footer 한 줄, 라이브 꼴 |
| D-11 | 키 이름 `legal_name_en`, 머리 주석 한 줄 | ✓ | company.yml |
| D-12 | check-site 15번, `build:` 커밋 따로, 문서의 개수 열다섯 | ✓ | `c1a8699`·`193a84c`·`fa815ed` 모두 `build:` 한 파일, 「열네」 0줄 |
| D-13 | 접근 이름 「러닝펜슬 RunningPencil 홈」 | ✓ | header 4행 |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|---|---|---|---|---|
| `scripts/check-site.sh` | 15번 범위 | IN-02: 출력의 모든 HTML 파일을 보므로 헤더 없는 정적 HTML을 더하면 푸시가 멈춤 | ℹ️ Info (deferred) | 지금 출력에는 그런 파일이 없다. 처분은 deferred이고, Phase 10에서 소유권 확인용 HTML을 더할 때 예외 목록을 둔다(09-UAT 4, `09-REVIEW-DISPOSITION.md`). 갭도 아니고 미룬 truth도 아니다 |
| `scripts/check-site.sh` | 15번 주석 | 잡지 못하는 숨김(`rp-brand`가 없는 선택자, 부모 요소 속성, 링크 앞 줄에서 시작하는 주석, `clip`, 그 밖의 단위를 붙인 0)을 주석과 문서에 적어 둠 | ℹ️ Info | 범위를 밝힌 것이다. 문서도 「그 밖의 숨김은 잡지 못함」으로 맞췄다 |

WR-01·WR-02·IN-01·IN-03·IN-04·IN-05는 fixed다. A~G 사본으로 검증자가 직접 확인했다(IN-01은 Ruby 4.0.10에서 `-rcgi/escape`가 동작하는 것으로, IN-03은 주석 글로 확인).

부채 표식: `ead9cda..HEAD`에서 더한 줄에 TBD·FIXME·XXX·TODO·HACK이 걸리는 곳은 점검 12번이 찾는 자리표시 낱말 목록(「추후·기재·예시·TBD·TODO·placeholder…」)을 적은 문서 줄뿐이다. 부채 표식이 아니다. 스텁·자리표시·빈 구현도 없다.

### Human Verification Required

없음.

### Re-verification: 이전 사람 확인 항목의 처리

이전 보고서의 사람 확인 네 항목은 09-UAT에서 모두 답을 받았다(`5c8e231`, 4/4 pass). 계획 네 개에 `<verify><human-check>` 블록은 없다 [실행 grep].

| 이전 사람 확인 | 09-UAT | 결과 |
|---|---|---|
| 1. 승인과 전달 기록 (화면 승인 → `style:` 커밋, `legal_name_en` 값을 대화로 받음, 푸시 승인과 pre-push 훅) | Test 1 | pass. 사용자가 EVIDENCE의 세 기록이 실제와 같다고 답함 |
| 2. Play 쪽 이름 | Test 2 | pass. 2026-12-06 Play Console 읽기: 개발자 이름 = `store_developer_name` = `legal_name_en`, 등록정보 초안 ko-KR·「러닝펜슬」(게시 전) |
| 3. 판단 단계 금지 사항 11건 | Test 3 | pass. 11건 모두 지켜짐. amend 여부는 reflog로 확인함(검증자도 다시 확인) |
| 4. 코드 리뷰 처분 | Test 4 | pass. 처분을 정했고 quick 두 개가 실행함. open 0, fixed 6, deferred 1 |

새 사람 확인 항목은 없다. 이번 재검증 범위의 변경(15번 강화와 그 설명 글)은 사이트 출력을 바꾸지 않으며(출력 `diff -r` 같음), 모두 명령으로 확인했다.

### Gaps Summary

갭은 없다. 국문 페이지에서 `RunningPencil`과 영문 법인명을 콘솔과 같은 글자로 찾을 수 있다. 국문 URL과 `lang="ko"`도 그대로다. 라이브, 빌드, 09-UAT로 확인했다.

남은 일은 이 단계의 목표 밖에 있다.

- `ead9cda` 뒤의 로컬 커밋 26개는 아직 푸시하지 않았다. 그 가운데 `.planning/` 밖을 바꾼 것은 quick 작업의 네 커밋(`193a84c`·`def84a6`·`fa815ed`·`5a9c959`)뿐이다. 다음에 푸시하면 pre-push 훅이 강화된 15번을 돈다. 검증자는 HEAD에서 통과하는 것을 확인했다.
- Play 등록정보 초안의 게시와 마지막 대조는 Phase 10이 맡는다.
- IN-02 예외 목록도 Phase 10에서 둔다.

---

_Verified: 2026-12-05T19:50:17Z_
_Verifier: Claude (gsd-verifier)_
