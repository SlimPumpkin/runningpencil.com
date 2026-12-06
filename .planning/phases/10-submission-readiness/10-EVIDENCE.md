# Phase 10 확인 기록 (Evidence)

이 파일은 Phase 10 점검 스크립트(`10-verify.sh`)가 읽는 값과 확인 기록을 담는다. 스크립트가 읽는 값은 줄 머리에 이름과 값을 등호로 이어(`이름=값`) 적고, 같은 이름이 여러 번 나오면 마지막 값을 쓴다. 이름은 `PHASE_BASE`, `MILESTONE_BASE`, `LIVE_ORIGIN`, `TOOL_SHA`, `DOCS_SHA`, `INVENTORY_SHA`, `BASELINE_SHA`, `CONSOLE_READ`, `CHECKLIST_SHA`, `RELAY_DATE`, `RELAY_SOURCES`, `RELAY_SPF_MARK`, `RELAY_RETURN_PATH`, `RELAY_SPF`, `RELAY_DKIM`, `RELAY_DKIM_D`, `RELAY_RESULT`, `RELAY_CLEANUP`, `RELAY_SHA`, `DMARC_SHA`, `RELAY_MAIL1`, `RELAY_MAIL2`, `RELAY_MAIL3`, `RELAY_AUTH1`, `RELAY_AUTH2`, `RELAY_AUTH3`, `PUSH_BASE`, `PUSH_SHA`, `PUSH_APPROVED`, `LIVE`이다. 10-06·10-07 절은 앞 절과 같은 이름을 다시 적어 덮는다. 해시는 40자, 날짜는 `YYYY-MM-DD`(KST)로 적는다. `_data/company.yml`의 값, 콘솔 식별자, 계정 이메일, 로컬 경로는 이 파일에 적지 않고, 값은 키 이름으로만 가리킨다. 설명 글에서는 이름을 줄 머리에 두지 않는다.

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

## 10-03 콘솔 읽기

- 2026-12-06(Task 1): 체크리스트 틀과 `checklist [draft]` 모드를 만들었다(커밋하지 않음). 음성 대조 일곱이 기대한 원인 코드로 실패했다.
- 2026-12-06(Task 2): 오케스트레이터가 Claude in Chrome(연결된 브라우저 하나, 사용자가 관리자 계정 브라우저라고 확인)으로 콘솔을 읽기만 했다. 순서는 Google → Apple → App Store Connect → Google Play Console → Facebook → LINE → 카카오 → 네이버이고, 콘솔 하나마다 읽은 사실을 보이고 AskUserQuestion으로 확인받은 뒤 다음으로 갔다. 설정 변경·저장·약관 수락·게시·제출 버튼은 누르지 않았다. 드롭다운과 설정 창은 열어 보기만 하고 Escape로 닫았으며 저장 버튼이 비활성인 것을 확인했다. 사용자가 이 자리에서 콘솔을 고친 것은 없다. 저장소에 캡처 파일을 두지 않았다.
- 읽은 방법: Google 브라우저 읽기(처음에 Google이 패스키 본인 확인을 요구해 사용자가 직접 마침), Apple 브라우저 읽기, App Store Connect 브라우저 읽기, Google Play Console 브라우저 읽기, Facebook 브라우저 읽기, LINE 브라우저 읽기, 카카오 브라우저 읽기, 네이버 사용자가 읽어 줌(브라우저가 「This site is not allowed due to safety restrictions」로 열지 않음, 08.1과 같음).
- 「다름」 목록(고칠 쪽):
  - 콘솔 제약: Google 동의 화면의 사용자 지원 이메일(드롭다운에 지원 주소가 없음).
  - 콘솔: Apple Email Sources 도메인·주소(10-04에서 등록). App Store Connect의 부제·개인정보 처리방침 URL·지원 URL·마케팅 URL·저작권·앱 아이콘(빌드 없음)·스크린샷·앱 심사 연락처(심사 제출 때 넣음)와 법인 주소(사이트 `address`가 지금 주소, 사용자 결정). Play의 개인정보처리방침 URL·계정 삭제 URL·연락처 이메일·웹사이트·짧은 설명·전체 설명·앱 아이콘·그래픽 이미지·휴대전화 스크린샷(프로덕션 제출 때 넣음)과 공개 개발자 이메일(지원 주소로 바꿈, 사용자 결정). Facebook 앱 도메인(켤 때 넣음). 카카오 앱 대표 도메인(www 주소, `https://runningpencil.com/`으로 바꿈).
  - 사이트: Play 개발자 프로필의 공개 전화번호에 맞춰 사이트 `phone` 값을 받아 넣음(사용자 결정, 이 계획 밖의 따로 된 커밋. `phone`은 처리방침 `#officer`와 위치기반서비스 이용약관 `#operator`·`#manager`에도 그려지므로 그 문서의 개정 규칙과 D-14를 함께 봄).
