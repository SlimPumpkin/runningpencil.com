---
status: testing
phase: 08-terms-location-terms
source: [08-VERIFICATION.md]
started: 2026-12-01T15:12:48Z
updated: 2026-12-01T15:12:48Z
---

## Current Test

number: 1
name: 라이브 랜딩과 다른 다섯 페이지에서 푸터 링크를 보고 Tab 키로 하나씩 옮긴다. `/location-terms/` 목차에서 권리 조항도 연다
expected: |
  링크 다섯 개의 순서와 두 링크의 노란 강조, 포커스 테두리가 잘 보인다. 철회, 일시 중지, 열람·고지·정정 요구 방법을 찾을 수 있다
awaiting: user response

## Tests

### 1. 라이브 랜딩과 다른 다섯 페이지에서 푸터 링크를 보고 Tab 키로 하나씩 옮긴다. `/location-terms/` 목차에서 권리 조항도 연다
expected: 링크 다섯 개의 순서와 두 링크의 노란 강조, 포커스 테두리가 잘 보인다. 철회, 일시 중지, 열람·고지·정정 요구 방법을 찾을 수 있다
result: [pending]

### 2. 라이브 `/terms/`를 처음부터 끝까지 보고 위치약관·처리방침·삭제 안내·신고 링크를 연다. 푸터 링크 다섯 개도 다시 연다
expected: 포인트와 굿즈가 없고 공개 코스, 지도 출처와 이용 정보가 잘 읽힌다. 다섯 문서에 미완성 표시가 없고 모두 열린다
result: [pending]

### 3. `08-EVIDENCE.md`의 승인·전달 기록이 기억과 같은지 확인한다. 두 약관 원고 승인(08-02·08-05), 두 푸시의 SHA 승인(08-03·08-06), 앱 세션에 전달한 일(08-04), 앱 저장소는 읽기만 했다는 기록(08-01·08-04)이다
expected: 위 기록이 실제와 같다. 다르면 다른 부분을 적는다
result: [pending]

### 4. `08-VERIFICATION.md`의 `prohibitions`에 있는 금지 사항 네 건을 두 약관 본문과 나란히 보고 건마다 확인한다
expected: 네 건 모두 지켜졌다고 확인한다. 아니면 해당 문장을 짚는다
result: [pending]

## Summary

total: 4
passed: 0
issues: 0
pending: 4
skipped: 0
blocked: 0

## Gaps
