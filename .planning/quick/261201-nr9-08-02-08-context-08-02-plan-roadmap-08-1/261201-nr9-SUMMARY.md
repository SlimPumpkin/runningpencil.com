---
phase: quick-261201-nr9
plan: 01
status: complete
subsystem: docs
tags: [data-inventory, location-terms, roadmap]
requires:
  - "quick 261201-i2q의 데이터 목록과 라이브 처리방침 #location"
provides:
  - "데이터 목록 구간 C 「기록 중 안내」의 사실과 근거"
  - "08-CONTEXT D-65의 기록 중 안내 덧붙임"
  - "기록 중 안내를 넣도록 고친 08-02-PLAN"
  - "ROADMAP §08.1 성공 기준 7번과 앱 08-21 앞의 순서"
affects: [08-02, "08.1"]
tech-stack:
  added: []
  patterns: []
key-files:
  created: []
  modified:
    - .planning/baseline/DATA-INVENTORY.md
    - .planning/phases/08-terms-location-terms/08-CONTEXT.md
    - .planning/phases/08-terms-location-terms/08-02-PLAN.md
    - .planning/ROADMAP.md
decisions:
  - "위치약관의 처리 목적(기록)에만 기록 중 안내(내 위치, 진행률, 코스 이탈)를 처음부터 넣고, 처리방침은 08.1에서 맞춘다 (사용자 결정 1)"
  - "08.1이 라이브에 올라가기 전에는 지인을 초대하지 않는다. 앱 08-21은 08.1을 라이브에서 확인한 뒤 시작한다 (사용자 결정 2)"
metrics:
  completed: 2026-12-01
actuals:
  tokens: 2196
  tasks: 2
  commits: 2
plan_head_before: b358d5642277d1bdd41306351a80d86d940b95b6
plan_head_after: d30ddcb98cbe538e2ef280a803b8a604fdac66b9
---

# Quick 261201-nr9: 기록 중 안내 결정을 08-02 전에 문서에 반영 Summary

기록 중 안내의 사실을 앱 `b5374f35`에서 다시 확인해 데이터 목록에 먼저 적었습니다. 이어서 위치약관에만 먼저 넣는다는 결정을 08-CONTEXT, 08-02-PLAN, ROADMAP §08.1에 반영했습니다. 사이트 출력, 스크립트, 앱 저장소는 바꾸지 않았습니다. 푸시하지 않았고 08-02도 실행하지 않았습니다.

## 커밋

| 과제 | 커밋 | 파일 |
|---|---|---|
| 1 | `4f9b051` | `.planning/baseline/DATA-INVENTORY.md` |
| 2 | `d30ddcb` | `.planning/ROADMAP.md`, `.planning/phases/08-terms-location-terms/08-02-PLAN.md`, `.planning/phases/08-terms-location-terms/08-CONTEXT.md` |
| 실행 뒤 수정 | `b735761` | `.planning/ROADMAP.md`, `.planning/phases/08-terms-location-terms/08-CONTEXT.md` |

과제의 두 커밋은 커밋하기 전에 `scripts/check-site.sh`, 내용 점검, 낱말 점검을 통과시켰습니다. 추가한 줄도 모두 읽고 CONTEXT 「지킬 것」과 대조했습니다.

## 고친 자리

- **데이터 목록:** 머리 문단(53행), 「근거로 삼은 경로」의 새 파일 여섯(182~187행), 「기록 중」 행의 용도 칸(290행), 「기록 중 안내」 불릿(300행)입니다. 기준 앱 커밋은 `f2c86631` 그대로입니다.
- **08-CONTEXT:** D-65의 덧붙임(212행), 「앱 세션이 알아야 할 것」 9번(293행), 「08.1에서 다룰 것」(431행)입니다. D-62와 D-63 목록은 16개와 18개 그대로입니다.
- **08-02-PLAN:** 30, 84, 90, 92, 267, 283행입니다. `08-page.sh` 원문의 SHA-256은 편집 전과 같습니다.
- **ROADMAP §08.1:** 성공 기준 7번(456행)과 Notes(458행)입니다.

## 앱 사실 확인

