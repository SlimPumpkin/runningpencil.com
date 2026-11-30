---
phase: 07-privacy-policy-rewrite
verified: 2026-11-30T06:51:07Z
status: passed
score: 58/59 must-haves verified (검증자 직접 39, 사람 확인 18 (07-UAT 6), override 1 (SC1), UNCERTAIN 1 (G1), FAILED 0)
covered_files:
  - ".claude/CLAUDE.md"
  - ".githooks/pre-push"
  - ".planning/baseline/DATA-INVENTORY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-01-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-01-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-02-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-02-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-03-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-03-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-04-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-04-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-05-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-05-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-06-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-06-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-07-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-07-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-08-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-08-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-09-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-09-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-10-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-10-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-11-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-11-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-12-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-12-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-13-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-13-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-14-PLAN.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-14-SUMMARY.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-EVIDENCE.md"
  - ".planning/phases/07-privacy-policy-rewrite/07-UAT.md"
  - "CLAUDE.md"
  - "README.md"
  - "_data/company.yml"
  - "data-deletion/index.html"
  - "privacy-policy/index.html"
  - "scripts/check-site.sh"
covered_digest: "v4:sha256:161920048e37a26da9f45c4a78bb15147854cb309472b80b670ea0ccbd40dd5f"
behavior_unverified: 0
overrides_applied: 1
overrides:
  - must_have: "처리 항목과 목적·보유 기간·파기 절차가 데이터 목록과 항목 단위로 일치"
    reason: "둘러보기 계정·Auth 사용자 에이전트·라우터 접속 기록 보유 기간은 데이터 목록이 미확인으로 적어 처리방침이 쓸 수 없음. 07-09 승인 때 알고 받아들였고, 2026-11-30 UAT 3에서 앱 지인 배포 전 처리방침 개정 단계(Phase 8 뒤 끼워 넣는 단계, UAT 2)로 넘김"
    accepted_by: "Woody Moon"
    accepted_at: "2026-11-30T06:34:34Z"
  - must_have: "처리방침 내용이 지금 앱의 실제 동작과 일치한다"
    reason: "기준은 데이터 목록(APP_WORK_HEAD=f2c86631)이고 처리방침은 그와 일치함. 앱 HEAD의 feedback 처리는 아직 원격에 없는 앱 Phase 8 커밋이며, UAT 2 결정 (가)대로 앱 지인 배포 전에 ROADMAP Phase 08.1(처리방침 개정 — 앱 지인 배포 빌드 기준, 07f1931)에서 재기준·처리방침 개정"
    accepted_by: "Woody Moon"
    accepted_at: "2026-11-30T07:03:59Z"
re_verification:
  previous_status: human_needed
  previous_score: "39/59 (FAILED 0, UNCERTAIN 20)"
  previous_verified: 2026-11-30T03:59:38Z
  reason: "이전 보고서가 stale이 됨 (덮는 파일 .planning/baseline/DATA-INVENTORY.md가 a722fbf에서 바뀜). 그 뒤 사이트 파일 변경 0"
  gaps_closed:
    - "SC1 처리 항목·목적·보유 기간·파기 절차 일치 — UNCERTAIN → PASSED (override, 2026-11-30T06:34:34Z)"
    - "계획 truth 18건(기록으로만 뒷받침) — UNCERTAIN → 사람 확인 (07-UAT 테스트 6, pass)"
    - "판단 단계 금지 사항 38건 — flagged → 사람이 모두 resolved로 받아들임 (07-UAT 테스트 7)"
  gaps_remaining:
    - "G1 처리방침 내용이 지금 앱의 실제 동작과 일치 — UNCERTAIN 그대로 (앱 HEAD의 feedback 처리. 사용자 결정 (가)는 07-UAT 테스트 2에 있지만 override는 없음)"
  regressions: []
decision_coverage:
  honored: 37
  total: 37
  not_honored: []
human_verification:
  - test: "실기기 iPhone의 iOS Safari에서 VoiceOver를 켜고 https://runningpencil.com/privacy-policy/ 의 처리 위탁(#processors)·국외 이전(#transfer)·로그인 제공자별로 받는 정보(#providers) 표를 읽는다. 외부 키보드나 VoiceOver 탐색으로 각 표 감싸개(figure)에 닿고, 6열 국외 이전 표를 가로로 밀어 본다"
    expected: "VoiceOver가 각 표를 표로 읽고(머리 칸과 칸 내용), figure의 이름(aria-label)을 읽으며, 넓은 표는 figure 안에서만 가로로 밀리고 더 밀 수 있는 쪽 가장자리에 옅은 그림자가 보인다. 페이지 전체는 가로로 밀리지 않는다"
    why_human: "화면 낭독기 음성과 실기기 스크롤 그림자는 정적 검사나 Playwright로 대신할 수 없다 (Phase 3에서 넘어온 UAT, 07-CONTEXT 「사용자 확인 (UAT) 항목」, 07-10·07-14 <human-check>. 같은 확인이라 하나로 합침). 검증자는 출력에서 figure 5개 모두 tabindex=\"0\"와 aria-label이 있음만 확인했다"
  - test: "앱 저장소 현재 HEAD(36e15dab8f61)가 기준 앱 커밋(f2c86631410f) 뒤에 더한 「의견 보내기」(Firestore `feedback/{id}`: uid, 의견 글 1~1000자, 앱 버전, OS 종류, OS 버전, 만든 시각) 처리를 어떻게 다룰지 정한다"
    expected: "사용자가 (가) 이 기능이 들어간 앱을 배포하기 전에 데이터 목록을 재기준하고 처리방침을 개정한다(개정 규칙대로 현행본을 /privacy-policy/2026-11-30/ 에 보관, 변경 전·후 비교 공개), (나) 이 기능을 출시 빌드에서 빼거나 미룬다, (다) 다른 처리 가운데 하나를 고르고, 처리방침 개정을 다룰 단계를 정한다"
    why_human: "Phase 7의 사실 기준은 설계상 고정된 앱 커밋 APP_WORK_HEAD=f2c86631이고, 처리방침은 그 커밋의 데이터 목록과 일치한다. 그러나 단계 목표는 「앱의 실제 동작과 일치」를 말하고, 검증자가 앱 저장소를 읽기 전용으로 본 결과 지금 앱 HEAD에는 처리방침에 없는 처리(의견 문서)가 있다(firestore.rules에 `match /feedback/{feedbackId}` 추가, 앱 커밋 693f36ac·dca0fc32·68fc8969). 이 커밋들은 앱 저장소 로컬 `main`(출시 줄)에 있고 원격 `origin/main`에는 아직 없다. 07-14 SUMMARY는 앱이 `/location-terms/`를 링크하므로 그 경로가 「앱 지인 배포 전에」 라이브여야 한다고 적는다. 어느 시점의 앱을 기준으로 볼지와 개정 시점은 사람의 결정이다. 이 처리를 다루는 뒤 단계(Phase 8~10)의 성공 기준은 없다"
