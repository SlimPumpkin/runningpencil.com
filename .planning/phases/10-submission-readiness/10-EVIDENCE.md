# Phase 10 확인 기록 (Evidence)

이 파일은 Phase 10 점검 스크립트(`10-verify.sh`)가 읽는 값과 확인 기록을 담는다. 스크립트가 읽는 값은 줄 머리에 이름과 값을 등호로 이어(`이름=값`) 적고, 같은 이름이 여러 번 나오면 마지막 값을 쓴다. 이름은 `PHASE_BASE`, `MILESTONE_BASE`, `LIVE_ORIGIN`, `TOOL_SHA`, `DOCS_SHA`, `INVENTORY_SHA`, `BASELINE_SHA`, `CONSOLE_READ`, `CHECKLIST_SHA`, `RELAY_DATE`, `RELAY_SOURCES`, `RELAY_SPF_MARK`, `RELAY_RETURN_PATH`, `RELAY_SPF`, `RELAY_DKIM`, `RELAY_DKIM_D`, `RELAY_RESULT`, `RELAY_CLEANUP`, `RELAY_SHA`, `PUSH_BASE`, `PUSH_SHA`, `PUSH_APPROVED`, `LIVE`이다. 해시는 40자, 날짜는 `YYYY-MM-DD`(KST)로 적는다. `_data/company.yml`의 값, 콘솔 식별자, 계정 이메일, 로컬 경로는 이 파일에 적지 않고, 값은 키 이름으로만 가리킨다. 설명 글에서는 이름을 줄 머리에 두지 않는다.

## 10-01 라이브 확인

- 이 단계를 시작할 때의 HEAD(단계 시작 기록 커밋)를 아래에 적는다.

PHASE_BASE=8e0132bf0c3e4531ea09c291985bbf4d1f9b75a4

- 마일스톤 시작 커밋(D-25)은 2026-11-14 「docs: 프로젝트 초기화」로 첫 GSD 커밋이다. 그 앞 커밋 `c4cb26d`가 마일스톤 전 마지막 사이트 변경이고, 두 커밋의 `.planning` 밖 차이는 `_config.yml` 한 줄이다(10-RESEARCH 「마일스톤 시작 대비 경로 대조」).

MILESTONE_BASE=3530c42e0e97c8d98fc7ce4025e070e7b5ac7308

- 2026-12-06(Task 1): 지금 라이브인 원격 main을 아래에 적는다. 이 커밋의 사이트 빌드는 이미 끝나 있었고(빌드 대기 0회), `bash scripts/check-live.sh`가 대장 라이브 행 10개를 리디렉션 없이 200으로, 고정 여섯 경로의 제목을 기대값과 같게 받아 통과했다(종료 코드 0). `livecheck`의 음성 N1(대장 사본의 `/terms/` 행 끝 슬래시를 지움)은 종료 코드 1과 `terms: 301`로 실패했다. 유출 점검은 원격 main 뒤 커밋 37개에서 0건이고, 고정 예외는 3줄(10-CONTEXT·10-RESEARCH·10-VALIDATION 한 줄씩)이다.

LIVE_ORIGIN=ead9cdaa98f5e9026fdea069476b41cfafe8c2fc