- 그 밖에 읽은 사실: App Store Connect 비즈니스 화면에 「규정 준수 요구 사항」 두 가지(EU 거래자 자격, 「대한민국 법에 따라 계정과 관련된 정보를 제공하고 확인해야 합니다」)가 떠 있다. Play는 계정 단위 판매자 상태를 「판매자」로 선언해 두었고, 기본 스토어 등록정보는 아직 만들지 않았다(앱 기록의 「초안」은 콘솔에 저장된 것이 없음). URL 대장 「도메인만 등록하는 칸」의 「카카오 — Web 플랫폼 사이트 도메인」은 지금 콘솔에 없는 옛 칸 이름이다(대장은 이 계획에서 고치지 않음).
- U9(Facebook, D-07): 사용 사례 「Facebook 로그인을 통한 인증 및 사용자의 데이터 요청」의 권한 상태는 `email` 「테스트 준비 완료」, `public_profile` 「테스트 준비 완료」다(둘 다 API 호출 16). 앱의 인증 화면은 비즈니스 인증 「인증되지 않음」이고 설명은 「이는 사용자의 데이터에 액세스하는 데 필요한 절차로, 일부 앱에서는 이를 고급 액세스라고 합니다.」다. 비즈니스 포트폴리오 보안 센터의 비즈니스 인증 칸은 「특정 Meta 제품에 액세스하려면 단체를 인증해야 합니다.」와 「인증 가능」이다. 앱은 「모드: 개발 중」, 게시 「게시되지 않음」이다.
- 답이 나온 과정: 콘솔마다 읽은 값과 판정을 표로 보이고 확인받았다. 판정이 갈리는 칸은 따로 물었다. Google 사용자 지원 이메일, Apple 웹 인증 도메인 칸, Play 공개 이메일, 카카오 대표 도메인은 내 권고를 밝히고 사용자가 골랐다(모두 권고대로). Play 공개 전화와 App Store Connect 법인 주소는 사실 판단이라 권고 없이 사용자가 골랐다. 공개 범위는 사용자가 정했고, 카카오에서 읽은 사실 하나는 비공개 메모에만 둔다.

- 읽은 뒤 체크리스트의 정적 절을 읽은 사실에 맞췄다: 「남은 제출」 머리에 사이트 쪽 「다름」을 심사 제출 전에 올린다는 순서(D-14), App Store 1단계(계약 대기 없음, 규정 준수 요구 두 가지, 법인 주소), Play 1·3단계(계정 단위 판매자 선언됨, 공개 이메일, 기본 스토어 등록정보 만들기), 「켤 때 할 일 (Facebook)」 1~4단계(이미 채운 칸과 2026-12-06 라벨·인증 상태), D-21 판매자 상태 불릿. 설명 초안의 코스 공개 문장은 사용자가 남기기로 했다(근거: 이용약관 `#courses`, 지원 `#report`).

CONSOLE_READ=2026-12-06 8/8
CHECKLIST_SHA=760688ab0670f2b66218709d8e45030ee10f9bb7

## 10-04 Apple 릴레이

