---
phase: 08-terms-location-terms
verified: 2026-12-01T15:03:54Z
status: human_needed
score: 43/49 must-haves verified (성공 기준 6/6, 계획 truth 37/43. UNCERTAIN 6은 기록으로만 뒷받침됨. FAILED 0)
covered_files:
  - ".claude/CLAUDE.md"
  - ".githooks/pre-push"
  - ".planning/baseline/DATA-INVENTORY.md"
  - ".planning/baseline/DECISIONS.md"
  - ".planning/baseline/URLS.md"
  - ".planning/baseline/USER-TASKS.md"
  - ".planning/codebase/ARCHITECTURE.md"
  - ".planning/codebase/CONVENTIONS.md"
  - ".planning/codebase/STACK.md"
  - ".planning/codebase/STRUCTURE.md"
  - ".planning/codebase/TESTING.md"
  - ".planning/phases/08-terms-location-terms/08-01-PLAN.md"
  - ".planning/phases/08-terms-location-terms/08-01-SUMMARY.md"
  - ".planning/phases/08-terms-location-terms/08-02-PLAN.md"
  - ".planning/phases/08-terms-location-terms/08-02-SUMMARY.md"
  - ".planning/phases/08-terms-location-terms/08-03-PLAN.md"
  - ".planning/phases/08-terms-location-terms/08-03-SUMMARY.md"
  - ".planning/phases/08-terms-location-terms/08-04-PLAN.md"
  - ".planning/phases/08-terms-location-terms/08-04-SUMMARY.md"
  - ".planning/phases/08-terms-location-terms/08-05-PLAN.md"
  - ".planning/phases/08-terms-location-terms/08-05-SUMMARY.md"
  - ".planning/phases/08-terms-location-terms/08-06-PLAN.md"
  - ".planning/phases/08-terms-location-terms/08-06-SUMMARY.md"
  - ".planning/phases/08-terms-location-terms/08-07-PLAN.md"
  - ".planning/phases/08-terms-location-terms/08-07-SUMMARY.md"
  - ".planning/phases/08-terms-location-terms/08-EVIDENCE.md"
  - ".planning/phases/08-terms-location-terms/08-page.sh"
  - ".planning/phases/08-terms-location-terms/08-push.sh"
  - "CLAUDE.md"
  - "README.md"
  - "_data/company.yml"
  - "_includes/css/common.css"
  - "_includes/footer.html"
  - "_layouts/legal.html"
  - "data-deletion/index.html"
  - "index.html"
  - "location-terms/index.html"
  - "privacy-policy/index.html"
  - "scripts/check-site.sh"
  - "support/index.html"
  - "terms/index.html"
covered_digest: "v4:sha256:795a3e9e2047ec7f18ca69966c5f754cad5e811f6e9f4f66dd270043f834317b"
behavior_unverified: 0
overrides_applied: 0
decision_coverage:
  honored: 27
  total: 27
  not_honored: []
human_verification:
  - test: "라이브 랜딩과 다른 다섯 페이지에서 푸터 링크를 보고 Tab 키로 하나씩 옮긴다. `/location-terms/` 목차에서 권리 조항도 연다"
    expected: "링크 다섯 개의 순서와 두 링크의 노란 강조, 포커스 테두리가 잘 보인다. 철회, 일시 중지, 열람·고지·정정 요구 방법을 찾을 수 있다"
    why_human: "눈에 잘 띄는지와 찾기 쉬운지는 사람이 판단한다 (08-03 <human-check>. 2026-12-01 기준 아직 하지 않음)"
  - test: "라이브 `/terms/`를 처음부터 끝까지 보고 위치약관·처리방침·삭제 안내·신고 링크를 연다. 푸터 링크 다섯 개도 다시 연다"
    expected: "포인트와 굿즈가 없고 공개 코스, 지도 출처와 이용 정보가 잘 읽힌다. 다섯 문서에 미완성 표시가 없고 모두 열린다"
    why_human: "문서를 찾고 이해하기 쉬운지는 사람이 판단한다 (08-06 <human-check>. 2026-12-01 기준 아직 하지 않음)"
  - test: "`08-EVIDENCE.md`의 승인·전달 기록이 기억과 같은지 확인한다. 두 약관 원고 승인(08-02·08-05), 두 푸시의 SHA 승인(08-03·08-06), 앱 세션에 전달한 일(08-04), 앱 저장소는 읽기만 했다는 기록(08-01·08-04)이다"
    expected: "위 기록이 실제와 같다. 다르면 다른 부분을 적는다"
    why_human: "승인하고 전달한 사람의 행동과 다른 저장소에서 한 일은 이 저장소에 기록만 남는다. 검증자는 승인한 blob과 SHA가 게시한 것과 같은지, 커밋 순서, 원격의 푸시 이력만 확인했다 (UNCERTAIN truth 6건)"
  - test: "아래 `prohibitions`의 금지 사항 네 건을 두 약관 본문과 나란히 보고 건마다 확인한다"
    expected: "네 건 모두 지켜졌다고 확인한다. 아니면 해당 문장을 짚는다"
    why_human: "네 건 모두 `verification: judgment`다. 검증자의 판정(본문에서 관찰한 글)은 확정 판정이 아니다. 계획에는 `status: resolved`로 적혀 있지만 사람이 건마다 확인한 기록은 아니다"
prohibitions:
  total: 4
  tier: judgment
  test_tier: 0
  resolved_by_human: 0
  flagged_open: 4
  items:
    - plan: "08-02"
      statement: "확인하지 못한 지도 SDK의 동작을 확인한 사실처럼 쓰거나, 기기 위치를 보내지 않는다고 단정하지 않는다"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "위치약관의 지도 문장은 「지도를 표시하는 데 네이버 지도를 쓰고, 보고 있는 지역의 지도를 요청합니다.」 하나다. 「보내지 않」과 「전송하지 않」은 0건"
    - plan: "08-02"
      statement: "회사의 고의나 중대한 과실까지 면책하거나 위치정보법 제27조의 손해배상 책임을 줄이지 않는다"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "위치약관 #disclaimer에 「다만 회사의 고의나 과실로 생긴 책임은 면하지 않으며, 손해배상에 적은 책임도 줄이지 않습니다.」가 있다"
    - plan: "08-05"
      statement: "공개 코스의 이용허락을 앱과 runningpencil.com 밖의 홍보·광고나 통계 활용까지 넓히지 않는다"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "이용약관 #courses에 「러닝펜슬 앱과 runningpencil.com 안에서」 문장이 있다. 문서 전체에 「홍보」·「광고」·「통계」·「비식별」은 0건"
    - plan: "08-05"
      statement: "회사의 고의나 중대한 과실까지 면책하거나 안전에 관한 모든 책임을 이용자에게 넘기지 않는다"
      llm_verdict: "지켜짐 (비권위, 사람 확인 필요)"
      evidence: "이용약관 #disclaimer에 「다만 회사의 고의나 과실로 생긴 책임은 면하지 않습니다.」가 있다. #safety는 이용자가 살피고 지킬 일과 위치 오차를 적고, 책임을 이용자에게 넘기는 문장은 없다"
