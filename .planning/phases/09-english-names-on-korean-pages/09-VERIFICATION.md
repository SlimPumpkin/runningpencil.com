---
phase: 09-english-names-on-korean-pages
verified: 2026-12-05T15:33:34Z
status: human_needed
score: 19/25 must-haves verified (성공 기준 3/5, 계획 truth 16/20. FAILED 0, UNCERTAIN 6)
covered_files:
  - ".claude/CLAUDE.md"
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
covered_digest: "v4:sha256:461a3416d0d0305a7fc463047f793e0bfc8503a2aa6e4d0b550942352b324012"
behavior_unverified: 0
overrides_applied: 0
deferred:
  - truth: "Play 등록정보(기본 언어 한국어, 제목 「러닝펜슬」, D-02)를 실제로 만들고, 등록정보에 보이는 앱 이름·개발자 이름이 처리방침·삭제 안내의 글자와 같은지 제출 때 대조한다"
    addressed_in: "Phase 10"
    evidence: "Phase 10 성공 기준 1: 「운영자는 … App Store·Google Play 콘솔별 체크리스트에서 필드마다 넣을 URL·이름·… 을 보고, 필수 사실값 … 이 충족됐는지 항목별로 확인한다」. 09-CONTEXT Deferred 「Phase 10 체크리스트에 넣을 것」에 같은 확인이 적혀 있다"
decision_coverage:
  honored: 13
  total: 13
  not_honored: []
prohibitions:
  total: 11
  tier: judgment
  test_tier: 0
  resolved_by_human: 0
  flagged_open: 11
  human_resolution: "아직 없음. 09-UAT.md가 없다. 아래 llm_verdict는 비권위 판정이고 사람 확인이 필요하다 (unverified-prohibition — human review recommended)"
  items:
    - plan: "09-01"
      statement: "MUST NOT 영문 워드마크 줄을 어느 화면 폭에서든(860px 이하 포함) 숨긴다 (D-05)"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "「공통」의 `rp-brand` 규칙에 숨김 선언이 없고 860px 미디어 줄은 `.rp-nav`만 숨긴다. 랜딩·legal.css·레이아웃에 `rp-brand` 규칙이 없다. 영문 span에 `hidden`·인라인 style이 없다. 라이브 헤더 캡처(09-UI-REVIEW, 1280·375)에서 영문 줄이 보인다. 320px은 그 보고서의 측정 기록이다"
    - plan: "09-01"
      statement: "MUST NOT 워드마크 시각 변경 커밋에 사실값, 법적 본문, 문서 제목·공유 메타·매니페스트 변경을 섞는다 (D-07, D-08, D-09)"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "`0d50c46`은 header·footer·common.css 세 파일만 바꿨다. `wordmark commit` 재실행에서 출력 차이는 로고 줄뿐이었다"
    - plan: "09-01"
      statement: "MUST NOT 사용자가 넓은 화면·좁은 화면 캡처로 승인하기 전에 `style:` 커밋을 만든다 (D-05)"
      llm_verdict: "판정할 수 없음 (기록만 있음)"
      evidence: "`WORDMARK_APPROVED` 세 blob이 `0d50c46`의 세 blob과 같다. 승인 시각과 커밋 시각의 앞뒤는 EVIDENCE 기록뿐이다"
    - plan: "09-02"
      statement: "MUST NOT `legal_name_en` 값을 `store_developer_name`이나 다른 파일에서 옮기거나 추측해 채운다 (D-03)"
      llm_verdict: "판정할 수 없음 (기록만 있음)"
      evidence: "두 키는 따로 있고 지금 글자가 같다(`NAME_MATCH same`, D-03이 예상한 상태). 값이 대화로 왔다는 것은 EVIDENCE·SUMMARY 기록뿐이다"
    - plan: "09-02"
      statement: "MUST NOT 사실값을 PLAN·SUMMARY·EVIDENCE·커밋 메시지·점검 스크립트 글자·점검 출력에 적는다 (Phase 5 D-02)"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "검증자가 `PUSH_BASE` 이후 바뀐 모든 파일에서 키마다 값이 든 줄 수의 순증을 셌고 모두 0이었다. `PUSH_BASE..HEAD` 커밋 메시지에 값이 없다. 점검 출력은 키 이름만 찍었다"
    - plan: "09-02"
      statement: "MUST NOT 값이 없을 때 자리표시나 빈 괄호를 그린다 (NAME-03, render-if-present)"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "값을 빈 글자로 둔 사본과 키를 지운 사본의 출력이 `c1a8699` 출력과 `diff -r`로 같았다. 라이브 열 경로에 빈 괄호 0건"
    - plan: "09-03"
      statement: "MUST NOT `.claude/CLAUDE.md`의 project·stack·conventions·architecture 생성 구간을 손으로 고치거나, 문서에 사실값을 새로 적는다(파일마다 값이 든 줄 수를 늘린다)"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "`final`이 다시 돌린 `docs`가 「대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다」를 확인했다. 순증 0은 위와 같다"
    - plan: "09-03"
      statement: "MUST NOT 사실값 점검을 피하려고 전부터 있던 운영 회사 이름 문장(루트 `CLAUDE.md` Content language 절)을 지우거나 고쳐 쓰거나 다른 줄로 옮긴다"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "루트 `CLAUDE.md` Content language 절에 운영 회사 이름 문장이 있다. 키마다 값이 든 줄 수가 `PUSH_BASE`보다 줄지도 늘지도 않은 것은 `docs` 점검 기록이고, 순증 0은 검증자가 셌다"
    - plan: "09-03"
      statement: "MUST NOT 이 단계의 문서 커밋에서 REQUIREMENTS.md 체크 칸이나 PROJECT.md의 Phase 9 줄을 고친다(검증과 단계 전환이 고친다)"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "`e3ccbde`의 열한 파일에 REQUIREMENTS.md·PROJECT.md가 없다. REQUIREMENTS.md의 NAME-01~03 체크는 09-04 완료 기록 `ced0cc2`가 했다"
    - plan: "09-03"
      statement: "MUST NOT 문서 동기화를 `docs:` 커밋 둘 이상으로 나누거나, 커밋한 뒤 amend로 고친다"
      llm_verdict: "나누지 않음은 지켜짐, amend는 판정할 수 없음 (비권위)"
      evidence: "`PUSH_BASE..ead9cda`에서 `.planning/` 밖을 바꾼 `docs:` 커밋은 `e3ccbde` 하나다. amend 여부는 git 이력만으로 가릴 수 없다"
    - plan: "09-04"
      statement: "MUST NOT 승인받지 않은 SHA를 푸시하거나, 두 번 이상 푸시하거나, pre-push 훅을 건너뛴다"
      llm_verdict: "두 번 푸시하지 않음은 지켜짐, 승인과 훅은 판정할 수 없음 (비권위)"
      evidence: "GitHub 활동 기록에서 `ac87a93` 뒤 main 푸시는 2026-12-05T14:47:09Z의 `ac87a93 → ead9cda` 한 번이고 `PUSH_APPROVED`와 같다. 훅 실행은 기록만 있다. `ead9cda`로 check-site를 다시 돌리면 통과한다"