- 2026-12-06(Task 1): `dig +short`(시간 5초, 두 번 시도)로 레코드 넷을 보았다. 값은 적지 않고 있음과 줄 수만 적는다(D-10).
  - `runningpencil.com` TXT: `v=spf1`로 시작하는 줄 1개이고, 그 줄에 `include:_spf.google.com`이 있다.
  - `google._domainkey.runningpencil.com` TXT: 레코드가 있고 첫 줄이 `v=DKIM1`로 시작한다. DKIM 공개키 값은 적지 않는다.
  - `runningpencil.com` MX: 1줄이고 `smtp.google.com`이다.
  - `_dmarc.runningpencil.com` TXT: 0줄. 지금은 넣지 않는다(D-12).
- 절차서 작업 6(DKIM)은 끝났다: 2026-12-06 사용자 답으로, 관리 콘솔에서 인증을 시작했고 지원 주소(`support_email`)에서 보낸 메일을 받은 쪽 머리에 `DKIM=pass`가 있었다.
- 릴레이 주소의 범위: 릴레이 주소는 같은 개발자 팀의 앱 사이에서 같고, Email Sources는 앱이 아니라 팀(계정) 단위다(10-RESEARCH 「릴레이 주소의 범위」). 그래서 prod 앱 시험(D-09)이 증명하는 범위는 그 팀 전체다.
- `relay dns`가 통과했다. Email Sources 등록, 사전 발신 확인, 가리기 주소 가입과 릴레이 답장 시험, 시험 계정 정리는 Task 2(사람 확인)의 결과를 받아 이 절에 적는다.
- 2026-12-06(Task 2, Email Sources 등록, D-08 2번·D-24): 오케스트레이터가 Claude in Chrome(연결된 브라우저 하나, 화면 오른쪽 위가 운영 팀 계정)으로 Services → 「Sign in with Apple for Email Communication」 Configure 화면을 열어 Email Sources가 「No result found.」인 것을 읽었다. 사용자가 「Claude가 입력, Register는 내가」를 골라, 오케스트레이터가 (+) 창의 Domains and Subdomains에 `runningpencil.com`, Email Addresses에 지원 주소(`support_email`)를 넣고 Next로 확인 화면까지 갔고, 사용자가 확인 화면의 두 값을 보고 Register를 직접 눌렀다. 등록 뒤 목록을 다시 읽었다: 두 행(TYPE `Domain`, `Email address`)이고 STATUS 칸이 둘 다 초록 체크 표시와 「SPF」다.

RELAY_SOURCES=domain+address
RELAY_SPF_MARK=STATUS 칸 초록 체크 표시와 「SPF」 (Domain 행, Email address 행 모두)
- 2026-12-06(Task 2, 사전 발신 확인, Pitfall 1): 사용자가 지원 주소(`support_email`)를 보낸사람으로 골라 다른 Gmail 주소로 한 통 보냈고, 받은 쪽 「원본 보기」 머리를 대화에 붙여 넣었다. 오케스트레이터는 도메인 판정과 판정 낱말만 옮겼다(주소·머리 원문은 적지 않음). 봉투 발신(Return-Path) 도메인은 우리 도메인이 아니다(`other`, 이름은 적지 않음). SPF는 그 봉투 도메인 기준으로 `pass`, DKIM은 `pass`이고 서명 도메인은 `runningpencil.com`이다. 그래서 등록 도메인과 맞는 인증은 DKIM이고, 릴레이 답장이 DKIM만으로 통과하는지를 본다(10-RESEARCH 400행).

