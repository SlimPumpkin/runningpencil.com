---
status: complete
phase: 07-privacy-policy-rewrite
source: [07-VERIFICATION.md]
started: 2026-11-30T04:09:25Z
updated: 2026-11-30T06:41:38.172Z
---

## Current Test

[testing complete]

## Tests

### 1. 실기기 iPhone의 iOS Safari에서 VoiceOver를 켜고 https://runningpencil.com/privacy-policy/ 의 처리 위탁(#processors)·국외 이전(#transfer)·로그인 제공자별로 받는 정보(#providers) 표를 읽는다. 외부 키보드나 VoiceOver 탐색으로 각 표 감싸개(figure)에 닿고, 6열 국외 이전 표를 가로로 밀어 본다
expected: VoiceOver가 각 표를 표로 읽고(머리 칸과 칸 내용), figure의 이름(aria-label)을 읽으며, 넓은 표는 figure 안에서만 가로로 밀리고 더 밀 수 있는 쪽 가장자리에 옅은 그림자가 보인다. 페이지 전체는 가로로 밀리지 않는다
result: pass
note: "사용자 응답: 「voiceOver는 그냥 pass 하자」. 실기기 VoiceOver로 확인한 기록은 없다. 검증자가 확인한 것은 출력의 figure 5개 모두 tabindex=\"0\"와 aria-label이 있다는 것까지다"

### 2. 앱 저장소 현재 HEAD(36e15dab8f61)가 기준 앱 커밋(f2c86631410f) 뒤에 더한 「의견 보내기」(Firestore `feedback/{id}`: uid, 의견 글 1~1000자, 앱 버전, OS 종류, OS 버전, 만든 시각) 처리를 어떻게 다룰지 정한다
expected: 사용자가 (가) 이 기능이 들어간 앱을 배포하기 전에 데이터 목록을 재기준하고 처리방침을 개정한다(개정 규칙대로 현행본을 /privacy-policy/2026-11-30/ 에 보관, 변경 전·후 비교 공개), (나) 이 기능을 출시 빌드에서 빼거나 미룬다, (다) 다른 처리 가운데 하나를 고르고, 처리방침 개정을 다룰 단계를 정한다
result: pass
decision: "가 — 앱 Phase 8 코드가 굳은 뒤(지인 배포 빌드 커밋이 정해진 뒤) 데이터 목록을 재기준하고 처리방침 첫 개정을 한다. ROADMAP에서 Phase 8 뒤에 단계(예: 8.1)를 끼워 넣어 다루고, 지인 배포 전에 라이브로 올린다"
note: "Claude가 앱 저장소를 읽기 전용으로 보고(2026-11-30) 사실을 보인 뒤 (가)와 별도 단계를 권했고, 사용자가 권고안을 골랐다. 사실: 앱 로컬 main HEAD 36e15dab8f61은 origin/main a39eb1552bdc보다 85커밋 앞서고 의견 커밋(693f36ac·dca0fc32·68fc8969)은 원격에 없음. 의견 보내기는 앱 Phase 8 REL-03(Pending)·D-19(사용자 선택). firestore.rules상 정식 로그인 사용자만 만들고 필드 6개, 앱에서 읽기·수정·삭제 불가(콘솔로 읽음). 회원탈퇴 정리·운영자 account 삭제가 의견도 지움. 현행 처리방침 #purpose에는 지원 이메일 문의만 있고 앱 안 의견·앱 버전·OS 정보는 #items·#purpose·#retention에 없음. 권고 이유: D-19는 사용자 선택이라 (나)는 앱 결정을 뒤집음, 앱이 아직 움직여 지금 재기준하면 다시 해야 함, 처리 항목 추가는 CLAUDE.md 규칙상 중대한 변경이라 배포 전 개정이 비교 안내 조건을 맞추기 쉬움. 법적 사전 고지 필요 여부는 판단하지 않음. 3번 일부와 4번 처리방침 칸도 같은 개정에서 볼 수 있음"

