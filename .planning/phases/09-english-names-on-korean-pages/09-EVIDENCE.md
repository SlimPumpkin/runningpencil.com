# Phase 9 확인 기록 (Evidence)

이 파일은 Phase 9 점검 스크립트(`09-verify.sh`)가 읽는 값과 확인 기록을 담는다. 스크립트가 읽는 값은 줄 머리에 이름과 값을 등호로 이어(`이름=값`) 적고, 같은 이름이 여러 번 나오면 마지막 값을 쓴다. 이름은 `WORDMARK_APPROVED`(세 blob 해시를 header·footer·common.css 순서로 공백 하나씩 띄움), `WORDMARK_OK`, `STYLE_SHA`, `BUILD_SHA`, `VALUE_RECEIVED`, `NAME_MATCH`, `FEAT_SHA`, `DOCS_SHA`, `PUSH_BASE`, `PUSH_SHA`, `PUSH_APPROVED`, `LIVE`이다. 해시는 40자, 날짜는 `YYYY-MM-DD`(KST)로 적는다. `_data/company.yml`의 값과 로컬 경로는 이 파일에 적지 않고, 값은 키 이름으로만 가리킨다. 설명 글에서는 이름을 줄 머리에 두지 않는다.

## 09-01 워드마크

- 원고(Task 1): 헤더 홈 링크와 푸터 로고 묶음에 「러닝펜슬」 아래 작은 「RunningPencil」 두 줄 워드마크(`.rp-brand-text` 안에 `.rp-brand-name`과 `.rp-brand-en`, 두 이름 사이 공백 하나). 헤더 홈 링크의 접근 이름은 「러닝펜슬 RunningPencil 홈」. 출발값은 영문 줄 12px·굵기 700·자간 0, 두 줄 묶음 줄 간격 1.15이고 색은 물려받는다(헤더 `#2B2B2B`, 푸터 `#D8D4CB`).
- 2026-12-05: `wordmark draft` 통과. 화면 승인 전이고 커밋하지 않았다.
- 화면 승인 (a), 2026-12-05: 오케스트레이터가 작업 트리를 저장소 밖에서 production 빌드해 로컬에서 띄우고, `/`와 `/privacy-policy/`를 1280×900·375×812 두 폭에서 헤더와 푸터 로고 구역(`.rp-foot-top`)을 캡처했다(여덟 장, 비교용으로 라이브 현재판 375px 헤더 한 장). 캡처는 저장소 밖 스크래치에만 두었다(브라우저 도구가 처음 저장한 `.playwright-mcp/`는 git 제외 폴더이고, 승인 전에 스크래치로 옮겼다).
- 화면에서 잰 것: 영문 줄이 두 폭 모두 보이고 한 줄이다(375px에서 문서 폭 375, 가로 넘침 없음). 헤더 높이 84px, 로고 링크 44px, 푸터 로고 40px로 라이브 현재판과 같다. 대비는 헤더 영문 줄(`#2B2B2B`, 노랑 바탕) 약 7.5:1, 푸터 영문 줄(`#D8D4CB`, 흑연 바탕) 약 9.6:1이다. 푸터 두 줄의 색이 조금 다른 것(「러닝펜슬」 `#FAFAF7`, 영문 줄 `#D8D4CB`)도 함께 보였다.
- 최종 값: 영문 줄 12px·굵기 700·자간 0, 두 줄 묶음 줄 간격 1.15, 헤더 글자색 `#2B2B2B`·푸터 영문 줄 `#D8D4CB`(물려받음). 출발값에서 바꾼 것은 없다.
- 답이 나온 과정: 사실과 「내 의견」(이대로 승인 권고, 확신 중간~높음, 더 잘 보이게 하려면 13px 정도가 안전하다)을 나눠 보였고, 사용자가 「approve (권고)」를 골랐다.
- 커밋(Task 3), 2026-12-05: 세 파일의 blob이 승인한 해시와 같은 것을 다시 확인하고 `style:` 커밋 `0d50c46`으로 냈다(세 파일만). `wordmark commit` 통과: 페이지 10개 가운데 바뀐 페이지 10개(출력 파일 23개 비교), 음성 대조 pass(기준 빌드 10/10개 페이지에 RunningPencil 없음, 영문 줄을 지운 랜딩 사본 pass), check-site 통과, 유출 점검은 원격 main 뒤 커밋 9개(이 문서 커밋 전). 이 기록과 점검 스크립트는 따로 문서 커밋으로 냈고, 그 뒤 `wordmark commit`을 한 번 더 돌렸다.