RELAY_RETURN_PATH=other
RELAY_SPF=pass
RELAY_DKIM=pass
RELAY_DKIM_D=runningpencil.com
- 2026-12-06(Task 2, 가리기 주소 가입, D-08 3번·D-09): 사용자 말로는 그 Apple ID로 prod 앱에 이미 가입한 계정이 있었고 가리기 주소로 가입하지 않은 것 같았다. 그래서 같은 Apple ID로 다시 로그인해서는 가리기 주소 계정을 새로 만들 수 없다고 보았다(Apple은 한 Apple ID가 한 개발자 팀에 처음 가입할 때만 이메일 공유·가리기를 묻는다는 오케스트레이터 설명. 선택 창이 안 나오는 것을 직접 보지는 않음). 사용자가 세 방법(다른 Apple ID로 새 계정, 기존 계정을 먼저 탈퇴, 연결만 끊고 다시 로그인) 가운데 「기존 계정을 먼저 탈퇴」를 골랐다(오케스트레이터 권고는 다른 Apple ID였고, 기존 계정이 지워도 되는 계정일 때 이 방법도 된다고 밝혔다). 사용자가 안내한 순서(탈퇴의 Apple 연결 끊기 단계를 건너뛰지 않기, 기기 설정의 「Apple로 로그인」 목록 확인)대로 prod 앱에서 기존 계정을 회원탈퇴한 뒤, 다시 「Apple로 로그인」에서 「이메일 가리기」를 골라 새 계정을 만들었다. 「내 계정」 이메일 칸이 가리기 주소 꼴인 것을 사용자가 확인했다(주소는 대화에 붙여 넣지 않았고 적지 않음).
- 2026-12-06(Task 2, 답장과 도착 확인, D-08 4·5번): 사용자가 지원 주소(`support_email`)에서 새 계정의 가리기 주소로 짧은 시험 답장을 보냈다(16시 35분쯤 KST). 30분 안에 Apple ID가 메일을 받는 실제 메일함의 **스팸함**에 왔고, 지원 메일함에 반송은 없었다. 사용자가 받은 메일의 머리를 대화에 붙여 넣었고, 오케스트레이터는 판정 낱말만 옮겼다(주소·머리 원문은 적지 않음). Apple 릴레이가 받을 때의 기록에 `dkim=pass header.d=runningpencil.com`이 **있다**. 같은 기록에서 SPF는 봉투 도메인(우리 도메인이 아님) 기준 `pass`, DMARC는 `none`(우리 도메인에 DMARC 레코드가 없음, D-12)이다. Apple이 넘겨준 뒤 받는 메일함의 판정은 SPF·DKIM·DMARC가 모두 Apple 릴레이 도메인 기준 `pass`이고 ARC는 `fail`이며, 그래도 스팸함으로 분류됐다. 반송이 없으므로 Apple 릴레이는 메일을 받아 넘겼고, 스팸 판정은 마지막 메일함이 내렸다(오케스트레이터 해석). D-11의 「통과」(`pass`)가 아니므로 9번은 고치지 않고, 원인 조사와 고침(DMARC `p=none` 검토 등, D-12 Deferred)은 이 계획 밖의 결정으로 넘긴다.

RELAY_DATE=2026-12-06
RELAY_RESULT=spam
- 2026-12-06(Task 2, 정리, D-08 6번·D-19): 결과와 상관없이 사용자가 prod 앱에서 시험 계정(가리기 주소 계정)을 회원탈퇴했고, 앱의 탈퇴 완료 화면으로 확인했다. Firebase·Apple 콘솔에서는 지우지 않았다. 앞서 3번에서 탈퇴한 기존 계정도 앱 탈퇴로만 지웠다.

RELAY_CLEANUP=app-withdrawal
- 2026-12-06(Task 3): `RELAY_RESULT=spam`이라 통과(`pass`)가 아니므로 절차서 작업 13의 9번은 한 글자도 고치지 않았다(D-11). 체크리스트 `### Apple` 절만 고쳐 커밋했다: Email Sources 두 행(도메인·주소)을 등록 값과 「같음」으로, 상태 줄과 「읽은 날」 줄에 등록 확인을, 게이트 표에 「지원 주소 발신 인증」 행을 「미충족 — 릴레이 답장 spam, 원인 확인 전」으로 더했다. 삭제 안내는 그대로다. 성공 기준 5는 아직 채워지지 않았고, 원인 조사와 고침(봉투 발신 도메인, DMARC `p=none` 검토, D-12 Deferred)은 이 계획 밖의 결정으로 넘긴다.

RELAY_SHA=85d53a574bf476399e429dca2b1c995109ea04a7

## 10-05 푸시와 라이브