human_verification:
  - test: "승인과 전달 기록 확인: (1) 09-01 화면 승인(1280·375 캡처, `WORDMARK_APPROVED`) 뒤에 `style:` 커밋을 냈는지, (2) `legal_name_en` 값을 커밋 직전에 대화로 줬고 다른 키에서 옮기지 않았는지, (3) `ead9cda` 푸시를 승인했고 pre-push 훅이 돌았는지 EVIDENCE 09-01·09-02·09-04 절을 읽고 실제와 같은지 확인한다"
    expected: "세 기록이 실제와 같다"
    why_human: "사람의 승인과 대화는 저장소에 기록으로만 남는다. 검증자는 blob 일치, 키 분리, 푸시 횟수까지만 확인했다"
  - test: "Play 쪽 이름 확인: Play Console 계정 세부정보의 개발자 이름이 지금도 `store_developer_name` 값과 같은지 보고, Play 등록정보를 기본 언어 한국어·제목 「러닝펜슬」로 만들 계획(D-02)이 그대로인지 확인한다"
    expected: "개발자 이름이 같고 D-02가 그대로다. 그러면 처리방침(푸터의 `legal_name_en` 괄호와 소개 문장 「러닝펜슬 앱」)과 삭제 안내(소개 문장의 개발자 이름)가 성공 기준 2·3을 채운다"
    why_human: "Play 등록정보는 아직 없고, 개발자 이름의 대조는 Phase 6(06-08, 2026-11-27)의 기록뿐이다. 콘솔 값은 스크립트가 보지 않는다(09-04 SUMMARY coverage D2 `human_judgment: true`)"
  - test: "판단 단계 금지 사항 11건(frontmatter `prohibitions.items`)을 하나씩 읽고 지켜졌는지 정한다"
    expected: "11건 모두 지켜졌다"
    why_human: "judgment 단계 금지 사항은 사람이 정한다. 검증자의 판정은 비권위다"
  - test: "코드 리뷰 처분 정하기: 09-REVIEW의 WR-01(점검 15번이 `hidden` 속성·인라인 style·글자 크기 0 숨김을 통과시킴)과 IN-01~04가 모두 `open`이다. 각각 fixed·deferred·skipped 가운데 무엇으로 둘지 정한다"
    expected: "다섯 항목에 처분과 이유가 적힌다"
    why_human: "지금 사이트에는 영향이 없고(영문 줄을 숨기는 코드가 없음) 회귀 방지 장치의 범위 문제라, 고칠지 미룰지는 사용자 판단이다"
---

# Phase 9: 영문 이름 표기 (English Names on Korean Pages) Verification Report

**Phase Goal:** Google·Google Play가 콘솔·스토어의 영문 이름(RunningPencil, 영문 법인명)을 사이트와 대조할 때 국문 페이지에서 같은 글자를 찾는다. 국문 URL과 `lang="ko"`는 그대로다
**Verified:** 2026-12-05T15:33:34Z (2026-12-06 00:33 KST)
**Status:** human_needed
**Re-verification:** No — 첫 검증

## 요약

