---
phase: 07-privacy-policy-rewrite
verified: 2026-11-30T03:59:38Z
status: human_needed
score: 39/59 must-haves verified (로드맵 성공 기준 5/6, 계획 truth 34/52, 단계 목표 파생 truth 0/1, FAILED 0, UNCERTAIN 20)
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
  - "CLAUDE.md"
  - "README.md"
  - "_data/company.yml"
  - "data-deletion/index.html"
  - "privacy-policy/index.html"
  - "scripts/check-site.sh"
covered_digest: "v4:sha256:473538263dbd880979835ac3452f82be408f462b2e1cccae9d7dae66ff26e693"
behavior_unverified: 0
overrides_applied: 0
overrides:
  - must_have: "처리 항목과 목적·보유 기간·파기 절차가 데이터 목록과 항목 단위로 일치"
    reason: "둘러보기 계정·Auth 사용자 에이전트·라우터 접속 기록 보유 기간은 데이터 목록이 미확인으로 적어 처리방침이 쓸 수 없음. 07-09 승인 때 알고 받아들였고, 2026-11-30 UAT 3에서 앱 지인 배포 전 처리방침 개정 단계(Phase 8 뒤 끼워 넣는 단계, UAT 2)로 넘김"
    accepted_by: "Woody Moon"
    accepted_at: "2026-11-30T06:34:34Z"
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
  - test: "07-09 승인 때 사용자가 알고 받아들인 열린 항목들을 처리방침에 그대로 둘지 정한다: ① 둘러보기(익명) 계정의 Firebase Auth 레코드 보유 기간이 #retention에 없음 ② Firebase Authentication 사용자 에이전트를 #items·#transfer에 적었지만 #retention에 기간이 없음 ③ 경로 계산 서버 접속 기록 보존 기간 미확인 ④ dev_tools_test_event 출시 빌드 노출 미확인 ⑤ 마케팅 발송 기능 미확인(목적만 적음) ⑥ #retention 「최대 14개월」의 전제인 Analytics 속성이 360이 아니고 BigQuery 내보내기가 꺼져 있음(데이터 목록 「확인할 것」이 Phase 7을 막는 행으로 남아 있고 07-EVIDENCE에 답이 없음)"
    expected: "항목마다 사용자가 (가) 지금처럼 두고 확인 시점을 정한다(아래 override 제안 참고) 또는 (나) 처리방침 개정 대상으로 넘긴다 가운데 하나를 고른다"
    why_human: "데이터 목록이 이 값들을 「미확인」으로 적어 처리방침이 쓸 수 없는 상태다. 07-09 승인 기록은 ①을 「prod 생성 때 / Phase 10 확인」으로 넘긴다고 적지만, Phase 10 성공 기준에는 이 항목이 없어 뒤 단계로 미뤘다고 볼 근거가 없다. 법적 충분성 판단은 검증자가 할 수 없다"
  - test: "처리방침 #providers LINE 행(이메일: 지금 받지 않음)과 라이브 삭제 안내 #line 문장(「…프로필 사진, 이메일을 받습니다(제공에 동의한 경우)」)이 어긋나는 것을 어떻게 맞출지 정한다 (07-REVIEW WR-06)"
    expected: "사용자가 삭제 안내 #line을 처리방침·데이터 목록 구간 B와 같은 사실로 고치는 내용 커밋을 낼지, 그 시점(Phase 8 이전/함께)을 정한다. 처리방침 쪽 「받는 항목」 칸의 이메일 표기도 다음 개정 때 함께 볼지 정한다"
    why_human: "두 페이지 모두 라이브이고 데이터 목록 구간 B가 두 문서의 원본이라고 적는다. Phase 7 must-have 가운데 이 어긋남을 다루는 것은 없고(07-11 D-35 범위는 Google·Apple·Facebook 회원번호와 공개하지 않은 코스 낱말뿐), 고치면 라이브 삭제 안내 출력이 바뀌므로 아래 WR-07 결정과 엮인다"
  - test: "「법적 문서 개정 때 현행본 보관」 규칙(두 CLAUDE.md 작업 규칙)이 삭제 안내에도 적용되는지 정한다. 이번 단계는 라이브 삭제 안내(2026-11-27판)를 고쳐 updated를 2026-11-30으로 바꿨고 /data-deletion/2026-11-27/ 보관본은 만들지 않았다 (07-REVIEW WR-07)"
    expected: "사용자가 (가) 규칙 대상을 처리방침·약관(과 영문판)으로 좁혀 두 CLAUDE.md와 CONVENTIONS.md를 고친다 또는 (나) 2026-11-27판을 /data-deletion/2026-11-27/ 에 보관한다 가운데 하나를 고른다"
    why_human: "규칙 문장의 범위 해석은 사람의 결정이다. Phase 8 약관·Phase 9 영문판이 같은 규칙을 따르므로 그 전에 정해야 한다"
  - test: "기록으로만 뒷받침되는 계획 truth 18건(아래 표의 ? UNCERTAIN 행)을 받아들일지 정한다: 사용자 답·승인(콘솔 값 ②⑧⑨, 네이버클라우드 지시 ③⑦, 처리 근거·법적 구분 ⑤, 관리적 조치 ④, D-07 앱 작업 보고, 원고 approve, 세 번의 SHA 푸시 승인), 스크래치 도구 실행(p7-check·p7-privacy 양성·음성 대조, 원고 draft 판정, 두 엔진 × 두 폭 화면), Playwright 사본 복사, 앱 저장소 읽기만 함"
    expected: "각 결정·승인을 사용자가 직접 했고 07-EVIDENCE의 표식(CONSOLE_ANSWERS, NCP_ANSWERS=user-directed, INV_D_SHA, APP_WORK_HEAD, DRAFT_APPROVED, LIVE_PP·LIVE_DD·LIVE_P3 앞 승인 표식)과 같다"
    why_human: "과거 대화와 저장소 밖 스크래치 도구 실행은 저장소에 증거가 없다. 검증자가 확인한 것은 표식이 있음, 승인 blob과 게시 blob이 날짜 표식만 다름, 푸시된 SHA = origin/main, 이력이 선형임, 그리고 결과물(라이브 출력·데이터 목록·앱 커밋 사실)이다"
  - test: "아래 prohibitions_flagged의 판단 단계 금지 사항 38건을 항목마다 확인해 해결(resolved)로 둘지 정한다"
    expected: "항목마다 검증자의 비권위 판정과 근거를 보고 사람이 받아들이거나 되돌린다"
    why_human: "모든 금지 사항이 verification: judgment 단계다. 판단 단계 금지 사항은 사람이 항목마다 확인해야 하며 조용히 통과로 셀 수 없다"