WORDMARK_APPROVED=88bdd56667529493cd81cab8f0cd08438937e489 bb6ba941d25240ff41a2f5c814686275b36a81e2 8ebcb5f1bccfb72ff3f1ada3bbaf67f5692c679d
WORDMARK_OK=2026-12-05 1280·375
STYLE_SHA=0d50c46662d6374ae000ecc36d3135756d4e8e65

## 09-02 점검 15번

- 2026-12-05: `scripts/check-site.sh`에 15번(헤더 홈 링크의 화면 글자 RunningPencil과 숨김 선언 없음, `legal_name_en` 값이 있으면 푸터 사업자 줄에 그 값)을 더하고, 그 파일 하나만 `build:` 커밋 `c1a8699`로 냈다. 머리 2행은 「열다섯 가지」다. 사이트 출력은 바뀌지 않는다.
- 점검 모드 `check15`, `buildc`, `feat value`를 `09-verify.sh`에 더했다. 09-01이 만든 모드와 공통부는 고치지 않았고, 사용법 글과 머리 주석, 모드를 고르는 두 `case`에 새 모드만 더했다.
- 사본 대조(기준은 `STYLE_SHA`, 출력 HTML 페이지 수 P는 10): 기준 통과. M1(헤더 영문 줄 요소만 지움, 접근 이름은 남음) 10건, M2a(영문 줄 규칙 맨 앞에 숨김 선언) 10건, M2b(860px 미디어 줄에 영문 줄 숨김 규칙) 10건, M3(푸터 틀 없이 `legal_name_en` 시험 값) 10건으로, 넷 모두 종료 코드 1, 기대 메시지 10줄, 끝 줄 「실패 — 10건」이었다. M2c(같은 미디어 줄에 글자 크기만 바꾸는 영문 줄 규칙)는 통과했다.
- 음성 대조: 15번을 더하기 전 `scripts/check-site.sh`로 `check15`를 돌리면 M1·M2a·M2b·M3이 모두 통과해 버려 `RESULT fail`이 나왔다. 사본 대조가 15번이 있을 때만 통과한다.
- `buildc` 통과: 커밋 파일 하나, 제목 `build:`, trailer 한 줄, `STYLE_SHA`가 조상, 그 커밋 스크립트의 `bash -n`·머리 주석 15번 줄 하나·15번 블록 하나(14번 블록 뒤, 마지막 `errors` 줄 앞)·사실값 없음, 그 스크립트로 `check15` 통과와 build 커밋 점검 통과. 이 기록과 점검 스크립트는 따로 문서 커밋으로 냈고, 그 뒤 `buildc`를 한 번 더 돌렸다.
- `feat value`는 아직 키가 없어 실패(종료 코드 1)하는 것을 확인했다. 값 판정(빈 글자·글자 없음·자리표시·`store_developer_name`과의 대조)은 저장소 밖 사본에 시험 값을 넣어 따로 확인했다.

BUILD_SHA=c1a8699bcdab9f93460c85c6869fd17247468d27

## 09-02 영문 법인명