- CONTEXT 표와 PLAN의 보충 근거를 `b5374f35`에서 모두 다시 읽었고, 사실은 모두 같았습니다.
- 줄 범위의 끝이 코드 블록의 끝과 맞지 않은 곳은 범위를 맞췄습니다: `run_map_view.dart:344-359`, `run_session_reducer.dart`의 `211-227`, `444-471`, `489-507`, `512-521`, `run_session_policy.dart:8-13`, `run_scene_builder.dart:65-181`. 코스 이탈 띠와 문구의 근거(`run_banner_view.dart:86-95`, `app_ko.arb:562`)는 띠 전체의 근거(`run_banner_view.dart:73-101`, `app_ko.arb:560-563`)에 들어 있습니다.
- PLAN에 없던 근거 셋을 더했습니다. 모두 `run_session_reducer.dart`에 있습니다. 받은 위치와 정확도 기준을 나누는 곳(`253-264`), 정확도 기준을 통과한 위치로만 이탈을 재는 곳(`265-269`), 끊긴 구간을 나누는 곳(`372-396`)입니다.
- 이동한 선과 지나온 코스 구간을 그리는 코드에는 화면 종류에 따른 조건이 없습니다. 기록 중 화면(`run_screen.dart`)이 `buildRunScene`의 장면을 이 지도에 넘기는 것도 읽었습니다(데이터 목록에는 인용하지 않음).
- 인용한 파일 가운데 `f2c86631`과 `b5374f35`에서 다른 것은 `app_ko.arb` 하나입니다.
- 인용한 파일은 `b5374f35`와 앱 HEAD에서 모두 같습니다. 처음에는 앱 HEAD `66d76acc`와 비교했습니다. 그 뒤 앱 HEAD가 `48ceb42e`로 바뀌어 다시 확인했고, `lib`, `packages`, `functions/src`, `firestore.rules`에 바뀐 파일은 없습니다.

## 점검 결과

| 점검 | 결과 |
|---|---|
| `PASS inventory` | 통과 |
| `PASS inventory commit` | 통과 |
| `PASS 08-02-PLAN` | 통과 |
| `PASS 08-CONTEXT ROADMAP` | 통과 |
| `PASS commits` | 통과 |
| `PASS words` (두 커밋 전, 둘째 커밋 뒤, 이 문서를 쓴 뒤) | 통과 |
| `scripts/check-site.sh HEAD` | `check-site: 통과 (커밋 d30ddcb98cbe, jekyll 3.10.0)` |

점검 명령은 PLAN에 적힌 그대로 실행했습니다.

## Deviations from Plan

계획대로 실행했습니다. 위 「앱 사실 확인」에 적은 줄 범위와 보충 근거 말고는 다른 점이 없습니다. 시작 시각을 기록하지 않아 걸린 시간은 적지 않았습니다. 상태 갱신과 작업 폴더 커밋은 오케스트레이터가 하므로 하지 않았습니다. STATE.md와 REQUIREMENTS.md는 고치지 않았고, LOC-02를 완료로 표시하지 않았습니다.

## 실행 뒤 고친 것 (오케스트레이터, `b735761`)

과제를 실행하는 동안 앱이 이 요청을 08-20·08-21 계획에 반영했습니다(앱 quick 261201-nt4, `de4fe070`·`48ceb42e`). 앱의 기록을 읽고 두 문서를 고쳤습니다.

- **서로 기다리던 순서:** 앱 08-20은 확인자료의 값에 대한 사이트의 답을 받은 뒤 코드를 확정합니다. 과제 2에서는 이 답을 08.1에서 정한다고 적었는데, 08.1은 확정한 커밋이 있어야 시작합니다. 그래서 앱이 코드를 확정하기 전에 답하도록 고쳤습니다(08-CONTEXT 「앱 세션이 알아야 할 것」 9번, ROADMAP §08.1 Notes).
- **게시 알림:** 08.1 게시를 앱에 알릴 때 사이트가 확인한 앱 커밋을 함께 적습니다. 앱은 이 커밋이 확정한 커밋과 같은지 봅니다. 확정한 뒤에는 빌드 번호만 바뀌고, 다른 코드가 바뀌면 앱이 새 커밋을 알립니다.
- **앱의 답:** 9번의 「답은 아직 없습니다」를 앱이 반영한 사실로 바꿨습니다.

위 「점검 결과」는 `d30ddcb`에서 돌린 결과입니다. 이 수정으로 문서 커밋이 하나 늘고 「답은 아직 없」이라는 글이 없어졌으므로, PLAN의 `PASS 08-CONTEXT ROADMAP`과 `PASS commits`는 지금 다시 돌리면 실패합니다. 수정한 뒤에는 D-62 16개와 D-63 18개, §08.1 성공 기준 7개, 추가한 줄의 낱말 점검, `scripts/check-site.sh`를 다시 확인했습니다.

## 앱이 코드를 확정하기 전에 할 일

- 확인자료의 값을 그대로 둘지 조사하고 사용자가 정한 뒤 앱에 답합니다.

## 08.1에서 볼 일

- `funnel_run_end`: 기록이 끝날 때 이 이벤트를 남기는 코드가 있습니다. 매개변수는 코스 id와 완주 여부(`outcome`)입니다(앱 `b5374f35`의 `lib/features/runs/application/run_session_notifier.dart:520-537`). 실제 전송은 확인하지 않았습니다. `funnel_*` 이벤트는 ROADMAP §08.1에 이미 있으므로 데이터 목록에는 적지 않았습니다.

## 다음 할 일

- 08-02(위치약관 원고)

## Self-Check: PASSED

- 고친 파일 네 개가 있고, 커밋 `4f9b051`와 `d30ddcb`가 HEAD 이력에 있습니다.
- 데이터 목록 커밋이 문서 세 개의 커밋보다 먼저이고, 두 커밋은 `origin/main`에 없습니다. 실행 뒤 수정 `b735761`도 로컬에만 있습니다.
