# Phase 10 확인 기록 (Evidence)

이 파일은 Phase 10 점검 스크립트(`10-verify.sh`)가 읽는 값과 확인 기록을 담는다. 스크립트가 읽는 값은 줄 머리에 이름과 값을 등호로 이어(`이름=값`) 적고, 같은 이름이 여러 번 나오면 마지막 값을 쓴다. 이름은 `PHASE_BASE`, `MILESTONE_BASE`, `LIVE_ORIGIN`, `TOOL_SHA`, `DOCS_SHA`, `INVENTORY_SHA`, `BASELINE_SHA`, `CONSOLE_READ`, `CHECKLIST_SHA`, `RELAY_DATE`, `RELAY_SOURCES`, `RELAY_SPF_MARK`, `RELAY_RETURN_PATH`, `RELAY_SPF`, `RELAY_DKIM`, `RELAY_DKIM_D`, `RELAY_RESULT`, `RELAY_CLEANUP`, `RELAY_SHA`, `PUSH_BASE`, `PUSH_SHA`, `PUSH_APPROVED`, `LIVE`이다. 해시는 40자, 날짜는 `YYYY-MM-DD`(KST)로 적는다. `_data/company.yml`의 값, 콘솔 식별자, 계정 이메일, 로컬 경로는 이 파일에 적지 않고, 값은 키 이름으로만 가리킨다. 설명 글에서는 이름을 줄 머리에 두지 않는다.

## 10-01 라이브 확인

- 이 단계를 시작할 때의 HEAD(단계 시작 기록 커밋)를 아래에 적는다.

PHASE_BASE=8e0132bf0c3e4531ea09c291985bbf4d1f9b75a4

- 마일스톤 시작 커밋(D-25)은 2026-11-14 「docs: 프로젝트 초기화」로 첫 GSD 커밋이다. 그 앞 커밋 `c4cb26d`가 마일스톤 전 마지막 사이트 변경이고, 두 커밋의 `.planning` 밖 차이는 `_config.yml` 한 줄이다(10-RESEARCH 「마일스톤 시작 대비 경로 대조」).

MILESTONE_BASE=3530c42e0e97c8d98fc7ce4025e070e7b5ac7308

- 2026-12-06(Task 1): 지금 라이브인 원격 main을 아래에 적는다. 이 커밋의 사이트 빌드는 이미 끝나 있었고(빌드 대기 0회), `bash scripts/check-live.sh`가 대장 라이브 행 10개를 리디렉션 없이 200으로, 고정 여섯 경로의 제목을 기대값과 같게 받아 통과했다(종료 코드 0). `livecheck`의 음성 N1(대장 사본의 `/terms/` 행 끝 슬래시를 지움)은 종료 코드 1과 `terms: 301`로 실패했다. 유출 점검은 원격 main 뒤 커밋 37개에서 0건이고, 고정 예외는 3줄(10-CONTEXT·10-RESEARCH·10-VALIDATION 한 줄씩)이다.

LIVE_ORIGIN=ead9cdaa98f5e9026fdea069476b41cfafe8c2fc

- 2026-12-06(Task 2): 원격 main `ead9cdaa98f5`을 다시 확인했다. `bash scripts/check-live.sh`가 대장 라이브 행 10개(리디렉션 없이 200, 고정 여섯 경로 제목 같음)와 올리지 않는 파일 11개(`FORBIDDEN` 항목 가운데 그 커밋에 있는 열 개의 첫 추적 파일과 `_data/company.yml`, 모두 404)를 보고 통과했고, 대장의 라이브 행과 그 커밋의 페이지 파일 열 개가 서로 같았다.
- 음성 대조 다섯(모두 `CHECK_LIVE_RETRY_SECONDS=0`, 사본은 원본과 한 줄만 다름): N1 끝 슬래시 없는 `/terms` → 종료 코드 1·`terms: 301`, N2 기대 제목 블록의 이용약관 제목을 바꿈 → 1·「제목이 다릅니다」, N3 대장에 없는 시험 경로의 라이브 행을 더함 → 1·「대장 라이브 행에 페이지 파일이 없다」와 그 경로의 404, N4 `FORBIDDEN` 끝에 `favicon`을 더함 → 1·「404가 아님」, N5 대장에서 처리방침 2026-12-04 보관본 행을 지움 → 1·「대장에 없는 페이지」.
- `paths`: 마일스톤 시작 커밋 `3530c42`(「docs: 프로젝트 초기화」, HEAD의 조상)에 `privacy-policy/index.html`, `terms/index.html`, `data-deletion/index.html`이 같은 경로로 있고 HEAD·원격 main에도 있다. 그때 원본의 `<title>`이 지금 `EXPECTED_TITLES`와 같고, `3530c42..HEAD`에서 세 파일을 지우거나 옮긴 커밋은 0개다. 세 파일의 front matter와 `_config.yml`에 `permalink`가 없고, `CNAME`은 두 커밋에서 같은 한 줄이다. 음성 대조로 같은 판정이 지워진 파일(`.planning/HANDOFF.json`)과 옮겨진 파일(`.planning/todos/pending/` 아래 한 파일)에서는 커밋을 하나씩 냈다.
- 라이브 확인 스크립트의 마지막 build 커밋:

TOOL_SHA=d742c3ec3a4c6a2af20d68aac2ed7502cef6d18e

- 2026-12-06(Task 3·4): 배포 뒤 라이브 확인(D-15)과 심사 중 푸시(D-14) 규칙을 열 문서에 넣었다. 두 `CLAUDE.md` 방침 구간 「작업 규칙」은 불릿 11개에서 13개가 됐고(다섯 URL 불릿 바로 뒤 3번째에 D-15, 4번째에 D-14), 같은 두 불릿이 ROADMAP Ground Rules(7개에서 9개)에 글자까지 같게 있다. `.claude/CLAUDE.md` 생성 구간은 원본 맵을 고친 뒤 `generate-claude-md`로 다시 만들었다. `docs draft`가 통과한 뒤 열 문서를 한 커밋으로 올렸다.

DOCS_SHA=9b10d7cbff87da14e169b749fe7ded6d28e849e1