prohibitions:
  total: 38
  tier: judgment
  test_tier: 0
  resolved_by_human: 38
  flagged_open: 0
  resolution_source: "07-UAT.md 테스트 7 (2026-11-30, result: pass). 사용자가 38건 모두 resolved로 받아들임. 이전 보고서의 키 이름은 prohibitions_flagged였다(UAT 7 문장이 그 이름으로 가리킴). 아래 llm_verdict는 이전 검증(2026-11-30T03:59:38Z)의 비권위 판정이고 이번 실행은 바꾸지 않음"
  items:
    - plan: "07-01"
      statement: "기준 기록 전에 사이트 파일을 고치지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "BASE_SHA=256fa25e26d5와 BASE_LIVE=a7e96c9c4201의 .planning 밖 차이 0. 기준 뒤 첫 사이트 파일 변경은 54e3bc9"
    - plan: "07-01"
      statement: "패키지 관리자로 설치하지 않고 Phase 6 승인 사본만 복사"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "PW_SOURCE=copy-p6 표식. 저장소에 package.json·lockfile 추가 없음"
    - plan: "07-01"
      statement: "앱 저장소에 쓰기 명령을 실행하지 않는다"
      llm_verdict: "확인 불가"
      evidence: "앱 저장소 쓰기 여부는 저장소 밖 사실. 검증자도 읽기(rev-parse·show·grep·diff·log·merge-base)만 함"
    - plan: "07-01"
      statement: "사업자 값을 .planning·기록·커밋 메시지에 적지 않는다"
      llm_verdict: "지켜짐 (비권위, 대표자·사업자등록번호·주소·지원 이메일 기준)"
      evidence: "representative·biz_reg_no·address·support_email 값: 기준 이후 .planning 추가 줄 0, 커밋 메시지 0. 2026-11-30 재검증에서 02b023b..HEAD 추가 줄·메시지도 다섯 키(phone 포함) 모두 0"
    - plan: "07-02"
      statement: "낡은 D-29 괄호를 옮기지 않는다"
      llm_verdict: "지켜짐"
      evidence: "ROADMAP External gates 줄이 ①~⑩과 D-07 ①~⑤를 적고, 보호책임자 값·U5·U7을 막는 것으로 적지 않음"
    - plan: "07-02"
      statement: "사이트 파일을 고치거나 문서 커밋에 섞지 않는다"
      llm_verdict: "지켜짐"
      evidence: "8f86a5d는 .planning/ROADMAP.md 한 파일"
    - plan: "07-03"
      statement: "앱 코드·공식 문서로 확인하지 않은 사실을 목록에 적지 않는다"
      llm_verdict: "부분 확인 (비권위)"
      evidence: "구간 B·C·E·H·I 행마다 앱 경로:행 또는 공식 문서·조회일, 확인 못 한 값은 「미확인」. 앱 코드 대조는 검증자가 일부만 함. UAT 7: 8.1 재기준 때 다시 대조"
    - plan: "07-03"
      statement: "솔트 없는 해시를 암호화·가명처리처럼 적지 않는다"
      llm_verdict: "지켜짐"
      evidence: "구간 I (마) 「솔트는 쓰지 않음」, 처리방침 「원문을 저장하지 않고 변환한 값만」"
    - plan: "07-03"
      statement: "관리적·물리적 조치를 이 계획에서 적지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "구간 I 관리적·물리적 행의 근거가 「사용자 답 2026-11-28, 07-06 ④」"
    - plan: "07-04"
      statement: "원고를 작업 트리·브랜치에 쓰거나 커밋하지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "privacy-policy/index.html의 기준 뒤 첫 변경은 07-10 커밋 54e3bc9"
    - plan: "07-04"
      statement: "게이트 답을 짐작해 표식 자리를 채우지 않는다"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "원고는 스크래치에만 있었음. 게시본의 각 문장은 데이터 목록·게이트 답 표식과 대응"
    - plan: "07-04"
      statement: "국가·항목을 「~등」으로 줄이지 않는다"
      llm_verdict: "지켜짐"
      evidence: "#transfer 국가 14개를 모두 나열(Google 데이터센터 페이지의 운영 중 나라 14개와 대응). 처리방침에 「등」으로 끝나는 나열 없음"
    - plan: "07-04"
      statement: "로그인 제공자를 처리 위탁 조항에 이름으로 적지 않는다"
      llm_verdict: "지켜짐"
      evidence: "#processors 표 2행(Google, 네이버클라우드), 제공자 이름 0 (2026-11-30 재검증 출력에서도 0)"
    - plan: "07-05"
      statement: "게이트 답을 대신 고르거나 권장 표시를 붙이지 않는다"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "기록은 「실행자는 고르지 않음」. 오케스트레이터의 의견 표시는 기록에 「내 의견」으로 따로 적힘"
    - plan: "07-05"
      statement: "콘솔 화면의 앱 키·비밀·계정 이메일을 기록에 적지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "07-EVIDENCE 07-05 구간에서 지원 이메일 값 0. 키·비밀 꼴 문자열은 검증자가 따로 찾지 않음"
    - plan: "07-05"
      statement: "확인 못 한 네이버클라우드 칸을 「미확인」 글자로 원고에 넣지 않는다"
      llm_verdict: "지켜짐"
      evidence: "게시본에 「미확인」 0. 네이버클라우드는 #processors의 업무 한 행뿐"
    - plan: "07-06"
      statement: "게이트 답을 목록에 넣기 전에 원고 표식을 채우지 않는다"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "INV_D_SHA 표식이 원고 반영 기록보다 앞에 있음. 원고는 스크래치"
    - plan: "07-06"
      statement: "처리 근거·법적 구분 선택지에 권장 표시나 대리 선택을 하지 않는다"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "기록 서술만 있음"
    - plan: "07-06"
      statement: "「하지 않는다」고 답한 조치를 적지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "구간 I 관리적 3행·물리적 2행 = 처리방침 #security 관리적·물리적 5줄. 「하지 않는다」 답의 행 없음"
    - plan: "07-07"
      statement: "no로 답한 조치를 구간 I·원고에 적지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "위와 같음"
    - plan: "07-07"
      statement: "앱 작업을 이 저장소의 실행자가 하지 않는다"
      llm_verdict: "확인 불가"
      evidence: "앱 저장소 쓰기 주체는 저장소 밖 사실"
    - plan: "07-08"
      statement: "앱 작업 보고를 코드 확인 없이 사실로 쓰지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "검증자가 f2c86631에서 Facebook 두 키·adid 키 false, NSUserTracking 0, ATT 패키지 0, setConsent 0, iOS 배포 대상 15.6, 분석·오류 끄기 호출, 마케팅 저장소, 사이트 처리방침 주소를 읽기 전용으로 확인"
    - plan: "07-08"
      statement: "앱 HEAD나 작업 트리에서 사실을 읽지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "데이터 목록 머리 「기준 앱 커밋 f2c86631」. 앱 HEAD drift는 human_verification 2"
    - plan: "07-08"
      statement: "메뉴 이름을 짐작하거나 다듬지 않는다"
      llm_verdict: "지켜짐"
      evidence: "「분석 · 오류 정보 보내기」(가운뎃점 앞뒤 공백 포함) 등 처리방침 메뉴 낱말 9개가 f2c86631과 앱 HEAD의 app_ko.arb에 모두 있음"
    - plan: "07-09"
      statement: "승인 전에 원고를 작업 트리·브랜치에 넣지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "승인 blob d35e064c는 스크래치 ref에만 있고, 사이트 커밋은 07-10 54e3bc9가 처음"
    - plan: "07-09"
      statement: "변형 빌드에 실제 사업자 값을 쓰지 않는다"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "변형 yml은 스크래치. 검증자 자신의 변형은 가짜 값만 씀"
    - plan: "07-09"
      statement: "승인 질문에 실행자 권고를 넣거나 대신 approve하지 않는다"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "기록은 오케스트레이터가 「내 의견」 구획을 따로 붙였고 사용자가 `approve`만 입력했다고 적음"
    - plan: "07-10"
      statement: "승인 안 된 SHA 푸시·승인 재사용·--no-verify·force push·이력 수정 금지"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "54e3bc9 → e95432b → 28520f6 → 7fa681e 선형, origin/main = 7fa681e (2026-11-30 재확인). 훅 우회 여부는 저장소에 흔적이 없어 기록 기준"
    - plan: "07-10"
      statement: "승인 원고에서 날짜·재조회 줄 말고 다른 글을 바꾸지 않는다"
      llm_verdict: "지켜짐"
      evidence: "git diff d35e064c 54e3bc9:privacy-policy/index.html = 4줄 바뀜(updated, 국가 칸의 조회일, 시행 문장, 연혁 줄)"
    - plan: "07-10"
      statement: "시행일과 푸시한 날(KST)이 다른 후보를 푸시하지 않는다"
      llm_verdict: "지켜짐"
      evidence: "54e3bc9 커밋 시각 2026-11-30 08:04 KST, updated·시행 문장·연혁 첫 줄 모두 2026년 11월 30일"
    - plan: "07-11"
      statement: "처리방침이나 다른 사이트 파일을 이 커밋에 섞지 않는다"
      llm_verdict: "지켜짐"
      evidence: "e95432b는 data-deletion/index.html 한 파일"
    - plan: "07-11"
      statement: "앵커 이름이나 다른 문장을 바꾸지 않는다"
      llm_verdict: "지켜짐"
      evidence: "e95432b diff: updated 1, 지워지는 데이터 목록 1항목, Google·Apple·Facebook 첫 문단 3. 앵커 8개 그대로"
    - plan: "07-12"
      statement: "점검 보강을 사이트 파일·문서와 같은 커밋에 넣지 않는다"
      llm_verdict: "지켜짐"
      evidence: "28520f6은 scripts/check-site.sh 한 파일"
    - plan: "07-12"
      statement: "grep·awk 오류를 「못 찾음」으로 읽지 않는다"
      llm_verdict: "지켜짐 (코드 읽음)"
      evidence: "9번의 grep마다 `pp_rc -gt 1`을 실패로 셈. 다만 awk가 종료 줄을 못 찾는 경우는 종료 코드 0이라 이 규칙으로 잡히지 않음 (07-REVIEW WR-01, 경고)"
    - plan: "07-13"
      statement: ".claude/CLAUDE.md 생성·도구 관리 구간을 손으로 고치지 않는다"
      llm_verdict: "확인 불가 (기록만 있음)"
      evidence: "생성 구간이 원본(CONVENTIONS 등)과 같은 낱말을 가짐(보관 규칙 3곳). UAT 7: generate-claude-md 재실행 차이 0을 다시 확인함"
    - plan: "07-13"
      statement: "문서에 지원 주소·사업자 값을 적지 않는다"
      llm_verdict: "지켜짐"
      evidence: "CLAUDE.md 두 사본·README·PROJECT·codebase 문서에 support_email·representative·biz_reg_no·address 값 0"
    - plan: "07-14"
      statement: "승인 안 된 SHA를 푸시하거나 승인을 두 번 쓰지 않는다"
      llm_verdict: "지켜짐 (비권위)"
      evidence: "P3_APPROVED = P3_CAND = 7fa681e80df4 = origin/main. 뒤 기록 커밋은 원격에 없음"
    - plan: "07-14"
      statement: "실기기 화면 낭독기 확인을 Playwright 결과로 대신했다고 적지 않는다"
      llm_verdict: "지켜짐"
      evidence: "07-14 SUMMARY coverage D5 verification: [] human_judgment: true, 「열린 항목」에 실기기 UAT 열림"
