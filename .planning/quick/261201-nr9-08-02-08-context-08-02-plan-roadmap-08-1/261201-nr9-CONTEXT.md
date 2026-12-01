# Quick 261201-nr9: 기록 중 안내 결정을 08-02 전에 문서에 반영 - Context

**Gathered:** 2026-12-01
**Status:** Ready for planning (사용자 결정은 끝났고 다시 묻지 않음)

<domain>
## 할 일

08-02(위치약관 원고)를 실행하기 전에, 이미 정한 결정을 문서 네 개에 반영합니다. 사이트 출력은 바꾸지 않습니다.

1. `.planning/baseline/DATA-INVENTORY.md` (가장 먼저, 따로 커밋)
2. `.planning/phases/08-terms-location-terms/08-CONTEXT.md`
3. `.planning/phases/08-terms-location-terms/08-02-PLAN.md`
4. `.planning/ROADMAP.md` §Phase 08.1 (이 작업의 대상이므로 고칩니다)

`privacy-policy/`, `location-terms/`, 그 밖의 사이트 파일, `scripts/`, 앱 저장소는 고치지 않습니다. 08-02는 이 작업에서 실행하지 않습니다. 푸시하지 않습니다.

</domain>

<decisions>
## 사용자 결정 (2026-12-01, 잠김)

- **결정 1:** 기록 중 안내(내 위치, 진행률, 코스 이탈)를 위치약관에는 처음부터 넣고, 처리방침은 08.1에서 맞춥니다. 사용자가 Claude의 추천안을 골랐습니다(확신 중간).
- **결정 2 (함께 권한 조건):** 08.1이 라이브에 올라가기 전에는 지인을 초대하지 않습니다. 앱 08-21의 시작 조건입니다. 앱 08-20 전에 확정한 코드의 커밋을 받아 08.1을 하고, 08.1을 라이브에서 확인한 뒤 앱 08-21을 시작합니다.
- 요금은 무료로 유지합니다(D-57). 다시 묻지 않습니다.

</decisions>

<facts>
## 확인한 앱 사실

앱 저장소 `~/dv/woody/running_pencil`은 읽기만 합니다. 2026-12-01에 앱 `b5374f35`에서 확인했고, 그날의 HEAD `66d76acc`까지 `lib`, `packages`, `functions/src`, `firestore.rules`는 바뀌지 않았습니다.

아래 파일 가운데 `run_session_notifier.dart`와 `app_ko.arb`는 데이터 목록의 기준 앱 커밋 `f2c86631`과 다릅니다. 나머지는 두 커밋에서 같습니다. 이 가운데 데이터 목록에 새로 인용하는 것은 `app_ko.arb`뿐입니다.

계획 단계에서 찾은 것(기록 중 지도에 그리는 이동한 선, 보충 근거)은 PLAN Task 1의 2번에 있습니다. 2026-12-01에 앱 코드에서 다시 확인했고, 데이터 목록에 함께 적습니다.

기록 중 화면은 기기의 위치 서비스에서 받은 위치로 아래를 보여 줍니다. 진행률, 이탈, 반환 구간, 방향, 거리, 시간, 페이스, 띠의 판단은 기기에서 계산합니다.