사이트 쪽 목표는 이루어졌다. 라이브 열 경로(`/`, 다섯 고정 URL, 처리방침 보관본 넷) 모두에서 헤더 홈 링크의 화면 글자가 「러닝펜슬 RunningPencil」이고, 푸터 사업자 줄의 상호 바로 뒤 괄호에 `legal_name_en` 값이 있다. 열 경로는 모두 `lang="ko"`이고 제목이 그대로이며, `/en/`은 404다. 영문 법인명은 `_data/company.yml`의 `legal_name_en` 한 곳에서 읽고, 값을 비우거나 키를 지우면 출력이 영문 법인명을 넣기 전과 바이트까지 같다. FAILED truth는 없다.

상태가 `passed`가 아닌 이유는 세 가지다. ① 사람의 승인·대화 기록에 기대는 truth가 넷이다. ② 성공 기준 2·3의 「Play 등록정보에 보이는 그대로」는 Play 등록정보가 아직 없어 콘솔 쪽을 기록으로만 대조할 수 있다. ③ 판단 단계 금지 사항 11건과 `open`인 리뷰 항목 다섯에 사람의 판정이 필요하다.

검증자가 이번에 직접 한 일은 다음과 같다. 시각은 KST다.

- **기준:** 원격 `main` = `ead9cda` = EVIDENCE `PUSH_SHA` = `PUSH_APPROVED`. HEAD `4cef98c`는 그 뒤로 `.planning/`만 바꾼 커밋 8개다. `PUSH_BASE`(`ac87a93`)`..ead9cda`에서 `.planning/` 밖의 변경은 여덟 파일이고, 그 파일을 바꾼 커밋은 `0d50c46` style → `c1a8699` build → `48bd05f` feat → `e3ccbde` docs 순서다.
- **점검 모드 (2026-12-06 00시대):** `09-verify.sh final`, `live`, `check15`, `buildc`, `wordmark commit`가 모두 `RESULT pass`, 종료 코드 0이었다. `final`은 `wordmark`·`buildc`·`feat`·`docs`를 다시 돌린다. 저장소 루트에서 `bash scripts/check-site.sh`(작업 트리)도 통과했다.
- **라이브 직접 요청:** 검증자가 `curl`로 열 경로와 `/en/`, `/en/privacy-policy/`를 받아 상태 코드, `<title>`, `lang`, 헤더 홈 링크에서 태그를 걷어낸 글자, 푸터 사업자 줄을 봤다(스크립트와 따로 본 것).
- **저장소 밖 사본 빌드 셋:** HEAD에서 ⓐ `legal_name_en`을 빈 글자로 둔 사본, ⓑ 키 줄을 지운 사본, ⓒ `&`·`'`·`<`·`>`가 든 시험 값을 넣은 사본을 Jekyll 3.10.0 production으로 빌드했다. ⓐ·ⓑ는 `c1a8699`(feat 직전) 빌드와 `diff -r`로 같았다. ⓒ는 열 페이지 모두 푸터 상호 span 안에 escape한 값이 괄호로 있었고, escape하지 않은 글자는 0곳이었다.
- **도구 점검:** `verify.artifacts` 13/13, `verify.key-links` 10/10(계획 네 개).
- **사실값 순증:** `PUSH_BASE` 뒤 바뀐 모든 파일(`.planning/` 포함, `_data/company.yml` 제외)에서 키마다 값이 든 줄 수가 늘지 않았다(키마다 순증 0). `PUSH_BASE..HEAD` 커밋 메시지에도 값이 없다.
- **GitHub:** 활동 기록에서 `ac87a93` 뒤 main 푸시는 `ac87a93 → ead9cda` 한 번(2026-12-05T14:47:09Z)이고, Pages 최신 빌드는 `ead9cda` `built`다.
- **부채 표식:** 이번 단계에서 더한 줄에 TBD·FIXME·XXX 표식은 없다(점검 12번이 찾는 낱말 목록을 적은 문서 줄만 걸린다).

- **재확인 (2026-12-06):** 검증 뒤 `6de7c0c`가 09-SECURITY.md T-09-06의 근거 칸 글만 바꿨다(`&`·`'` 시험 값 사본 V1은 `feat draft`에서만 돈다는 것). 이 보고서는 그 근거를 쓰지 않았고(09-02 truth 6은 검증자의 사본 빌드와 `feat draft` V1 [기록]), 판정·상태는 바뀌지 않았다. 지문만 다시 계산했다.

근거 표기는 **[실행]**(이번에 명령·빌드·요청으로 확인), **[읽음]**(파일이나 git 객체를 읽음), **[기록]**(기록에만 있음)이다.

## Goal Achievement

### Observable Truths — 로드맵 성공 기준 (계약)