---

# Phase 7: 개인정보처리방침 재작성 (Privacy Policy Rewrite) Verification Report

**Phase Goal:** 사용자와 심사자가 처리방침 하나로 러닝펜슬이 어떤 개인정보를 어디서 받아 무엇에 쓰고, 누구에게 맡기고, 언제 지우는지, 그리고 권리를 어떻게 행사하는지 확인할 수 있으며, 그 내용이 앱의 실제 동작(데이터 목록)과 일치한다
**Verified:** 2026-11-30T06:51:07Z
**Status:** human_needed
**Re-verification:** Yes. 사람 확인(07-UAT.md, 7/7 pass)과 override를 반영해 다시 검증했다. 이전 보고서(2026-11-30T03:59:38Z, human_needed, 39/59)는 덮는 파일 `.planning/baseline/DATA-INVENTORY.md`가 a722fbf에서 바뀌어 stale이 됐다. 이전 frontmatter에 `gaps:`가 없어 절차상 초기 모드로 must-have를 다시 세웠다.

## 요약

이전 보고서 뒤 바뀐 것은 `.planning/` 문서 넷뿐이다(07-UAT.md 신설·완료, COVERAGE.md 한 줄, DATA-INVENTORY.md 「확인할 것」 GA 두 행, 이전 VERIFICATION.md의 `overrides:`). `git diff 02b023b HEAD -- . ':(exclude).planning'`의 결과는 비어 있다. 라이브 SHA `7fa681e80df4` 뒤 사이트 파일 변경도 0이다.

검증자가 이번 실행에서 다시 한 것은 아래와 같다.

- HEAD를 운영과 같은 production·`--safe` 빌드로 만들었다. 라이브 다섯 URL을 GET하니 모두 200이었고, 제목이 기대와 같았으며, 빌드 출력과 바이트가 같았다.
- 처리방침 출력 구조를 셌다. 앵커 17개, 목차 16줄(= h2 글), figure 5개(모두 `tabindex="0"`·`aria-label`), 본문 class·style 0, 검색 제외·임시 표시·U10 낱말 0, 본문 mailto 3, 두 책임자 줄이 있다.
- 가짜 값 변형 빌드 여섯 가지(full·nophone·noemail·norep·notrade·escape)로 render-if-present와 이스케이프를 다시 시험했다.
- `scripts/check-site.sh`를 HEAD에 돌려 통과를 받았다. 기준 커밋 `256fa25e26d5`에 돌리면 6건으로 거부된다.
- 계획별 `verify.artifacts`·`verify.key-links`를 돌렸다. `^` 표식 7건과 `DRAFT0_OBJ=`는 도구가 실패로 내지만 줄 단위 grep으로는 각 1줄이 있다.
- decision coverage는 37/37이다.
- 앱 저장소를 읽기 전용으로 다시 봤다. HEAD `36e15dab`는 origin/main보다 85커밋 앞서 있다. `feedback` 규칙(firestore.rules:365)이 있고 원격에는 없다. `APP_WORK_HEAD`는 HEAD의 조상이다.
- 02b023b..HEAD에서 추가된 `.planning` 줄과 커밋 메시지에 사실값(다섯 키)이 있는지 찾았다. 하나도 없다.

07-UAT.md를 반영한 결과는 다음과 같다.

- SC1은 frontmatter override로 `PASSED (override)`다.
- 기록으로만 뒷받침되던 계획 truth 18건은 사람 확인(UAT 6)으로 셈한다.
- 판단 단계 금지 사항 38건은 모두 사람이 resolved로 받아들였다(UAT 7).