---

# Phase 8: 이용약관과 위치기반서비스 이용약관 (Terms & Location Terms) Verification Report

**Phase Goal:** 이용약관이 출시 시점 앱의 실제 범위를 다루고 위치기반서비스 이용약관이 홈페이지에 공개되어, 심사자가 홈페이지 푸터에서 미완성 표시 없는 법적 문서 다섯 곳으로 모두 이동할 수 있다
**Verified:** 2026-12-01T15:03:54Z
**Status:** human_needed
**Re-verification:** No. 첫 검증이다

## 요약

단계 목표에 필요한 것은 저장소와 라이브에 있다. 성공 기준 6개를 모두 직접 확인했고, FAILED truth와 갭은 없다. 로드맵에 MVP 모드가 적혀 있지 않아(`mode: null`) 일반 절차로 검증했다.

상태가 `human_needed`인 이유는 세 가지다.

1. 08-03과 08-06의 `<human-check>` 두 건을 아직 하지 않았다.
2. 계획 truth 6건은 사람의 승인과 전달, 다른 저장소에서 한 일을 말하고, 이 저장소에는 기록만 있다. 기계로 확인할 수 있는 부분은 모두 맞았다.
3. 판단 단계(judgment) 금지 사항 4건은 사람이 건마다 확인해야 한다.

검증자가 이번에 직접 한 일은 다음과 같다. 시각은 KST다.

- **기준:** 로컬 HEAD는 `91978adf77ca`, 원격 `main`은 `b5aaaaa686bd`다. `.planning/`, 두 `CLAUDE.md`, `README.md`를 빼면 두 커밋의 파일이 같다. 원격에 다른 브랜치나 태그는 없다.
- **점검 스크립트 (2026-12-01 23:58):** `check-site.sh HEAD`, `08-page.sh page location|terms HEAD`, `data HEAD`, `08-push.sh footer`(`b5aaaaa`와 HEAD), `same 1`, `same 2`가 모두 통과했다. 두 판정 스크립트는 계획의 원문과 바이트까지 같다. 첫 푸시 커밋 `6d8a5a1`에 `check-site.sh`를 돌리면, 예전 이용약관 때문에 정해진 다섯 이유로 모두 실패한다.
- **`live 2` (23:59:01~23:59:07):** 한 번 실행해 통과했다.
- **쿼리 없는 라이브 확인 (2026-12-02 00:01):** 여섯 페이지를 한 번씩 열었다. 모두 리디렉션 없이 200이고, 저장소 밖에서 만든 HEAD 빌드와 바이트까지 같다. `X-Robots-Tag` 헤더는 없고 `robots.txt`는 404다.
- **빌드 출력:** 푸터, 목차, 날짜, 내부 링크와 앵커를 검사했다. 끊긴 내부 링크, 없는 앵커, 중복 `id`는 모두 0건이다.
- **변형 빌드:** 가짜 값 변형 세 가지(모두 채움, 전화만 빈 값, 모두 빈 값)를 만들어 확인했다.
- **문장 비교:** 위치약관을 처리방침 `#location`과 문장 단위로 비교했다.
- **화면:** 저장소 밖에 있던 Playwright 1.59.1 사본을 썼다. Chromium과 WebKit, 375px과 1280px에서 여섯 페이지를 열었고, 24개 조합이 모두 통과했다. 서버를 띄우거나 새로 설치하지 않았고, 외부 글꼴 없이 대체 글꼴로 보았다.
- **푸시 이력:** GitHub 활동 기록과 Pages 빌드 목록을 읽었다.
- **생성 구간:** 저장소 밖 사본에서 `generate-claude-md`를 돌렸다. 결과는 커밋된 `.claude/CLAUDE.md`와 바이트까지 같다. 사본의 원본에 시험 줄을 넣으면 생성 결과에도 나타나므로, 생성기가 원본을 실제로 읽는 것도 확인했다.

**한 번 나온 503:** 2026-12-01 22:40에 `/privacy-policy/`가 한 번 503이었다. 원인은 모른다. 이 사실은 08-EVIDENCE에 있는 기록이다. 이번 확인에서는 503이 나오지 않았다.

근거 표기는 **[실행]**(이번에 명령이나 빌드, 요청으로 확인), **[읽음]**(파일이나 git 객체를 읽음), **[기록]**(기록에만 있음)이다.

## Goal Achievement

### Observable Truths — 로드맵 성공 기준 (계약)