- 값 받기 (b), 2026-12-05: 오케스트레이터가 한 메시지에 하나만 물었다(Apple Developer 멤버십 「법인명」 글자 그대로, D-03에 따라 Play 개발자 이름과도 같은 글자, 모든 페이지 푸터 사업자 줄 상호 뒤 괄호에 공개, `.planning` 문서·커밋 메시지·기록에는 적지 않음, `store_developer_name`이나 다른 파일에서 옮기지 않음). 사용자가 대화에서 값을 직접 적어 줬고, 오케스트레이터가 작업 트리 `_data/company.yml` 맨 끝에 `legal_name_en` 키 줄 하나로 넣었다(스테이징하지 않음). 값은 이 문서에 적지 않는다.
- `feat value` 통과: 키 줄 하나가 맨 끝에 있고, 지운 줄이 없고, 빈 글자·자리표시가 아니다. 받은 값을 넣은 뒤 `store_developer_name`과 대조한 결과 글자가 같다(D-03과 일치, 옮겨 채운 것이 아니다).

VALUE_RECEIVED=2026-12-05
NAME_MATCH=same

- 2026-12-05: `_includes/footer.html` 상호 `<span>` 안, 상호 출력 태그 바로 뒤에 줄 안 분기 하나(`legal_name_en.size > 0`일 때 괄호 안에 `| escape` 한 값)를 넣고, `_data/company.yml` 머리 주석의 `store_developer_name` 줄 다음에 `legal_name_en` 설명 한 줄을 더했다. 키 줄은 값 받기 (b)에서 넣은 그대로 두었다. 두 파일만 `feat:` 커밋 `48bd05f`로 냈다. 값은 이 커밋의 `_data/company.yml`에만 있고 커밋 메시지에는 없다.
- 점검 모드 `feat draft`, `feat commit`과 함수 `featrun`·`featcheck`·`featneg`·`featshape`·`featcopy`·`featempty`·`namematch`를 `09-verify.sh`에 더했다. 앞 모드와 공통부는 고치지 않았고, 사용법 글과 머리 주석, 모드를 고르는 두 `case`의 `feat` 갈래에 새 하위 모드만 더했다(`feat value`의 동작은 그대로). `feat`에 하위 모드를 주지 않으면 `FEAT_SHA`가 있을 때 commit, 없을 때 draft로 돈다.
- `feat draft` 통과 (커밋 전, 기준은 HEAD 빌드): 차이 모양(footer 조각 한 군데, 끝 줄바꿈 없음, yml은 주석 한 줄과 맨 끝 키 줄만 더함), `feat value`(`NAME_MATCH same`). 사본 셋: V0(`legal_name_en` 빈 글자) 출력이 기준과 `diff -r`로 같음, V1(`&`·`'`가 든 시험 값) HTML 10개 페이지 모두 상호 뒤 괄호 하나만 바뀌고 그 사본 커밋을 check-site가 통과시킴, V2(상호 빈 글자 + 시험 값) 10개 페이지 어디에도 영문 법인명이 없음. 음성 대조 둘: 괄호가 없는 V0 출력을 ins로, 값이 든 V1 출력을 hidden으로 판정하면 둘 다 10개 페이지 모두 걸렸다. 작업 트리 빌드도 10개 페이지에 괄호 삽입, check-site 통과.
- `feat commit` 통과: 파일 둘, 제목 `feat:`, trailer 한 줄, `BUILD_SHA`가 조상, 부모와의 차이 모양이 draft와 같음, 부모 빌드 대비 HTML 10개 페이지 모두 상호 뒤 괄호 하나만 바뀜(바뀐 페이지 10개), 그 커밋에서 `legal_name_en`만 빈 글자로 바꾼 사본의 출력이 부모 빌드와 `diff -r`로 같음(NAME-03), `scripts/check-site.sh <sha>` 통과(15번 ② 포함), `NAME_MATCH same`. 커밋 뒤에도 `feat value`가 같은 판정(`NAME_MATCH same`, 통과)을 냈다. 이 기록과 점검 스크립트는 따로 문서 커밋으로 냈고, 그 뒤 `feat commit`을 한 번 더 돌렸다.
- 이 문서 커밋에서 `## 09-02 점검 15번` 절 음성 대조 줄의 「(HEAD판)」을 지웠다(그 뒤 HEAD가 움직여 낡은 말이 됨). 그 절의 다른 글은 고치지 않았다.