| # | Truth | Status | Evidence |
|---|---|---|---|
| SC1 | 홈페이지(`/`)에 Google 동의 화면의 앱 이름으로 쓸 `RunningPencil`이 화면에 보이는 글자로 있다 | ✓ VERIFIED | [실행] 라이브 `/`의 헤더 홈 링크에서 태그를 걷어낸 글자가 「러닝펜슬 RunningPencil」. [읽음] `_includes/css/common.css` 전체에서 `rp-brand` 규칙에 숨김 선언이 없고 860px 줄은 `.rp-nav`만 숨긴다. `.rp-head` 규칙은 바탕색과 줄 간격뿐이다. [읽음] 09-UI-REVIEW가 2026-12-06 00:12에 라이브를 1280·375·320px로 캡처한 헤더 이미지 두 장(1280, 375)을 검증자가 열어 「러닝펜슬」 아래 「RunningPencil」 줄이 보이는 것을 확인했다(캡처는 gitignore 폴더에만 있음). `index.html`·`legal.css`·레이아웃에 `rp-brand` 규칙이 없다. [실행] `check15`의 망가뜨린 사본(접근 이름에만 남김, 숨김 둘, 푸터 틀 없음)이 각각 10건 실패한다 |
| SC2 | 처리방침에 Google Play 등록정보에 보이는 그대로의 앱 이름이나 개발자 이름이 있다 | ? UNCERTAIN | 사이트 쪽은 [실행]으로 확인했다. 라이브 `/privacy-policy/` 본문에 「러닝펜슬 앱(이하 "서비스")」 문장이 1곳 있고, 푸터 상호 괄호에 `legal_name_en` 값이 있다. 이 값은 `store_developer_name`과 글자가 같다(`NAME_MATCH same`, 검증자도 비교함). 콘솔 쪽은 [기록]뿐이다. Play 제목 「러닝펜슬」(D-02)은 아직 만들지 않은 등록정보의 계획이고, Play 개발자 이름이 `store_developer_name`과 같다는 것은 06-08(2026-11-27) 기록이다 → 사람 확인 2 |
| SC3 | 삭제 안내에 Google Play 등록정보에 보이는 그대로의 앱 이름이나 개발자 이름이 있다 | ? UNCERTAIN | [실행] 라이브 `/data-deletion/` 본문에 「러닝펜슬(개발자 `store_developer_name` 값) 앱의」 문장 1곳, 푸터에도 `legal_name_en`. [실행] `final`의 `name02`와 음성 대조 통과. 콘솔 쪽 대조는 SC2와 같이 [기록] → 사람 확인 2 |
| SC4 | 영문 법인명은 `_data/company.yml` 한 곳에서 읽고, 값이 없으면 자리표시 없이 그리지 않는다 | ✓ VERIFIED | [읽음] `_includes/footer.html`의 상호 span 안 `{% if site.data.company.legal_name_en.size > 0 %}(… \| escape)…{% endif %}` 한 곳. `_includes`·`_layouts`·페이지 파일에서 이 키는 이 한 곳에만 나온다(`grep -rn`). [실행] 빈 값 사본과 키 없는 사본이 feat 직전 빌드와 `diff -r`로 같다. 라이브 열 경로에 빈 괄호 0곳 |
| SC5 | `/en/` 페이지를 만들지 않고, 다섯 고정 URL과 `lang="ko"`가 그대로이며 `scripts/check-site.sh`가 통과한다 | ✓ VERIFIED | [실행] `/en/`·`/en/privacy-policy/` 404. 다섯 고정 URL 200, 제목은 「개인정보처리방침 - 러닝펜슬」 등 그대로(`final`이 `PUSH_BASE` 빌드와 여섯 제목 비교). 열 경로 `lang="ko"`. check-site 통과(작업 트리, `ead9cda`) |

### Observable Truths — 계획 09-01 must_haves (7건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | 모든 HTML 페이지(열 개)의 헤더 홈 링크 화면 글자에 `RunningPencil` 한 번 | ✓ VERIFIED | [실행] 라이브 열 경로 모두 「러닝펜슬 RunningPencil」. check-site 15번 ① 통과 |
| 2 | 두 줄 워드마크, 푸터 로고 묶음도 같은 두 줄 | ✓ VERIFIED | [읽음] header·footer 모두 `.rp-brand-text` > `.rp-brand-name` + 공백 + `.rp-brand-en`. `.rp-brand-text { display: flex; flex-direction: column; … }`. [읽음] 라이브 헤더 캡처(1280·375)에서 두 줄. 푸터 두 줄은 09-UI-REVIEW의 측정 기록 |
| 3 | 두 이름 사이 공백 하나, textContent가 「러닝펜슬 RunningPencil」 | ✓ VERIFIED | [실행] 라이브 헤더 글자. [읽음] 공백은 flex 묶음 안의 공백뿐인 글자 |
| 4 | `rp-brand` 규칙에 숨김 없음, 승인한 세 blob = style 커밋 blob | ? UNCERTAIN | [실행] `WORDMARK_APPROVED` 세 해시가 `0d50c46`의 header·footer·common.css blob과 같다. header·common.css는 그 뒤 바뀌지 않았다. 숨김 없음은 위 SC1. 사용자가 1280·375 캡처를 보고 승인했다는 것은 [기록] → 사람 확인 1 |
| 5 | 헤더 홈 링크 접근 이름 「러닝펜슬 RunningPencil 홈」, 푸터 로고는 접근 이름 없음 | ✓ VERIFIED | [읽음] `_includes/header.html` 4행 `aria-label`. `.rp-foot-logo`는 `div`이고 `aria-label`이 없다 |
| 6 | `style:` 커밋은 세 파일만, 사실값 없음, 출력 차이는 `rp-brand`·`rp-foot-logo` 줄뿐 | ✓ VERIFIED | [읽음] `git show --stat 0d50c46` 세 파일. [실행] `wordmark commit`: 출력 파일 23개 비교, HTML 10개 바뀜, 음성 대조 pass |
| 7 | `scripts/check-site.sh <STYLE_SHA>` 통과 | ✓ VERIFIED | [실행] `wordmark commit` 안의 check-site(커밋 `0d50c46`, jekyll 3.10.0) 통과 |

