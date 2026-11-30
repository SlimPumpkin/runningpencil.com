---
status: testing
phase: 07-privacy-policy-rewrite
source: [07-VERIFICATION.md]
started: 2026-11-30T04:09:25Z
updated: 2026-11-30T04:09:25Z
---

## Current Test

number: 1
name: 실기기 iPhone의 iOS Safari에서 VoiceOver를 켜고 https://runningpencil.com/privacy-policy/ 의 처리 위탁(#processors)·국외 이전(#transfer)·로그인 제공자별로 받는 정보(#providers) 표를 읽는다. 외부 키보드나 VoiceOver 탐색으로 각 표 감싸개(figure)에 닿고, 6열 국외 이전 표를 가로로 밀어 본다
expected: |
  VoiceOver가 각 표를 표로 읽고(머리 칸과 칸 내용), figure의 이름(aria-label)을 읽으며, 넓은 표는 figure 안에서만 가로로 밀리고 더 밀 수 있는 쪽 가장자리에 옅은 그림자가 보인다. 페이지 전체는 가로로 밀리지 않는다
awaiting: user response

## Tests

### 1. 실기기 iPhone의 iOS Safari에서 VoiceOver를 켜고 https://runningpencil.com/privacy-policy/ 의 처리 위탁(#processors)·국외 이전(#transfer)·로그인 제공자별로 받는 정보(#providers) 표를 읽는다. 외부 키보드나 VoiceOver 탐색으로 각 표 감싸개(figure)에 닿고, 6열 국외 이전 표를 가로로 밀어 본다
expected: VoiceOver가 각 표를 표로 읽고(머리 칸과 칸 내용), figure의 이름(aria-label)을 읽으며, 넓은 표는 figure 안에서만 가로로 밀리고 더 밀 수 있는 쪽 가장자리에 옅은 그림자가 보인다. 페이지 전체는 가로로 밀리지 않는다
result: [pending]

### 2. 앱 저장소 현재 HEAD(36e15dab8f61)가 기준 앱 커밋(f2c86631410f) 뒤에 더한 「의견 보내기」(Firestore `feedback/{id}`: uid, 의견 글 1~1000자, 앱 버전, OS 종류, OS 버전, 만든 시각) 처리를 어떻게 다룰지 정한다
expected: 사용자가 (가) 이 기능이 들어간 앱을 배포하기 전에 데이터 목록을 재기준하고 처리방침을 개정한다(개정 규칙대로 현행본을 /privacy-policy/2026-11-30/ 에 보관, 변경 전·후 비교 공개), (나) 이 기능을 출시 빌드에서 빼거나 미룬다, (다) 다른 처리 가운데 하나를 고르고, 처리방침 개정을 다룰 단계를 정한다
result: [pending]

### 3. 07-09 승인 때 사용자가 알고 받아들인 열린 항목들을 처리방침에 그대로 둘지 정한다: ① 둘러보기(익명) 계정의 Firebase Auth 레코드 보유 기간이 #retention에 없음 ② Firebase Authentication 사용자 에이전트를 #items·#transfer에 적었지만 #retention에 기간이 없음 ③ 경로 계산 서버 접속 기록 보존 기간 미확인 ④ dev_tools_test_event 출시 빌드 노출 미확인 ⑤ 마케팅 발송 기능 미확인(목적만 적음) ⑥ #retention 「최대 14개월」의 전제인 Analytics 속성이 360이 아니고 BigQuery 내보내기가 꺼져 있음(데이터 목록 「확인할 것」이 Phase 7을 막는 행으로 남아 있고 07-EVIDENCE에 답이 없음)
expected: 항목마다 사용자가 (가) 지금처럼 두고 확인 시점을 정한다(아래 override 제안 참고) 또는 (나) 처리방침 개정 대상으로 넘긴다 가운데 하나를 고른다
result: [pending]

### 4. 처리방침 #providers LINE 행(이메일: 지금 받지 않음)과 라이브 삭제 안내 #line 문장(「…프로필 사진, 이메일을 받습니다(제공에 동의한 경우)」)이 어긋나는 것을 어떻게 맞출지 정한다 (07-REVIEW WR-06)
expected: 사용자가 삭제 안내 #line을 처리방침·데이터 목록 구간 B와 같은 사실로 고치는 내용 커밋을 낼지, 그 시점(Phase 8 이전/함께)을 정한다. 처리방침 쪽 「받는 항목」 칸의 이메일 표기도 다음 개정 때 함께 볼지 정한다
result: [pending]

### 5. 「법적 문서 개정 때 현행본 보관」 규칙(두 CLAUDE.md 작업 규칙)이 삭제 안내에도 적용되는지 정한다. 이번 단계는 라이브 삭제 안내(2026-11-27판)를 고쳐 updated를 2026-11-30으로 바꿨고 /data-deletion/2026-11-27/ 보관본은 만들지 않았다 (07-REVIEW WR-07)
expected: 사용자가 (가) 규칙 대상을 처리방침·약관(과 영문판)으로 좁혀 두 CLAUDE.md와 CONVENTIONS.md를 고친다 또는 (나) 2026-11-27판을 /data-deletion/2026-11-27/ 에 보관한다 가운데 하나를 고른다
result: [pending]

### 6. 기록으로만 뒷받침되는 계획 truth 18건(아래 표의 ? UNCERTAIN 행)을 받아들일지 정한다: 사용자 답·승인(콘솔 값 ②⑧⑨, 네이버클라우드 지시 ③⑦, 처리 근거·법적 구분 ⑤, 관리적 조치 ④, D-07 앱 작업 보고, 원고 approve, 세 번의 SHA 푸시 승인), 스크래치 도구 실행(p7-check·p7-privacy 양성·음성 대조, 원고 draft 판정, 두 엔진 × 두 폭 화면), Playwright 사본 복사, 앱 저장소 읽기만 함
expected: 각 결정·승인을 사용자가 직접 했고 07-EVIDENCE의 표식(CONSOLE_ANSWERS, NCP_ANSWERS=user-directed, INV_D_SHA, APP_WORK_HEAD, DRAFT_APPROVED, LIVE_PP·LIVE_DD·LIVE_P3 앞 승인 표식)과 같다
result: [pending]

### 7. 아래 prohibitions_flagged의 판단 단계 금지 사항 38건을 항목마다 확인해 해결(resolved)로 둘지 정한다
expected: 항목마다 검증자의 비권위 판정과 근거를 보고 사람이 받아들이거나 되돌린다
result: [pending]

## Summary

total: 7
passed: 0
issues: 0
pending: 7
skipped: 0
blocked: 0

## Gaps