FEAT_SHA=48bd05f9f3686b227757a944d1139cca77d76ead

## 09-03 문서

- 2026-12-05: 원본 맵 여섯(ARCHITECTURE·CONCERNS·CONVENTIONS·STACK·STRUCTURE·TESTING)을 고친 뒤 `generate-claude-md`로 `.claude/CLAUDE.md` 생성 구간을 다시 만들었다(손으로 고치지 않음). 방침 구간과 skills 구간 이후는 HEAD와 같았다. 이어 두 `CLAUDE.md` 방침 구간(같은 글), 루트 `CLAUDE.md`의 나머지, README, 이름 표, 결정 목록을 고쳤다. 값은 적지 않고 키 이름 `legal_name_en`으로만 가리켰다.
- 점검 모드 `docs draft`, `docs commit`과 함수 `docsrun`을 `09-verify.sh`에 더했다. 앞 모드와 공통부는 고치지 않았고, 머리 주석과 사용법 글, 모드를 고르는 두 `case`에 새 모드만 더했다. `docs`에 하위 모드를 주지 않으면 `DOCS_SHA`가 있을 때 commit, 없을 때 draft로 돈다.
- `docs draft` 통과 (커밋 전): `.planning` 밖 추적 변경은 `CLAUDE.md`·`.claude/CLAUDE.md`·`README.md` 셋, 기준(HEAD)과 대상(열한 파일만 작업 트리 것으로 바꾼 매달린 커밋) 사이에 바뀐 파일은 열한 문서, 두 방침 구간 같음, skills 구간 이후 그대로, 대상 사본에서 다시 만든 `.claude/CLAUDE.md` 같음, `STALE14`·`STALE9` 0줄, 「열다섯」 14줄(그 가운데 RunningPencil도 든 줄 12줄), 사실값이 든 줄의 순증 없음.
- 음성 대조: HEAD 위에 열한 문서를 얹고 이름 표에 `store_developer_name` 값이 든 시험 줄 하나, README에 낡은 점검 개수 줄 하나를 더한 매달린 커밋을 `docs commit`으로 돌리면 `STALE14` 1줄과 「사실값: .planning/baseline/NAMES.md」로 걸려 `RESULT fail docs 2건`이 나왔다(그 시험 줄은 저장소 밖 사본에만 있었다).
- 커밋, 2026-12-05: 열한 파일만 `docs:` 커밋 `e3ccbde`로 냈다(11개 파일, 이 단계의 문서 동기화 커밋은 이것 하나).
- `docs` (commit) 통과: 제목 `docs:`, trailer 한 줄, 부모와의 사이에 바뀐 파일은 열한 문서, `FEAT_SHA`가 부모의 조상, 두 방침 구간 같음, skills 구간 이후 그대로, 커밋 사본에서 다시 만든 `.claude/CLAUDE.md` 같음, `STALE14`·`STALE9` 0줄, 「열다섯」 14줄(RunningPencil도 든 줄 12줄), 사실값이 든 줄의 순증 없음. 유출 점검은 원격 main 뒤 커밋 20개(이 기록 커밋 전). 이 기록과 점검 스크립트는 따로 문서 커밋으로 냈고, 그 뒤 `docs`를 한 번 더 돌렸다.

DOCS_SHA=e3ccbded6d83dcff7323681a3f25aed7c2250173

## 09-04 푸시 전 점검

