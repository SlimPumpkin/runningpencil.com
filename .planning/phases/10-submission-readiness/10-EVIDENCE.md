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

## 10-02 기준 문서

- 2026-12-06(Task 1): 데이터 목록에 탈퇴 정리 트리거 `cleanupUserData`가 공유 정리 뒤에 `identity_index`(`firebaseUid == uid`)와 `users/{uid}` 문서를 지우는 단계를 적었다(D-17). 고친 자리는 구간 A의 `users/{uid}` 행 여섯과 `identity_index` 행, 구간 C의 탈퇴 정리 불릿, 구간 G의 두 행이다. 구간 A에서 `deleteUserAccount`가 든 나머지 세 행(Firebase Auth 사용자 레코드, Storage 프로필 사진, Email/Password 계정)은 트리거가 지우지 않으므로 고치지 않았다. 세 함수 파일의 인용(54곳)은 앱 `699fb87c` 기준이고, 머리의 기준 앱 커밋은 `1bfa4795` 그대로다. `inventory`가 이동표 14개(같은 글 11개는 두 커밋에서 바이트까지 같음, 글이 바뀐 셋은 확인 낱말), 새 인용 셋의 확인 낱말, 옛 인용 0을 보고 통과했고, 새 줄 인용 하나를 옛 범위로 되돌린 음성 사본은 실패했다. 앱 저장소는 `git show`로만 읽었고, 커밋 전에 `699fb87c`와 앱 HEAD 사이에 `functions/`가 바뀌지 않았음을 확인했다.

INVENTORY_SHA=9316d883cdd5853a49391891f88572e4acf7b259

- 2026-12-06(Task 2): 절차서 작업 6의 `_dmarc` 줄에 「지금은 넣지 않음」과 `p=none` 검토 조건을 적었고(D-12), 작업 13의 4번 바로 아래에 Auth 계정 삭제 규칙 한 줄을 이유 없이 넣었다(D-18, 번호 붙은 단계 17개와 4번 줄 그대로). D-06 결정 A(Google 동의 화면의 앱 이름은 콘솔 값 「러닝펜슬」, 브랜드 확인은 지금 신청하지 않음)를 이름 표 두 곳, 09-CONTEXT D-01 아래 바로잡음 줄(D-01 줄은 그대로), 결정 목록 U13(표 상태 칸과 결정 줄), ROADMAP External Gates의 U13 행에 적었다. U9는 10-03이 닫으므로 고치지 않았다. `baseline`이 다섯 파일을 보고 통과했고, 음성 대조 둘(작업 13의 5번을 6으로 바꾼 사본, U13 상태 칸을 「열림」으로 되돌린 사본)은 각각 실패했다.

BASELINE_SHA=4b26d1566e12a33610ea302554502b385f0828a2