### 3. 07-09 승인 때 사용자가 알고 받아들인 열린 항목들을 처리방침에 그대로 둘지 정한다: ① 둘러보기(익명) 계정의 Firebase Auth 레코드 보유 기간이 #retention에 없음 ② Firebase Authentication 사용자 에이전트를 #items·#transfer에 적었지만 #retention에 기간이 없음 ③ 경로 계산 서버 접속 기록 보존 기간 미확인 ④ dev_tools_test_event 출시 빌드 노출 미확인 ⑤ 마케팅 발송 기능 미확인(목적만 적음) ⑥ #retention 「최대 14개월」의 전제인 Analytics 속성이 360이 아니고 BigQuery 내보내기가 꺼져 있음(데이터 목록 「확인할 것」이 Phase 7을 막는 행으로 남아 있고 07-EVIDENCE에 답이 없음)
expected: 항목마다 사용자가 (가) 지금처럼 두고 확인 시점을 정한다(아래 override 제안 참고) 또는 (나) 처리방침 개정 대상으로 넘긴다 가운데 하나를 고른다
result: pass
decision: "①②③ 나(8.1 개정 대상) · ④⑤ 가(그대로) · ⑥ 가(지금 확인 — 전제 성립)"
note: "Claude가 항목별 사실과 권고를 표로 보였고 사용자가 「권고대로, ⑥은 지금 확인」을 골랐다. ① 데이터 목록 「기한 없음, dev 익명 자동 정리 꺼짐」, prod 값은 prod 전제 → 8.1에서 prod 설정을 정한 뒤 #retention에 행 추가. ② 확인 방법은 Firebase 공식 문서·지원 문의 → 8.1에서 다시 확인. ③ 앱 infra/router/Caddyfile에 크기 회전(roll_size 50MiB, roll_keep 5)만 있고 기간 설정 없음, 기준 앱 커밋 뒤 바뀌지 않음, Caddy 기본 보관 기간은 확인 안 함 → 8.1에서 공식 문서로 확인. ④ dev_tools_test_event를 보내는 곳은 demo_screen.dart:998 하나이고 데모 경로는 app_router.dart의 if (!kReleaseMode) 안에서만 등록됨(정적 읽기, 실행 관찰 아님). 처리방침은 이 이벤트를 적지 않음 → 그대로, 8.1 재기준 때 데이터 목록 「미확인」을 고침. ⑤ Phase 7 D-08로 정함, 기준 앱 커밋 functions/src에 발송 코드 없음 → 그대로, 발송 기능을 만들 때 개정. ⑥ Claude in Chrome은 개인 계정 브라우저에만 연결돼 SlimPumpkin GA를 읽지 못함(개인 계정 GA의 이메일 수신 설정 창은 저장하지 않고 둠). 사용자가 SlimPumpkin GA dev 속성을 직접 보고 전함: 이벤트 데이터 보관 2개월, 사용자 데이터 보관 14개월, 새 사용자 활동 발생 시 재설정 켜짐(캡처), 이벤트 데이터 선택지 2개월·14개월뿐(표준 속성, 360 아님), BigQuery 링크 없음. 「최대 14개월」 전제 성립. 재설정이 켜져 있어 14개월은 마지막 활동부터 셈 — 문장 정밀화는 8.1에서. 데이터 목록 「확인할 것」 GA 두 행을 확인함으로 고침(prod 속성 생성 때·Phase 10 재확인). 07-VERIFICATION.md frontmatter에 보고서 제안 override를 이유만 「8.1로 넘김」으로 바꿔 더함(2026-11-30T06:34:34Z)"

### 4. 처리방침 #providers LINE 행(이메일: 지금 받지 않음)과 라이브 삭제 안내 #line 문장(「…프로필 사진, 이메일을 받습니다(제공에 동의한 경우)」)이 어긋나는 것을 어떻게 맞출지 정한다 (07-REVIEW WR-06)
expected: 사용자가 삭제 안내 #line을 처리방침·데이터 목록 구간 B와 같은 사실로 고치는 내용 커밋을 낼지, 그 시점(Phase 8 이전/함께)을 정한다. 처리방침 쪽 「받는 항목」 칸의 이메일 표기도 다음 개정 때 함께 볼지 정한다
result: pass
decision: "삭제 안내 #line은 테스트 5 결정 뒤 Phase 8 시작 전에 내용 커밋 한 건으로 고친다(예: 「LINE으로 로그인하면 러닝펜슬은 LINE 계정의 회원번호, 이름, 프로필 사진을 받습니다. 이메일은 지금 받지 않습니다.」). 처리방침 #providers 「받는 항목」 칸의 이메일 표기는 8.1 개정 때 함께 고친다"
note: "Claude가 데이터 목록 구간 B LINE 행(필수: 회원번호, 이름, 프로필 사진. 이메일: 지금 받지 않음 — LINE Email address permission Unapplied, D-28 ②), 처리방침 #providers 두 칸, 라이브 삭제 안내 #line 문장, 07-REVIEW WR-06 제안 문장을 보인 뒤 권고했고 사용자가 권고안을 골랐다. 권고 이유: 라이브 문서 둘이 다르고 한 문장 수정이라 8.1까지 미룰 이유가 적음. 처리방침 출력 변경은 개정 절차를 타므로 8.1. 답이 바뀌는 조건으로 LINE 이메일 권한 신청 계획을 함께 보였다"