FAILED는 없다. 상태가 `human_needed`인 이유는 두 가지다.

1. 07-10·07-14 PLAN의 `<human-check>`(실기기 VoiceOver)는 규칙상 거둬 들여야 하는 사람 확인 항목이다. 07-UAT 테스트 1에는 `result: pass`가 적혀 있지만, 그 note가 밝히듯 실기기 확인은 하지 않았고 사용자가 건너뛰기로 정한 것이다.
2. 단계 목표 파생 truth G1(지금 앱 동작과 일치)은 여전히 참이 아니다. 앱 HEAD에 `feedback` 처리가 있다. 07-UAT 테스트 2에 사용자 결정 (가)가 있지만 override는 없어 UNCERTAIN으로 남는다.

07-UAT.md는 `status: complete`, 7/7 pass이고 막힌 행이 없다. 검증자가 `phase uat-passed 7 --uat-only`를 돌리니 `"passed": true`, `blockers: []`, 7행 모두 `passing: true`였다. 그래서 다음 `/gsd-verify-work 7`의 UAT 정규화가 이 보고서를 `passed`로 바꾼다. 이 보고서의 human_verification 두 항목은 07-UAT 테스트 1·2와 글자가 같아, execute-phase의 UAT 병합 단계가 07-UAT.md에 새 행을 더하지 않는다. 그 전에 사람이 아래 「Human Verification Required」의 두 가지(테스트 1이 건너뛰기라는 점, G1 override)를 알고 넘어가야 한다.

## Goal Achievement

### Observable Truths — 로드맵 성공 기준 (계약)