- 2026-12-05: 점검 모드 `final [sha]`, `live [sha]`와 함수 `name02`·`n2body`·`n2lines`·`n2esc`·`livecheck`·`lvfetch`를 `09-verify.sh`에 더했다. 앞 모드와 공통부는 고치지 않았고, 머리 주석과 사용법 글, 모드를 고르는 두 `case`에 새 모드만 더했다. `final`·`live`에 sha를 주지 않으면 EVIDENCE의 `PUSH_SHA`를 쓴다. `livecheck`(여섯 경로의 제목, 랜딩 헤더 홈 링크 글자의 RunningPencil, 열 경로 푸터 사업자 줄의 `legal_name_en` 값)는 `final`이 sha 빌드에서 먼저 돌려 푸시 전에 확인한다.
- 기준 `PUSH_BASE`는 `git ls-remote origin refs/heads/main`의 해시다(아래 줄).
- 커밋 전 시험 (이 기록 커밋 전): 그때 HEAD(`db20436`)를 sha로 주고 `final`을 돌려 통과했다. 원격 main은 푸시 전(PUSH_BASE), 커밋 24개 가운데 `.planning` 밖을 바꾼 커밋은 STYLE·BUILD·FEAT·DOCS 넷(이 순서)이고 바뀐 파일은 여덟, 이 단계 계획 커밋 16개에 trailer 한 줄씩(trailer 없는 다른 커밋 0개), 앞 모드 넷 재점검 통과, PUSH_BASE 빌드 대비 출력 파일 23개·HTML 10개가 모두 허용 범위 안에서 바뀜, `<html lang="ko">` 10개·`en/` 경로 0개, `name02` 처리방침 1줄·삭제 안내 1줄, 음성 대조(삭제 안내 사본의 「러닝펜슬(개발자 」를 바꿈)에서 `name02`가 삭제 안내 0줄로 걸림, check-site 통과.
- `live`는 푸시 전에는 원격 main이 sha가 아니라서 빌드 전에 `RESULT fail live 1건`으로 끝나는 것을 확인했다. 라이브 받기 방식은 지금 라이브(PUSH_BASE)로 미리 확인했다: Pages 빌드 조회가 `built <PUSH_BASE 전체 해시>`를 돌려주고, 열 경로를 `?cb=` 붙은 주소로 받으면 모두 200이고 PUSH_BASE production 빌드와 바이트까지 같았다.

PUSH_BASE=ac87a93ecc9f6b032fbc2eb6218b68f8222a5592
PUSH_SHA=ead9cdaa98f5e9026fdea069476b41cfafe8c2fc
PUSH_APPROVED=ead9cdaa98f5e9026fdea069476b41cfafe8c2fc

## 09-04 푸시와 라이브

- 푸시 SHA 승인 (c), 2026-12-05: 오케스트레이터가 `final`을 다시 돌려 통과시키고, 공개될 커밋 25개의 추가된 글과 메시지를 모두 읽었다(앞 19개는 검토 에이전트, 뒤 6개는 오케스트레이터. 차단 낱말·사업자 값 순증·로컬 경로 0건, 판단 후보는 모두 이미 공개된 꼴). 현재 라이브로 `live`를 읽기만 하는 시험(열 경로 200·바이트 동일까지 통과 뒤 예상대로 실패)도 돌렸다. 전체 SHA, 커밋 목록과 수, 바뀐 파일 여덟, `RESULT pass final` 줄, 라이브에서 볼 내용을 보이고 사실과 「내 의견」(푸시 권고, 확신 높음)을 나눠 물었다. 사용자가 「push (권고)」를 골랐다.
- 승인 기록 뒤 `final`을 한 번 더 돌려 통과했다. `core.hooksPath`가 `.githooks`인 것을 보고 `git push origin <PUSH_SHA>:refs/heads/main`을 한 번 실행했다(2026-12-05 23:47:09 KST, `ac87a93..ead9cda`). pre-push 훅의 check-site가 통과했고, 원격 main이 `PUSH_SHA`가 됐다.
- `live` 통과 (2026-12-05 23:47:58 KST, 40초): Pages 빌드가 `PUSH_SHA`이고, 라이브 열 경로가 모두 200이며 `PUSH_SHA` production 빌드와 바이트까지 같다. 여섯 경로의 제목이 `PUSH_BASE` 빌드와 같고, `/` 헤더 홈 링크 글자에 RunningPencil이, 열 경로 푸터 사업자 줄에 `legal_name_en` 값이 있다.
- 이 기록 커밋은 푸시하지 않는다.

LIVE=2026-12-05 23:47 pass