- 2026-12-06(Task 1): 푸시 전 점검 모드 `same`·`final`·`live`를 더했다. 아래는 이 기록 커밋을 만들기 전에 `git ls-remote origin refs/heads/main`으로 읽은 원격 main이다(푸시 범위의 기준). 그 아래 푸시 후보는 이 기록 커밋이고, 그 줄은 커밋한 뒤 적어 커밋하지 않고 둔다. `final`이 출력 동일(`same`), 허용 파일, 기록 커밋, 앞 모드 일곱, 체크리스트 「지금 열린 심사」, `scripts/check-site.sh`를 이 후보로 본다. 아무것도 푸시하지 않았다.

PUSH_BASE=ead9cdaa98f5e9026fdea069476b41cfafe8c2fc
PUSH_SHA=9707deab3748a39c71208ab1a8924eb50b5eac68
PUSH_APPROVED=9707deab3748a39c71208ab1a8924eb50b5eac68
- 2026-12-06(Task 2, 푸시 승인 (c)): 묻기 전에 `final`을 다시 돌려 통과했고, 검토자가 공개될 커밋 65개의 추가 줄 6,521줄(합이 `git log -p` 셈과 같음)과 메시지를 커밋마다 모두 읽었으며, 오케스트레이터가 푸시 후보 커밋의 추가 줄을 읽었다. 사실값(고정 예외 밖)·콘솔 식별자·계정과 릴레이 주소·메일 머리 원문·차단 낱말은 0건이었다. 처음 공개되는 글 가운데 릴레이 답장의 판정 낱말(ARC 포함), 10-04-SUMMARY의 Apple ID 사정을 단정한 문장, Play 기본 스토어 등록정보 상태가 문서끼리 다른 것, 탈퇴 정리 트리거가 지우지 않는 대상, 콘솔·계정 상태 기록, 고정 예외 3줄을 사실과 「내 의견」(그대로 푸시, 앞의 두 문서 고침은 단계 검증 뒤 갭 계획에서)으로 나눠 보였다. 사용자가 권고를 듣고 「push (권고)」를 골랐고, 아직 어느 콘솔·스토어에도 심사를 내지 않았다고 확인했다. 승인 뒤 `final`을 한 번 더 돌려 통과했다.
- 2026-12-06(Task 2, 푸시와 라이브): `core.hooksPath`가 `.githooks`인 것을 보고 승인한 SHA 하나만 `main`으로 한 번 푸시했다(17:30:09 KST 끝, `ead9cda..9707dea`, pre-push 훅의 `check-site: 통과 (커밋 9707deab3748, jekyll 3.10.0)`). 원격 main이 승인한 SHA인 것을 `git ls-remote`로 봤다. 이어 `10-verify.sh live`를 한 번 돌려 종료 코드 0으로 통과했다(17:30:17~17:31:03 KST, 시간 초과 없음). check-live 통과 줄은 `check-live: 통과 (커밋 9707deab3748, URL 10개, 404 11개)`이고, `paths`는 「세 경로가 마일스톤 시작 커밋과 같다 (3530c42e0e97, 세 파일, 지우거나 옮긴 커밋 0)」였다.

LIVE=2026-12-06 17:31 KST pass

## VoiceOver 확인 안내 (D-20)

- 이 확인은 Phase 3에서 넘어온 항목이고, 07-UAT 1에서는 실기기 없이 통과로 두었다. 실기기 확인은 단계 끝 UAT 항목으로 넘긴다(`workflow.human_verify_mode=end-of-phase`).
- 볼 페이지와 표: 라이브 `https://runningpencil.com/privacy-policy/`의 표 여섯과 `https://runningpencil.com/data-deletion/`의 표 하나, 모두 일곱이다. 표 이름은 2026-12-06에 라이브(원격 main `9707dea`) 원본 HTML의 `aria-label` 글을 다시 읽어 그대로 옮겼다. 처리방침의 마지막 표(`#history`의 개정 전·후 비교)는 다음 개정 때 이름이 바뀐다.
- 순서:
  1. iPhone 설정 → 손쉬운 사용 → VoiceOver를 켠다.
  2. Safari로 위 페이지를 연다.
  3. 한 손가락 오른쪽 쓸기로 표까지 가서 VoiceOver가 표 이름(`aria-label`)을 읽는지 본다.
  4. 넓은 표 안에서 세 손가락 왼쪽·오른쪽 쓸기로 표 안에서만 가로로 밀리는지 본다(페이지 전체는 밀리지 않음, D-07·D-08).
  5. 한 손가락 오른쪽 쓸기로 표 다음 요소로 넘어가는지 본다(표 안에 갇히지 않음).
