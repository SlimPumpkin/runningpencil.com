---
status: testing
phase: 10-submission-readiness
source: [10-VERIFICATION.md]
started: 2026-12-06T15:39:24Z
updated: 2026-12-06T15:39:24Z
---

## Current Test

number: 1
name: 실기기 iPhone Safari에서 VoiceOver를 켜고 10-EVIDENCE.md 「VoiceOver 확인 안내 (D-20)」 순서대로 /privacy-policy/의 표 여섯과 /data-deletion/의 표 하나를 확인한다
expected: |
  표마다 VoiceOver가 표 이름(aria-label)을 읽고, 넓은 표는 세 손가락 쓸기로 표 안에서만 가로로 밀리며, 한 손가락 오른쪽 쓸기로 표 다음 요소로 넘어간다
awaiting: user response

## Tests

### 1. 실기기 iPhone Safari에서 VoiceOver를 켜고 10-EVIDENCE.md 「VoiceOver 확인 안내 (D-20)」 순서대로 /privacy-policy/의 표 여섯과 /data-deletion/의 표 하나를 확인한다
expected: 표마다 VoiceOver가 표 이름(aria-label)을 읽고, 넓은 표는 세 손가락 쓸기로 표 안에서만 가로로 밀리며, 한 손가락 오른쪽 쓸기로 표 다음 요소로 넘어간다
result: [pending]

### 2. CONSOLE-CHECKLIST.md 「스토어 설명 문구 초안」 절을 읽는다
expected: Play 짧은 설명·App Store 부제·프로모션 텍스트·키워드·전체 설명이 홈페이지 소개 범위 안이고, 앱에 없는 기능이나 과장이 없으며, 그대로 콘솔에 넣어도 되는 말투다
result: [pending]

### 3. 첫 제출 때 「지금 열린 심사」 표에 한 행을 더하고, 결과가 나오기 전까지 사이트 출력이 바뀌는 푸시를 하지 않는 운영을 실제로 따른다 (10-03 backstop truth)
expected: 여러 콘솔 심사가 함께 열려도 콘솔마다 한 행이 있고, 열린 행이 있는 동안 출력 변경 푸시가 없다
result: [pending]

### 4. 10-VERIFICATION.md 「금지 사항(prohibitions)」 표의 flagged 항목 아홉을 확인한다 (10-02~10-05에서 넘어온 다섯, 10-06·10-07에서 새로 넷)
expected: 각 항목이 지켜졌다고 사람이 확인한다. 특히 10-06 「결정 checkpoint를 새로 만들지 않음」에 대해 실행 중 사용자 결정 둘(iCloud+ 구독, 메일함 ①의 판정 낱말 「묶음으로 읽음」)이 허용 범위였는지, D-31 「메일함 이름 미기재」가 비공개 메모 기준으로 0인지
result: [pending]

## Summary

total: 4
passed: 0
issues: 0
pending: 4
skipped: 0
blocked: 0

## Gaps