### Observable Truths — 계획 09-02 must_haves (6건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | check-site 15번 ①②, 기대값은 실행할 때 읽고 메시지는 키 이름만 | ✓ VERIFIED | [읽음] `scripts/check-site.sh` 371행부터: 태그를 걷어낸 글자 비교, `EN_HIDE`, ruby로 `legal_name_en`을 읽어 `CGI.escapeHTML`, 메시지는 「legal_name_en 값이 없습니다」 꼴. 스크립트에 값 글자 없음 |
| 2 | 망가뜨린 사본 넷이 페이지마다 한 건씩 실패, M2c 통과, `build:` 커밋 따로 | ✓ VERIFIED | [실행] `check15`·`buildc`: M1·M2a·M2b·M3 각 10건, M2c 통과. [읽음] `c1a8699`은 `scripts/check-site.sh` 한 파일 |
| 3 | `legal_name_en` 새 키, 값은 대화로 받았고 `store_developer_name`을 복사하지 않음, 두 키 따로, 머리 주석 한 줄 | ? UNCERTAIN | [읽음] 키 여덟 가운데 `legal_name_en`과 `store_developer_name`이 따로 있고 8행에 `# - legal_name_en …` 주석 한 줄. 값의 출처(대화, 복사 아님)는 [기록] → 사람 확인 1 |
| 4 | 상호 뒤 괄호, `escape`·`.size > 0`, 빈 값이면 출력 동일, 상호가 비면 그리지 않음 | ✓ VERIFIED | [실행] 라이브 열 경로에서 `<span>상호 (상호 값)(영문 법인명)</span>` 꼴, 빈 값·키 없는 사본 출력 동일. [읽음] 영문 법인명 분기가 `trade_name.size > 0` 분기 안에 있다 |
| 5 | `feat:` 커밋은 두 파일만, 출력 차이는 상호 span 안 괄호뿐 | ✓ VERIFIED | [읽음] `48bd05f` = `_data/company.yml`·`_includes/footer.html`. [실행] `final` 안 `feat commit`: 부모 빌드 대비 바뀐 페이지 10개, V0 출력 동일 |
| 6 | `&`·`'`가 든 시험 값에서도 escape한 값과 같고 15번 통과 | ✓ VERIFIED | [실행] 저장소 밖 사본 ⓒ: 열 페이지 모두 escape한 값이 상호 span 안 괄호에 있고, 날 글자 0곳. 15번 ②가 비교하는 `CGI.escapeHTML` 값과 같은 글자다. 사본에 15번을 직접 돌린 것은 `feat draft` V1 [기록] |

### Observable Truths — 계획 09-03 must_haves (4건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | 두 `CLAUDE.md` 방침 구간 같음, 두 행이 Phase 9 적용 상태, 생성 구간은 다시 만든 것과 같음 | ✓ VERIFIED | [실행] 두 방침 구간(32줄)을 `diff`로 비교해 같음. 「영문 서비스명 RunningPencil」 행 「Phase 9에서 적용됨」, 「사업자 정보 표시」 행에 `legal_name_en` 문장. `final` 안 `docs`: 「대상 사본에서 다시 만든 .claude/CLAUDE.md가 같다」 |
| 2 | `STALE14`·`STALE9` 0줄, 점검 열다섯과 15번 | ✓ VERIFIED | [실행] 두 `CLAUDE.md`·README·원본 맵에 「열네」 0줄. `docs`: 「열다섯」 14줄 가운데 RunningPencil도 든 줄 12줄 |
| 3 | 이름 표 영문 법인명 행이 `legal_name_en`, U11 결정됨, 사실값 순증 없음, 운영 회사 이름 문장 그대로 | ✓ VERIFIED | [읽음] `NAMES.md` 20행 「들어갈 곳」 `legal_name_en`, `DECISIONS.md` 25행 U11 「결정됨 (2026-12-05 …)」. [실행] 키마다 순증 0(검증자가 셈) |
| 4 | 문서 동기화는 `docs:` 커밋 하나, 열한 파일만 | ✓ VERIFIED | [읽음] `e3ccbde` 열한 파일. `PUSH_BASE..ead9cda`에서 `.planning/` 밖을 바꾼 `docs:` 커밋은 이것 하나. 커밋 전 `docs draft` 통과는 [기록] |

### Observable Truths — 계획 09-04 must_haves (3건)

| # | Truth (요지) | Status | Evidence |
|---|---|---|---|
| 1 | 처리방침 「러닝펜슬 앱(이하 "서비스")」, 삭제 안내 「러닝펜슬(개발자 …) 앱의」 문장이 그대로 있고, D-02 전제로 성공 기준 2·3을 채움 | ? UNCERTAIN | [실행] 두 문장이 라이브에 각 1곳(처리방침 보관본 넷에도 처리방침 문장 1곳). `name02`와 음성 대조 통과. D-02 전제(Play 기본 언어 한국어, 제목 「러닝펜슬」)는 콘솔 값이라 [기록] → 사람 확인 2 |
| 2 | 원격 main..푸시 후보에서 `.planning/` 밖은 여덟 파일뿐, style → build → feat → docs | ✓ VERIFIED | [실행] `git diff --stat ac87a93 ead9cda -- . ':!.planning'` 여덟 파일(header·footer·common.css·company.yml·check-site.sh·두 `CLAUDE.md`·README). 커밋 순서 확인. 페이지 파일·`favicon/site.webmanifest`·`_layouts` 변경 없음 |
| 3 | 승인한 전체 SHA를 한 번 fast-forward 푸시, 라이브 열 경로 200·바이트 동일, 여섯 제목 그대로, 헤더·푸터 글자 | ? UNCERTAIN | [실행] 활동 기록에서 푸시 한 번(`ac87a93 → ead9cda`, fast-forward). `live`: 열 경로 200, sha 빌드와 바이트 동일(11초), 여섯 제목, `/` 헤더, 열 경로 푸터 값. 사용자 승인과 훅 실행은 [기록] → 사람 확인 1 |