| # | Truth | Status | Evidence |
|---|---|---|---|
| SC1 | 처리 항목(로그인 제공자별 수신 항목, 기록 중 GPS 궤적, 코스·기록·뱃지, 프로필 사진, 푸시 토큰, 분석·크래시 정보)과 목적·보유 기간·파기 절차가 데이터 목록과 항목 단위로 일치하고, 굿즈·배송지·포인트는 없다 | PASSED (override) | Override: 「둘러보기 계정·Auth 사용자 에이전트·라우터 접속 기록 보유 기간은 데이터 목록이 미확인으로 적어 처리방침이 쓸 수 없음. … UAT 2의 개정 단계로 넘김」, Woody Moon이 2026-11-30T06:34:34Z에 받아들임. override의 낱말이 SC1 문장에 모두 들어 있다(토큰 겹침 100%). 열거된 여섯 범주는 #items 14행·#providers 6행·#retention 14행에 모두 있다(이번 출력에서 세 표의 행 수를 다시 셈. 행별 글자 대조는 이전 검증 기록이고 해당 부분은 바뀌지 않음). 출력의 U10 낱말은 0이다. 이번 UAT 3에서 바뀐 것은 다음과 같다. ⑥ 「최대 14개월」의 전제(표준 속성, BigQuery 링크 없음)가 dev 속성에서 확인됐고, 데이터 목록 「확인할 것」 두 행이 「확인함」이 됐다(a722fbf). 처리방침 #retention의 Analytics 행 「최대 14개월. 회원탈퇴 뒤에도 이 기간 동안 남습니다.」는 데이터 목록 구간 G·H의 「최대 14개월」과 같다. 재설정 켜짐에 맞춘 문장 정밀화는 UAT 3에서 8.1로 넘겼다. ④⑤는 그대로 두기로 했다. 공백 ①②③은 override가 덮는다 |
| SC2 | 처리 위탁 표에 수탁자와 업무가 있고 로그인 제공자는 수탁자가 아니며, 국외 이전이 근거와 다섯 사항을 채운다 | ✓ VERIFIED | 이번 출력: #processors 표 데이터 행 2(Google (Firebase·Google Cloud), 네이버클라우드)이고 카카오·네이버(클라우드 아님)·Apple·Facebook·LINE 낱말 0. #transfer에는 「제28조의8제1항제3호」가 1이고, 머리 칸은 구분·이전되는 개인정보 항목·국가·시기와 방법·이전받는 자(명칭·연락처)·이용 목적과 보유 기간이다. h3 「이전을 거부…」가 1이다. 국가 14개와 Google 데이터센터 페이지의 대조는 이전 검증 기록이고, 파일은 그 뒤 바뀌지 않았다 |
| SC3 | 로그인 제공자별 수신 항목 표(제공자, 받는 항목, 필수/선택, 용도)가 있다 | ✓ VERIFIED | 이번 출력: #providers 표 데이터 행 6(카카오·네이버·Google·Apple·Facebook·LINE). 데이터 목록 구간 B와 글자 대조는 이전 검증 기록이다(두 파일 모두 해당 부분 변경 없음. a722fbf는 「확인할 것」 표 두 행만 바꿈) |
| SC4 | 권리 행사·삭제 요청 방법, 보호책임자와 연락처, 자동 수집 장치와 거부, 만 14세 미만 정책, 안전성 확보 조치를 찾는다 | ✓ VERIFIED | 이번 출력: #rights 「회원탈퇴」 2·mailto 1, #officer 「개인정보 보호책임자: 」 줄 1(값은 `representative`), #auto-collection 「분석 · 오류 정보 보내기」 1, #children 「14세」 2, #security `li` 13 |
| SC5 | 시행일과 변경 이력이 있고, 이전 버전을 고정 URL에 남기는 방식이 `CLAUDE.md`에 있다 | ✓ VERIFIED | 이번 출력: 「최종 업데이트: 2026년 11월 30일」, 「2026년 11월 30일부터 시행」, 연혁 「2026년 11월 30일 제정·시행」. 두 CLAUDE.md에 `/<문서 경로>/<시행일 YYYY-MM-DD>/` 보관 규칙이 있다(이번 실행 컨텍스트에서 읽음). 규칙 범위를 처리방침·약관으로 좁히는 일(UAT 5)은 아직 하지 않았다. 아래 Warning 참고 |
| SC6 | 사업자 정보·보호책임자 연락처를 `_data/company.yml`에서 읽고 본문에 값이 없다. 전화번호가 있으면 나타나고 비면 줄이 없다 | ✓ VERIFIED | 이번 실행에서 시험함. 원본 `privacy-policy/index.html`의 일곱 키 값 글자 수는 모두 0이고 `site.data.company` 참조는 16이다. 변형 빌드 결과: full은 「전화: 」 2(#officer·#location), nophone은 0, noemail은 본문 mailto 0, norep은 두 책임자 줄 0(전화 줄도 0, #rights mailto 1만 남음), notrade는 「(이하 "회사")」 0, escape는 날 `<b>` 0에 `&lt;b&gt;` 5줄 |

### Observable Truths — 단계 목표 파생 (Goal-backward)

| # | Truth | Status | Evidence |
|---|---|---|---|
| G1 | 처리방침 내용이 지금 앱의 실제 동작과 일치한다 | ? UNCERTAIN | 기준 앱 커밋 `f2c86631`(데이터 목록 기준)과는 일치한다. 이번에 다시 보니 앱 HEAD는 `36e15dab`(2026-11-30 12:24 KST)이고 origin/main보다 85커밋 앞서 있다. `firestore.rules:365 match /feedback/{feedbackId}`가 있지만 `693f36ac`는 origin/main에 없다. 07-UAT 테스트 2에서 사용자는 (가)를 골랐다. 앱 Phase 8 코드가 굳은 뒤 데이터 목록을 재기준하고, Phase 8 뒤에 끼워 넣는 단계(예: 8.1)에서 처리방침 첫 개정을 해 지인 배포 전에 라이브로 올린다는 결정이다. 그러나 (1) override가 없고, (2) ROADMAP에 그 단계가 아직 없으며(`roadmap.analyze`에 Phase 1~10만 있고, Phase 8~10 성공 기준에 처리방침 개정이 없음), (3) STATE Pending Todos가 「None yet」이다. 그래서 VERIFIED로 올리지 않는다. 아래 override 제안 참고 |

### Observable Truths — 계획 must_haves (52건)

이번 실행 근거 표기: **[재]**는 이번에 다시 관찰한 것이다. **[불변]**은 근거 파일이 02b023b 뒤 바뀌지 않아 이전 검증의 직접 관찰을 그대로 쓰는 것이다. **[사람]**은 07-UAT 테스트 6에서 사용자가 기록과 기억이 같다고 확인한 것이다.

| Plan | # | Truth (요지) | Status | Evidence |
|---|---|---|---|---|
| 07-01 | 1 | EVIDENCE 머리 규칙, `BASE_SHA`·`BASE_LIVE`, 두 커밋의 `.planning` 밖 트리 같음 | ✓ VERIFIED | [재] `^BASE_SHA=[0-9a-f]{12}$` 1줄. [불변] `.planning` 밖 차이 0 |
| 07-01 | 2 | 기준 처리방침 출력: 검색 제외·임시 표시·U10, mailto 0 등 | ✓ VERIFIED | [재] check-site를 기준 커밋에 돌리니 6건으로 거부(U10 13곳, mailto, 보호책임자, 위치정보관리책임자, noindex, 임시 표시) |
| 07-01 | 3 | 앱 읽기만 함, `APP_BASE`·`appcheck7` 기록 | ✓ VERIFIED (사람 확인) | [사람] UAT 6. `APP_BASE=86f88157b3dc` 표식 있음 |
| 07-01 | 4 | `representative`·`biz_reg_no`·`address` 값이 `.planning`·메시지에 0 | ✓ VERIFIED | [재] 02b023b..HEAD 추가 줄·메시지 0. [불변] 기준 이후 0 |
| 07-01 | 5 | Playwright는 Phase 6 사본 복사 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 (`PW_SOURCE=copy-p6`, `PW_VERSION=1.59.1`). UAT 7 재확인: package.json·lockfile 0 |
| 07-01 | 6 | p7 도구 기준 FAIL·양성 PASS·음성 FAIL | ✓ VERIFIED (사람 확인) | [사람] UAT 6, 스크래치 실행은 기록·결과물 기준 |
| 07-02 | 1 | ROADMAP External gates D-28 ①~⑩, 첫 문서 커밋 | ✓ VERIFIED | [불변] `8f86a5d` = ROADMAP.md 한 파일 |
| 07-02 | 2 | External Gates 표 U3·U5·U7·앱 작업 묶음·P1 | ✓ VERIFIED | [재] `verify.artifacts` 07-02 3/3 |
| 07-02 | 3 | 결정 목록·작업 12 추가 항목 | ✓ VERIFIED | [재] 같은 결과, key-link 1/1 |
| 07-03 | 1 | 구간 B Google·Apple·Facebook 회원번호 | ✓ VERIFIED | [불변] 구간 B 세 행 「회원번호」. [재] 07-03 artifacts 1/1·links 1/1 |
| 07-03 | 2 | 코스 공개 범위 | ✓ VERIFIED | [불변] |
| 07-03 | 3 | 14세 확인·prod 리전 전제·위치정보관리책임자·제3자 제공 없음 | ✓ VERIFIED | [불변] |
| 07-03 | 4 | Analytics 자동 수집·Auth 사용자 에이전트 | ✓ VERIFIED | [재] DATA-INVENTORY:282 Analytics 행 ① 자동 수집 이벤트 목록 |
| 07-03 | 5 | 구간 I 기술적 조치, 해시는 「변환한 값」 | ✓ VERIFIED | [불변] |
| 07-04 | 1 | 스크래치 원고 17조항·게이트 표식 | ✓ VERIFIED (사람 확인) | [사람] UAT 6. [재] 게시본 앵커 17 |
| 07-04 | 2 | 원고 시험 객체 check-site·p7 도구 통과 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 |
| 07-04 | 3 | 책임자·이메일·소개 문단을 `site.data.company`로, 원본 값 0 | ✓ VERIFIED | [재] SC6 |
| 07-04 | 4 | 국외 이전 국가(조회일)·구제기관 세 곳 | ✓ VERIFIED | [불변] 국가 14개·조회일, 구제기관 1833-6972·118·182 |
| 07-05 | 1 | 게이트 열 가지 요청서 | ✓ VERIFIED | [재] 07-05 artifacts 1/1 |
| 07-05 | 2 | 앱 작업 항목별 확인 사실, `appcheck7` | ✓ VERIFIED | [불변] |
| 07-05 | 3 | 제공자 필수/선택·이전받는 자·Analytics 설정이 사용자 답 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 (`CONSOLE_ANSWERS=reported`). Analytics 보관 설정은 UAT 3에서 dev 속성 값으로 다시 확인됨 |
| 07-05 | 4 | 네이버클라우드 칸 사용자 답 또는 지시 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 (`NCP_ANSWERS=user-directed`, 줄 grep 1) |
| 07-06 | 1 | 답이 목록에 먼저 들어간 뒤 원고 표식 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 (`INV_D_SHA=1e6930c0d6eb`, 줄 grep 1) |
| 07-06 | 2 | 처리 근거·법적 구분을 사용자가 정함 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 |
| 07-06 | 3 | 관리적 조치 여덟 물음·물리적 물음 답 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 |
| 07-07 | 1 | 「한다」 답만 구간 I에, 원고 표식 채움 | ✓ VERIFIED | [재] 게시본 #security `li` 13 (관리적·물리적 5 + 기술적 8) |
| 07-07 | 2 | 사용자가 D-07 앱 작업을 마치고 커밋 해시를 넘김 | ✓ VERIFIED (사람 확인) | [사람] UAT 6. [재] `APP_WORK_HEAD=f2c86631410f`이 앱 HEAD의 조상 |
| 07-07 | 3 | 동의 근거·제3자 제공은 목록에 있는 처리만 | ✓ VERIFIED | [불변] |
| 07-08 | 1 | D-07 ①~⑤ 사실이 `APP_WORK_HEAD` 코드에서 참 | ✓ VERIFIED | [불변] 앱 커밋은 바뀌지 않는 객체 |
| 07-08 | 2 | 데이터 목록 재기준, N1·N4·N5 「앱 반영됨」 | ✓ VERIFIED | [불변] (a722fbf는 「확인할 것」 GA 두 행만 바꿈) |
| 07-08 | 3 | 광고 식별자·연령·성별 처리 | ✓ VERIFIED | [불변] |
| 07-08 | 4 | 메뉴 경로가 ARB 글자 그대로, 게이트 표식 0 | ✓ VERIFIED | [재] 출력에 「분석 · 오류 정보 보내기」 1, `^APP_MENU_ANALYTICS=` 1줄 |
| 07-09 | 1 | 승인 후보가 check-site·p7-check·두 엔진 화면 통과 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 |
| 07-09 | 2 | 두 방향 대조표(짝 없는 행 0), 사용자 승인 | ✓ VERIFIED (사람 확인) | [사람] UAT 6. 둘러보기 계정 보유 기간 공백은 SC1 override가 덮음 |
| 07-09 | 3 | 가짜 값 변형 여섯 | ✓ VERIFIED | [재] SC6 변형 여섯 |
| 07-09 | 4 | 앵커 17개·초안임을 알고 approve, 승인 blob = 후보에서 날짜만 다름 | ✓ VERIFIED (사람 확인) | [사람] UAT 6 (`DRAFT_APPROVED`, 줄 grep 1). [불변] blob 4줄 차이 |
| 07-10 | 1 | 게시 직전 재조회, 시행일 = 푸시한 날 | ✓ VERIFIED | [재] 출력 날짜 세 곳이 2026년 11월 30일 |
| 07-10 | 2 | 재작성 커밋은 한 파일 | ✓ VERIFIED | [불변] `54e3bc9` 1파일. [재] key-links 2/2 |
| 07-10 | 3 | 후보가 check-site·p7-check final·화면·누출·훅 통과 | ✓ VERIFIED (사람 확인) | [사람] UAT 6. [재] check-site 통과 |
| 07-10 | 4 | 승인한 SHA만 푸시, 라이브 200·제목·바이트, 앵커 17 | ✓ VERIFIED (사람 확인) | [재] 라이브 5/5 200·제목·바이트 같음, origin/main = 7fa681e. 승인 행위는 [사람] UAT 6 |
| 07-11 | 1 | 「공개하지 않은 코스」만, 회원번호 | ✓ VERIFIED | [불변]. [재] 07-11 key-link 1/1 |
| 07-11 | 2 | 한 파일 내용 커밋, updated = 푸시한 날, 앵커 8 | ✓ VERIFIED | [불변] `e95432b` 1파일 |
| 07-11 | 3 | 승인한 SHA만 푸시, 라이브 확인 | ✓ VERIFIED (사람 확인) | [재] 라이브 `/data-deletion/` 바이트 같음. 승인은 [사람] UAT 6 |
| 07-12 | 1 | 6번이 처리방침도 봄, 9번 신설 | ✓ VERIFIED | [재] 기준 커밋 거부 메시지에 처리방침 U10·9번 항목 |
| 07-12 | 2 | main 통과, 음성 거부 | ✓ VERIFIED | [재] HEAD 통과, 기준 거부. 변형 noemail·norep은 9번 판정 대상 |
| 07-12 | 3 | 별도 build 커밋, 훅 경로 | ✓ VERIFIED | [불변] `28520f6` 1파일. [재] key-link 1/1 |
| 07-13 | 1 | 두 CLAUDE.md 방침 구간 같음, 보관 규칙 | ✓ VERIFIED | [재] 두 파일의 「## 이번 마일스톤 방침」 구간 diff = `.claude/CLAUDE.md` 쪽 GSD 경계 표식 줄(`<!-- GSD:project-start … -->`)과 빈 줄뿐. artifacts 2/2 |
| 07-13 | 2 | 원본 맵이 현재 모습·보관 규칙, 생성 구간 재생성 | ✓ VERIFIED | [재] key-link 1/1. UAT 7: generate-claude-md 재실행 차이 0 |
| 07-13 | 3 | PROJECT·README Phase 7, 옛 문장·값 없음 | ✓ VERIFIED | [불변] |
| 07-14 | 1 | 마지막 후보 출력 = 라이브 | ✓ VERIFIED | [재] 라이브 = HEAD 빌드(사이트 파일이 7fa681e와 같음) |
| 07-14 | 2 | 승인한 SHA 하나만 푸시, 앵커 열림 | ✓ VERIFIED (사람 확인) | [재] origin/main = 7fa681e. 승인·두 엔진 앵커는 [사람] UAT 6 |
| 07-14 | 3 | 성공 기준 1~6 재판정 OK, 실기기 확인은 넘김 | ✓ VERIFIED | [재] `^PHASE7_SC=OK$` 1줄, 위 SC 표. 실기기 확인은 human 1 |

**Score:** 58/59 truths verified (검증자 직접 39 = SC 5 + 계획 34, 사람 확인 18, override 1). PRESENT_BEHAVIOR_UNVERIFIED 0, FAILED 0, UNCERTAIN 1 (G1)

### Required Artifacts

| Artifact | Expected | Status | Details |
|---|---|---|---|
| `privacy-policy/index.html` | 재작성한 처리방침 | ✓ VERIFIED | [재] 앵커 17, figure 5/5 속성, 본문 class·style 0, 출력 = 라이브 |
| `data-deletion/index.html` | 보정한 삭제 안내 | ✓ VERIFIED | [재] 07-11 artifacts 1/1, 라이브 바이트 같음 |
| `scripts/check-site.sh` | 9번 처리방침 본문 점검 | ✓ VERIFIED | [재] HEAD 통과, 기준 거부 |
| `.planning/baseline/DATA-INVENTORY.md` | 구간 I, 재기준, D-28 ② | ✓ VERIFIED | [재] 07-03·05·06·07·08 artifacts 통과 |
| `.planning/ROADMAP.md`·`DECISIONS.md`·`USER-TASKS.md` | D-28 게이트·결정 상태·작업 12 | ✓ VERIFIED | [재] 07-02 3/3 |
| `CLAUDE.md`, `.planning/codebase/CONVENTIONS.md` | `/privacy-policy/<시행일>/` | ✓ VERIFIED | [재] 07-13 2/2 |
| `07-EVIDENCE.md` | 판정 기록 | ✓ VERIFIED | [재] 07-01 artifacts 1/1. 07-04·07-09·07-14는 산출물 선언 없음(exit 66, 해당 없음) |

### Key Link Verification

| From | To | Via | Status | Details |
|---|---|---|---|---|
| `privacy-policy/index.html` | `_data/company.yml` | `site.data.company.*` + `.size > 0` + `escape` | ✓ WIRED | [재] 변형 빌드 여섯 |
| `privacy-policy/index.html` | `data-deletion/index.html` | `/data-deletion/#request`·`#location` | ✓ WIRED | [재] 07-10 2/2 |
| `data-deletion/index.html` | DATA-INVENTORY | 구간 B 회원번호·G 공개하지 않은 코스 | ✓ WIRED | [재] 07-11 1/1 |
| `.githooks/pre-push` | `scripts/check-site.sh` | `check-site.sh "$local_sha"` | ✓ WIRED | [재] 07-12 1/1 |
| CONVENTIONS.md | `.claude/CLAUDE.md` | generate-claude-md | ✓ WIRED | [재] 07-13 1/1 |
| DATA-INVENTORY | ROADMAP·처리방침 | 구간 I, Phase 7 앱 작업 묶음 | ✓ WIRED | [재] 07-02·07-03 1/1 |
| 07-EVIDENCE 표식 8건 (`^BASE_SHA=`, `DRAFT0_OBJ=`, `^NCP_ANSWERS=`, `^INV_D_SHA=`, `^APP_WORK_HEAD=`, `^APP_MENU_ANALYTICS=`, `^DRAFT_APPROVED=`, `^PHASE7_SC=OK$`) | 각 대상 | 표식 줄 | ✓ WIRED | [재] `verify.key-links`는 07-01·04·05·06·07·08·09·14에서 「Pattern not found in source or target」을 낸다(exit 1). 패턴을 링크 양끝 파일에서 찾는 도구 동작 때문이고 이전 검증과 같다. `07-EVIDENCE.md`를 줄 단위 grep -E로 보니 각 패턴이 1줄씩 있다 |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|---|---|---|---|---|
| 소개 문단 | `trade_name` | `_data/company.yml` | [재] 변형 notrade에서 「(이하 "회사")」 0, 나머지에서 1 | ✓ FLOWING |
| #officer·#location 책임자 | `representative` | `_data/company.yml` | [재] 실제 값 빌드에서 두 줄 각 1, norep에서 0 | ✓ FLOWING |
| #officer·#location·#rights 연락처 | `support_email` | `_data/company.yml` | [재] 실제 값 빌드 본문 mailto 3, noemail 0 | ✓ FLOWING |
| 책임자 전화 | `phone` | `_data/company.yml` (빈 값) | [재] 실제 값 빌드에서는 줄 없음, full에서 2 | ✓ FLOWING (render-if-present) |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|---|---|---|---|
| 푸시 전 점검 (HEAD) | `bash scripts/check-site.sh HEAD` | `check-site: 통과 (커밋 f41cb9b6d6fa, jekyll 3.10.0)` | ✓ PASS |
| 기준 커밋 거부 | `bash scripts/check-site.sh 256fa25e26d5` | `실패 — 6건` | ✓ PASS |
| 라이브 = HEAD 빌드 | 스크래치 production·`--safe` 빌드 + 다섯 URL `curl` + `cmp` | 5/5 200, 기대 제목, 바이트 같음 | ✓ PASS |
| 처리방침 구조 | 빌드 출력 셈 | ids 17, 목차 16 = h2, figure 5/5, noindex·임시·U10 0, 위탁 표 제공자 0 | ✓ PASS |
| render-if-present·escape | 변형 빌드 여섯 (스크래치 사본의 `_data`만 가짜 값) | SC6 표와 같음 | ✓ PASS |
| 앱 drift (읽기 전용) | `git -C <앱> rev-parse/merge-base/grep` | HEAD 36e15dab, origin/main보다 85 앞섬, feedback 규칙 있음(원격 없음) | ✓ PASS (drift는 G1·human 2) |
| 실기기 VoiceOver·스크롤 그림자 | — | 실기기 필요. 07-UAT 1은 건너뛰기(waiver) | ? SKIP → human 1 |

### Probe Execution

Step 7c는 해당 없다. `scripts/*/tests/probe-*.sh`가 없고 계획에 선언된 probe도 없다. 실행자의 p7-check·p7-privacy는 저장소 밖 스크래치 도구라 다시 돌리지 않았다. 같은 판정은 위 spot-check로 따로 했다.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|---|---|---|---|---|
| PRIV-01 | 07-03·04·08·09·10·11·12·14 | 데이터 목록과 같은 처리 항목, 굿즈·배송지·포인트 없음 | ✓ SATISFIED | 여섯 범주가 모두 있고 U10 낱말은 0이다 |
| PRIV-02 | 07-03·04·06·07·10 | 목적·보유 기간·파기, 법정 보존 근거 | ✓ SATISFIED (override) | #purpose, #retention 14행, #destruction, 확인자료 6개월. 보유 기간 공백 세 건은 SC1 override가 덮는다(8.1로 넘김) |
| PRIV-03 | 07-02·05·06·10·14 | 수탁자와 업무, 제공자는 수탁자 아님 | ✓ SATISFIED | SC2 |
| PRIV-04 | 07-04·05·06·10·14 | 국외 이전 근거와 다섯 사항 | ✓ SATISFIED | SC2 |
| PRIV-05 | 07-03·06·07·10 | 안전성 확보 조치 | ✓ SATISFIED | #security 13줄 |
| PRIV-06 | 07-04·09·10 | 권리 행사·회원탈퇴·지원 이메일 | ✓ SATISFIED | SC4 |
| PRIV-07 | 07-01·02·06·09·10·12 | 보호책임자와 연락처 | ✓ SATISFIED | SC4·SC6, 9번 점검 |
| PRIV-08 | 07-07·08·10 | 자동 수집 장치와 거부 | ✓ SATISFIED | SC4 |
| PRIV-09 | 07-02·03·04·10 | 만 14세 미만 정책 | ✓ SATISFIED | SC4 |
| PRIV-10 | 07-05·09·10·11·14 | 제공자별 수신 항목 표 | ✓ SATISFIED (화면 낭독기 확인은 human 1) | SC3 |
| PRIV-11 | 07-04·10·13·14 | 시행일·변경 이력·이전 버전 보관 | ✓ SATISFIED | SC5. 보관본 폴더는 첫 개정 때 생긴다(D-18) |
| BIZ-06 | 07-01·04·09·10·12·14 | `_data`에서 읽음, 전화 render-if-present | ✓ SATISFIED | SC6 |

REQUIREMENTS.md에서 Phase 7에 매핑된 ID는 위 12개다(추적표 180·194~204행, 모두 Complete). 12개 모두 계획 frontmatter `requirements:`에 있다. 고아 요구사항은 없다.

### Decision Coverage

`check.decision-coverage-verify`: 37/37 honored, not_honored 없음. 상태에는 영향이 없다.

### Test Quality Audit

자동 테스트 파일이 없는 정적 사이트다. 요구사항을 지키는 장치는 `scripts/check-site.sh`(pre-push 훅)다. 9번은 기준 커밋을 거부하고 HEAD를 통과시키므로 순환 테스트가 아니다. 남은 약점은 07-REVIEW의 WR-01~03·WR-05이고 모두 경고다(본문 추출 fail-open, 조항 위치를 보지 않음, 앵커 17개 미점검, `trade_name` 빈 값 통과).

| Test File | Linked Req | Active | Skipped | Circular | Assertion Level | Verdict |
|---|---|---|---|---|---|---|
| `scripts/check-site.sh` 6·9번 | PRIV-01·07, BIZ-06, U14 | 예 | 0 | 아님 | Value(문구·속성 존재) | 충분 (경고 4) |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|---|---|---|---|---|
| `scripts/check-site.sh` | 46 | `XXXXXX` | ℹ️ Info | `mktemp` 템플릿 문자열이다. 부채 표식이 아니다 |
| `.planning/ROADMAP.md` | 416, 431, 447, 506-508, 515, 525 | `TBD` | ℹ️ Info | 계획 전 단계의 GSD 틀 낱말이다. 기준 커밋부터 있던 줄이고 이 단계에서 더한 줄은 0이다 |
| `privacy-policy/index.html` | #officer | `representative`가 비면 #officer에 h2만 남음 (WR-04) | ⚠️ Warning | 지금 값이 채워져 있어 라이브 영향은 없다. 9번이 빈 값을 막는다 |
| `privacy-policy/index.html` | 소개 문단 | `trade_name`이 비면 「회사」 정의가 사라짐 (WR-05) | ⚠️ Warning | [불변] 이전 검증에서 9번 판정 식을 변형 notrade에 적용해 통과를 봄. 이번 실행은 notrade 출력에 「(이하 "회사")」 0만 다시 봄 |
| `privacy-policy/index.html` / `data-deletion/index.html` | #providers / #line | LINE 이메일 표기가 어긋남 (WR-06) | ⚠️ Warning | UAT 4 결정: 삭제 안내 #line은 Phase 8 전에 내용 커밋으로, 처리방침 칸은 8.1에서 고친다. 아직 하지 않았고 추적되지도 않는다 |
| `CLAUDE.md`·`.claude/CLAUDE.md`·`CONVENTIONS.md` | 보관 규칙 | 규칙 범위 (WR-07) | ⚠️ Warning | UAT 5 결정: 범위를 처리방침·약관(과 영문판)으로 좁히는 문서 커밋을 Phase 8 전에 먼저 낸다. 아직 하지 않았고 추적되지도 않는다 |
| `.planning/baseline/DATA-INVENTORY.md` | 290, 320, 349, 358 | 「설정 미확인」이 남음 | ℹ️ Info | 421·428행은 a722fbf에서 「확인함」(dev 속성)이 됐지만, 본문 행 넷은 아직 「(설정 미확인)」이라 데이터 목록 안에서 어긋난다. 처리방침 문장(「최대 14개월」)과는 맞는다. 8.1 재기준 때 함께 고칠 것 |
| ROADMAP Phase 8 SC3 | — | 「처리방침에서 위치약관으로 링크된다」 | ℹ️ Info | Phase 8이 처리방침 출력을 바꾸게 되므로 현행본 보관 규칙(첫 개정)과 UAT 2의 8.1 개정 계획이 겹친다. 순서를 정할 때 볼 것 |

이 단계가 바꾼 파일 전부(`git diff --name-only 256fa25e26d5 HEAD`)를 TBD·FIXME·XXX로 훑었다. 걸린 것은 위 Info 두 건과, 이전 검증 보고서가 그 두 건을 설명한 문장뿐이다. 부채 표식 게이트에 걸리는 것은 없다.

### Human Verification Required

07-UAT.md(`status: complete`, 7/7 pass)에 아래 두 항목의 사람 답이 이미 있다. 남은 일은 사람이 두 가지를 알고 넘어가는 것이다. 테스트 1은 건너뛰기였다는 점, 그리고 G1을 override로 받아들일지다. 그 뒤 `/gsd-verify-work 7`의 UAT 정규화가 상태를 `passed`로 바꿀 수 있다.

### 1. 실기기 iOS Safari + VoiceOver 표 확인

**Test:** 라이브 `/privacy-policy/`의 #processors·#transfer·#providers 표를 VoiceOver로 읽는다. 각 figure에 닿는지, 6열 국외 이전 표를 가로로 밀 수 있는지 본다.
**Expected:** 표가 표로 읽히고 figure 이름이 들린다. 넓은 표는 figure 안에서만 밀리고 가장자리 그림자가 보인다.
**Why human:** 화면 낭독기 음성과 실기기 그림자는 자동 검사로 대신할 수 없다(Phase 3 UAT, 07-10·07-14 `<human-check>`).
**UAT 기록:** 테스트 1 `result: pass`. note는 「voiceOver는 그냥 pass 하자」이고 실기기 확인 기록은 없다. 관찰된 결과가 아니라 사용자의 건너뛰기다. 검증자가 확인한 것은 figure 5개의 `tabindex="0"`·`aria-label`까지다(이번 출력에서 다시 셈). Phase 3부터 넘어온 확인이 한 번도 실기기로 이뤄지지 않은 채 닫힌다.

### 2. 앱 HEAD의 「의견 보내기」 처리 (G1)

**Test:** 현재 앱 HEAD의 Firestore `feedback` 처리를 처리방침에 넣을지, 언제 넣을지 정한다.
**Expected:** (가)·(나)·(다) 가운데 하나와 담당 단계.
**Why human:** 단계 기준(데이터 목록 @ f2c86631)과는 일치하지만 지금 앱 동작과는 어긋난다.
**UAT 기록:** 테스트 2 `decision: 가`. 앱 Phase 8 코드가 굳은 뒤 재기준하고, Phase 8 뒤에 끼워 넣는 단계(예: 8.1)에서 처리방침 첫 개정을 해 지인 배포 전에 라이브로 올린다. 그 단계는 아직 ROADMAP에 없다. G1을 닫으려면 아래 override를 더한다.

### Override 제안 (G1)

**This looks intentional.** 단계 목표의 괄호가 기준을 데이터 목록으로 정한다. 어긋나는 처리는 아직 원격·배포에 없는 앱 커밋에 있다. 사용자가 개정 경로를 정했다(UAT 2). 받아들이려면 frontmatter `overrides:`에 다음을 더한다.

```yaml
  - must_have: "처리방침 내용이 지금 앱의 실제 동작과 일치한다"
    reason: "기준은 데이터 목록(APP_WORK_HEAD=f2c86631)이고 처리방침은 그와 일치함. 앱 HEAD의 feedback 처리는 아직 원격에 없는 앱 Phase 8 커밋이며, UAT 2 결정 (가)대로 앱 지인 배포 전 Phase 8 뒤 끼워 넣는 단계에서 재기준·처리방침 개정"
    accepted_by: "{name}"
    accepted_at: "{ISO timestamp}"
```

override를 받아들이기 전에 그 단계를 ROADMAP에 넣는 것을 권한다(`/gsd-phase` insert). 지금은 07-UAT.md 한 곳에만 있다.

### Gaps Summary

FAILED truth는 없다. 처리방침은 데이터 목록(기준 앱 커밋 `f2c86631`)의 처리 항목과 항목 단위로 맞는다. 보유 기간 공백 셋은 사람이 받아들였다(override). 처리방침은 라이브에서 검색 제외·임시 표시 없이 열리고, 사업자 값은 `_data` 한 곳에서 render-if-present로 나온다. 이번 실행의 변형 빌드가 이것을 행동으로 다시 보였다.

단계 목표 달성을 막는 것은 없다. 다만 사람의 결정이 저장소의 추적 장치에 아직 옮겨지지 않았다(Warning). 07-UAT.md의 결정 넷이 ROADMAP과 STATE(Pending Todos 「None yet」) 어디에도 없다.

1. **UAT 2·3:** Phase 8 뒤 처리방침 개정 단계(8.1)를 넣는다. feedback 처리, 둘러보기 계정·Auth 사용자 에이전트·라우터 접속 기록 보유 기간, Analytics 14개월 문장 정밀화, #providers LINE 이메일 칸을 다룬다. ROADMAP에 이 단계가 없다.
2. **UAT 5:** 현행본 보관 규칙의 범위를 처리방침·약관으로 좁힌다. 두 CLAUDE.md, CONVENTIONS.md, 생성 구간 재생성이 필요하다. Phase 8 전에, 아래 4보다 먼저 낸다.
3. **UAT 4:** 삭제 안내 #line을 처리방침·데이터 목록과 같은 사실로 고친다. Phase 8 전 내용 커밋이다.
4. **정리:** 데이터 목록 본문 넷의 「설정 미확인」이 남아 있다(Info).

이 넷은 Phase 7의 must-have가 아니므로 `deferred:`에도 `gaps:`에도 넣지 않았다. 뒤 단계 성공 기준이 덮지 않으니 Step 9b의 deferred 조건도 맞지 않는다. Phase 8을 시작하기 전에 추적 장치로 옮겨야 한다.

---

_Verified: 2026-11-30T06:51:07Z_
_Verifier: Claude (gsd-verifier)_