| 보여 주는 것 | 동작 | 근거 |
|---|---|---|
| 내 위치 점과 따라가기 | 받은 위치를 네이버 지도 SDK의 내 위치 표시(`setPosition`)에 넣음. 따라가기를 켜면 지도 카메라도 그 위치로 옮김 | `lib/shared/map/run_location_tracker.dart:72-73`, `lib/shared/map/run_location_tracker.dart:107-126`, `lib/shared/map/run_map_view.dart:344-360`, `lib/shared/map/run_map_view.dart:265` |
| 진행률, 지나온 구간 | 지나간 코스 지점 수를 전체 지점 수로 나눈 비율을 숫자와 막대로 보여 줌. 지도에는 지나온 코스 구간을 칠함 | `lib/features/runs/domain/run_session_reducer.dart:253-315`, `lib/features/runs/domain/run_session_reducer.dart:512-522`, `lib/features/runs/presentation/_widgets/run_stats_panel.dart:66-125` |
| 코스 이탈 | 방향이 정해진 뒤, 다음 지점에서 60m 넘게 떨어진 상태가 10초 이상 이어지면 「코스를 벗어났어요」와 다음 지점까지의 거리를 보여 줌. 반환 구간 띠가 걸려 있는 동안에는 다음 지점 대신 코스 끝점까지 거리를 잼 | `lib/features/runs/domain/run_session_reducer.dart:410-430`, `lib/features/runs/domain/run_session_policy.dart:8-15`, `lib/features/runs/presentation/_widgets/run_banner_view.dart:86-95`, `lib/l10n/app_ko.arb:562` |
| 반환 구간 | 열린 코스의 첫 구간 끝에 가까워지면 「반환 구간에 들어왔어요」를 보여 줌 | `lib/features/runs/domain/run_session_reducer.dart:444-470` |
| 방향과 시작·끝 표시 | 지도에 진행 방향 꺾쇠와 시작(S)·끝(E) 표시를 그림 | `lib/features/runs/domain/run_scene_builder.dart:65-182` |
| 거리, 움직인 시간, 평균 페이스 | 받은 위치로 계산해 보여 줌 | `lib/features/runs/presentation/_widgets/run_stats_panel.dart:126-165` |
| 위치 상태 | 마지막 위치의 정확도가 낮으면 「GPS 신호가 약해요」(화면 문구 그대로), 위치가 한동안 들어오지 않으면 「추적이 끊겼을 수 있어요」를 보여 줌 | `lib/features/runs/domain/run_session_reducer.dart:211-230`, `lib/features/runs/domain/run_session_reducer.dart:489-506` |

저장과 전송에 관한 사실:
- 코스 이탈 여부와 다음 지점까지의 거리를 저장하는 코드는 찾지 못했습니다. 저장하는 기록은 `buildRunRecord`가 만들고, 거기에 이 두 값이 없습니다(`lib/features/runs/domain/run_record_builder.dart:50-98`).
- 거리, 움직인 시간, 지나간 지점의 비율(`checkpointHitRatio`), 방향은 기록을 저장할 때 `runs/{runId}`에 들어갑니다. 구간 C의 기존 행에 이미 있으므로 그 행을 가리킵니다.
- 기록이 끝날 때 `funnel_run_end` 이벤트를 남기는 코드가 있고, 매개변수는 코스 id와 완주 여부(`outcome`)입니다(`lib/features/runs/application/run_session_notifier.dart:520-537`). 실제 전송은 확인하지 않았습니다. `funnel_*` 이벤트는 ROADMAP §08.1에 이미 있으므로 데이터 목록의 이벤트 행을 이 작업에서 고치지 않습니다. SUMMARY에 08.1에서 볼 일로만 남깁니다.
- 서버의 확인자료에 남는 목적은 `run_completion_and_history`(완주 판정 · 기록 보관)입니다(`functions/src/running_pencil/location_use_records/location_use_record.ts:44`). 앱의 이 값은 지금 바꾸지 않습니다.
- 네이버 지도 SDK가 무엇을 보내는지는 확인하지 못했습니다(D-52).

</facts>

<edits>
## 고칠 자리

**데이터 목록 (먼저, 따로 커밋)**
- 머리에 「기록 중 안내 반영 (quick 261201-nr9, 2026-12-01)」 문단을 더합니다. 고친 자리, 확인한 앱 커밋, 기준 커밋과 다른 파일을 적습니다. 기준 앱 커밋은 `f2c86631` 그대로 두고 재기준은 08.1에서 합니다.
- 「근거로 삼은 경로」에 새로 인용한 파일을 더합니다. 이미 있는 경로는 다시 넣지 않습니다.
- 구간 C 「위치를 읽는 세 시점」의 「기록 중」 행에서 용도에 기록 중 안내를 더하고, 표 아래에 「기록 중 안내」 불릿을 두어 위 표의 사실을 **모두** 적습니다.
- 「기기에서 계산한다」까지만 씁니다. 기록 중 안내가 「기기 밖으로 나가지 않는다」거나 「전송하지 않는다」고 쓰지 않습니다. 「저장하지 않는다」 대신 「저장하는 코드는 찾지 못했다」고 씁니다.
- 「기록 중」 행의 저장 여부 칸에 있는 「이 궤적만 `runs/{runId}.path`로 저장」은 그대로 둡니다. 행 번호는 편집하면서 앱 코드에서 한 번 더 확인합니다.