| # | Truth | Status | Evidence |
|---|---|---|---|
| SC1 | 이용약관에 포인트·굿즈 조항이 없고, 코스 공개와 공개 후 수정 불가, 탈퇴 후 공개 코스 유지, 신고, OpenStreetMap 출처와 네이버 지도 고지가 있다 | ✓ VERIFIED | [실행] 출력에 포인트·굿즈·코스북·배송지·전자상거래 0건, `PASS page terms`, 예전 이용약관은 check-site에서 14곳으로 실패. [읽음] `#courses`에 비공개로 되돌리거나 고칠 수 없다는 글과 탈퇴 뒤에도 남는다는 글, `#withdrawal`, `#reports`(지원 이메일과 `/support/#report`), `#map-data`(© OpenStreetMap contributors, ODbL, 네이버 지도, D-53 고지). [읽음] 앱 커밋 `6ee52396`에 본문이 쓰는 메뉴 이름(「공개하기」·「코스 삭제」·「내 계정」·「회원탈퇴」)이 있고, 코스 규칙은 공개 전환을 한 방향으로만 허용하고 만든 사람만 지우게 한다. 탈퇴 정리 코드는 공개 코스를 남긴다 |
| SC2 | 위치약관이 위치정보법 제19조①의 필수 사항(사업자 상호·주소·연락처, 권리와 행사 방법, 서비스 내용, 확인자료 보유 근거·기간, 개인위치정보 보유 목적·기간)을 담고, 사용자는 동의 철회, 일시 중지 요구, 확인자료 열람·고지·정정 요구 방법을 찾는다 | ✓ VERIFIED | [실행] `PASS page location`. 실제 값 빌드의 `#operator`에 상호·주소·이메일 줄이 하나씩 있다. [읽음] 항목마다 조항이 있다. 사업자 정보 `#operator`, 권리와 행사 방법 `#rights`, 서비스 내용 `#service`, 확인자료 근거와 6개월 `#records`, 보유 목적과 기간 `#retention`. `#rights`에는 `h3` 세 개, 지원 이메일, `/data-deletion/#location`·`#request` 링크, 10일 기한이 있다. [실행] 목차의 `#rights` 링크를 누르면 그 조항으로 간다. 찾기 쉬운지는 사람 확인 1 |
| SC3 | 두 약관에 각각 시행일과 변경 이력이 있고, 이용약관에서 위치약관으로 링크된다 | ✓ VERIFIED | [실행] 두 문서 모두 날짜 세 곳(`updated`, 시행 문장, 이력)이 2026년 12월 1일이고 이력은 「제정·시행」 한 줄이다. 이용약관 본문(푸터 제외)에 `/location-terms/` 링크가 하나 있다 |
| SC4 | 홈페이지 푸터에서 다섯 문서로 이동할 수 있고, 처리방침은 URL 대장의 Google 등록 URL과 같으며, 위치약관은 눈에 띄는 링크다. 모두 `runningpencil.com` 안에 있다 | ✓ VERIFIED | [실행] 라이브 랜딩의 푸터는 `/privacy-policy/`, `/terms/`, `/location-terms/`, `/data-deletion/`, `/support/` 순서다. 모두 사이트 안 경로이고 리디렉션 없이 200이다. [읽음] URL 대장의 Google 동의 화면 문자열 `https://runningpencil.com/privacy-policy/`와 푸터 경로가 끝 슬래시까지 같다. [실행] 처리방침과 위치약관 링크만 `rgb(242, 177, 52)`와 굵기 800이고, 바탕과의 대비는 7.49:1이다(직접 계산). 실제로 눈에 띄는지는 사람 확인 1. 콘솔의 등록값은 보지 않았다 |
| SC5 | 처리방침·이용약관·삭제 안내에 미완성 표시와 `noindex`가 없고, `robots.txt`가 막지 않는다 | ✓ VERIFIED | [실행] 라이브 여섯 페이지에 `name="robots"`와 「임시 게시본」이 0건이고 `X-Robots-Tag` 헤더도 없다. 다섯 문서의 본문에는 「임시」·「초안」·「추후」·「미확인」·「준비 중」·「작성 중」·「예정」도 0건이다. `robots.txt`는 라이브에서 404이고 저장소에도 없다. 처리방침 보관본 두 개의 `noindex`는 규칙대로 둔 것이고, 이 기준이 말하는 현행 문서가 아니다. 검색 결과에 실제로 나오는지는 확인하지 않았다 |
| SC6 | 위치약관의 상호·주소·연락처는 `_data/company.yml`에서 읽고 본문에 값을 쓰지 않는다. 전화는 값이 있을 때만 나온다 | ✓ VERIFIED | [실행] 위치약관 원본에서 모든 키의 값은 0건이다(`phone`은 빈 값). 변형 빌드에서 전화를 넣으면 `#operator`와 `#manager`에 전화 줄이 하나씩 생기고, 비우면 둘 다 없다. 모두 비우면 사업자와 책임자 줄도 사라진다. HTML이 든 가짜 상호는 이스케이프되어 나온다. `PASS data`(상호·주소·이메일 줄을 하나씩 지우면 check-site가 그 이유로 실패)도 확인했다 |

### Observable Truths — 계획 must_haves (43건)