### 5. 「법적 문서 개정 때 현행본 보관」 규칙(두 CLAUDE.md 작업 규칙)이 삭제 안내에도 적용되는지 정한다. 이번 단계는 라이브 삭제 안내(2026-11-27판)를 고쳐 updated를 2026-11-30으로 바꿨고 /data-deletion/2026-11-27/ 보관본은 만들지 않았다 (07-REVIEW WR-07)
expected: 사용자가 (가) 규칙 대상을 처리방침·약관(과 영문판)으로 좁혀 두 CLAUDE.md와 CONVENTIONS.md를 고친다 또는 (나) 2026-11-27판을 /data-deletion/2026-11-27/ 에 보관한다 가운데 하나를 고른다
result: pass
decision: "가 — 보관 규칙 대상을 처리방침·약관(과 영문판)으로 좁히고 삭제 안내는 보관하지 않는다고 적는다. 두 CLAUDE.md 방침 구간과 .planning/codebase/CONVENTIONS.md를 고치고 .claude/CLAUDE.md 생성 구간은 generate-claude-md로 다시 만든다. 이 문서 커밋은 테스트 4 삭제 안내 내용 커밋과 섞지 않고 먼저 낸다"
note: "Claude가 규칙 문장(CLAUDE.md:31, .claude/CLAUDE.md:27·201, CONVENTIONS.md:105)과 「법적 문서(처리방침·약관·삭제 안내)」 정의(CLAUDE.md:69, CONVENTIONS.md:81), 규칙 근거가 처리방침 조항(표준 지침 제21조, 작성지침 §24)이라는 것, 삭제 안내 이력(e9d9443 2026-11-27, e95432b 2026-11-30)과 이전 판이 공개 git 이력에 남는다는 것을 보인 뒤 (가)를 권했고 사용자가 권고안을 골랐다. 스토어·제공자 심사가 삭제 안내 이전 판을 요구하는지는 찾아보지 않았다(확신 낮음으로 밝힘)"

### 6. 기록으로만 뒷받침되는 계획 truth 18건(아래 표의 ? UNCERTAIN 행)을 받아들일지 정한다: 사용자 답·승인(콘솔 값 ②⑧⑨, 네이버클라우드 지시 ③⑦, 처리 근거·법적 구분 ⑤, 관리적 조치 ④, D-07 앱 작업 보고, 원고 approve, 세 번의 SHA 푸시 승인), 스크래치 도구 실행(p7-check·p7-privacy 양성·음성 대조, 원고 draft 판정, 두 엔진 × 두 폭 화면), Playwright 사본 복사, 앱 저장소 읽기만 함
expected: 각 결정·승인을 사용자가 직접 했고 07-EVIDENCE의 표식(CONSOLE_ANSWERS, NCP_ANSWERS=user-directed, INV_D_SHA, APP_WORK_HEAD, DRAFT_APPROVED, LIVE_PP·LIVE_DD·LIVE_P3 앞 승인 표식)과 같다
result: pass
note: "Claude가 07-EVIDENCE 표식(PROV_STYLE·G4_ENTITY·G5_* 와 CONSOLE_ANSWERS=reported, NCP_*=unknown과 NCP_ANSWERS=user-directed·NCP_DIRECTIVE, U3_SMALL·ONE_PERSON·ADM_* 답과 INV_D_SHA=1e6930c0d6eb, APP_WORK_HEAD=f2c86631410f, DRAFT_APPROVED·APPROVED_OBJ, PP_APPROVED=54e3bc9d12d8·DD_APPROVED=e95432b9c76b·P3_APPROVED=7fa681e80df4, PW_VERSION=1.59.1·PW_SOURCE=copy-p6)과 기록된 답을 묶음별 표로 보였고 사용자가 기억과 같다고 답했다. 2026-11-30 git으로 다시 확인: 세 푸시 SHA 모두 origin/main의 조상이고 origin/main = 7fa681e80df4, APP_WORK_HEAD는 앱 저장소에 있고 앱 HEAD의 조상. 스크래치 도구 실행은 기록과 결과물 기준으로 받아들임"

### 7. 아래 prohibitions_flagged의 판단 단계 금지 사항 38건을 항목마다 확인해 해결(resolved)로 둘지 정한다
expected: 항목마다 검증자의 비권위 판정과 근거를 보고 사람이 받아들이거나 되돌린다
result: pass
note: "사용자가 38건 모두 해결(resolved)로 받아들였다. Claude가 판정별로 묶어 보이고 모두 해결을 권함. A 지켜짐 27건(검증자가 git diff·grep으로 직접 본 13건과 비권위·기록 기준 14건). B 확인 불가 10건: 2026-11-30 다시 확인한 것 — 저장소에 package.json·lockfile 0(07-01 Playwright 사본), 앱 저장소에 p6·p7·scratch·site 이름 ref 0이고 작업 트리 변경은 앱 자신의 .claude/settings.json 하나(07-01·07-07 앱 쓰기 금지, 쓰기 주체는 가릴 수 없어 기록 기준), generate-claude-md 재실행 차이 0(07-13 생성 구간). 나머지 6건(게이트 답 대리 선택·짐작 금지, 원고 반영 순서, 변형 빌드 실제 값 금지, 승인 질문 실행자 권고 금지)은 테스트 6 이력 확인으로 받아들임. C 부분 확인 1건(07-03 데이터 목록 출처)은 8.1 재기준 때 다시 대조. 곁가지: 07-12 근거의 07-REVIEW WR-01은 리뷰 처리 기록에 open으로 남음(이 UAT 범위 밖)"

## Summary

total: 7
passed: 7
issues: 0
pending: 0
skipped: 0
blocked: 0

## Gaps