**08-CONTEXT.md**
- D-65 끝에 「2026-12-01 덧붙임(기록 중 안내, quick 261201-nr9)」을 더합니다. 위치약관의 「처리 목적(기록)」에만 기록 중 안내를 더하고, 08.1까지 이 부분만 라이브 처리방침보다 넓습니다. 그 밖의 이용, 장소 검색, 보유 기간, 제3자 제공, 통보는 그대로 라이브 `#location`을 따릅니다. 결정 2도 적습니다.
- 「앱 세션이 알아야 할 것」과 「08.1에서 다룰 것」에 짧게 반영합니다. 앱에는 2026-12-01에 이미 전했고 답은 아직 없습니다.
- D-62와 D-63 목록의 모양은 바꾸지 않습니다. `08-page.sh`가 이 목록을 읽으므로, 고친 뒤에도 16개와 18개가 뽑혀야 합니다.

**08-02-PLAN.md**
- 30행(must_haves), 84행, 90행(`#service`), 267행(acceptance), 283행(Task 2 action)에서 「라이브 `#location`과 같다」를 결정 1에 맞춥니다. 92행(`#retention`)의 「같은 목적과 기간」도 확인해, 목적이 같다고 읽히면 고칩니다. 보유 기간은 라이브와 같습니다.
- `#service`에는 데이터 목록 「기록 중 안내」에 있는 사실만 쓰게 하고, 내 위치·진행률·코스 이탈은 반드시 넣게 합니다. 나머지(반환 구간 등)는 원고에서 고르고 Task 2에서 사용자에게 보입니다.
- Task 2에서는 라이브 처리방침과 일부러 다르게 쓴 부분(기록 중 안내)과, 08.1에서 처리방침을 맞추고 그 전에는 지인을 초대하지 않는다는 점을 따로 보입니다. 결정 1을 다시 묻지는 않습니다.
- `#!/usr/bin/env bash` 줄부터 `# 끝: 08-page.sh` 줄까지는 **한 바이트도 바꾸지 않습니다.** 편집 전 추출본의 SHA-256은 `476a110ced7db2914631bf595c9e9612c57eb1d6b58dfac0d36bca1b2316ddb0`입니다.
- front matter는 YAML로 읽혀야 하고, 과제와 필드의 구조는 그대로 둡니다.

**ROADMAP.md §Phase 08.1**
- Notes의 「기록 중 안내(진행률, 코스 이탈)를 처리 목적에 넣을지는 앱과 함께 확인합니다. …」 두 문장을 「기록 중 안내를 처리방침의 처리 목적에 넣는다. 위치약관에는 Phase 8에서 먼저 넣는다. 서버 확인자료의 목적은 완주 판정과 기록 보관이므로, 그대로 둘지 앱과 함께 확인한다」는 내용으로 바꿉니다.
- 성공 기준 7번을 더합니다: 처리방침의 처리 목적에 기록 중 안내가 있고 위치약관과 맞는다.
- 순서를 적습니다: 앱이 08-20 전에 확정한 코드의 커밋을 알림 → 08.1을 라이브에서 확인 → 앱 08-21(지인 초대). 헤딩 모양과 기존 번호는 바꾸지 않습니다.

</edits>

<rules>
## 지킬 것

- 저장소가 공개되어 있으므로 추적하는 파일과 커밋 메시지에는 **정한 결과와 앱 사실만** 적습니다. 사업자 값은 적지 않습니다.
- 커밋하기 전에 추가한 줄을 모두 읽고, `prepare/publish-deny.txt`(커밋하지 않는 파일)의 각 줄이 추가한 줄에 없는지 확인합니다. 이 파일의 내용은 출력하지 않습니다.
- 문서와 커밋 제목·본문은 한국어로 씁니다(커밋 prefix는 영어). 커밋은 데이터 목록 하나, 나머지 세 문서 하나로 나눕니다.
- 검사 명령은 bash에서 돌아야 합니다. `bash -c '...'`로 쓰고 변수는 모두 따옴표로 감쌉니다.
- 주소는 저장소 루트를 기준으로 쓴 경로로 적습니다.

</rules>