**Score:** 19/25 truths verified (0 present, behavior-unverified). UNCERTAIN 6건은 모두 사이트 쪽 사실을 확인했고, 사람의 승인 기록이나 콘솔 값만 남은 것이다.

### Deferred Items

| # | Item | Addressed In | Evidence |
|---|------|-------------|----------|
| 1 | Play 등록정보를 실제로 만들고 등록정보의 앱 이름·개발자 이름을 처리방침·삭제 안내와 제출 때 대조 | Phase 10 | 성공 기준 1(콘솔별 체크리스트에서 필드마다 넣을 이름을 보고 항목별로 확인). 09-CONTEXT Deferred에도 같은 확인이 있다 |

사람 확인 2는 지금 할 수 있는 확인(Play Console의 현재 개발자 이름, D-02 계획 유지)만 묻는다. 등록정보를 만든 뒤의 대조는 Phase 10이 한다.

### Required Artifacts

| Artifact | Expected | Status | Details |
|---|---|---|---|
| `_includes/header.html` | 두 줄 워드마크와 D-13 접근 이름 | ✓ VERIFIED | `rp-brand-en">RunningPencil</span>`, `aria-label="러닝펜슬 RunningPencil 홈"`. 랜딩(`home=true`)과 `_layouts/legal.html`이 include |
| `_includes/footer.html` | 로고 묶음 워드마크, 상호 뒤 영문 법인명 괄호 | ✓ VERIFIED | 두 줄 워드마크, `legal_name_en.size > 0` 분기 하나 |
| `_includes/css/common.css` | `.rp-brand-text`·`.rp-brand-en` | ✓ VERIFIED | 13·14행. 숨김 선언 없음 |
| `_data/company.yml` | 새 키 `legal_name_en`과 머리 주석 한 줄 | ✓ VERIFIED | 키가 있고 값이 비어 있지 않음. 주석 8행 |
| `scripts/check-site.sh` | 15번 항목 | ✓ VERIFIED | `# ── 15. 영문 이름 (Phase 9 D-12) ──`, 2행 「열다섯 가지」 |
| `.planning/baseline/NAMES.md` | 영문 법인명 행 `legal_name_en` | ✓ VERIFIED | 20행 |
| `CLAUDE.md` | Phase 9 적용 상태와 점검 열다섯 | ✓ VERIFIED | 방침 표·Deploy 절 |
| `09-verify.sh` | 모드 wordmark·check15·buildc·feat·docs·final·live | ✓ VERIFIED | 611행 사용법, 이번에 다섯 모드 실행 통과 |
| `09-EVIDENCE.md` | `WORDMARK_APPROVED`…`LIVE` 값 | ✓ VERIFIED | 값 열두 개(키 이름=해시·날짜만) |

`verify.artifacts`: 09-01 5/5, 09-02 4/4, 09-03 3/3, 09-04 1/1.

### Key Link Verification

| From | To | Via | Status | Details |
|---|---|---|---|---|
| `_includes/header.html` | `_includes/css/common.css` | `.rp-brand-text`·`.rp-brand-en` | ✓ WIRED | 두 클래스 모두 규칙 있음 |
| `_layouts/legal.html` | `_includes/header.html` | include | ✓ WIRED | 보관본 넷 포함 아홉 페이지 출력에 헤더 워드마크 [실행] |
| `_includes/footer.html` | `_data/company.yml` | `site.data.company.legal_name_en` | ✓ WIRED | 라이브 열 경로 푸터에 값 [실행] |
| `scripts/check-site.sh` | `_data/company.yml` | 15번 ②가 실행할 때 읽음 | ✓ WIRED | M3 사본(푸터 틀 없음)이 10건 실패 [실행] |
| `.githooks/pre-push` | `scripts/check-site.sh` | `main` 푸시마다 | ✓ WIRED | [읽음] 훅이 `refs/heads/main` 푸시마다 `scripts/check-site.sh <local_sha>`를 부르고 실패하면 종료 코드 1. [실행] `git config core.hooksPath` = `.githooks`. 이번 푸시의 실행은 [기록] |
| `09-verify.sh` | `09-EVIDENCE.md` | `ev`가 SHA·승인 값을 읽음 | ✓ WIRED | `final`·`live`가 `PUSH_SHA` 등으로 돌았다 [실행] |