| Plan | # | Truth (요지) | Status | Evidence |
|---|---|---|---|---|
| 08-01 | 1 | LINE 개정이 라이브이고 완주 판정 목적이 있는 것을 확인한 뒤 첫 파일을 고침 | ✓ VERIFIED | [실행] LINE 개정 `9d951ee`의 Pages 빌드는 2026-12-01 09:39에 시작했고 상태는 `built`다. 첫 08-01 커밋 `869ddfc`는 10:06이고 `9d951ee`의 자손이다. [읽음] `9d951ee`의 처리방침 `#location`과 첫 커밋 바로 앞의 데이터 목록 구간 C에 완주 판정이 있고, 보관본도 있다. 실행자가 확인한 행동 자체는 [기록] |
| 08-01 | 2 | ROADMAP 성공 기준 3과 08.1 성공 기준이 D-08과 같음 | ✓ VERIFIED | [실행] 기준 3의 줄이 계획의 글과 같다. 08.1 기준 6과 Notes에 D-08이 있고, Phase 8 계획에 맡긴다는 예전 문장은 없다. `869ddfc`는 ROADMAP 한 파일만 바꿨다 |
| 08-01 | 3 | 두 약관의 새 사실이 본문보다 먼저 구간 J에 있음 | ✓ VERIFIED | [실행] 사실 커밋 `1f8a052`가 두 약관의 내용 커밋보다 앞선다. [읽음] 구간 J에 열한 행과 근거가 있다 |
| 08-01 | 4 | 콘솔 삭제 사실에 근거와 「실제로 시험하지 않음」이 함께 있음 | ✓ VERIFIED | [읽음] 구간 J의 해당 행, 「확인할 것」 세 행, 작업 14 |
| 08-01 | 5 | 결정 목록 U1에 선택, 확인한 사실, 남은 일이 있음 | ✓ VERIFIED | [읽음] U1 절에 계획이 정한 네 항목이 있고 실제 번호는 없다 |
| 08-01 | 6 | U8이 D-53으로 닫히고, 처리방침에 남은 두 일은 08.1에 있음 | ✓ VERIFIED | [실행] U8 표의 상태가 「결정됨」이고 Phase 7 기록도 남아 있다. 08.1 Notes에 D-53과 D-56의 일이 있다 |
| 08-01 | 7 | 앱 사실과 메뉴를 그때의 앱 HEAD에서 읽기만 해서 확인했고 SHA가 EVIDENCE에 있음. 행 번호 재기준은 08.1에 남음 | ? UNCERTAIN | [읽음] EVIDENCE에 `APP_HEAD`가 두 번 있고(08-01, 08-05), 구간 J는 재기준을 08.1에 둔다. 검증자는 `6ee52396`만 읽어 이용약관이 쓰는 메뉴 이름과 규칙을 확인했다. 그때의 앱 HEAD였다는 것과 읽기만 했다는 것은 [기록]이다 → 사람 확인 3 |
| 08-02 | 1 | 위치약관의 조항·제목·앵커 순서가 D-62와 같고, 목차 글이 h2와 같음 | ✓ VERIFIED | [실행] `PASS page location`. 따로 만든 검사에서도 조항 16개와 목차 15줄이 h2와 같다. 화면에서 목차 링크 15개를 모두 눌러 보았다 |
| 08-02 | 2 | 철회, 일시 중지, 열람·고지·정정 방법과 10일 기한 | ✓ VERIFIED | [읽음] `#rights`. 본인 확인 글은 삭제 안내 `#request`와 같은 절차다 |
| 08-02 | 3 | 앱이 언제, 어느 화면에서 동의를 받는지 적지 않음 | ✓ VERIFIED | [실행] 「동의 화면」과 「온보딩」 0건. [읽음] 「이 약관에 동의한 이용자」라고만 적음 |
| 08-02 | 4 | 네이버 지도 요청 문장이 있음. SDK가 보내지 않는다고 쓰지 않음. 제3자 제공과 통보를 나눠 쓰고 「그래서」로 잇지 않음 | ✓ VERIFIED | [실행] 「보내지 않」·「전송하지 않」·「그래서」 0건. 제3자 제공 글은 처리방침으로 가는 링크(주소와 글)만 다르고 나머지는 처리방침과 같다. 통보 문장은 글자까지 같다 |
| 08-02 | 5 | 요금은 무료라고만 쓰고, 14세 미만과 보호의무자는 두 문장으로 나눔 | ✓ VERIFIED | [읽음] `#fees` 한 문장, `#children` 두 문장. [실행] 「통신」 0건 |
| 08-02 | 6 | 7일·30일 전 공지와 변경 이유·내용만 약속함. 동의 간주 없음. 이력은 한 줄 | ✓ VERIFIED | [읽음] `#changes`, `#history`. [실행] 「동의한 것으로」 0건 |
| 08-02 | 7 | 값은 `_data`에서 읽음. 전화는 값이 있을 때만 나옴. 사업자 줄이 빠지면 check-site가 실패함 | ✓ VERIFIED | [실행] SC6과 같다 |
| 08-02 | 8 | 기록 중 안내를 빼면 이용 목적과 보유 기간이 처리방침과 같고, 기록 중 안내는 `#service`의 처리 목적(기록)에만 더함 | ✓ VERIFIED | [실행] 처리 목적(기록)에는 처리방침의 세 문장이 모두 있고, 위치약관에만 있는 일곱 문장은 모두 기록 중 안내다. 나머지 처리 목적 두 항목과 보유 기간 줄은 처리방침과 글자까지 같다. [읽음] 데이터 목록 구간 C에 「기록 중 안내」 행이 있다 |
| 08-02 | 9 | 사용자가 승인한 위치약관 blob이 EVIDENCE에 있음 | ? UNCERTAIN | [실행] `LT_APPROVED`는 승인을 기록한 커밋, 첫 푸시, 둘째 푸시, HEAD의 위치약관 blob과 모두 같다(`9df8a9e6`). 사용자가 승인한 사실은 [기록]이다 → 사람 확인 3 |
| 08-03 | 1 | 모든 페이지의 푸터에 다섯 링크가 정한 순서로 있음 | ✓ VERIFIED | [실행] `PASS footer`. 빌드한 여덟 페이지(보관본 포함)가 모두 같다 |
| 08-03 | 2 | 처리방침과 위치약관 링크만 `#F2B134`와 굵기 800이고, 푸터의 포커스 테두리도 `#F2B134` | ✓ VERIFIED | [실행] 24개 조합에서 색과 굵기가 맞다. 실제 키 입력(Chromium은 Tab, WebKit은 Option+Tab)으로 다섯 링크에 모두 갔고, 모두 `:focus-visible`이며 테두리는 `rgb(242, 177, 52)` 실선 3px이다. 가로 넘침은 없고 링크 높이는 44px 이상이다 |
| 08-03 | 3 | 첫 푸시의 위치약관은 승인한 blob과 허용한 차이만 있고, 시행일은 푸시한 날 | ✓ VERIFIED | [실행] `PASS same 1`(차이 없음). GitHub 푸시 시각은 2026-12-01 19:41:38이다. 분쟁조정위원회 누리집의 번호는 기록한 `KOPICO`와 같고(2026-12-02 00:02 다시 확인), 위치약관의 줄은 처리방침과 글자까지 같다 |
| 08-03 | 4 | 사용자가 푸터 화면을 보고 승인한 SHA 하나만 푸시했고, 이용약관보다 위치약관을 먼저 게시함 | ? UNCERTAIN | [실행] GitHub 활동 기록에서 `3132b2b` → `6d8a5a1`과 `6d8a5a1` → `b5aaaaa`는 둘 다 일반 푸시이고 그 사이에 다른 푸시는 없다. `PUSH1_APPROVED`는 첫 푸시의 SHA와 같고, 첫 푸시에는 위치약관만, 둘째 푸시에 이용약관이 들어갔다. 사용자가 화면을 보고 승인한 사실은 [기록]이다 → 사람 확인 3 |
| 08-03 | 5 | 라이브 여섯 페이지가 200이고 승인한 커밋의 빌드와 같음 | ✓ VERIFIED | [실행] 첫 푸시 직후의 `live 1` 통과는 [기록]이다(지금은 다시 통과할 수 없다). 지금 라이브의 여섯 페이지는 둘째 푸시 빌드와 같고, 위치약관과 푸터는 첫 푸시 뒤로 바뀌지 않았다. 첫 푸시의 Pages 빌드는 `built`다 |
| 08-04 | 1 | URL 대장의 `/location-terms/`가 라이브이고 경로는 그대로임 | ✓ VERIFIED | [읽음] 「라이브, 경로 고정(D-15)」. [실행] 라이브 200 |
| 08-04 | 2 | 앱에 전할 글에 정한 항목이 모두 있음 | ✓ VERIFIED | [실행] 주소, D-02·D-03·D-54·D-60, `/terms/`, ACPT-02가 모두 있다 |
| 08-04 | 3 | 사용자가 앱 세션에 전했고 Claude는 앱 저장소를 고치지 않음 | ? UNCERTAIN | [읽음] `APP_HANDOFF=2026-12-01`과 사용자의 답이 적혀 있고, 기록한 커밋은 이용약관을 다시 쓴 커밋보다 앞선다. 실제 전달과 앱 저장소의 상태는 [기록]이다 → 사람 확인 3 |
| 08-05 | 1 | 이용약관의 조항·제목·앵커 순서가 D-63과 같고, 목차 글이 h2와 같음 | ✓ VERIFIED | [실행] `PASS page terms`. 조항 18개와 목차 17줄이 같고, 화면에서 목차 링크 17개를 모두 눌러 보았다 |
| 08-05 | 2 | 출시할 앱의 기능만 다룸. 수정 불가, 탈퇴 뒤 유지, 신고와 삭제 방법이 있음 | ✓ VERIFIED | [읽음] `#service`의 기능 네 가지, `#courses`, `#withdrawal`, `#reports`. [실행] 이용 제한, 정지, 결제, 유료, 구독 0건 |
| 08-05 | 3 | 이용허락은 D-05의 장소, 목적, 복제·전송·전시로 한정하고 저작권은 이용자에게 있음 | ✓ VERIFIED | [읽음] `#courses` 「저작권과 이용허락」의 글이 D-05와 같다. [실행] 홍보, 광고, 통계, 비식별 0건 |
| 08-05 | 4 | OpenStreetMap과 D-53 고지, 위치약관·처리방침·삭제 안내·신고 링크 | ✓ VERIFIED | [실행] 본문에 다섯 링크(OpenStreetMap 포함)가 하나씩 있고, 내부 링크의 페이지와 앵커가 모두 있다. [읽음] D-53의 글이 있다. 「개인위치정보」는 0건이다 |
| 08-05 | 5 | 완주 판정과 위치 오차 문장이 데이터 목록과 처리방침에 어긋나지 않음 | ✓ VERIFIED | [읽음] `#safety`는 기록하는 동안 기기의 위치 서비스에서 받은 위치로 기기에서 판정한다고 쓴다. 처리방침 `#location`의 처리 목적(기록)과 같은 내용이다. 「GPS」는 0건이다 |
| 08-05 | 6 | 검색 제외와 임시 안내가 없음. 임시본은 보관하지 않고 이력은 한 줄 | ✓ VERIFIED | [실행] check-site 11번 통과. 빌드 출력과 추적 파일에 이용약관 보관본이 없다 |
| 08-05 | 7 | 7일·30일 전 사이트 공지만 약속함. 동의 간주와 개별 통지 없음 | ✓ VERIFIED | [읽음] `#changes`. [실행] 「동의한 것으로」 0건 |
| 08-05 | 8 | 사용자가 D-53과 D-52 문장을 나란히 보고 승인했고 blob이 EVIDENCE에 있음 | ? UNCERTAIN | [실행] `TERMS_APPROVED`는 승인을 기록한 커밋, 둘째 푸시, HEAD의 이용약관 blob과 모두 같다(`b6f922e8`). 나란히 보고 승인한 과정은 [기록]이다 → 사람 확인 3 |
| 08-05 | 9 | 첫 푸시의 라이브 확인과 앱 전달 뒤에만 이용약관 점검을 만듦 | ✓ VERIFIED | [읽음] 커밋 순서는 라이브 확인 기록 `c6e6a7d`, 전달 확인 `8c8173e`, 이용약관 `e8ed8cf`, 점검 `0ae218c`다. `0ae218c`는 첫 푸시의 자손이다 |
| 08-06 | 1 | 둘째 푸시의 이용약관은 승인한 blob에서 시행일만 다를 수 있고, 시행일은 푸시한 날 | ✓ VERIFIED | [실행] `PASS same 2`(차이 없음). GitHub 푸시 시각은 2026-12-01 22:36:24다 |
| 08-06 | 2 | 사용자가 승인한 SHA 하나만 푸시했고, 이용약관이 위치약관 뒤에 게시됨 | ? UNCERTAIN | [실행] `PUSH2_APPROVED`와 `PUSH2_SHA`, 원격 `main`이 같고 푸시 순서도 맞다. 사용자의 승인은 [기록]이다 → 사람 확인 3 |
| 08-06 | 3 | 라이브 이용약관은 출시할 앱의 기능만 다루고 위치약관으로 연결함 | ✓ VERIFIED | [실행] 라이브 `/terms/`가 HEAD 빌드와 같다. 내용은 SC1·SC3과 같다 |
| 08-06 | 4 | 여섯 페이지에 검색 제외와 임시 안내가 없고 `robots.txt`도 없음. 다섯 문서가 푸터에서 열림 | ✓ VERIFIED | [실행] `PASS live 2`, SC4·SC5 |
| 08-07 | 1 | 원본 맵, README, 두 CLAUDE.md가 라이브의 약관, 푸터, 점검과 같음 | ✓ VERIFIED | [읽음] HEAD의 파일을 실제 파일과 비교했다. 페이지 8개, 앵커 16개와 18개, 다섯 링크와 강조, 점검 열한 가지가 맞다. 원본 맵은 계획이 정한 네 파일(CONVENTIONS·ARCHITECTURE·STACK·STRUCTURE)로 보았다. 계획 밖의 CONCERNS에는 예전 글이 남아 있다(아래 경고) |
| 08-07 | 2 | 2026-10-31 임시본을 보관하지 않고, 이력은 첫 제정에서 시작한다고 적음 | ✓ VERIFIED | [읽음] CONVENTIONS, 두 CLAUDE.md의 작업 규칙, PROJECT |
| 08-07 | 3 | 첫 개정 때 게시일과 시행일 분리, 7일·30일 전 공지, 변경 이유 공개를 정한다고 적음 | ✓ VERIFIED | [실행] CONVENTIONS와 방침 구간에 「변경 이유」·7일·30일·2026-10-31이 있다 |
| 08-07 | 4 | 두 방침 구간이 한 커밋에서 같고, 네 생성 구간은 원본에서 만듦 | ✓ VERIFIED | [실행] 방침 구간 31줄이 글자까지 같고, `5221480`은 두 파일만 바꿨다. 저장소 밖에서 다시 만든 결과는 커밋과 같고, skills·workflow·profile 구간은 그대로다 |
| 08-07 | 5 | PROJECT에 여섯 결정, U6~U8에 라이브 결과, WR-02에 고쳤다는 기록이 있음 | ✓ VERIFIED | [실행] D-05·D-07~D-11, 「Phase 8 라이브」 네 곳, WR-02 `fixed`(`6d8a5a12c155`)가 있다 |
| 08-07 | 6 | 마지막 문서 커밋은 푸시하지 않았고, 사이트 파일은 둘째 푸시와 같음 | ✓ VERIFIED | [실행] 원격 `main`은 `b5aaaaa` 그대로이고, HEAD와 사이트 파일 차이가 0이다 |