prohibitions_flagged:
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
    evidence: "representative·biz_reg_no·address·support_email 값: 기준 이후 .planning 추가 줄 0, 커밋 메시지 0. trade_name·store_developer_name 값과 같은 글자가 든 줄은 각각 1줄·7줄 더해졌다. 두 글자 모두 기준 커밋 전부터 추적 파일에 있던 글자다 (Phase 6 override와 같은 성격)"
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
    evidence: "구간 B·C·E·H·I 행마다 앱 경로:행 또는 공식 문서·조회일, 확인 못 한 값은 「미확인」. 앱 코드 대조는 검증자가 메뉴 낱말·매니페스트 키 등 일부만 함"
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
    evidence: "#transfer 국가 14개를 모두 나열. 검증자가 Google 데이터센터 페이지를 다시 받아 운영 중(inDevelopment=false)인 나라 14개와 글자 대응 확인. 처리방침에 「등」으로 끝나는 나열 없음"
  - plan: "07-04"
    statement: "로그인 제공자를 처리 위탁 조항에 이름으로 적지 않는다"
    llm_verdict: "지켜짐"
    evidence: "#processors 표 2행(Google, 네이버클라우드), 제공자 이름 0"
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
    evidence: "「분석 · 오류 정보 보내기」(가운뎃점 앞뒤 공백 포함) 등 처리방침 메뉴 낱말 9개가 f2c86631과 현재 앱 HEAD의 app_ko.arb에 모두 있음"
  - plan: "07-09"
    statement: "승인 전에 원고를 작업 트리·브랜치에 넣지 않는다"
    llm_verdict: "지켜짐 (비권위)"
    evidence: "승인 blob d35e064c는 스크래치 ref에만 있고, 사이트 커밋은 07-10 54e3bc9가 처음"
  - plan: "07-09"
    statement: "변형 빌드에 실제 사업자 값을 쓰지 않는다"
    llm_verdict: "확인 불가 (기록만 있음)"
    evidence: "변형 yml은 스크래치. 검증자 자신의 변형은 FAKE 값만 씀"
  - plan: "07-09"
    statement: "승인 질문에 실행자 권고를 넣거나 대신 approve하지 않는다"
    llm_verdict: "확인 불가 (기록만 있음)"
    evidence: "기록은 오케스트레이터가 「내 의견」 구획을 따로 붙였고 사용자가 `approve`만 입력했다고 적음"
  - plan: "07-10"
    statement: "승인 안 된 SHA 푸시·승인 재사용·--no-verify·force push·이력 수정 금지"
    llm_verdict: "지켜짐 (비권위)"
    evidence: "54e3bc9 → e95432b → 28520f6 → 7fa681e 선형, origin/main = 7fa681e. 훅 우회 여부는 저장소에 흔적이 없어 기록 기준"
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
    evidence: "생성 구간이 원본(CONVENTIONS 등)과 같은 낱말을 가짐(보관 규칙 3곳). 재생성 여부는 기록 기준"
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
**Verified:** 2026-11-30T03:59:38Z
**Status:** human_needed
**Re-verification:** No — initial verification

## 요약

로드맵 성공 기준 여섯 가운데 다섯은 저장소와 라이브 근거로 확인했다. SC1은 열거된 처리 항목이 모두 데이터 목록과 맞지만, 데이터 목록의 둘러보기(익명) 계정 행에 대응하는 보유 기간이 처리방침에 없어 UNCERTAIN으로 둔다(07-09 승인이 이 공백을 닫지 않는다고 기록했고, 받을 뒤 단계도 없다). 검증자는 아래를 직접 했다.

- 라이브 SHA `7fa681e80df4`를 운영과 같은 production·`--safe` 빌드로 만들었다. 라이브 다섯 문서를 GET해 200, 같은 제목, 빌드와 같은 바이트인 것을 확인했다.
- 처리방침 출력의 구조를 셌다. 앵커 17개, 목차 16줄(글 = h2), figure 5개, 허용 요소만 쓰고 class·style 0, 검색 제외·임시 표시·U10 낱말 0이다.
- 가짜 값 변형 빌드 여섯으로 render-if-present와 이스케이프를 시험했다.
- `scripts/check-site.sh`를 라이브 SHA(통과)와 기준 커밋(9번이 6건으로 거부)에 돌렸다.
- Google 데이터센터 페이지를 다시 받아 국외 이전 국가 14개와 대조했다.
- 앱 저장소를 읽기 전용으로 보고 처리방침의 메뉴 낱말과 D-37 사실을 확인했다.

FAILED는 없다. 상태가 `human_needed`인 이유는 다섯 가지다.

1. Phase 3에서 넘어온 실기기 VoiceOver 확인이 남아 있다.
2. 현재 앱 HEAD가 기준 앱 커밋 뒤에 처리방침에 없는 「의견 보내기」 처리를 더했다.
3. 07-09에서 알고 받아들인 데이터 공백(SC1의 둘러보기 계정 보유 기간 포함)이 있고, 이를 받을 뒤 단계가 없다.
4. 삭제 안내와 처리방침의 LINE 이메일 표기가 어긋나고(WR-06), 현행본 보관 규칙의 범위가 정해지지 않았다(WR-07).
5. 기록으로만 뒷받침되는 과정 truth 18건과 판단 단계 금지 사항 38건이 있다.

## Goal Achievement

### Observable Truths — 로드맵 성공 기준 (계약)