`verify.key-links`: 09-01 3/3, 09-02 3/3, 09-03 2/2, 09-04 2/2.

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|---|---|---|---|---|
| 푸터 사업자 줄 괄호 | `site.data.company.legal_name_en` | `_data/company.yml` | 예. 라이브 열 경로에 값, 빈 값이면 출력 없음 | ✓ FLOWING |
| check-site 15번 ② 기대값 | `en_legal` | ruby가 `_data/company.yml`을 읽어 escape | 예. M3 사본 10건 실패 | ✓ FLOWING |
| 헤더 영문 줄 | 정적 글자 `RunningPencil` | `_includes/header.html` | 정적 브랜드 글자(D-01이 정한 고정값) | ✓ 해당 없음(의도한 정적 값) |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|---|---|---|---|
| 푸시 후보 종합 점검 | `bash …/09-verify.sh final` | `RESULT pass final ead9cda…` | ✓ PASS |
| 라이브와 sha 빌드 일치 | `bash …/09-verify.sh live` | 열 경로 200·바이트 동일, `RESULT pass live` | ✓ PASS |
| 15번 망가뜨린 사본 | `bash …/09-verify.sh check15` / `buildc` | M1·M2a·M2b·M3 각 10건, M2c 통과 | ✓ PASS |
| style 커밋 범위 | `bash …/09-verify.sh wordmark commit` | 출력 차이는 로고 줄, 음성 대조 pass | ✓ PASS |
| 작업 트리 점검 | `bash scripts/check-site.sh` | 통과 (작업 트리, jekyll 3.10.0) | ✓ PASS |
| 라이브 화면 글자·푸터 | `curl` 열 경로 + 태그 걷기 | 열 곳 「러닝펜슬 RunningPencil」, 푸터 값 열 곳, `/en/` 404 | ✓ PASS |
| render-if-present | 빈 값·키 없음 사본 빌드 + `diff -r` | feat 직전 출력과 같음 | ✓ PASS |
| escape | `&`·`'`·`<`·`>` 시험 값 사본 빌드 | 10/10 escape한 값, 날 글자 0 | ✓ PASS |

### Probe Execution

`scripts/*/tests/probe-*.sh`가 없고 계획도 probe를 선언하지 않았다. 단계 점검 스크립트(`09-verify.sh`)는 위 Spot-Checks에서 검증자가 직접 돌렸다.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|---|---|---|---|---|
| NAME-01 | 09-01, 09-02, 09-03, 09-04 | 홈페이지(`/`)에서 `RunningPencil`을 화면에 보이는 글자로 찾는다 | ✓ SATISFIED | SC1. 라이브 `/` 헤더 글자 [실행] |
| NAME-02 | 09-04 | 처리방침과 삭제 안내에서 Play 등록정보에 보이는 그대로의 앱 이름이나 개발자 이름을 찾는다 | ? NEEDS HUMAN | 사이트 쪽 문장과 푸터 값은 [실행]. Play 쪽 대조는 사람 확인 2, 등록정보 생성 뒤 대조는 Phase 10 |
| NAME-03 | 09-02, 09-03, 09-04 | 영문 법인명은 `_data/company.yml` 한 곳에서 읽고 값이 없으면 그리지 않는다 (U11) | ✓ SATISFIED | SC4. 빈 값·키 없음 사본 [실행] |

REQUIREMENTS.md가 Phase 9에 둔 ID는 NAME-01~03 셋이고 모두 계획 frontmatter에 있다. 고아 요구사항은 없다. REQUIREMENTS.md는 세 줄을 이미 `[x]`·Complete로 적었다. `ac87a93..HEAD`에서 REQUIREMENTS.md를 바꾼 커밋은 `ced0cc2`(09-04 완료 기록) 하나다. NAME-02의 사람 확인이 남았으므로 이 표기는 사람 확인 2가 끝난 뒤에 맞는다.

### Decision Coverage

| Decision | 내용 | 지켜짐 | 근거 |
|---|---|---|---|
| D-01 | 동의 화면 앱 이름 `RunningPencil` | ✓ | 헤더 글자 대소문자 그대로 |
| D-02 | Play 기본 언어 한국어·제목 「러닝펜슬」 | ✓ (사이트 쪽) | 처리방침 본문 그대로. 콘솔은 사람 확인 2 |
| D-03 | 새 키, 같은 값, `store_developer_name`은 그대로 | ✓ | 두 키 따로, 글자 같음, 삭제 안내 문장은 `store_developer_name` |
| D-04 | 헤더 워드마크에 붙임 | ✓ | 공유 헤더 |
| D-05 | 두 줄, 좁은 화면에서도 숨기지 않음, 커밋 전 화면 확인 | ✓ | CSS, 승인 blob 일치 |
| D-06 | 푸터 로고 같은 모양 | ✓ | footer 마크업 |
| D-07 | 워드마크는 시각 변경 커밋 따로 | ✓ | `0d50c46` 세 파일 |
| D-08 | `<title>`·`og:*`·매니페스트 그대로 | ✓ | `index.html`·`favicon/` 변경 없음, 여섯 제목 같음 |
| D-09 | 다섯 문서 본문·front matter 그대로 | ✓ | 페이지 파일 변경 없음, 보관본·비교 표 없음 |
| D-10 | 상호 바로 뒤 괄호, 이름표·조사 없음, `.size > 0`·`escape` | ✓ | footer 한 줄, 라이브 꼴 |
| D-11 | 키 이름 `legal_name_en`, 머리 주석 한 줄 | ✓ | company.yml 8행 |
| D-12 | check-site 15번, `build:` 커밋 따로, 문서의 개수 열다섯 | ✓ | `c1a8699`, 문서 「열네」 0줄. 범위는 아래 WR-01 |