**Score:** 43/49 truths verified (성공 기준 6, 계획 37). UNCERTAIN 6, FAILED 0, PRESENT_BEHAVIOR_UNVERIFIED 0, override 0

### 이 단계의 범위가 아닌 것

처리방침에서 위치약관으로 가는 링크는 Phase 8의 성공 기준에 없고, D-08에 따라 Phase 08.1 성공 기준 6에 있다. 그래서 갭이나 미룬 항목으로 세지 않았다.

### Required Artifacts

`verify.artifacts`를 계획 일곱 개에 모두 돌렸고 18/18이 통과했다(3·3·3·2·2·2·3).

| Artifact | Expected | Status | Details |
|---|---|---|---|
| `location-terms/index.html` | 위치기반서비스 이용약관 | ✓ VERIFIED | [실행] 조항 16개, 본문 `class`·`style` 0, 라이브와 바이트가 같고 푸터와 이용약관에서 링크됨 |
| `terms/index.html` | 다시 쓴 이용약관 | ✓ VERIFIED | [실행] 조항 18개, 본문 `class`·`style` 0, 라이브와 바이트가 같음 |
| `_includes/footer.html`, `_includes/css/common.css` | 다섯 링크, 강조와 포커스 색 | ✓ VERIFIED | [실행] `PASS footer`, 화면 조합 24개 통과 |
| `scripts/check-site.sh` | 6번 확장, 10번과 11번 | ✓ VERIFIED | [실행] HEAD는 통과하고 첫 푸시는 다섯 이유로 실패. `data` 변형도 예상한 이유로 실패. `.githooks/pre-push`가 부르고, 이 클론에서 훅이 켜져 있음 |
| `08-page.sh`, `08-push.sh` | 원고와 푸시 점검 | ✓ VERIFIED | [실행] 계획의 원문과 바이트가 같고, 지금 돌릴 수 있는 명령은 모두 통과 |
| `.planning/baseline/` 네 문서 | 구간 J, 작업 14, U1·U6~U8, URL 상태 | ✓ VERIFIED | [읽음] 위 truth 표 |
| `08-EVIDENCE.md` | 승인한 값과 확인 기록 | ✓ VERIFIED | [실행] 값이 모두 있고, 기록한 blob과 SHA가 git과 같음 |
| 두 `CLAUDE.md`, `CONVENTIONS.md` | 새 페이지와 개정 규칙 | ✓ VERIFIED | [실행] 08-07의 truth 1~4 |