| # | Truth | Status | Evidence |
|---|---|---|---|
| SC1 | 처리 항목(로그인 제공자별 수신 항목, GPS 궤적, 코스·기록·뱃지, 프로필 사진, 푸시 토큰, 분석·크래시)과 목적·보유 기간·파기 절차가 데이터 목록과 항목 단위로 일치하고, 굿즈·배송지·포인트가 없다 | ? UNCERTAIN | #items 표 14행이 데이터 목록 구간 A·C·D·E·F 행과 대응한다(회원 정보 행 = A의 Auth 레코드·`linkedProviders`·`providerLinkedAt`·`signUpProviderId`·`email`·`identity_index`, 위치 기록 = C `runs`, 코스 = C `courses`+`region`, 뱃지, 확인자료, 검색·경로 맞춤 = D, 알림 = E `fcmTokens`, 자동 생성 = Auth IP·UA·installation ID·App Check·`rate_limits`, Analytics = E 자동 수집 목록, Crashlytics = uid·`flavor`·스택). #retention 14행의 기간이 구간 G·H 글자와 같다(180일, 7일, 6개월, 14개월, 90일, 30일, 7일 안, 몇 주). 파기는 #destruction·#location. 법정 보존은 확인자료 하나. 출력에 U10 낱말 0. 07-09 대조표 기록은 데이터 목록 데이터 행 93개 가운데 짝 83, 뺌 10(이유 있음), 짝 없음 0이다. 다만 검증자가 스크래치 대조표(읽기만 함)를 보니 구간 A 「익명 계정 (uid)」 행은 #items·#transfer와만 짝지어졌고 「둘러보기 계정의 보유 기간은 원고에 없음」이라고 적혀 있다. 데이터 목록은 이 행의 보유 기간을 「기한 없음」(dev, 자동 정리 꺼짐)으로 적는다. 07-09 승인 기록은 「승인이 이 공백을 닫지 않는다」고 적고, Phase 10 성공 기준에 이 항목이 없다. 열거된 여섯 범주는 모두 맞으므로 FAILED가 아니라 UNCERTAIN으로 두고 human_verification 3으로 넘긴다(아래 override 제안) |
| SC2 | 처리 위탁 표에 수탁자와 업무(Google Firebase·GCP, 네이버클라우드)가 있고 로그인 제공자는 수탁자가 아니며, 국외 이전이 근거와 다섯 사항을 채운다 | ✓ VERIFIED | #processors 표 2행(Google (Firebase·Google Cloud) 업무 10가지, 네이버클라우드 지도·검색), 제공자 이름 0. #transfer: 근거 「개인정보 보호법 제28조의8제1항제3호 가목」, 6열 표(구분·항목·국가·시기와 방법·이전받는 자(명칭·연락처)·목적과 보유 기간) 2행, h3 「이전을 거부하는 방법, 절차와 거부의 효과」. 국가 14개 = 검증자가 2026-11-30에 받은 Google 데이터센터 페이지의 운영 중(inDevelopment=false) 나라 14개. 이전받는 자는 Google LLC와 Firebase 지원 문의 페이지(D-28 ⑧ 사용자 선택) |
| SC3 | 로그인 제공자별 수신 항목 표(제공자, 받는 항목, 필수/선택, 용도)가 있다 | ✓ VERIFIED | #providers 4열 표 6행(카카오·네이버·Google·Apple·Facebook·LINE). 받는 항목과 필수/선택 칸이 데이터 목록 구간 B와 글자까지 같다(카카오 선택: 프로필 사진, Facebook 선택: 이메일, LINE 이메일: 지금 받지 않음 등) |
| SC4 | 열람·정정·삭제·처리정지·동의 철회·삭제 요청 방법(회원탈퇴, 지원 이메일), 보호책임자와 연락처, 자동 수집 장치와 거부, 만 14세 미만 정책, 안전성 확보 조치를 찾는다 | ✓ VERIFIED | #rights(네 권리와 동의 철회, 「설정 → 내 계정 → 회원탈퇴」, 지원 이메일 mailto, 10일), #officer(보호책임자 = `representative`, 이메일·전화는 값이 있을 때), #auto-collection(Analytics·Crashlytics, 「설정 → 개인정보 → 분석 · 오류 정보 보내기」 = `APP_MENU_ANALYTICS`), #children(가입 불가, 확인 결과 저장 안 함), #security(관리적·물리적 5줄 = 구간 I (자)~(파), 기술적 8줄 = (가)~(아)의 「처리방침에 쓰는 표현」). 실제 값 빌드에서 #officer mailto 1 |
| SC5 | 시행일과 변경 이력이 있고, 이전 버전을 고정 URL에 남기는 방식이 `CLAUDE.md`에 있다 | ✓ VERIFIED | 출력의 `최종 업데이트: 2026년 11월 30일`, 「2026년 11월 30일부터 시행」, 연혁 「2026년 11월 30일 제정·시행」이 같고, 재작성 커밋 시각(2026-11-30 08:04 KST)과 같은 날이다. 두 CLAUDE.md의 방침 구간이 경계 표식 줄 말고 같고, 둘 다 `/privacy-policy/<시행일>/`, 보관본 `noindex`, 변경 전·후 비교 규칙을 담는다. 원본 CONVENTIONS.md에도 같은 규칙이 있다 |
| SC6 | 사업자 정보·보호책임자 연락처를 `_data/company.yml`에서 읽고 본문에 값이 없다. 전화번호를 넣으면 바로 나타나고 비면 그 줄이 없다 | ✓ VERIFIED | 원본 처리방침에 사실값 글자 0(키별 grep -c). 모든 출력이 `site.data.company.<키>.size > 0`과 `| escape`를 거친다. 검증자 변형 빌드(가짜 값): full → #officer·#location 각각 「전화: 」 1, nophone → 0, noemail → mailto 0(본문 줄째 숨김), norep → 두 책임자 목록 0, escape → `<b>`가 `&lt;b&gt;`로 3곳 나오고 날 태그 0. 행동 시험으로 확인함 |

### Observable Truths — 단계 목표 파생 (Goal-backward)

| # | Truth | Status | Evidence |
|---|---|---|---|
| G1 | 처리방침 내용이 지금 앱의 실제 동작과 일치한다 | ? UNCERTAIN | 기준 앱 커밋 `f2c86631`의 사실과는 일치한다. 검증자가 그 커밋과 현재 앱 HEAD `36e15dab8f61`에서 메뉴 낱말 9개, adid·Facebook 두 키 false, NSUserTracking 0, ATT 패키지 0, setConsent 0, Functions 리전 상수가 같은 것을 읽기 전용으로 확인했다. 다만 앱 HEAD에는 처리방침에 없는 Firestore `feedback` 컬렉션(uid·의견 글·앱 버전·OS 종류·OS 버전·시각, 앱 커밋 693f36ac 등)이 생겼다. 단계 목표의 괄호는 기준을 데이터 목록으로 정하므로 FAILED로 두지 않고 human_verification 2로 넘긴다 |

### Observable Truths — 계획 must_haves (추가 세부)