- 결과 꼴: 표마다 「이름 읽음 / 가로 밀기 / 다음 요소」 세 칸이고, 칸은 UAT에서 채운다. 사이트를 고칠 일이 생기면 그때 따로 정한다(D-20).

| 페이지 | 표 이름 (`aria-label`) | 이름 읽음 | 가로 밀기 | 다음 요소 |
|---|---|---|---|---|
| `/privacy-policy/` | 처리하는 개인정보 항목과 처리 근거 |  |  |  |
| `/privacy-policy/` | 로그인 제공자별로 받는 정보 |  |  |  |
| `/privacy-policy/` | 개인정보의 보유 기간 |  |  |  |
| `/privacy-policy/` | 개인정보 처리의 위탁 |  |  |  |
| `/privacy-policy/` | 개인정보의 국외 이전 |  |  |  |
| `/privacy-policy/` | 2026년 12월 5일 개정 전·후 비교 |  |  |  |
| `/data-deletion/` | 탈퇴 뒤 남는 데이터 |  |  |  |

## 10-06 Apple 릴레이 재시험

- 2026-12-06(Task 1, D-27): DNS는 바꾸지 않고 다시 시험한다. 같은 날 `relay dns`로 레코드를 다시 보았고, 값과 도메인 이름은 적지 않고 낱말로만 적는다: SPF 한 줄, DKIM 레코드 있음, MX 한 줄, `_dmarc` 0줄.
- 10-04의 첫 릴레이 답장이 스팸함으로 가서 D-12의 검토 조건대로 `p=none`을 검토했고, `_dmarc`는 지금도 넣지 않는다. 이유는 두 가지다. 마지막 메일함은 Apple이 발신 도메인을 다시 쓴 뒤 그 도메인으로 판정했으므로 우리 도메인의 DMARC가 그 판정을 바꾸는지 확인되지 않았고, Apple 문서는 릴레이에 SPF나 DKIM만 요구한다. 절차서 작업 6 `_dmarc` 줄의 「용도」 칸에 이 검토 결과를 적어 따로 커밋했고, 그 커밋을 이 절 끝에 적는다. 재시험 결과가 나쁘면 그때 다시 본다.
- 재시험 라운드: 이 파일에 `RELAY_MAIL1` 값이 있으면 `relay`·`checklist`가 재시험 라운드로 판정하고, 없으면 10-04 때와 같다. 재시험의 메일별 기록(메일함은 이름표 ①②③), 결과, 정리는 Task 2(사람 확인)의 답을 받아 이 절에 적는다. 메일 서비스 이름과 봉투 발신 도메인은 적지 않는다(D-31).
- 2026-12-06(Task 1): 재시험 판정을 더했다. `relay drafts`(dig 없음)가 두 결과의 초안 사본 여섯(통과 셋, 통과 아님 셋)을 모두 통과시키고 음성 사본 열다섯을 모두 실패시켰다: `OK 초안 양성 6개 통과, 음성 15개 실패`, `RESULT pass relay drafts`. 재시험 기록이 없는 지금 `relay`·`checklist`·`baseline`은 10-04 때와 같은 판정으로 통과한다.
- 아래는 절차서 작업 6 `_dmarc` 줄(D-27)만 바꾼 커밋이다. `baseline`이 그 커밋의 파일·제목·trailer를 본다.

DMARC_SHA=55d3fe10e487604748c09b8117b0e568d1046213