### Key Link Verification

`verify.key-links`를 계획 일곱 개에 모두 돌렸고 15/15가 확인됐다(2·3·3·1·3·1·2).

| From | To | Via | Status | Details |
|---|---|---|---|---|
| `location-terms/index.html` | `_data/company.yml` | 키마다 `.size > 0` 조건과 `escape` | ✓ WIRED | [실행] 변형 빌드 세 개 |
| `location-terms/index.html` | `data-deletion/index.html` | `#location`·`#request` | ✓ WIRED | [실행] 두 앵커가 빌드에 있음 |
| `_includes/footer.html` | `location-terms/index.html` | 셋째 링크 | ✓ WIRED | [실행] 라이브 200 |
| `terms/index.html` | `location-terms/`, `support/` | 본문 링크 | ✓ WIRED | [실행] `/support/#report` 앵커가 있음 |
| `scripts/check-site.sh` | `terms/index.html` | 6번과 11번 | ✓ WIRED | [실행] 예전 이용약관으로 돌리면 실패 |
| `08-push.sh` | `08-EVIDENCE.md` | 승인한 blob과 SHA 비교 | ✓ WIRED | [실행] `same 1`과 `same 2` |
| 데이터 목록·결정 목록 | 작업 14, ROADMAP 08.1 | 근거와 남은 일 | ✓ WIRED | [실행] 08-01 key-links 2/2 |
| `CONVENTIONS.md`, `CLAUDE.md` | `.claude/CLAUDE.md` | 생성 구간과 같은 방침 | ✓ WIRED | [실행] 다시 만든 결과와 커밋이 같음 |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|---|---|---|---|---|
| 위치약관 `#operator` | `trade_name`·`address`·`support_email`·`phone` | `_data/company.yml` | [실행] 실제 값 빌드에서 상호·주소·이메일 줄이 하나씩 나오고 전화 줄은 없음. 모두 비우면 네 줄 모두 없음 | ✓ FLOWING |
| 위치약관 `#manager`·`#rights` | `representative`·`support_email`·`phone` | `_data/company.yml` | [실행] 책임자와 이메일 줄이 하나씩, `#rights`에 `mailto:`가 하나 | ✓ FLOWING |
| 이용약관 `#reports` | `support_email` | `_data/company.yml` | [실행] 실제 값 빌드의 본문에 `mailto:`가 하나 | ✓ FLOWING |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|---|---|---|---|
| 푸시 전 점검 | `scripts/check-site.sh HEAD` | `check-site: 통과 (커밋 91978adf77ca, jekyll 3.10.0)` | ✓ PASS |
| 두 원고 | `08-page.sh page location\|terms HEAD` | `PASS page location`(`9df8a9e6`), `PASS page terms`(`b6f922e8`) | ✓ PASS |
| 전화 줄과 필수 줄 | `08-page.sh data HEAD` | `PASS data` | ✓ PASS |
| 푸터와 승인한 원고 | `08-push.sh footer`, `same 1`, `same 2` | 모두 `PASS` | ✓ PASS |
| 라이브 | `08-push.sh live 2` (한 번) | `PASS live 2 b5aaaaa686bdbb7f829c356c456de9909bdc842f` | ✓ PASS |
| 예전 이용약관을 막음 | `scripts/check-site.sh 6d8a5a1` | 정해진 다섯 이유로 실패 | ✓ PASS |
| 쿼리 없는 라이브 | 여섯 페이지와 `robots.txt` 요청 | 200이 여섯, 빌드와 같음, `robots.txt` 404 | ✓ PASS |
| 화면 | Playwright 1.59.1 사본, 24개 조합 | 24/24 | ✓ PASS |
| `gate 1`·`gate 2`·`live 1` | — | 원격이 바뀌어 다시 통과할 수 없음. 통과한 기록은 08-EVIDENCE에 있음 | ? SKIP (기록) |

### Probe Execution