[실행] `check.decision-coverage-verify`: total 13, honored 13, not_honored 없음 — 「All trackable CONTEXT.md decisions are honored by shipped artifacts.」
| D-13 | 접근 이름 「러닝펜슬 RunningPencil 홈」 | ✓ | header 4행 |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|---|---|---|---|---|
| `scripts/check-site.sh` | 381, 396, 401 | WR-01: 15번이 `hidden` 속성·인라인 `style`·`font-size: 0`·`opacity: 0`으로 숨긴 영문 줄을 통과시킨다 | ⚠️ Warning | 지금 사이트에는 숨기는 코드가 없어 목표에 영향이 없다. 회귀 방지 범위가 문서(「숨기는 규칙이 없음」, 「점검 15번이 본다」)보다 좁다. 09-02 truth 1의 글(「`rp-brand`가 든 규칙에 숨김 선언이 없는지」)과는 맞는다 → 사람 확인 4 |
| `scripts/check-site.sh` | 15번 ruby | IN-01: `-rcgi` (Ruby 4.0에서 `cgi` 라이브러리 정리) | ℹ️ Info | 검증자 환경 Ruby 4.0.10에서 `-rcgi`와 `CGI.escapeHTML`이 동작했다 |
| `scripts/check-site.sh` | 15번 범위 | IN-02~IN-04: 헤더 없는 정적 HTML을 더하면 멈춤, 푸터 영문 줄은 보지 않음, ②는 괄호 위치를 보지 않음 | ℹ️ Info | 지금 출력에는 영향 없음 |

TBD·FIXME·XXX 부채 표식은 없다. 스텁·자리표시·빈 구현도 없다.

### Human Verification Required

### 1. 승인과 전달 기록

**Test:** EVIDENCE 09-01(화면 승인 → `style:` 커밋), 09-02(`legal_name_en` 값을 커밋 직전에 대화로 받음), 09-04(`ead9cda` 푸시 승인, pre-push 훅) 절을 읽고 실제와 같은지 확인한다.
**Expected:** 세 기록이 실제와 같다.
**Why human:** 사람의 승인과 대화는 기록으로만 남는다. 검증자는 승인 blob = 커밋 blob, 두 키 분리, 푸시 한 번까지만 확인했다.

### 2. Play 쪽 이름

**Test:** Play Console 계정 세부정보의 개발자 이름이 지금도 `store_developer_name` 값과 같은지 보고, Play 등록정보를 기본 언어 한국어·제목 「러닝펜슬」로 만들 계획(D-02)이 그대로인지 확인한다.
**Expected:** 둘 다 그렇다. 그러면 처리방침(소개 문장 「러닝펜슬 앱」, 푸터의 영문 법인명)과 삭제 안내(소개 문장의 개발자 이름)가 성공 기준 2·3을 채운다.
**Why human:** 등록정보가 아직 없고, 개발자 이름 대조는 06-08(2026-11-27)의 기록뿐이다.

### 3. 판단 단계 금지 사항 11건

**Test:** frontmatter `prohibitions.items` 11건을 하나씩 읽고 지켜졌는지 정한다.
**Expected:** 11건 모두 지켜졌다.
**Why human:** judgment 단계는 사람이 정한다. 검증자의 판정(지켜짐 7, 판정할 수 없음 2, 일부만 판정 2)은 비권위다.

### 4. 코드 리뷰 처분

**Test:** 09-REVIEW의 WR-01과 IN-01~04(모두 `open`)를 fixed·deferred·skipped 가운데 무엇으로 둘지 정한다.
**Expected:** 다섯 항목에 처분과 이유가 적힌다.
**Why human:** 지금 사이트에는 영향이 없고 회귀 방지 범위의 문제라 고칠지 미룰지는 사용자가 정한다.

### 확인하지 못한 것

- 검증자가 직접 캡처하지는 않았다. 화면에 보이는지는 09-UI-REVIEW가 라이브에서 찍은 헤더 캡처 두 장(1280, 375)을 열어 확인했고, 푸터 로고와 320px은 그 보고서의 측정 기록(19/24, BLOCKER 없음)을 따랐다. 사용자의 화면 승인 자체는 기록뿐이라 09-01 truth 4는 UNCERTAIN으로 두었다.
- pre-push 훅이 이번 푸시에서 실제로 돌았는지는 기록뿐이다. 같은 커밋에 check-site를 다시 돌리면 통과한다.

### Gaps Summary

갭은 없다. 사이트 쪽 목표(국문 페이지에서 `RunningPencil`과 영문 법인명을 같은 글자로 찾음, 국문 URL과 `lang="ko"` 유지)는 라이브와 빌드로 확인했다. 남은 것은 사람의 판정 네 가지다. 승인 기록 확인, Play 쪽 이름 확인, 판단 단계 금지 사항 11건, 리뷰 처분 다섯이다. Play 등록정보를 만든 뒤의 대조는 Phase 10이 맡는다.

---

_Verified: 2026-12-05T15:33:34Z_
_Verifier: Claude (gsd-verifier)_