| Plan | # | Truth (요지) | Status | Evidence |
|---|---|---|---|---|
| 07-01 | 1 | EVIDENCE 머리 규칙, `BASE_SHA`·`BASE_LIVE`, 두 커밋의 `.planning` 밖 트리가 같음 | ✓ VERIFIED | 머리 규칙 줄 있음, `BASE_SHA=256fa25e26d5`, `.planning` 밖 차이 0 |
| 07-01 | 2 | 기준 처리방침 출력: 검색 제외 1, 임시 표시 1, U10, 본문 mailto 0, 앵커 0, 원본 사업자 값 1줄 | ✓ VERIFIED | 검증자가 현재 check-site를 기준 커밋에 돌려 실패 6건(U10, mailto 없음, 보호책임자 없음, 위치정보관리책임자 없음, noindex, 임시 표시)을 받음. 기준 원본 `id` 0, mailto 0, 사실값 글자가 든 줄 1(키 하나). U10 수는 check-site 정규식으로 13곳이라 기록의 15(다른 셈법)를 다시 만들지는 못함 |
| 07-01 | 3 | 앱 읽기만 함, `APP_BASE`·`appcheck7` 기록 | ? UNCERTAIN | 표식은 있음. 앱 저장소 쓰기 여부는 저장소 밖 사실 |
| 07-01 | 4 | `representative`·`biz_reg_no`·`address` 값이 `.planning`·메시지에 0 | ✓ VERIFIED | 검증자 키별 grep: 세 값 모두 `.planning` 0파일, 커밋 메시지 0 |
| 07-01 | 5 | Playwright는 Phase 6 사본 복사 | ? UNCERTAIN | `PW_SOURCE=copy-p6` 표식만 있음 |
| 07-01 | 6 | p7 도구 기준 FAIL·양성 PASS·음성 FAIL | ? UNCERTAIN | 스크래치 기록만 있음 |
| 07-02 | 1 | ROADMAP External gates가 D-28 ①~⑩, ROADMAP 한 파일 첫 문서 커밋 | ✓ VERIFIED | `8f86a5d` = ROADMAP.md 한 파일, 07-01 기록 커밋 `3a2be42` 바로 뒤. 「⑩ 게시 직전」 있음, 낡은 게이트를 막는 것으로 적지 않음 |
| 07-02 | 2 | External Gates 표 U3·U5·U7·앱 작업 묶음·P1 prod 전제 | ✓ VERIFIED | 「Phase 7 앱 작업 묶음 (D-07 ①~⑤」 1, P1·D-11 줄 있음 |
| 07-02 | 3 | 결정 목록 U3·U5·U7·P1·N1·N4·N5·N6, 작업 12 추가 항목 | ✓ VERIFIED | DECISIONS 해당 행에 Phase 7 8곳, 「Phase 7 D-11」 4곳. USER-TASKS에 「Google 신호」·「데이터 처리 약관」·Meta 토글 |
| 07-03 | 1 | 구간 B Google·Apple·Facebook 회원번호 | ✓ VERIFIED | B 표 세 행 「회원번호(제공자 고유 ID … `providerData`에 저장)」, 정정 글머리 |
| 07-03 | 2 | 코스 공개 범위 `private`·`public`·`pending`·값 없음 | ✓ VERIFIED | C `courses` 행 삭제 방식 칸, `course_visibility.dart:9-17` |
| 07-03 | 3 | 14세 확인(저장 안 함), prod 리전 전제, 위치정보관리책임자·제3자 제공 없음 | ✓ VERIFIED | 구간 A 「가입 때 만 14세 이상 확인」 글머리, H 「Phase 7 D-11에 따른 추가 전제」, 위치정보관리책임자·D-30 줄 |
| 07-03 | 4 | Analytics 자동 수집 이벤트·사용자 차원, Auth 사용자 에이전트 | ✓ VERIFIED | E Analytics 행 ① 자동 수집 이벤트 목록, H 「Firebase Authentication 처리 항목과 보존」 |
| 07-03 | 5 | 구간 I 기술적 조치와 경로:행, 해시는 「변환한 값」 | ✓ VERIFIED | `## I. 안전성 확보 조치` (가)~(아) 근거 칸, (마) 「변환한 값」까지만 |
| 07-04 | 1 | 스크래치 원고 17조항·게이트 표식 | ? UNCERTAIN | 원고는 스크래치. 게시본은 17개 구간·소개 문단을 갖춤 |
| 07-04 | 2 | 원고 시험 객체 check-site·p7-check·p7-privacy 통과 | ? UNCERTAIN | 스크래치 기록만 있음 |
| 07-04 | 3 | 책임자·이메일·소개 문단 값을 `site.data.company`로, 원본 값 0 | ✓ VERIFIED | 게시본 원본에 사실값 0, `representative`·`support_email`·`phone`·`trade_name` Liquid |
| 07-04 | 4 | 국외 이전 국가(조회일)와 구제기관 세 곳 | ✓ VERIFIED | 국가 14개 = 검증자 재조회 결과, 조회일 「2026년 11월 30일 조회」. 구제기관 1833-6972·118·182와 누리집 |
| 07-05 | 1 | 게이트 열 가지 요청서 | ✓ VERIFIED | `## 07-05 요청서` 구간, ⑩까지 |
| 07-05 | 2 | 앱 작업 항목별 확인 사실, ④ D-37 세 사실, `appcheck7` | ✓ VERIFIED | 요청서에 `NSUserTracking`·14.5·ATT·`AutoLogAppEventsEnabled`·`setAnalyticsCollectionEnabled`·`google_analytics_adid_collection_enabled`·「상세 보기」·`appcheck7` |
| 07-05 | 3 | 제공자 필수/선택·이전받는 자·Analytics 설정이 사용자 답 | ? UNCERTAIN | `CONSOLE_ANSWERS=reported`, 데이터 목록 B·H 괄호. 사용자가 답했는지는 기록 기준 |
| 07-05 | 4 | 네이버클라우드 칸 사용자 답 또는 지시 | ? UNCERTAIN | `NCP_ANSWERS=user-directed`, D 행 「확인된 것만 쓰자」. 기록 기준 |
| 07-06 | 1 | 콘솔·네이버클라우드 답이 목록에 먼저 들어간 뒤 원고 표식 | ? UNCERTAIN | 데이터 목록에 「D-28 ②」 7곳, `INV_D_SHA` 표식, 결과(목록 = 게시본) 일치. 「먼저」라는 순서는 스크래치 원고라 기록 기준 |
| 07-06 | 2 | 처리 근거·법적 구분을 사용자가 정함 | ? UNCERTAIN | 게시본 #items 처리 근거 칸, #third-party 연결 해제 문장이 기록된 답과 같음. 결정 과정은 기록 기준 |
| 07-06 | 3 | 관리적 조치 여덟 물음·물리적 물음 답 | ? UNCERTAIN | 구간 I (자)~(파) 근거 「사용자 답 2026-11-28」. 기록 기준 |
| 07-07 | 1 | 「한다」 답만 구간 I에, 원고 표식 4·5·9 채움 | ✓ VERIFIED | 구간 I 관리적 3행·물리적 2행 = 게시본 5줄, 게시본 게이트 표식 0 |
| 07-07 | 2 | 사용자가 D-07 앱 작업을 마치고 커밋 해시를 넘김, 실행자는 앱을 고치지 않음 | ? UNCERTAIN | `APP_WORK_HEAD=f2c86631410f`이고 그 커밋이 앱 저장소에 있으며 현재 HEAD의 조상이다. 누가 했는지는 기록 기준 |
| 07-07 | 3 | 동의 근거·제3자 제공은 목록에 있는 처리만 | ✓ VERIFIED | 동의 근거는 마케팅 수신 동의 하나(구간 A `termsAccepted.marketing`), 제3자 제공 없음(#third-party, #location) |
| 07-08 | 1 | D-07 ①~⑤ 사실이 `APP_WORK_HEAD` 코드에서 참 | ✓ VERIFIED | 검증자 읽기 전용 확인: Facebook 두 키·adid false, 분석·오류 끄기 호출 8곳, 마케팅 저장소, 온보딩 문서의 사이트 주소 |
| 07-08 | 2 | 데이터 목록 `APP_WORK_HEAD` 재기준, N1·N4·N5 「앱 반영됨」 | ✓ VERIFIED | 머리 「기준 앱 커밋 … `f2c86631`」, 「재기준 (Phase 7」 1, N1·N4·N5 「앱 반영됨」 3 |
| 07-08 | 3 | 광고 식별자: Android 키 false, iOS가 IDFA를 읽을 수 없음, 연령·성별은 Google 신호 꺼짐일 때만 제외 | ✓ VERIFIED | adid false, iOS 배포 대상 15.6(≥14.5), `ios/` NSUserTracking 0, ATT 패키지 0. `AGE_GENDER=excluded`, 게시본에 연령·성별·관심분야 0 |
| 07-08 | 4 | 마지막 표식이 ARB 글자 그대로의 메뉴 경로, 게이트 표식 0 | ✓ VERIFIED | 메뉴 낱말이 f2c86631 `app_ko.arb`에 있음, 게시본 표식 0 |
| 07-09 | 1 | 승인 후보가 check-site·p7-check·두 엔진 화면 통과 | ? UNCERTAIN | 스크래치 기록. 검증자는 게시본이 승인 blob과 날짜 표식만 다름을 확인 |
| 07-09 | 2 | 두 방향 대조표(짝 없는 행 0), 사용자 승인 | ? UNCERTAIN | `OK trace inventory-rows=93 paired=83 excluded=10 unpaired=0`와 뺀 이유 10개 기록. 대조표 파일은 스크래치. 검증자는 SC1 대조를 따로 함 |
| 07-09 | 3 | 가짜 값 변형 여섯: 숨김·전화 줄·이스케이프 | ✓ VERIFIED | 검증자 변형 빌드 여섯 (SC6) |
| 07-09 | 4 | 앵커 17개·초안임을 알고 approve, 승인 blob = 07-10 후보에서 날짜만 다름 | ? UNCERTAIN | blob 부분은 확인(4줄 차이). 승인 행위는 기록 기준 |
| 07-10 | 1 | 게시 직전 재조회, 시행일 = 푸시한 날(KST) | ✓ VERIFIED | `DC_CHECKED=2026년 11월 30일`, `REMEDY_RECHECK` 표식. 국가가 검증자 재조회와 같음. 날짜 세 곳 = 커밋 날짜 |
| 07-10 | 2 | 재작성 커밋은 한 파일, blob 차이는 날짜·재조회 줄 | ✓ VERIFIED | `54e3bc9` 1파일, 승인 blob과 4줄 차이 |
| 07-10 | 3 | 후보가 check-site·p7-check final·화면·누출·훅 통과 | ? UNCERTAIN | 검증자가 다시 만든 것: check-site 통과, 누출 0, 훅 연결(`core.hooksPath=.githooks`, `check-site.sh "$local_sha"`). p7-check final·두 엔진 화면·실제 훅 실행은 기록 기준 |
| 07-10 | 4 | 승인한 SHA만 푸시, 라이브 200·제목·바이트, 검색 제외 없음, 앵커 17 | ? UNCERTAIN | 라이브 상태는 확인(현재 라이브 = 7fa681e 빌드, noindex 0, 앵커 17). 승인 행위와 두 엔진 앵커 열림은 기록 기준 |
| 07-11 | 1 | 「공개하지 않은 코스」만, Google·Apple·Facebook 회원번호 | ✓ VERIFIED | 「비공개·검수」 0, 세 섹션 첫 문단에 「회원번호」 |
| 07-11 | 2 | 한 파일 내용 커밋, updated = 푸시한 날, 앵커 8 그대로, 8번 통과 | ✓ VERIFIED | `e95432b` 1파일(08:31 KST, updated 2026년 11월 30일), 앵커 8, check-site 통과 |
| 07-11 | 3 | 승인한 SHA만 푸시, 라이브 확인 | ? UNCERTAIN | 라이브 바이트 동일 확인. 승인은 기록 기준 |
| 07-12 | 1 | 6번이 처리방침도 봄, 9번 신설, 머리 주석 아홉 | ✓ VERIFIED | 코드 읽음 |
| 07-12 | 2 | 지금 main 통과, 음성 다섯 거부, grep 2 이상 실패 | ✓ VERIFIED | 라이브 SHA 통과. 기준 커밋이 noindex·임시 표시·U10으로 거부됨. 9번 판정 식을 검증자 변형에 적용해 noemail·norep 거부 |
| 07-12 | 3 | 별도 build 커밋, `LIVE_PP`·`LIVE_DD` 뒤, 훅 경로 | ✓ VERIFIED | `28520f6` 1파일, e95432b의 자손, 표식 둘 있음 |
| 07-13 | 1 | 두 CLAUDE.md 방침 구간 같음, 보관 규칙 | ✓ VERIFIED | diff = 경계 표식 줄뿐, 규칙 낱말 있음 |
| 07-13 | 2 | 원본 맵이 현재 모습·보관 규칙, 생성 구간 재생성 | ✓ VERIFIED | CONVENTIONS·ARCHITECTURE·STACK에 앵커 17·점검 아홉·보관 규칙. `.claude/CLAUDE.md` 생성 구간에 같은 규칙 |
| 07-13 | 3 | PROJECT·README Phase 7, 옛 문장·값·로컬 경로 없음 | ✓ VERIFIED | 옛 문장 0, 사실값 0. PROJECT.md의 `~/dv/…` 앱 저장소 줄은 2026-11-14 커밋(3530c42)부터 있던 줄 |
| 07-14 | 1 | 마지막 후보 출력 = 라이브, 아홉 점검·훅 통과, 값·경로 없음 | ✓ VERIFIED | e95432b..7fa681e의 `.planning` 밖 변경은 점검·문서뿐이고 현재 라이브 = 7fa681e 빌드 |
| 07-14 | 2 | 승인한 SHA 하나만 푸시, 라이브 불변, 앵커 열림 | ? UNCERTAIN | origin/main = 7fa681e 확인. 승인·두 엔진 앵커는 기록 기준 |
| 07-14 | 3 | 성공 기준 1~6 재판정 OK, 실기기 확인은 넘김 | ✓ VERIFIED | `PHASE7_SC=OK` 표식, 검증자 독립 재판정(위 SC 표). 실기기 확인은 human_verification 1 |

**Score:** 39/59 truths verified (0 present, behavior-unverified). FAILED 0, UNCERTAIN 20(로드맵 1, 계획 18, 목표 파생 1)

### Required Artifacts

| Artifact | Expected | Status | Details |
|---|---|---|---|
| `privacy-policy/index.html` | 재작성한 처리방침, `<section id="officer">` | ✓ VERIFIED | 478줄. 허용 요소만, class·style 0, 앵커 17, figure 5. 출력 = 라이브 |
| `data-deletion/index.html` | 보정한 삭제 안내, 「회원번호」 | ✓ VERIFIED | 앵커 8 그대로 |
| `scripts/check-site.sh` | `── 9. 처리방침 본문` | ✓ VERIFIED | 라이브 SHA 통과, 기준 거부 |
| `.planning/baseline/DATA-INVENTORY.md` | 구간 I, 재기준, D-28 ②, 관리적 행 | ✓ VERIFIED | `verify.artifacts` 통과 |
| `.planning/ROADMAP.md`·`DECISIONS.md`·`USER-TASKS.md` | D-28 게이트·결정 상태·작업 12 | ✓ VERIFIED | `verify.artifacts` 07-02 3/3 |
| `CLAUDE.md`, `.planning/codebase/CONVENTIONS.md` | `/privacy-policy/<시행일>/` | ✓ VERIFIED | `verify.artifacts` 07-13 2/2 |
| `07-EVIDENCE.md` | 판정 기록 | ✓ VERIFIED | `verify.artifacts` 통과. 07-04·07-09·07-14는 산출물 선언 없음(exit 66, 해당 없음) |

### Key Link Verification

| From | To | Via | Status | Details |
|---|---|---|---|---|
| `privacy-policy/index.html` | `_data/company.yml` | `site.data.company.*` + `.size > 0` + `escape` | ✓ WIRED | 변형 빌드로 데이터 흐름 확인 |
| `privacy-policy/index.html` | `data-deletion/index.html` | `/data-deletion/#request`·`#location` | ✓ WIRED | `verify.key-links` 07-10 2/2, 대상 앵커가 삭제 안내에 있음 |
| `data-deletion/index.html` | DATA-INVENTORY | 구간 B 회원번호·G 공개하지 않은 코스 | ✓ WIRED | 07-11 1/1 |
| `.githooks/pre-push` | `scripts/check-site.sh` | `check-site.sh "$local_sha"` | ✓ WIRED | 07-12 1/1, `core.hooksPath=.githooks` |
| CONVENTIONS.md | `.claude/CLAUDE.md` | generate-claude-md | ✓ WIRED | 07-13 1/1 |
| DATA-INVENTORY | ROADMAP·처리방침 | 구간 I, Phase 7 앱 작업 묶음 | ✓ WIRED | 07-02·07-03 1/1 |
| 07-EVIDENCE 표식 7건 (`^BASE_SHA=`, `^NCP_ANSWERS=`, `^INV_D_SHA=`, `^APP_WORK_HEAD=`, `^APP_MENU_ANALYTICS=`, `^DRAFT_APPROVED=`, `^PHASE7_SC=OK$`)과 `DRAFT0_OBJ=` | 각 대상 | 표식 줄 | ✓ WIRED | `verify.key-links`가 `^` 패턴을 파일 맨 앞으로만 읽어 실패로 냈다(Phase 6과 같은 도구 동작). 검증자가 줄 단위 grep으로 확인하니 각 표식이 1줄씩 있다 |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|---|---|---|---|---|
| 소개 문단 | `trade_name` | `_data/company.yml` | 예(실제 값 빌드에서 「(이하 "회사")」 1) | ✓ FLOWING |
| #officer·#location 책임자 | `representative` | `_data/company.yml` | 예(각 1) | ✓ FLOWING |
| #officer·#location·#rights 연락처 | `support_email` | `_data/company.yml` | 예(본문 mailto 3) | ✓ FLOWING |
| 책임자 전화 | `phone` | `_data/company.yml` (빈 값) | 값 없음 → 줄 숨김 (변형 full에서 두 곳에 그려짐) | ✓ FLOWING (render-if-present) |

### Behavioral Spot-Checks

| Behavior | Command | Result | Status |
|---|---|---|---|
| 푸시 전 점검 (라이브 SHA) | `bash scripts/check-site.sh 7fa681e80df4…` | `check-site: 통과 (커밋 7fa681e80df4, jekyll 3.10.0)` | ✓ PASS |
| 기준 커밋 거부 | `bash scripts/check-site.sh 256fa25e26d5` | `실패 — 6건` (U10 13곳, 본문 mailto, 보호책임자, 위치정보관리책임자, noindex, 임시 표시) | ✓ PASS |
| 라이브 = 라이브 SHA 빌드 | 스크래치 production·`--safe` 빌드 + 다섯 URL `curl` + `cmp` | 5/5 200, 기대 제목, 바이트 같음 | ✓ PASS |
| 처리방침 구조 | 빌드 출력 셈 | ids 17(중복 0), 목차 16 = h2 글, figure 5/5 속성, 표 5, class·style 0, noindex·임시·U10 0, 위탁 표에 제공자 0 | ✓ PASS |
| render-if-present·escape | 변형 빌드 여섯(스크래치 사본의 `_data`만 가짜 값으로 바꿈) | full/nophone/noemail/norep/notrade/escape가 SC6 표와 같음 | ✓ PASS |
| 점검 9번 음성 | 9번 판정 식을 변형 출력에 적용 | noemail·norep 거부, 본문 추출에 푸터 섞임 0. notrade는 통과(WR-05) | ✓ PASS |
| 국외 이전 국가 | Google 데이터센터 페이지 GET | 운영 중 나라 14개 = 처리방침 14개 | ✓ PASS |
| 앱 사실 (읽기 전용) | `git -C $APP show/grep` (f2c86631, HEAD) | 메뉴 낱말 9/9, 광고 ID·자동 이벤트 키 false, NSUserTracking·ATT·setConsent 0. HEAD에 `feedback` 컬렉션 추가 | ✓ PASS (drift는 human 2) |
| 실기기 VoiceOver·스크롤 그림자 | — | 실기기 필요 | ? SKIP → human 1 |

### Probe Execution

Step 7c: 해당 없음. `scripts/*/tests/probe-*.sh`가 없고, 계획에 선언된 probe도 없다. 실행자의 p7-check·p7-privacy는 저장소 밖 스크래치 도구라 다시 돌리지 않았다. 같은 판정은 위 spot-check로 따로 했다.

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|---|---|---|---|---|
| PRIV-01 | 07-03·04·08·09·10·11·12·14 | 데이터 목록과 같은 처리 항목, 굿즈·배송지·포인트 없음 | ✓ SATISFIED | 요구사항이 열거한 여섯 범주가 모두 있고 U10 낱말 0 (SC1의 둘러보기 계정 보유 기간 공백은 PRIV-02 쪽, human 3) |
| PRIV-02 | 07-03·04·06·07·10 | 목적·보유 기간·파기, 법정 보존 근거 | ? NEEDS HUMAN | #purpose, #retention 14행, #destruction, 확인자료 6개월(위치정보법 제16조제2항). 둘러보기 계정·Auth 사용자 에이전트 보유 기간이 없음 (human 3) |
| PRIV-03 | 07-02·05·06·10·14 | 수탁자와 업무, 제공자는 수탁자 아님 | ✓ SATISFIED | SC2 |
| PRIV-04 | 07-04·05·06·10·14 | 국외 이전 근거와 다섯 사항 | ✓ SATISFIED | SC2 |
| PRIV-05 | 07-03·06·07·10 | 안전성 확보 조치 | ✓ SATISFIED | #security 13줄 = 구간 I |
| PRIV-06 | 07-04·09·10 | 권리 행사·회원탈퇴·지원 이메일 | ✓ SATISFIED | #rights |
| PRIV-07 | 07-01·02·06·09·10·12 | 보호책임자와 연락처 | ✓ SATISFIED | #officer, 9번 점검 |
| PRIV-08 | 07-07·08·10 | 자동 수집 장치와 거부 | ✓ SATISFIED | #auto-collection |
| PRIV-09 | 07-02·03·04·10 | 만 14세 미만 정책 | ✓ SATISFIED | #children |
| PRIV-10 | 07-05·09·10·11·14 | 제공자별 수신 항목 표 | ✓ SATISFIED (화면 낭독기 확인은 human 1) | SC3 |
| PRIV-11 | 07-04·10·13·14 | 시행일·변경 이력·이전 버전 보관 | ✓ SATISFIED | SC5. 보관본 폴더는 첫 개정 때 생김(D-18) |
| BIZ-06 | 07-01·04·09·10·12·14 | `_data`에서 읽음, 전화 render-if-present | ✓ SATISFIED | SC6 |

REQUIREMENTS.md에서 Phase 7에 매핑된 ID는 위 12개이고, 모두 계획 frontmatter에 있다. 고아 요구사항은 없다.

### Decision Coverage

`check.decision-coverage-verify`: 37/37 honored, not_honored 없음. 상태에 영향 없음.

### Test Quality Audit

자동 테스트 파일이 없는 정적 사이트다. 요구사항을 지키는 장치는 `scripts/check-site.sh`(pre-push 훅)이다. 9번은 기준 커밋을 거부하고 라이브 SHA를 통과시킨다. 판정 식은 가짜 값 음성에서도 작동한다. 그래서 순환 테스트가 아니다. 남은 약점은 07-REVIEW WR-01~03·WR-05다. 9번의 본문 추출이 종료 줄을 못 찾으면 거짓 통과한다. 조항 위치를 보지 않고 mailto·문구로만 판정한다. 앵커 17개를 점검하지 않는다. `trade_name`이 비어도 통과한다. 모두 경고이고 BLOCKER는 아니다.

| Test File | Linked Req | Active | Skipped | Circular | Assertion Level | Verdict |
|---|---|---|---|---|---|---|
| `scripts/check-site.sh` 6·9번 | PRIV-01·07, BIZ-06, U14 | 예 | 0 | 아님 | Value(문구·속성 존재) | 충분 (경고 4) |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|---|---|---|---|---|
| `scripts/check-site.sh` | 46 | `XXXXXX` | ℹ️ Info | `mktemp` 템플릿 문자열. 부채 표식 아님 |
| `.planning/ROADMAP.md` | 416, 431, 447, 506-508, 515, 525 | `TBD` | ℹ️ Info | 계획 전 단계의 GSD 틀 낱말. 기준 커밋부터 있던 8줄, 이 단계 추가 0 |
| `privacy-policy/index.html` | 443-459, 439-440 | `representative`가 비면 #officer가 h2만 남고, 무조건 문장이 없는 연락처를 가리킴 (WR-04) | ⚠️ Warning | 지금 값은 채워져 있어 라이브에는 영향 없음. 9번이 representative 빈 값을 막음 |
| `privacy-policy/index.html` | 8-10 | `trade_name`이 비면 「회사」 정의가 사라짐, 9번이 막지 않음 (WR-05) | ⚠️ Warning | 위와 같음 |
| `privacy-policy/index.html` / `data-deletion/index.html` | 197-202 / 177 | LINE 이메일 표기 어긋남 (WR-06) | ⚠️ Warning | human_verification 4 |
| `CLAUDE.md`·`.claude/CLAUDE.md` | 보관 규칙 | 삭제 안내 개정에 보관본 없음 (WR-07) | ⚠️ Warning | human_verification 5 |
| `privacy-policy/index.html` | 264, 272, 352, 360 | 「몇 주」·「90일이 지나면 지우기 시작」 (IN-02) | ℹ️ Info | 공식 문서 표현 그대로 |
| `.planning/codebase/STRUCTURE.md` | — | 삭제 안내 줄이 아직 「noindex」 (deferred-items.md) | ℹ️ Info | 다음 STRUCTURE 갱신 때 |

이 단계가 바꾼 파일 전부(`git diff --name-only 256fa25e26d5 HEAD`)를 TBD·FIXME·XXX로 훑었다. 걸린 것은 둘이다. 하나는 위 `mktemp` 템플릿이다. 다른 하나는 `.planning/ROADMAP.md`의 8줄(Phase 8~10과 백로그의 `**Plans**: TBD`, 진행 표 `0/TBD`, `Requirements: TBD`)이다. ROADMAP 줄은 아직 계획하지 않은 단계의 GSD 틀 낱말이고, 기준 커밋에도 같은 8줄이 있었다. 이 단계가 더한 줄은 0이다. 그래서 부채 표식 게이트에 걸리지 않는다(ℹ️ Info). 「추후 기재」 같은 자리표시도 없다. CLAUDE.md의 「추후 기재」는 금지 규칙 문장이다.

### Human Verification Required

### 1. 실기기 iOS Safari + VoiceOver 표 확인

**Test:** 라이브 `/privacy-policy/`의 #processors·#transfer·#providers 표를 VoiceOver로 읽는다. 각 figure에 닿는지, 6열 국외 이전 표를 가로로 밀 수 있는지 본다.
**Expected:** 표가 표로 읽히고 figure 이름이 들린다. 넓은 표는 figure 안에서만 밀리고 가장자리 그림자가 보인다.
**Why human:** 화면 낭독기 음성과 실기기 그림자는 자동 검사로 대신할 수 없다 (Phase 3 UAT, 07-10·07-14 human-check).

### 2. 앱 HEAD의 「의견 보내기」 처리 (app drift)

**Test:** 현재 앱 HEAD의 Firestore `feedback` 문서(uid·의견 글·앱 버전·OS 종류·OS 버전·시각)를 처리방침에 넣을지, 언제 넣을지 정한다.
**Expected:** 앱 배포 전 데이터 목록 재기준 + 처리방침 개정(현행본 보관·비교 공개), 또는 출시 빌드 제외. 그리고 담당 단계를 정한다.
**Why human:** 단계 기준(데이터 목록 @ f2c86631)과는 일치하지만 지금 앱 동작과는 어긋난다. 이 커밋들은 앱 로컬 `main`에 있고 원격에는 아직 없다. 07-14 SUMMARY는 앱 지인 배포 전에 Phase 8 경로가 라이브여야 한다고 적는다.

### 3. 07-09에서 받아들인 데이터 공백

**Test:** 둘러보기 계정 보유 기간, Auth 사용자 에이전트 보유 기간, 라우터 접속 기록 기간, `dev_tools_test_event`, 마케팅 발송, Analytics 360·BigQuery 전제(「최대 14개월」)를 지금처럼 둘지 정한다.
**Expected:** 항목별로 받아들임(override) 또는 개정 대상.
**Why human:** 데이터 목록이 「미확인」으로 적은 값이다. 이 항목을 받을 뒤 단계의 성공 기준도 없다.

### 4. LINE 이메일 표기 (WR-06)

**Test:** 삭제 안내 #line을 처리방침·데이터 목록 B와 맞출지, 그 시점을 정한다.
**Expected:** 내용 커밋 한 건과 시점 결정.
**Why human:** 라이브 문서 둘 사이의 어긋남이고 Phase 7 must-have 범위 밖이다.

### 5. 현행본 보관 규칙의 범위 (WR-07)

**Test:** 규칙 대상을 좁힐지, 아니면 삭제 안내 2026-11-27판을 보관할지 정한다.
**Expected:** 두 CLAUDE.md·CONVENTIONS 수정, 또는 보관본 페이지 추가.
**Why human:** 규칙 해석은 사람의 결정이다.

### 6. 기록으로만 뒷받침되는 과정 truth 18건

**Test:** 사용자 답·승인·스크래치 도구 실행·앱 읽기만 함 기록을 받아들인다.
**Expected:** 기록의 표식과 실제 결정이 같다.
**Why human:** 과거 대화와 저장소 밖 실행은 저장소에 증거가 없다.

### 7. 판단 단계 금지 사항 38건

**Test:** frontmatter `prohibitions_flagged`의 비권위 판정을 항목마다 확인한다.
**Expected:** 받아들이거나 되돌린다.
**Why human:** judgment 단계 금지 사항은 사람의 확인 없이 통과로 셀 수 없다.

### Override 제안 (human 3을 받아들이기로 하면)

**This looks intentional.** 07-09에서 사용자가 알고 승인한 공백이다. 받아들이려면 다음 실행 전에 VERIFICATION.md frontmatter에 아래처럼 더한다. 그러면 SC1은 다음 검증에서 `PASSED (override)`로 셈한다.

```yaml
overrides:
  - must_have: "처리 항목과 목적·보유 기간·파기 절차가 데이터 목록과 항목 단위로 일치"
    reason: "둘러보기 계정·Auth 사용자 에이전트·라우터 접속 기록 보유 기간은 데이터 목록이 미확인으로 적어 처리방침이 쓸 수 없음. 07-09 승인 때 알고 받아들였고 prod 생성 때 확인함"
    accepted_by: "{name}"
    accepted_at: "{ISO timestamp}"
```

### Gaps Summary

FAILED truth는 없다. 처리방침은 데이터 목록(기준 앱 커밋 `f2c86631`)의 열거된 처리 항목과 항목 단위로 맞는다. 둘러보기 계정의 보유 기간만 비어 있다(SC1 UNCERTAIN). 라이브에서 검색 제외·임시 표시 없이 열린다. 사업자 값은 `_data` 한 곳에서 render-if-present로 나온다. 검증자의 변형 빌드가 이것을 행동으로 보였다.

단계를 닫기 전에 사람이 정할 것은 세 묶음이다.

1. 실기기 화면 낭독기 확인 (human 1).
2. 처리방침과 앱·다른 문서 사이에 새로 드러났거나 받아들인 어긋남 (human 2~5). 가장 급한 것은 human 2다. 지금 앱 HEAD가 처리방침에 없는 의견 데이터를 모은다. 그 앱을 배포하기 전에 처리방침 개정 경로를 정해야 한다.
3. 기록 기반 과정 truth와 판단 단계 금지 사항 확인 (human 6·7).

---

_Verified: 2026-11-30T03:59:38Z_
_Verifier: Claude (gsd-verifier)_