해당 없다. `scripts/*/tests/probe-*.sh`가 없고, 계획에 선언된 probe도 없다.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|---|---|---|---|---|
| TERM-01 | 08-01·05·06·07 | 앱의 실제 범위, 포인트·굿즈 없음, 공개 코스, 신고 | ✓ SATISFIED | SC1 |
| TERM-02 | 08-01·05·06·07 | OpenStreetMap 출처와 네이버 지도 고지 | ✓ SATISFIED | SC1 |
| TERM-03 | 08-05·06·07 | 이용약관의 시행일과 변경 이력 | ✓ SATISFIED | SC3 |
| LOC-01 | 08-03·04·07 | 푸터의 눈에 띄는 위치약관 링크 | ✓ SATISFIED (눈에 띄는지는 사람 확인 1) | SC4 |
| LOC-02 | 08-01·02·07 | 위치정보법 제19조①의 필수 사항(사업자 상호·주소·연락처, 권리와 행사 방법, 서비스 내용, 확인자료 보유 근거·기간, 개인위치정보 보유 목적·기간) | ✓ SATISFIED | SC2 |
| LOC-03 | 08-01·02·07 | 철회, 일시 중지, 열람·고지·정정 요구 방법 | ✓ SATISFIED (찾기 쉬운지는 사람 확인 1) | SC2 |
| LOC-04 | 08-02·03·07 | 위치약관의 시행일과 변경 이력 | ✓ SATISFIED | SC3 |
| SITE-02 | 08-03·06·07 | 푸터의 다섯 문서, 같은 도메인, Google 등록 URL과 같은 문자열 | ✓ SATISFIED | SC4. URL 대장과 비교했고 콘솔 등록값은 보지 않음 |
| SITE-05 | 08-05·06·07 | 미완성 표시 없음, 검색을 막지 않음 | ✓ SATISFIED | SC5. 막는 설정이 없다는 것만 확인했고, 실제 검색 결과는 보지 않음 |
| BIZ-07 | 08-01·02·07 | `_data`에서 읽고, 전화는 값이 있을 때만 나옴 | ✓ SATISFIED | SC6 |

REQUIREMENTS.md에서 Phase 8에 매핑된 ID는 위 10개이고, 모두 계획 frontmatter `requirements:`에 있다. 고아 요구사항은 없다. 추적표에는 10개 모두 Complete로 적혀 있고, 이번 판정과 같다. 요구사항 목록에서 처리방침 링크(D-08)를 요구하는 항목은 없다.

### Decision Coverage

All trackable CONTEXT.md decisions are honored by shipped artifacts. 27개 가운데 27개가 확인됐고 `not_honored`는 비어 있다. 이 결과는 상태에 영향을 주지 않는다.

### Test Quality Audit

테스트 러너가 없는 정적 사이트다. `check-site.sh`(pre-push 훅)와 `08-page.sh`의 `page`·`data`가 요구사항을 확인한다.

| Test File | Linked Req | Active | Skipped | Circular | Assertion Level | Verdict |
|---|---|---|---|---|---|---|
| `scripts/check-site.sh` 3·6·10·11번 | TERM-01, LOC-01·02, SITE-05, BIZ-07 | 예 | 0 | 아님. 기대값은 요구사항과 결정에서 옴 | Value(줄, 링크, 낱말) | 충분(아래 경고). 예전 이용약관과 줄을 지운 변형이 실제로 실패함 |
| `08-page.sh` `page` | TERM-01~03, LOC-02~04 | 예(원고 점검, 훅은 부르지 않음) | 0 | 아님. 조항 목록은 D-62·D-63에서 읽음 | Value(조항, 목차, 사실, 날짜) | 충분 |
| `08-page.sh` `data` | BIZ-07 | 예 | 0 | 아님 | Behavioral(변형 빌드) | 충분 |

**Disabled tests on requirements:** 0
**Circular patterns detected:** 0
**Insufficient assertions:** 0. 남은 약점은 아래 경고에 적었다

성공한 쪽에 치우치지 않았는지 다시 살펴, 확인이 부족한 점을 세 가지 찾았다.

- **일부만 확인한 요구사항:** SITE-05의 「검색에 노출된다」는 막는 설정이 없다는 것까지만 확인했다.
- **통과해도 보장하지 않는 것:** check-site가 통과해도 고정 앵커 34개가 그대로라는 뜻은 아니다(WR-02). 이번에는 `page` 점검과 링크 검사로 따로 확인했다.
- **점검이 다루지 않는 경우:** check-site를 거치지 않고 값을 비우면 위치약관에 제목만 있는 조항이 남는다(IN-02). 모두 비운 변형 빌드에서 `#manager`와 `#operator`에 `h2`만 남는 것을 확인했다. check-site는 사업자 정보와 책임자 줄이 빠지면 실패한다.

### Anti-Patterns Found

`08-REVIEW.md`의 WR-01~WR-05를 HEAD의 파일과 대조했다. 모두 앞으로 파일이나 값을 바꿀 때 생길 수 있는 문제이거나 중복 점검이다. 지금 게시된 페이지의 결함은 아니라서 단계 목표를 막지 않는다. 처분은 11건 모두 `open`이다.

| File | Line | Pattern | Severity | Impact |
|---|---|---|---|---|
| `scripts/check-site.sh` | 197, 214-217, 237, 259 | 로캘에 따라 공백뿐인 값이 통과하고, 폭 없는 공백은 늘 통과함 (WR-01) | ⚠️ Warning | 지금 출력에는 필수 줄에 모두 값이 있다. 나중에 값을 바꿀 때 문제가 된다. 리뷰의 재현은 다시 해 보지 않았다 |
| `scripts/check-site.sh` | 195-264 | 고정 앵커 34개를 점검하지 않음 (WR-02) | ⚠️ Warning | 지금은 모두 있고 끊긴 내부 링크도 없다 |
| 두 `CLAUDE.md`의 작업 규칙 | — | `_data` 값을 바꾸면 게시한 약관 본문이 바뀌는데, 이때의 절차가 없음 (WR-03) | ⚠️ Warning | 지금 값은 바뀌지 않았다. 값을 바꾸기 전에 정해야 한다 |
| 두 `CLAUDE.md`의 작업 규칙 | `CLAUDE.md` 24 | 경로를 바꾸지 않는 URL 규칙에 `/location-terms/`가 없음 (WR-04) | ⚠️ Warning | URL 대장에는 「경로 고정」이 있고 라이브도 정상이다. 다음 작업 전에 규칙을 맞추는 편이 안전하다 |
| `scripts/check-site.sh` | 227-233 | 3번과 겹치는 점검 (WR-05) | ℹ️ Info | 결과는 같다. 뺄지는 사용자가 정한다 |
| `.planning/codebase/CONCERNS.md` | 52, 94 등 | 예전 임시 표시와 페이지 수가 남아 있음 | ⚠️ Warning | 08-07 계획의 파일이 아니고 `.claude/CLAUDE.md`의 생성 원본도 아니다. 다음에 원본 맵을 고칠 때 맞춘다(08-07-SUMMARY에도 있음) |
| `CLAUDE.md`, STACK | IN-05 | 「4종」 설명의 기준 시점이 2026-11로 남아 있음 | ℹ️ Info | 설명 내용은 지금 파일과 같다 |
| `scripts/check-site.sh` | 49 | `XXXXXX` | ℹ️ Info | `mktemp` 틀 글자이고 부채 표식이 아니다 |
| `.planning/ROADMAP.md` | 448, 457, 469, 485, 545, 546, 553, 563 | `TBD` | ℹ️ Info | 아직 계획하지 않은 단계와 백로그에 쓰는 GSD 틀 낱말이다. 이 단계에서 더한 줄은 0이고, 단계를 시작할 때 9줄이던 것이 8줄로 줄었다 |

부채 표식(TBD·FIXME·XXX)은 사이트 파일, `scripts/`, 두 `CLAUDE.md`, README, `.planning/baseline/`, `.planning/codebase/`, PROJECT, ROADMAP, REQUIREMENTS, STATE에서 찾았다. 위의 `XXXXXX`와 ROADMAP의 `TBD`뿐이었다. 첫 08-01 커밋 바로 앞(`fe4c36d`)부터 HEAD까지 이 단계의 폴더(이 보고서 제외), 사이트 파일, 기준 문서에 새로 들어간 표식 줄은 없다. 부채 표식 게이트에 걸리는 것은 없다.

**공개 범위 점검:** 먼저 `9d951ee`부터 HEAD까지 모든 커밋 메시지와 문서(`.planning/`, 두 `CLAUDE.md`, README)의 추가 줄을 검사했다. `representative`·`biz_reg_no`·`address`·`support_email` 값은 0건이다(`phone`은 빈 값). 이어서 `3132b2b`부터 HEAD까지 커밋 메시지와 모든 추가 줄을 검사했고, 이 네 값과 로컬 경로가 모두 0건이다.

### Human Verification Required

#### 1. 푸터와 위치약관의 권리 조항 (08-03)

**Test:** 라이브 랜딩과 다른 다섯 페이지에서 푸터 링크를 보고 Tab 키로 하나씩 옮긴다. `/location-terms/` 목차에서 권리 조항도 연다.
**Expected:** 링크 다섯 개의 순서와 두 링크의 노란 강조, 포커스 테두리가 잘 보인다. 철회, 일시 중지, 열람·고지·정정 요구 방법을 찾을 수 있다.
**Why human:** 눈에 잘 띄는지와 찾기 쉬운지는 사람이 판단한다. 검증자는 색, 굵기, 테두리 값과 목차 링크가 작동하는 것까지 확인했다.

#### 2. 이용약관 읽기와 다섯 문서 (08-06)

**Test:** 라이브 `/terms/`를 처음부터 끝까지 보고 위치약관·처리방침·삭제 안내·신고 링크를 연다. 푸터 링크 다섯 개도 다시 연다.
**Expected:** 포인트와 굿즈가 없고 공개 코스, 지도 출처와 이용 정보가 잘 읽힌다. 다섯 문서에 미완성 표시가 없고 모두 열린다.
**Why human:** 문서를 찾고 이해하기 쉬운지는 사람이 판단한다. 검증자는 낱말 검사, 링크와 앵커, 라이브의 200 응답까지 확인했다.

#### 3. 승인과 전달 기록 (UNCERTAIN truth 6건)

**Test:** `08-EVIDENCE.md`에 있는 아래 기록이 기억과 같은지 확인한다.
- 두 약관의 원고 승인(08-02 truth 9, 08-05 truth 8)
- 두 푸시의 SHA 승인(08-03 truth 4, 08-06 truth 2)
- 앱 세션에 전달한 일과 앱 저장소를 고치지 않았다는 기록(08-04 truth 3)
- 앱 저장소를 그때의 HEAD에서 읽기만 했다는 기록(08-01 truth 7)

**Expected:** 모두 실제와 같다. 다르면 다른 부분을 적는다.
**Why human:** 사람이 한 일과 다른 저장소에서 한 일은 이 저장소에 기록만 남는다. 승인한 blob과 SHA가 게시한 것과 같은지, 커밋 순서, 원격의 푸시 이력은 검증자가 확인했고 모두 맞았다.

#### 4. 판단 단계 금지 사항 4건

**Test:** frontmatter `prohibitions`의 네 건을 두 약관 본문과 나란히 보고 건마다 확인한다.
**Expected:** 네 건 모두 지켜졌다고 확인한다. 아니면 해당 문장을 짚는다.
**Why human:** 네 건 모두 `verification: judgment`다. 검증자는 네 건 모두 지켜졌다고 보았지만, 확정 판정은 아니다. **unverified-prohibition — human review recommended**

### 확인하지 못한 것

- 실제 기기, 설치된 Safari, 화면 낭독기, 웹 글꼴(Pretendard)을 받은 화면은 보지 않았다.
- 콘솔에 등록된 URL과 실제 검색 결과는 보지 않았다.
- 라이브는 한 곳에서만 요청했다. 2026-12-01 22:40에 나온 503의 원인은 모른다.
- 앱은 `6ee52396`에서 이용약관이 쓰는 메뉴 이름과 코스 규칙 등 일부만 읽었다. 이용약관 전체를 앱과 다시 대조하지 않았고, 그 뒤의 앱 커밋과 08-01에서 확인한 앱 커밋 `285cee49`는 읽지 않았다.
- `gate 1`, `gate 2`, `live 1`은 원격이 바뀌어 다시 통과할 수 없다. 이 셋은 08-EVIDENCE의 기록으로만 확인했다.
- 외부 법률 검토는 받지 않았고, 이 검증도 법률 판단은 하지 않았다.

### Gaps Summary

갭은 없다. 두 약관은 승인을 기록한 blob 그대로 라이브에 있다. 홈페이지 푸터에서 다섯 문서로 이동할 수 있고, 다섯 문서에는 미완성 표시와 검색 제외가 없다. 위치약관의 사업자 정보는 `_data/company.yml`에서 읽고, 전화 줄이 값에 따라 나타나고 사라지는 것도 변형 빌드로 확인했다.

남은 일은 위의 사람 확인 네 가지다. 리뷰의 열린 항목은 단계 목표를 막지 않는다. 다만 WR-03(값을 바꿀 때의 절차)은 `_data` 값을 바꾸기 전에, WR-04(위치약관의 경로 규칙)는 다음에 두 `CLAUDE.md`를 고칠 때 처리하는 편이 안전하다.

---

_Verified: 2026-12-01T15:03:54Z_
_Verifier: Claude (gsd-verifier)_
