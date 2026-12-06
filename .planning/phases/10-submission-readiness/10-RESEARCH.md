# Phase 10: 제출 준비와 최종 점검 (Submission Readiness) - Research

**Researched:** 2026-12-06
**Domain:** 콘솔 8곳(카카오·네이버·Google·Apple·Facebook·LINE, App Store Connect·Google Play Console)의 등록 필드와 심사 요건, Apple Private Email Relay, GitHub Pages 배포 뒤 라이브 확인 스크립트, 기준 문서(데이터 목록·절차서·결정 목록)와 `CLAUDE.md` 갱신
**Confidence:** MEDIUM 전체. 저장소·앱 저장소·라이브 사이트 사실은 HIGH(이 세션에서 직접 읽거나 `curl`·`gh api`로 확인). 공식 문서 인용은 원문 페이지에서 확인했지만, 콘솔 화면의 실제 라벨과 문서가 말하지 않는 부분(한글 이름의 브랜드 확인, 네이티브 로그인 화면, Meta 사용 사례 앱의 비즈니스 인증)은 LOW(`[ASSUMED]`)이고 실행 중 콘솔 읽기(D-02)나 사용자 확인으로 닫습니다.

> 이 문서는 공개 저장소에 들어갑니다. 콘솔 식별자, 계정 이메일, 사업자 값, 릴레이 주소, 콘솔 화면은 적지 않았습니다(D-13). 지원 주소는 `support_email` 키와 이름 표로만 가리킵니다.
>
> 출처 표기: `[VERIFIED: 경로:줄]`은 이 세션에서 파일을 열어 읽은 것, `[VERIFIED: live]`는 이 세션에서 `curl`·`gh api`·`dig`로 본 것, `[CITED: URL]`은 공식 문서 원문(2026-12-06 접속)을 인용한 것, `[ASSUMED]`는 문서에서 확인하지 못한 것입니다. 연구 도구의 `classify-confidence`는 `webfetch`·`websearch` 제공자를 LOW로 분류했습니다. 그래서 공식 문서 인용 가운데 결정에 쓰이는 문장은 원문 HTML을 `curl`로 받아 글자 그대로 있는지 다시 확인했고(아래 「Sources」에 표시), 그렇게 확인하지 못한 인용은 `[CITED]`이지만 MEDIUM으로 봅니다.

<user_constraints>
## User Constraints (from CONTEXT.md)

아래는 `10-CONTEXT.md`의 「Implementation Decisions」(D-01~D-22, Claude's Discretion)와 「Deferred Ideas」를 그대로 옮긴 것입니다.

### Locked Decisions

결정의 출처는 두 가지입니다. 과정은 `10-DISCUSSION-LOG.md`에 있습니다.

- **제목 괄호에 「질문」:** 사용자가 고른 결정입니다. Claude가 권고(내 의견이라고 밝힘)를 붙인 선택지 가운데서 골랐고, 권고와 다른 답은 없었습니다.
- **제목 괄호나 문장 끝에 「묻지 않음」:** Claude가 기존 규칙이나 앞의 답에서 이끌어 정한 결정이나 문장입니다. 연구와 계획이 근거를 들어 바꿀 수 있습니다. 「질문」 결정 안에서도 이렇게 표시한 문장은 묻지 않은 것입니다.

#### 체크리스트의 꼴과 채우는 법

- **D-01 (꼴, 질문):** 콘솔 8곳마다 필드별로 「지금 등록된 값」, 「사이트 정본」(URL 대장 `.planning/baseline/URLS.md`, 이름 표 `.planning/baseline/NAMES.md`, `_data/company.yml`의 키 이름), 「같음/다름」을 나란히 두는 **대조표**를 만듭니다. 아직 하지 않은 제출(App Store 심사, Play 프로덕션, Google 브랜드 확인(D-06에 따라), Facebook을 켤 때)만 단계로 적습니다. 이미 끝난 제출은 다시 안내하지 않습니다.
  - 성공 기준 1의 「필수 사실값과 이메일 게이트가 충족됐는지」는 콘솔마다 항목별 칸으로 둡니다(값은 키 이름으로만 가리킴, D-13).
  - **Reversibility:** reversible — 문서의 모양입니다.
- **D-02 (값 읽기, 질문):** 「지금 등록된 값」은 Claude가 **Claude in Chrome으로 콘솔을 직접 읽어** 채웁니다. 앱 `docs/kit-fork.md` 기록은 출발점으로만 씁니다.
  - 읽기만 합니다. 설정 변경·약관 수락·로그인·게시 버튼은 누르지 않습니다(사용자가 하거나 분명한 허락을 받음).
  - 먼저 `list_connected_browsers`로 연결된 브라우저와 로그인한 계정이 SlimPumpkin 관리자 계정인지 확인합니다. 개인 계정 브라우저이거나 열리지 않는 콘솔(네이버 개발자 센터는 08.1에서 「안전 제한」으로 열리지 않았음)은 반복하지 않고, 볼 화면·메뉴 경로·답 꼴을 짧게 적어 사용자에게 읽어 달라고 합니다.
  - 콘솔 하나씩 읽은 사실을 보이고 확인받습니다(한 번에 몰아 묻지 않음).
  - 이 읽기는 실행 중 사람 확인(checkpoint)입니다. 외부 값을 받는 일이라 계획 단계로 앞당길 수 없습니다.
- **D-03 (다름이 나오면, 묻지 않음 — 기존 규칙에서):** 체크리스트에 「다름」과 고칠 쪽을 적습니다. 콘솔 쪽 수정은 사용자가 합니다(Claude는 콘솔과 DNS를 바꾸지 않음, `USER-TASKS.md` 머리말). 사이트 쪽을 고쳐야 하면 내용 변경이므로 이 단계의 다른 커밋과 섞지 않고 따로 커밋하고, 고정 URL·앵커 규칙과 D-14를 따릅니다.
- **D-04 (카카오·네이버 소개 자료, SUBMIT-02, 질문):** 두 곳 모두 통과했으므로 두 부분으로 채웁니다.
  - 「낸 것」: 앱 기록과 콘솔에서 그때 낸 자료를 찾아 종류만 적습니다.
  - 「다시 낼 목록」: 동의항목을 더하거나 다시 검수받을 때 낼 자료를 공식 문서 기준으로 정리합니다(가입·로그인·탈퇴 흐름의 화면 캡처 종류, 사이트 URL, 테스트 계정 조건). 캡처 파일은 만들지 않고 목록만 둡니다.
  - 조사 메모(2026-12-06): 「서비스 소개 자료」라는 별도 양식은 찾지 못했습니다. 카카오는 동의항목 신청에 가입→로그인→탈퇴 전체 흐름의 캡처를, 네이버 검수는 로그인 버튼부터 가입 완료까지 모든 화면의 캡처를 요구합니다(네이버는 제3자 안내만 찾음. 공식 검수 가이드를 연구가 확인).
- **D-05 (스토어 설명 문구와 개인정보 답안, 질문):**
  - 설명 문구는 **초안을 씁니다.** 홈페이지 소개와 같은 범위(출시하는 기능만, 포인트·굿즈·코스북 없음)로 씁니다. 기본 언어는 한국어, 앱 이름은 「러닝펜슬」입니다(Phase 9 D-02).
  - 개인정보 답안(Play 「데이터 보안」, App Store 「개인정보 라벨」)은 **대신 쓰지 않습니다.** 항목마다 맞춰 볼 처리방침 앵커(`#items` 등 고정 17개)와 데이터 목록(`.planning/baseline/DATA-INVENTORY.md`) 행만 적습니다. 실제 답은 앱 세션이 앱 코드로 채우고, 사이트는 처리방침과 맞는지만 봅니다.

#### Google 동의 화면과 Facebook

- **D-06 (Google 동의 화면 이름과 U13 — 계획 전에 묻기, 질문):** 연구가 아래 세 가지를 확인한 뒤, **계획자를 띄우기 전에** 오케스트레이터가 사용자에게 이름과 U13(브랜드 확인 신청 여부)을 **한 질문으로 함께** 묻습니다. 답을 CONTEXT에 더한 뒤 계획합니다. 계획자에게 조건부 갈래를 넘기지 않습니다.
  1. 브랜드 확인 없이 「프로덕션 단계」인 지금 동의 화면에 실제로 무엇이 보이는지(앱 이름인지 도메인인지)
  2. 프로덕션 앱의 이름을 바꾸면 다시 확인받아야 하는지
  3. 한글 이름 「러닝펜슬」로도 브랜드 확인을 받을 수 있는지, 로고 요건
  - 사실: 콘솔 앱 이름은 `러닝펜슬`입니다. Phase 9 D-01(`RunningPencil`)은 콘솔 값을 모른 채 정했습니다. 홈페이지 헤더에는 두 이름이 모두 있어(Phase 9 D-05) 어느 쪽이든 「동의 화면 이름 = 홈페이지에 보이는 이름」 조건은 맞습니다. 이 결정이 나면 09 D-01과 이름 표의 표시명 줄을 결과에 맞게 바로잡습니다.
  - 조사 메모(2026-12-06): 민감하지 않은 범위만 쓰면 앱 검증은 필수가 아니지만, 동의 화면에 앱 이름과 로고를 보이려면 브랜드 확인이 필요하다고 Google이 안내합니다. 브랜드 확인 신청 때 동의 화면의 앱 이름은 제출한 이름과 같아야 합니다.
  - **Reversibility:** costly — 이름이나 브랜드 상태를 바꾸면 Google 재확인이 걸릴 수 있습니다(연구 2번).
- **D-07 (Facebook, U9, 질문):** 등록된 값(처리방침 `/privacy-policy/`, 약관 `/terms/`, 데이터 삭제 안내 `/data-deletion/#facebook`)은 다른 콘솔처럼 **지금 대조**합니다. 게시(Live), 비즈니스 인증, 앱 도메인은 체크리스트의 **「켤 때 할 일」 절**에 단계로 적습니다.
  - U9는 콘솔에서 읽은 사실(요청 권한 email·public_profile, 비즈니스 포트폴리오 보안 센터 문구)로 「지금은 필요 없음, 켤 때 다시 확인」으로 닫고 `.planning/baseline/DECISIONS.md`의 U9를 고칩니다. 앱 기록에는 보안 센터에 「단체를 인증할 필요가 없습니다」가 떠 있었다고 적혀 있습니다. D-02로 다시 읽어 확인합니다.
  - 켜는 결정은 앱의 일이라 사이트가 기다리지 않습니다. 처리방침 `#providers`와 삭제 안내 `#facebook`의 Facebook 글은 그대로 둡니다(08.1 D-18).
  - 조사 메모(2026-12-06): email·public_profile만 쓰면 앱 검수 없이 게시할 수 있고 다른 권한의 고급 액세스에만 비즈니스 인증이 필요하다는 Meta 안내는 옛 「Consumer 앱」 기준입니다. 지금의 사용 사례 방식 앱에도 맞는지는 연구가 확인합니다.

#### Apple 릴레이 답장 시험 (SUP-05)

- **D-08 (순서, 묻지 않음 — 시험 계정만 D-09에서 물음):**
  1. 전제 확인: 작업 6 끝남(2026-12-06 사용자 답), SPF·DKIM `dig` 결과를 기록에 남김
  2. 사용자가 Apple Developer의 「Sign in with Apple for Email Communication」 Email Sources에 발신처를 등록(도메인 `runningpencil.com`, 필요하면 지원 주소도. 무엇을 넣을지는 연구가 정함)하고, 등록 표의 SPF 통과 표시를 확인
  3. 사용자가 prod 앱(TestFlight 또는 Play 내부 테스트)에서 Apple 「이메일 가리기」로 로그인해 릴레이 주소를 만듦
  4. 지원 주소(작업 5의 보내는 주소)에서 그 릴레이 주소로 답장을 보냄
  5. Apple 계정의 실제 받은편지함에 도착했는지, 반송이 없는지, 헤더의 SPF·DKIM 판정을 확인
  6. **앱 탈퇴**로 계정을 정리하고(콘솔에서 지우지 않음, D-19) 탈퇴 정리가 됐는지 확인
- **D-09 (시험 계정, 질문):** **prod 앱**으로 만듭니다. 실제 이용자와 같은 길이라 시험이 바로 증거가 됩니다. 릴레이 주소가 개발자 팀 단위인지(dev·prod 앱이 같은 등록을 쓰는지)는 연구가 확인합니다. prod 계정이 하나 늘었다가 탈퇴로 지워지는 것을 사용자가 받아들였습니다.
- **D-10 (기록, 묻지 않음 — D-13에서 이끌어 냄):** 날짜, 보낸 주소가 지원 주소라는 것, Email Sources 등록 상태와 SPF 통과 표시, `dig` 결과(레코드가 있다는 것), 도착·반송 여부, 헤더의 SPF·DKIM 판정만 적습니다. 릴레이 주소, Apple ID, 헤더 원문, uid, DKIM 공개키 값은 적지 않습니다(D-13). 캡처가 필요하면 `prepare/`에 둡니다.
- **D-11 (가리기 주소 계정의 본인 확인, 06 D-30이 넘긴 결정, 질문):** 시험을 통과하면 `USER-TASKS.md` 작업 13의 9번만 고칩니다. 가리기 주소 계정에도 **확인 메일을 먼저** 보내고, 닿지 않으면 지금의 대체 확인을 씁니다. 삭제 안내 페이지(`data-deletion/index.html` `#request`)는 **고치지 않습니다.** 「가리기 주소이면 표시 이름과 가입일도 적어 달라」는 글은 그대로도 맞습니다. 심사 전에 라이브 내용을 바꾸는 커밋도 하나 줄어듭니다. 시험이 실패하면 9번은 그대로 둡니다(이 문장은 묻지 않음).
- **D-12 (DMARC, 질문):** **지금은 넣지 않습니다.** 이번 기준은 SPF·DKIM과 Apple 등록이고, 보내는 양이 적어 대량 발신자 요건에도 해당하지 않습니다. 릴레이 시험이 반송되거나 스팸함으로 가면 원인을 본 뒤 `p=none`을 검토합니다. `USER-TASKS.md` 작업 6 레코드 표의 `_dmarc` 줄에 이 결정을 적습니다.

#### 공개 범위와 운영 규칙

- **D-13 (두는 곳, 질문):** 체크리스트 본문은 공개 `.planning/baseline/`에 새 파일로 둡니다(이름은 계획이 정함). 값은 이미 공개된 것(URL, 서비스명 「러닝펜슬」·`RunningPencil`, 지원 주소, 도메인)과 「같음/다름」 표시만 적습니다.
  - 적지 않는 것: 콘솔 식별자(앱 ID, 클라이언트 ID, Services ID, 프로젝트 ID, 키, secret, Remote Config 키 이름), 계정 이메일, 사업자 값(`_data/company.yml` 키 이름으로만), 심사 계정과 그 정보, 릴레이 주소, 콘솔 화면 캡처.
  - 필요하면 `prepare/`(git 제외)에 비공개 보조 파일을 둡니다.
  - 지금까지의 공개 범위 규칙은 그대로입니다. 법적 근거·위험·결정 과정 가운데 공개하지 않기로 한 글은 쓰지 않고, 푸시 전에 공개될 글을 전부 읽고 `prepare/publish-deny.txt`의 글이 0건인지 봅니다.
  - **Reversibility:** one-way — 공개 저장소에 한 번 푸시한 값은 지워도 이력과 복사본에 남습니다.
- **D-14 (심사 중 푸시, 질문):** 콘솔에 제출한 때부터 결과가 나올 때까지 **사이트 출력이 바뀌는 푸시는 하지 않습니다.**
  - 출력이 그대로인 푸시(`.planning`, 문서, 점검 스크립트)는 빌드 출력이 같다는 확인 뒤 허용합니다.
  - 반려에 대응하는 고침은 묶어서 한 번에 올리고, 올린 뒤 바로 URL 확인(D-15)을 돌립니다.
  - 「지금 열린 심사」는 체크리스트의 한 칸에 적고, 제출·결과 때 고칩니다.
  - 규칙은 두 `CLAUDE.md`의 방침 구간 「작업 규칙」에 같은 커밋으로 넣고, 원본인 `.planning/ROADMAP.md` Ground Rules에도 같은 뜻으로 넣습니다(ROADMAP 줄은 묻지 않음 — 「방침 구간 규칙의 원본은 Ground Rules」에서).
  - 지금의 푸시 절차(공개될 글 전부 읽기, SHA 승인, pre-push 점검)는 그대로입니다.
  - 조사 메모(2026-12-06): GitHub Pages는 빌드를 시간당 10번까지 허용합니다(soft limit). 푸시가 사이트에 게시되기까지 최대 10분이 걸릴 수 있습니다.
- **D-15 (배포 뒤 URL 확인, 질문):** `scripts/` 아래에 **라이브 확인 스크립트를 새로** 만들고(이름은 계획이 정함, 예: `scripts/check-live.sh`), `CLAUDE.md`에는 부르는 법과 언제 부르는지만 적습니다.
  - 확인할 것:
    - Pages 빌드 완료 대기
    - URL 대장의 라이브 행 전부(홈, 고정 다섯 URL, 처리방침 보관본 넷)가 200이고 리디렉션이 없는지
    - 고정 여섯 경로의 문서 제목이 기대와 같은지
    - 사이트에 올리지 않는 파일(`.planning/`, `CLAUDE.md` 등)이 404인지
  - `/en/` 예약 행은 뺍니다.
  - 성공 기준 3의 「기존 3개 경로가 마일스톤 시작 때와 같다는 기록」은 이 스크립트의 실행 결과와 마일스톤 시작 커밋 대비 경로 대조로 남깁니다(이 기록 방법은 묻지 않음).
  - `scripts/`는 이미 `_config.yml` `exclude`에 있어 사이트에 나가지 않습니다.
  - pre-push 점검(`scripts/check-site.sh`)과는 따로 둡니다. 그쪽은 푸시 전 빌드를, 이쪽은 푸시 뒤 라이브를 봅니다.
- **D-16 (기준 호스팅, 질문):** Phase 10은 지금의 **GitHub Pages**를 기준으로 끝냅니다.
  - 호스팅 이전은 백로그 999.1로 따로 합니다. 이전한 뒤에는 D-15 스크립트를 다시 돌려 같은 기록을 남깁니다.
  - 도메인이 같아 콘솔에 등록한 URL은 바뀌지 않습니다.
  - 스크립트와 규칙 문구는 호스팅 이름에 묶지 않게 씁니다(Pages 빌드 대기만 호스팅에 따른 부분으로 분리).
  - 999.1의 시점 줄은 이번에 고치지 않습니다.

#### 넘어온 일

- **D-17 (데이터 목록 재기준, 질문):** 앱 `699fb87c`에서 탈퇴 정리 트리거(`cleanupUserData`)가 `identity_index`와 `users/{uid}`도 지우게 바뀌었습니다(앱 prod 배포 끝남, 앱 `719fc111` 기록). `DATA-INVENTORY.md`의 `identity_index` 행과 `users/{uid}` 행들의 삭제 방식 칸에 이 트리거를 두 번째 삭제 주체로 더하고, `cleanup_user_data.ts` 인용 줄 번호를 고칩니다.
  - 스토어 개인정보 답안의 대조 근거(D-05)가 데이터 목록이라 체크리스트보다 먼저 합니다. 사이트 출력은 바뀌지 않습니다.
  - 결과만 적습니다. 앱 알림의 다른 내용은 공개 문서와 커밋 메시지에 넣지 않습니다.
- **D-18 (작업 13 한 줄, 질문):** `USER-TASKS.md` 작업 13에 「Auth 계정은 콘솔에서 지우지 않고 앱 탈퇴나 운영자 삭제 도구로 지운다」는 한 줄을 **이유 없이** 넣습니다. 앱은 이미 이 규칙을 씁니다. 4번(콘솔로 uid 찾기)은 그대로입니다.
- **D-19 (시험 계정 정리 규칙, 묻지 않음 — D-09·D-18에서):** D-08 6번과 D-18에 따라 이 단계에서 만든 prod 계정도 앱 탈퇴로만 지웁니다.
- **D-20 (실기기 VoiceOver, 질문):** 단계 끝 사람 확인(UAT) 항목으로 둡니다. Claude가 볼 페이지와 순서(표 이름 읽기, 가로로 밀기, 다음 요소로 넘어가기)를 안내하고, 사용자가 iPhone Safari로 직접 확인합니다. Phase 3에서 넘어왔고 07-UAT 1에서 실기기 없이 통과로 두었던 항목입니다. 사이트를 고칠 일이 생기면 그때 따로 정합니다.
- **D-21 (체크리스트에 넣는 항목, 묻지 않음 — 앞 단계가 넘긴 것):**
  - Google Play 「판매자 상태 선언」 조치 요청(2027년 2월 기한)
  - App Store Connect 약관 동의 대기
  - Play 등록정보의 앱 이름·개발자 이름과 처리방침·삭제 안내 글자 대조(게시하고 제출할 때, Phase 9 STATE)
  - App Store 판매자 이름 = Apple 법인명 확인(06-09에서 미확인으로 남김)
  - 출시 뒤 두 스토어 공개 페이지의 개발자·판매자 이름과 삭제 안내 소개 문단·푸터 영문 법인명 대조(「출시 뒤」 칸)
  - 콘솔 도메인 소유 확인이 필요하면 DNS TXT나 메타 태그를 먼저 고려합니다. HTML 확인 파일을 더하게 되면 09-REVIEW IN-02대로 `scripts/check-site.sh` 점검 15번 앞에 예외 목록을 두고 주석·문서 범위를 함께 고칩니다(사이트 출력이 바뀌므로 D-14를 따름).
- **D-22 (`CLAUDE.md` 최종 갱신, 묻지 않음 — ROADMAP Notes에서):** ROADMAP Notes가 적은 네 가지(공통 블록 방식, `{% raw %}` 규칙, 로컬 미리보기, 운영 규칙) 가운데 이미 있는 것은 그대로 두고, 빈 곳과 D-14·D-15 운영 규칙만 더합니다. 방침 구간은 루트 `CLAUDE.md`와 `.claude/CLAUDE.md`를 같은 커밋에서 똑같이 고칩니다. 생성 구간은 원본(`.planning/PROJECT.md`, `.planning/codebase/*.md`)을 고친 뒤 `generate-claude-md`로 다시 만듭니다.

### Claude's Discretion

- 체크리스트 파일 이름과 대조표의 열 구성, 콘솔을 읽는 순서
- 성공 기준 1의 「담당 이메일」 칸: 콘솔마다 그 칸에 지원 주소가 들어가는지 운영자 계정 이메일이 들어가는지를 **종류로만** 적습니다(지원 주소는 이름 표의 공개 값과 대조, 운영자 계정 이메일은 값을 적지 않음, D-13). 칸마다 무엇이 맞는지는 연구가 콘솔 요건으로 확인합니다
- 라이브 확인 스크립트의 이름과 구현 세부(URL 대장에서 행을 읽을지 고정 목록으로 둘지, 제목 기대값을 두는 곳, Pages 빌드 대기 방식). 단계마다 만든 검증 스크립트의 live 모드(예: `09-verify.sh`의 `livemode`)를 참고합니다
- 설명 문구 초안의 길이와 말투(홈페이지 소개 문장을 기준으로 씀). 영어 등록정보 문구는 영어 등록정보를 더할 때만 씀(제목 `RunningPencil`, Phase 9 D-02)
- 커밋 나누기: 문서·스크립트·`CLAUDE.md`를 리팩터·시각·내용 변경과 섞지 않는 범위에서 정함


### Deferred Ideas (OUT OF SCOPE)


- **호스팅 이전(백로그 999.1):** 사용자가 2026-12-01에 「출시 전에 Google Cloud로 옮길 예정」이라고 했고, 999.1은 「다음 마일스톤」으로 적혀 있습니다. 이번 논의에서는 Phase 10을 GitHub Pages 기준으로 끝내고 이전은 따로 하기로 했습니다(D-16). 이전 뒤 D-15 스크립트를 다시 돌립니다. 999.1의 시점 줄은 이전을 계획할 때 고칩니다.
- **Facebook 켜기:** 앱이 정할 일입니다. 켤 때 체크리스트 「켤 때 할 일」 절을 따릅니다(D-07).
- **DMARC `p=none`:** 릴레이 시험이 반송되거나 스팸함으로 갈 때 검토합니다(D-12).
- **스토어 개인정보 답안의 실제 작성:** 앱 세션이 합니다. 사이트는 대조 근거만 줍니다(D-05).
- **앱 Phase 10(지인 배포)의 새 확정 커밋:** 앱 ROADMAP에 따르면 앱은 Kit 새 판을 반영한 뒤 새 확정 커밋을 만들고, 사이트에 처리방침(08.1) 재확인을 알립니다. 이 알림이 이 단계 동안 오면 D-17의 기준(`699fb87c`)이 바뀔 수 있습니다. 처리방침 개정이 필요해지면 사이트 출력이 바뀌는 푸시이므로, 그때 열린 스토어 심사가 있으면 D-14에 걸립니다. 알림이 오면 이 단계의 계획과 순서를 다시 봅니다.

#### Reviewed Todos (not folded)
- **스토어 정식 공개 전에 정식 법률 검토 받기** (`.planning/todos/pending/2026-12-01-prelaunch-legal-review.md`): 시점이 「스토어 정식 공개 전」으로 정해져 있고(2026-12-01), Phase 10은 제출 준비까지만 하므로 넣지 않았습니다.

</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SUBMIT-01 | 콘솔별 입력값 체크리스트(필드·URL·이름·로고·설명 문구·담당 이메일·도메인 인증 절차)를 따라 제출 | 「콘솔별 필드 이름」 표, 「담당 이메일 칸의 종류」 표, D-06 사전 조사, 「Meta (D-07, U9)」, 「D-21 항목」 |
| SUBMIT-02 | 카카오·네이버가 출시 전 서비스에 요청하는 서비스 소개 자료의 목록 | 「카카오·네이버 다시 낼 목록」 (공식 문서 인용) |
| SUBMIT-03 | 배포 후 URL 대장의 모든 URL이 200으로 열리는지 확인하는 절차와 심사 중 운영 규칙 | 「라이브 확인 스크립트 설계」, 「`CLAUDE.md`와 Ground Rules 편집 위치」 |
| SITE-04 | 기존 URL 3개와 새 URL(`/support/`, 위치약관)이 200이고 경로가 바뀌지 않음 | 라이브 확인 결과(이 세션), 「마일스톤 시작 대비 경로 대조」 |
| SUP-05 | Apple 릴레이 주소로 보낸 지원 답장이 반송되지 않음(SPF·DKIM, Apple 발신처 등록) | 「Apple 릴레이 답장 시험 (D-08~D-12)」 |
</phase_requirements>

## Summary

Phase 10은 새 사이트 페이지를 만들지 않습니다. 할 일은 네 덩어리입니다. ① 기준 문서 정리(데이터 목록 D-17, 절차서 D-11·D-12·D-18, 결정 목록 U9·U13, 이름 표 표시명 줄), ② 배포 뒤 라이브 확인 스크립트(`scripts/` 아래 새 파일)와 운영 규칙(두 `CLAUDE.md` 방침 구간, ROADMAP Ground Rules, 원본 맵), ③ 실행 중 사람 확인이 필요한 콘솔 대조표와 남은 제출 단계(D-01·D-02), ④ Apple 「이메일 가리기」 답장 시험(SUP-05)과 단계 끝 VoiceOver 확인(D-20)입니다. 사이트 출력은 바뀌지 않는 것이 기본이고, 바뀌면 D-03·D-14를 따릅니다.

D-06(Google 동의 화면 이름과 브랜드 확인)은 공식 문서로 일부만 닫힙니다. Google 도움말은 브랜드를 확인받지 않은 앱이면 「동의 화면에 앱 이름이 보이지 않고 애플리케이션 도메인만 보인다」고 적고, Android 문서도 「브랜드를 확인받아야 동의 화면에 앱 이름이 보인다」고 적습니다. 그래서 웹 흐름과 Android에서는 지금 이름이 `러닝펜슬`이든 `RunningPencil`이든 이용자에게 이름이 보이지 않는다고 봅니다. iOS 네이티브 흐름에서 무엇이 보이는지와, 「도메인」이 어느 문자열인지는 문서가 말하지 않아 `[ASSUMED]`입니다. 확인받은 브랜드의 이름·로고를 바꾸면 새 초안이 생기고 다시 확인받아 7일 안에 게시해야 합니다. 한글 이름으로 확인받을 수 있는지는 문서에 규칙이 없어 `[ASSUMED]`입니다. 앱의 네이티브 로그인(iOS·Android) 화면에 무엇이 보이는지도 문서가 말하지 않으므로, 사용자가 prod 앱으로 Google 로그인을 한 번 해 보고 화면 문구를 알려 주는 것이 유일한 직접 확인입니다.

라이브는 이 세션에서 다시 확인했습니다. 아래 뼈대 스크립트를 그대로 돌려 URL 대장의 라이브 행 열 개가 모두 200이고 리디렉션이 없으며 고정 여섯 경로의 제목이 기대와 같음을 봤고(`check-live: 통과 (커밋 ead9cdaa98f5, 10개 URL)`), 끝 슬래시 없는 경로는 301, 내부 파일(`/CLAUDE.md`, `/.planning/…`, `/scripts/…`, `/_data/company.yml` 등)은 404입니다. GitHub Pages는 `legacy` 빌드(`main` 브랜치 `/`)이고 `gh api 'repos/{owner}/{repo}/pages/builds/latest'`가 원격 main과 같은 커밋을 `built`로 돌려줍니다. 마일스톤 시작 커밋 `3530c42`(2026-11-14 「docs: 프로젝트 초기화」)에 이미 기존 세 경로가 같은 파일 경로와 같은 `<title>`으로 있었고, 그 뒤 세 파일을 지우거나 옮긴 커밋은 없습니다.

**Primary recommendation:** 계획 전에 D-06을 묻고, 계획은 넷 안팎으로 짭니다: (A) 라이브 확인 스크립트와 운영 규칙·문서, (B) 기준 문서 정리(D-17·D-18·D-12, U9·U13 기록 자리), (C) 콘솔 대조표·남은 제출·소개 자료 목록·설명 문구 초안(D-02 checkpoint), (D) Apple 등록·릴레이 시험과 단계 끝 확인·푸시(checkpoint). 새 패키지는 설치하지 않습니다.

## D-06 사전 조사 (계획 전 사용자 질문용)

오케스트레이터가 이 절로 사용자에게 한 질문(이름과 U13을 함께)을 냅니다. 결정은 사용자가 합니다.

### 1. 브랜드 확인 없이 「프로덕션 단계」인 지금 동의 화면에 무엇이 보이는가

| 사실 | 출처 | 확신 |
|---|---|---|
| "The app name will be displayed on the OAuth consent screen only if your app has been verified." | [CITED: https://support.google.com/cloud/answer/15549049 , 원문 HTML에서 글자 확인] | HIGH |
| "Without verification, only your application domain will be visible to users." | [CITED: 같은 문서, 원문 HTML에서 글자 확인] | HIGH |
| "Your brand must be verified if you want your application logo and application name to be visible" | [CITED: 같은 문서] | MEDIUM |
| Android Credential Manager: "Your brand must be verified for your app name to be visible to users on the Sign in with Google consent screen." | [CITED: https://developer.android.com/identity/sign-in/credential-manager-siwg , 원문 HTML에서 글자 확인] | HIGH |
| "For your production app to display its name and logo, it must be verified." | [CITED: https://developers.google.com/identity/siwg/best-practices] | MEDIUM |
| "The user support email address is displayed publicly on the OAuth consent screen." | [CITED: 같은 문서] | MEDIUM |
| 보이는 「도메인」이 어느 문자열인지(승인된 도메인 `runningpencil.com`인지, Firebase 기본 도메인인지) | 공식 문서 없음. 개발자 포럼 글 하나가 「Authorized domains의 등록 도메인이 보였다」고 적음(Google 직원 답 없음, https://discuss.google.dev/t/…/388051 , 2026-08-06) | `[ASSUMED]` |
| iOS 네이티브 Google 로그인(앱은 `google_sign_in` ^7.2.0)에서 보이는 문구 | 공식 문서에서 찾지 못함 | `[ASSUMED]` |

- 계정 선택 화면과 동의 화면: Android 문서는 Credential Manager의 bottom sheet와 「Sign in with Google」 버튼 두 UI를 구분하고, 이름이 보이려면 브랜드 확인이 필요하다는 문장은 「consent screen」에 겁니다. bottom sheet의 머리 문구가 확인 전후로 어떻게 바뀌는지는 문서에 없습니다 `[ASSUMED]`.
- 앱 저장소에서 확인한 것: 앱은 `google_sign_in: ^7.2.0`과 `firebase_auth`(로컬 패키지)를 씁니다 [VERIFIED: 앱 `699fb87c`의 `pubspec.yaml:49-50, 103`]. 웹 로그인 흐름이 아니라 네이티브 흐름이므로 위 웹 문서의 「도메인만 보임」이 앱 화면에 그대로 적용되는지는 문서로 닫히지 않습니다.
- **직접 확인할 수 있는 유일한 방법:** 사용자가 prod 앱(TestFlight 또는 Play 내부 테스트)에서 Google 로그인을 한 번 하며 계정 선택·동의 화면의 머리 문구(예: 「○○(으)로 이동」, 「○○에 로그인」)에 무엇이 보이는지 알려 주면 됩니다. 앱이 2026-12-04에 두 폰에서 로그인을 통과했으므로 이미 본 화면일 수 있습니다. 화면 캡처는 저장소에 넣지 않습니다(D-13).

### 2. 프로덕션 앱의 이름을 바꾸면 다시 확인받아야 하는가

| 경우 | 사실 | 출처 | 확신 |
|---|---|---|---|
| 브랜드를 이미 확인받은 뒤 이름·로고·URL을 바꿈 | "If you make changes to a previously verified brand, a new draft version will be created" / "This can happen if you update your app name, brand logo or application URLs." / "You must publish it within 7 days to maintain the verified status." | [CITED: https://support.google.com/cloud/answer/15549049 , 원문 HTML에서 「a new draft version will be created」·「within 7 days」 확인] | HIGH |
| 같은 경우(개발자 문서) | "If you change any of the details that appear on your OAuth consent screen, such as the app's logo, name, … saved as Draft Branding" 뒤 다시 확인·게시. "Branding modifications are not permitted while verification is in progress." 기한 안에 게시하지 않으면 "Need to re-verify" | [CITED: https://developers.google.com/identity/protocols/oauth2/production-readiness/brand-verification] | MEDIUM |
| 지금처럼 확인받지 않은 상태에서 이름만 바꿈 | 문서가 따로 말하지 않음. 확인받은 브랜드가 없으므로 다시 확인할 것도 없다고 보이지만 문서 근거는 없음 | 없음 | `[ASSUMED]` |
| 범위(scope) 검증과의 관계 | 민감하지 않은 범위(openid·email·profile)만 쓰므로 Sign in with Google은 브랜드 확인만 해당 | `.planning/research/SITE-LANGUAGE-REQUIREMENTS.md`의 인용(developers.google.com/identity/verification/authentication-policy-compliance) [VERIFIED: 파일 읽음] | MEDIUM |

### 3. 한글 이름 「러닝펜슬」로 브랜드 확인을 받을 수 있는가, 로고와 그 밖의 요건

| 요건 | 사실 | 출처 | 확신 |
|---|---|---|---|
| 이름의 언어·문자 | 언어·문자에 관한 규칙을 찾지 못함. 「브랜드를 고유하게 나타내는 이름」, Google 상표를 넣지 않음만 있음 | [CITED: https://support.google.com/cloud/answer/13804963], [CITED: 15549049] | 규칙 없음 → 가능 여부는 `[ASSUMED]` |
| 이름 일치 | "we require that your application name on the OAuth consent screen match that on your verification submission." 그리고 결과 항목 「My application name on the homepage is not the same as the one on the OAuth consent screen」이 있음 | [CITED: 13804963] | MEDIUM |
| 비공식 사례 | 한국어 사이트가 이름 통일·`og:site_name`·소개 페이지 정비 뒤 2026-08-01 승인됐다는 포럼 글 | `.planning/research/SITE-LANGUAGE-REQUIREMENTS.md`가 인용한 discuss.google.dev 386125 [VERIFIED: 파일 읽음] | LOW (비공식) |
| 로고가 필수인가 | 문서가 필수라고도, 아니라고도 하지 않음. 로고를 보이려면 확인이 필요하다는 문장만 있음 | [CITED: 15549049], [CITED: brand-verification] | `[ASSUMED]` |
| 로고 규격 | "Image should not be larger than 1MB" / "Supported image formats include JPG, PNG, and BMP." / "Image should be square and 120px by 120px for the best display results." 로고는 제출본과 같아야 함 | [CITED: 15549049, 「120px」 원문 확인], [CITED: 13804963] | HIGH |
| 홈페이지 | "The homepage must be hosted on a verified domain you own" / "Your homepage can not be only a login page" / "You must add the link of your privacy policy to your homepage" | [CITED: 15549049, 마지막 문장 원문 확인] | HIGH |
| 처리방침 | 홈페이지와 같은 도메인, 동의 화면에 링크, 홈페이지의 링크와 동의 화면의 링크가 같아야 함 | [CITED: 15549049], [CITED: brand-verification] | MEDIUM |
| 승인된 도메인·소유 확인 | 승인된 도메인에 홈·처리방침·약관 URL의 최상위 도메인을 넣고, Search Console로 소유를 확인 | [CITED: brand-verification], [CITED: 15549049] | MEDIUM |
| 검토 시간 | 자동 평가는 보통 몇 분, 판단하지 못하면 추가 검토 "usually takes 2-3 business days" | [CITED: brand-verification], [CITED: 15549049] | MEDIUM |

사이트 쪽 사실 [VERIFIED: 이 저장소 파일]:
- 홈페이지 헤더 홈 링크에 「러닝펜슬」과 `RunningPencil`이 둘 다 화면 글자로 있습니다(`_includes/header.html:4-6`, 접근 이름 「러닝펜슬 RunningPencil 홈」).
- 홈페이지 `<title>`과 `og:title`은 「러닝펜슬 - 달리고 걷는 길이 아트가 됩니다」, 매니페스트 `name`·`short_name`은 「러닝펜슬」로, 한국어 이름만 있습니다(`index.html:11, 16`, `favicon/site.webmanifest:2-3`). `og:site_name`은 없습니다.
- 홈페이지 푸터에 처리방침 링크가 있습니다(`_includes/footer.html`, 모든 페이지).
- Search Console 도메인 속성 확인은 Phase 5에서 끝났습니다(REQUIREMENTS SITE-03 `[x]`) [VERIFIED: `.planning/REQUIREMENTS.md:31`]. 마일스톤 초기 연구 `PITFALLS.md` Pitfall 10은 「동의 화면과 자격 증명에 연결된 모든 도메인은 Search Console에서 소유권을 확인받아야 하며, 확인한 계정이 프로젝트에 연결돼 있어야 합니다」를 [공식]으로 적었습니다 [VERIFIED: `.planning/research/PITFALLS.md:274`]. 이 세션에서 그 원문을 다시 열지는 않았으므로 MEDIUM입니다.
- 같은 Pitfall 10: Firebase 프로젝트는 `<project>.firebaseapp.com`을 승인 도메인에 자동으로 넣고, 이 도메인은 DNS 소유권을 증명할 수 없어 브랜드 검증이 막힌 사례가 있다 [커뮤니티, 같은 파일 `:275`]. 선택지 B·C로 가면 신청 전에 D-02 읽기로 Authorized domains 목록을 보고, 소유권을 확인할 수 없는 도메인이 있는지 체크리스트에 적습니다.

### 선택지 (중립, 결정은 사용자)

| 선택지 | 동의 화면 앱 이름 | 브랜드 확인 | 이용자에게 보이는 것 | 이 단계에서 할 일 | 남는 위험 |
|---|---|---|---|---|---|
| A | `러닝펜슬` 그대로 | 지금 신청 안 함 | 웹 문서 기준 도메인만(이름·로고 없음). 네이티브 화면은 미확인 | 이름 표 「표시명 규칙」과 09 D-01을 「Google 동의 화면은 `러닝펜슬`」로 바로잡음. 체크리스트에 브랜드 확인을 「선택, 나중에」 단계로 둠. 사이트 변경 없음 | 이름이 보이지 않는 것을 받아들임. 나중에 신청하면 B와 같은 절차 |
| B | `러닝펜슬` 그대로 | 지금 신청 | 승인되면 이름(과 로고를 올리면 로고) | A의 문서 정정 + 사용자가 콘솔에서 확인 신청(로고를 올릴지 함께 정함, 120×120 정사각 권장). 승인 결과를 체크리스트에 적음 | 한글 이름 승인 여부는 문서 근거 없음 `[ASSUMED]`. 헤더·`<title>`·OG·매니페스트가 모두 「러닝펜슬」이라 이름 대조는 사이트 쪽 글자와 맞음. 승인 뒤 이름·로고를 바꾸면 다시 확인(7일 안 게시) |
| C | `RunningPencil`로 바꿈 | 지금 신청 | 승인되면 `RunningPencil` | 사용자가 콘솔 이름을 바꾸고 신청. 09 D-01·이름 표는 그대로 | 홈페이지에서 `RunningPencil`은 헤더의 작은 영문 줄에만 있고 `<title>`·OG·매니페스트는 한국어뿐이라, 자동 평가가 어느 글자를 대조하는지에 따라 이름 불일치 결과가 나올 수 있음 `[ASSUMED]`. 사이트 메타를 고치면 출력이 바뀌는 푸시이고(D-14), Phase 9 D-08·D-09(제목·메타는 한국어 이름)와 부딪힘. 한국어 이용자에게 영문 이름이 보임 |
| D | `RunningPencil`로 바꿈 | 지금 신청 안 함 | 웹 문서 기준 도메인만 | 사용자가 콘솔 이름만 바꿈 | 지금 이용자에게 보이는 것은 A와 같음. 확인받지 않은 상태의 이름 변경 효과는 문서에 없음 `[ASSUMED]` |

- 어느 선택지든 「동의 화면 이름 = 홈페이지에 보이는 이름」은 헤더 두 이름으로 맞습니다(CONTEXT D-06 사실).
- U13(DECISIONS.md)은 결과를 「결정」 줄로 닫고, 이름 표 「표시명 규칙」의 「로그인 동의 화면의 앱 표시명」 문장과 09 D-01을 결과에 맞게 바로잡습니다(CONTEXT D-06).
- 질문에 함께 붙이면 좋은 사실 질문: 「prod 앱으로 Google 로그인할 때 화면 머리에 무엇이 보였나요(앱 이름 / 도메인 / 기억 안 남)」. 답이 「기억 안 남」이면 실행 중 사용자 확인 항목으로 남깁니다.

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| 콘솔 대조표·남은 제출 단계(SUBMIT-01) | 기준 문서 `.planning/baseline/` (공개) | `prepare/` (비공개 보조) | D-13: 본문은 공개, 식별자·계정은 비공개 |
| 콘솔 값 읽기 | 사람 확인(Claude in Chrome 읽기 전용, 사용자) | — | D-02: 실행 중 checkpoint, 설정 변경 없음 |
| 배포 뒤 라이브 확인(SUBMIT-03, SITE-04) | `scripts/` 셸 스크립트 + `curl` + `gh api` | URL 대장 `.planning/baseline/URLS.md`, `scripts/check-site.sh`의 `EXPECTED_TITLES` | D-15·D-16: 호스팅 대기만 분리 |
| 운영 규칙 | 두 `CLAUDE.md` 방침 구간 + ROADMAP Ground Rules | 원본 맵 `.planning/codebase/*.md` → `generate-claude-md` | D-14·D-22 |
| 지원 답장 발신 인증(SUP-05) | DNS(가비아, 사용자)·Google Workspace Gmail(사용자) | Apple Developer Email Sources(사용자) | Claude는 DNS·콘솔을 바꾸지 않음 |
| 데이터 사실 근거(D-17) | `.planning/baseline/DATA-INVENTORY.md` | 앱 저장소(읽기 전용 `git show`) | 사이트 출력은 바뀌지 않음 |

## 콘솔별 필드 이름 (SUBMIT-01)

공식 문서에서 찾은 필드 이름입니다. 콘솔 화면의 실제 라벨(한국어 UI 라벨 포함)은 D-02 읽기 때 화면에 보이는 대로 체크리스트에 적습니다. 표의 「사이트 정본」은 URL 대장·이름 표·`_data/company.yml` 키 이름입니다.

### Google (Google Auth Platform → Branding)

| 필드(문서 표기) | 사이트 정본 | 출처 |
|---|---|---|
| App Name | D-06 결과 | [CITED: 15549049] |
| User Support Email (동의 화면에 공개) | 「담당 이메일」 표 참고 | [CITED: 15549049, 원문 확인] |
| App Logo (1MB 이하, JPG·PNG·BMP, 120×120 정사각 권장) | D-06 결과(로고를 올리면 확인 필요) | [CITED: 15549049] |
| App Domain: 홈페이지·처리방침·서비스 약관 링크. 하위 칸 이름은 `Application home page`·`Application privacy policy link`·`Application terms of service link`로 보임 | `https://runningpencil.com/`, `https://runningpencil.com/privacy-policy/`, `https://runningpencil.com/terms/` | 묶음 이름은 [CITED: 15549049] ("The App Domain allows you to specify your home page, privacy policy, and terms of service links."), 하위 칸 이름은 `[ASSUMED]` |
| Authorized domains | `runningpencil.com` (URL 대장 「도메인만 등록하는 칸」) | [CITED: 15549049] |
| Developer contact information (Google이 알림을 보냄, 비공개) | 「담당 이메일」 표 참고 | [CITED: 15549049, 원문 확인] |
| 도메인 소유 확인 | Search Console 도메인 속성(SITE-03 완료) | [CITED: brand-verification] |
| 사용자 유형·게시 상태 | 「외부」·「프로덕션 단계」(CONTEXT) | CONTEXT |

### Apple (Certificates, Identifiers & Profiles, App Store Connect)

| 필드(문서 표기) | 사이트 정본 | 출처 |
|---|---|---|
| Services → Sign in with Apple for Email Communication → Configure → Email Sources (도메인·하위 도메인 또는 개별 주소, 쉼표 구분) | 도메인 `runningpencil.com` (+ 필요하면 지원 주소, 아래 SUP-05 절) | [CITED: developer.apple.com/help/account/configure-app-capabilities/configure-private-email-relay-service/, 원문 확인] |
| Services ID의 Domains and Subdomains·Return URLs(웹 로그인용) | 앱 로그인 구성의 값(앱이 정함). 사이트 도메인과 대조만 | `[ASSUMED]` (이번에 문서 미확인. D-02 읽기로 라벨 확인) |
| App Store Connect App Information: Name(2~30자, 현지화) | 「러닝펜슬」(Phase 9 D-02와 같은 기본 한국어. App Store 기본 언어는 D-02 읽기로 확인) | [CITED: developer.apple.com/help/app-store-connect/reference/app-information/app-information/] |
| Subtitle(30자 이하) | 이름 표 「부제는 이름에 넣지 않고 부제 칸에」 | 같은 문서 |
| Privacy Policy URL (iOS 필수) | `https://runningpencil.com/privacy-policy/` | 같은 문서 |
| Support URL (필수, 현지화) — "This URL must lead to actual contact information (legal address, email address, telephone number), as may be required by local law" | `https://runningpencil.com/support/` | [CITED: …/reference/app-information/platform-version-information/] |
| Marketing URL (선택) | `https://runningpencil.com/` | 같은 문서 |
| Description(4000자, 필수), Promotional Text(170자), Keywords(100바이트) | 설명 문구 초안(D-05) | 같은 문서 |
| Copyright (필수, 「연도 권리자」 꼴) | 운영사 표기(이름 표) 또는 법인명 — 대조 칸 | 같은 문서 |
| App Review Information: Contact(Name, email, phone, 비공개), Sign-in 정보, Notes(any language) | 「담당 이메일」 표. 심사 계정 정보는 공개 문서에 적지 않음(D-13) | 같은 문서 |
| App Privacy(개인정보 라벨) | 대신 쓰지 않음. 처리방침 앵커·데이터 목록 행만(D-05) | CONTEXT D-05 |
| Agreements, Tax, and Banking 약관 동의 대기(D-21) | 체크리스트 항목 | `[ASSUMED]` (메뉴 이름 미확인) |

### Meta (App Dashboard → App settings → Basic)

| 필드(문서 표기) | Live에 필요 | 사이트 정본 | 출처 |
|---|---|---|---|
| Display name | 예 | 이름 표(콘솔 값 대조) | [CITED: developers.facebook.com/docs/development/create-an-app/app-dashboard/basic-settings/] |
| App domains | — | `runningpencil.com` | 같은 문서 |
| Contact email ("developer notifications will be sent") | 예 | 「담당 이메일」 표 | 같은 문서 |
| Privacy Policy URL | — (문서 목록에는 없음) | `https://runningpencil.com/privacy-policy/` | 같은 문서 |
| Terms of Service URL | 예 | `https://runningpencil.com/terms/` | 같은 문서 |
| User data deletion: 삭제 안내 URL 또는 콜백 | — | `https://runningpencil.com/data-deletion/#facebook` | 같은 문서. 다른 문서는 이 칸을 "Data Deletion Request URL"로 부름 → 실제 라벨은 D-02로 확인 |
| App icon, Category, App Purpose | 예 | 앱 아이콘(앱 저장소 원본), 카테고리 | 같은 문서 |

### LINE (LINE Developers Console → LINE Login 채널)

| 필드(문서 표기) | 사이트 정본 | 출처 |
|---|---|---|
| Provider (동의 화면에 보임) | 운영사·법인명 대조 칸 | [CITED: developers.line.biz/en/docs/line-login/getting-started/] |
| Channel icon, Channel name("LINE" 글자 금지), Channel description | 이름 표 | 같은 문서 |
| Email address ("to receive important updates about the channel", 필수) | 「담당 이메일」 표 | 같은 문서 |
| Privacy policy URL ("Required if your provider is a certified provider.") | `https://runningpencil.com/privacy-policy/` | 같은 문서 |
| Terms of use URL (선택) | `https://runningpencil.com/terms/` | 같은 문서 |
| 채널 상태 Developing → Published (되돌릴 수 없음) | 「Published」(CONTEXT) | 같은 문서 |

### 카카오 (카카오디벨로퍼스 → 앱)

| 필드(문서 표기, 한국어) | 사이트 정본 | 출처 |
|---|---|---|
| 앱 > 일반 > 앱 기본 정보: 앱 아이콘(250KB 미만, 128×128 이하 권장), 앱 이름(필수), 회사명(필수), 카테고리(필수), 앱 대표 도메인 | 이름 표, `trade_name`(대조), `runningpencil.com` | [CITED: developers.kakao.com/docs/ko/app-setting/app] |
| 앱 > 일반 > 비즈니스 정보: 사업자 정보 등록(사업자등록번호) | `biz_reg_no`·`trade_name`·`representative`(값은 적지 않고 키로 대조) | 같은 문서 |
| 플랫폼: 웹(JavaScript SDK 도메인, 웹 도메인), Android(패키지명·키 해시), iOS(번들 ID) | 웹 도메인 칸만 사이트와 대조(`https://runningpencil.com`) | 같은 문서 |
| 동의항목: 카카오 로그인 > 동의항목 > 개인정보 | 처리방침 `#providers`·`#items` | [CITED: developers.kakao.com/docs/ko/kakaologin/prerequisite] |
| 개인정보 처리방침 URL 칸 | 앱 설정 문서에 이 칸이 없음. 처리방침 요건은 동의항목 심사 문서에 있음 | [CITED: 위 두 문서] |

### 네이버 (네이버 개발자 센터 → 내 애플리케이션)

| 필드 | 사이트 정본 | 출처 |
|---|---|---|
| 애플리케이션 이름(로그인 때 이용자에게 보임), 로고 이미지(로그인 때 보임) | 이름 표 | [CITED: github.com/naver/naver-openapi-guide `ko/login/devguide/devguide.md` 3.1.3] — 네이버 공식 GitHub 저장소. 개발자 센터 페이지는 이 세션에서 열리지 않음. 한국어 라벨 글자는 요약을 거쳐 `[ASSUMED]` |
| 사용 API: 네이버 로그인 / 로그인 오픈 API 서비스 환경 / 서비스 URL("웹 서비스 환경에서는 서비스의 대표 URL(홈페이지 URL)이 정확하게 입력이 되어야합니다.") / Callback URL / 앱 환경의 패키지명·URL Scheme | `https://runningpencil.com/` (서비스 URL) | 같은 문서 |
| 네이버 로그인 검수 상태 탭 → 검수 요청 / 재검수 요청 | 「다시 낼 목록」 | [CITED: 같은 저장소 `ko/login/verify/verify.md`] |

### Google Play Console

| 필드 | 사이트 정본 | 출처 |
|---|---|---|
| App content → Privacy policy (Start declaration / Manage) | `https://runningpencil.com/privacy-policy/` | [CITED: support.google.com/googleplay/android-developer/answer/9859455] |
| App content → Data safety → 계정 삭제 URL(문서는 「designated URL form field」라고만 함) | `https://runningpencil.com/data-deletion/` | [CITED: …/answer/13327111]. 칸 라벨은 `[ASSUMED]` |
| Store settings → Store listing contact details: 이메일(필수, 등록정보에 표시), 전화·웹사이트(선택) | 지원 주소(`support_email`), 웹사이트 `https://runningpencil.com/` | [CITED: 검색 결과의 Play 도움말 113477 요약] `[ASSUMED]` 라벨 |
| Main store listing: App name, Short description, Full description, App icon 등 | 「러닝펜슬」(Phase 9 D-02), 설명 문구 초안(D-05) | `[ASSUMED]` (이번에 문서 미확인) |
| 개발자 계정의 연락처(Google이 개발자에게 연락, 일회용 비밀번호로 확인) | 운영자 계정 쪽, 값 적지 않음 | [CITED: 검색 결과 요약] `[ASSUMED]` |
| 판매자 상태 선언(Trader status, D-21) | 아래 「D-21 항목」 | [CITED: …/answer/17594752] |

## 담당 이메일 칸의 종류 (CONTEXT Discretion)

값은 적지 않고 종류만 적습니다. 「공개」 칸은 지원 주소(이름 표의 공개 값)와 대조하고, 「비공개」 칸은 운영자 계정 이메일이어도 됩니다.

| 콘솔·칸 | 공개 여부 | 넣을 종류 | 근거 |
|---|---|---|---|
| Google User Support Email | 공개(동의 화면) | 로그인한 계정의 이메일 또는 그 계정이 관리하는 Google 그룹만 고를 수 있음. Gmail이 아닌 주소는 그 Workspace 계정으로 콘솔에 로그인하거나 그 주소를 Google 계정으로 등록해야 함. Workspace 사용자 별칭(지원 주소)이 드롭다운에 나오는지는 미확인 | [CITED: 15549049 원문 「must be one of the following: The address of a Google Group managed by the currently logged-in user … The email address of the currently logged-in user」], 별칭 여부 `[ASSUMED]` |
| Google Developer contact information | 비공개 | 운영자 계정 이메일 | [CITED: 15549049 원문] |
| Meta Contact email | 비공개(개발자 알림) | 운영자 계정 이메일 | [CITED: basic-settings] |
| LINE Email address | 비공개(채널 알림) | 운영자 계정 이메일 | [CITED: LINE getting-started] |
| 카카오 | 앱 설정 문서에 담당자 이메일 칸 없음(멤버 초대용 카카오계정만) | — | [CITED: 카카오 app-setting] |
| 네이버 | 문서에서 찾지 못함 | D-02로 확인 | `[ASSUMED]` |
| App Store Connect App Review Contact | 비공개(심사팀) | 운영자 계정 쪽 | [CITED: platform-version-information] |
| App Store Support URL 페이지 | 공개 | `/support/`의 지원 주소 | 같은 문서 |
| Play Store listing contact details 이메일 | 공개(등록정보) | 지원 주소 | [CITED: Play 도움말 요약] `[ASSUMED]` |
| Play 개발자 계정 연락처 | 비공개 | 운영자 계정 쪽 | `[ASSUMED]` |

## 카카오·네이버 다시 낼 목록 (SUBMIT-02, D-04)

「서비스 소개 자료」라는 이름의 별도 양식은 두 곳 모두 공식 문서에서 찾지 못했습니다. 대신 심사에 내는 자료가 아래와 같습니다. 캡처 파일은 만들지 않고 목록만 둡니다(D-04).

**카카오 — 동의항목 심사(추가 기능 신청 > 개인정보 동의항목)** [CITED: developers.kakao.com/docs/ko/kakaologin/prerequisite]
- 회원가입 화면 증빙 파일 한 개(JPG·JPEG·PNG·PDF, 20MB 이내).
- 캡처는 가입·로그인·탈퇴 전체 흐름이 보이게, 실제 서비스 이름이 보이는 화면, 개인정보가 없게.
- 회원가입 화면의 수집 항목·필수/선택 조건·신청한 동의항목이 서로 일치.
- 회원가입 URL이 없으면 기획안이나 디자인 시안으로 대체 가능.
- 처리방침에 수집 목적(회원가입), 신청한 동의항목 전부, 필수/선택 조건을 적고 신청 내용과 일치.
- 심사 3~5 영업일, 재심사도 같음. 동의항목 해제나 필수→선택 변경은 심사 없이 바로 적용.
- 앞선 단계: 비즈 앱 전환, 신청 자격 확인, 비즈니스 정보 심사.

**네이버 — 네이버 로그인 검수(검수 상태 탭 → 검수 요청)** [CITED: github.com/naver/naver-openapi-guide `ko/login/verify/verify.md`, 네이버 공식 저장소]
- 로그인 적용 형태 자료: 네이버 로그인 버튼이 보이는 화면부터 로그인·회원가입이 끝날 때까지 단계별 캡처를 하나로 묶어 첨부. 버튼만으로 가입되면 버튼 화면과 완료 화면만.
- 제공 정보 활용처 자료: 이용자 식별자 밖의 정보를 고르면 그 정보가 보이는 서비스 화면 캡처(예: 내 정보 화면).
- 서비스 URL: 검수자가 콘텐츠를 볼 수 있는 URL. 볼 수 없으면 서비스 소개 자료나 기획서를 추가로 요청받을 수 있음.
- 테스트: 관리자·테스터 아이디나 등록자 아이디로 실제 로그인.
- 업종별 추가 서류(해당 없으면 「없음」).
- 검수 결과 2~3 영업일, 이메일로 전달. 화면 내용·로고·애플리케이션 이름을 바꾸면 「재검수 요청」 버튼이 켜짐.
- 반려 사유 예: 서비스 고유 비밀번호를 따로 요구, 활용처를 보이지 못하는 제공 정보, 네이버를 연상시키는 로고·이름, 서비스 콘텐츠를 확인할 수 없음.

「낸 것」(D-04 첫 부분)은 앱 기록과 콘솔에서 읽어 종류만 적습니다(D-02 checkpoint).

## Meta (D-07, U9)

| 질문 | 결과 | 출처 | 확신 |
|---|---|---|---|
| 2026-12-06 조사 메모(「email·public_profile은 검수 없이, Advanced Access는 Consumer 앱 기준」)가 지금 사용 사례 앱에 맞는가 | 메모가 근거로 삼은 Access Levels 문서는 스스로 "This document is only applicable to apps created using an App Type."라고 적음. 사용 사례 방식 앱에는 이 문서로 확인도 반박도 할 수 없음 | [CITED: developers.facebook.com/docs/graph-api/overview/access-levels/] | MEDIUM |
| email·public_profile의 검수 | "Apps may ask for the following two permissions from any person without submitting for review by Facebook" | [CITED: developers.facebook.com/docs/facebook-login/overview] | MEDIUM |
| 사용 사례 앱의 권한 상태 | 사용 사례 화면이 권한마다 「Ready for live mode」「Ready for testing」「Verification required – This permission requires a verified Meta Business Account added to the app」 중 하나를 보임. `public_profile`에는 역할 없는 이용자에게 열려면 누르는 "Increase access" 버튼이 있음 | [CITED: developers.facebook.com/docs/development/create-an-app/facebook-login-use-case] | MEDIUM |
| Live 전환에 비즈니스 인증이 필요한가 | "While verification is not required to Go Live, you will not be able to access data you do not own until verification is complete." Live에 필요한 칸: Display Name, Contact Email, Terms of Service URL, App Icon, Category, App Purpose | [CITED: basic-settings] (JS로 그리는 페이지라 원문 HTML 확인은 못 함) | MEDIUM |
| `public_profile`의 「Increase access」에 비즈니스 인증이 필요한가 | 문서로 닫히지 않음 | — | `[ASSUMED]` → D-02 콘솔 읽기에서 권한별 상태 라벨과 보안 센터 문구를 읽어 닫음 |
| 데이터 삭제 | Basic settings: "The User Data Delection [sic] URL links to explicit instructions for your app users on how to delete their data from your app." 삭제 콜백 문서는 삭제 안내 URL과 콜백 가운데 하나를 Basic Settings에 두면 된다고 하고(요약 도구로 읽어 정확한 문장은 미확인), 처리방침에 삭제 요청 방법을 적으라고 함 | [CITED: basic-settings], [CITED: developers.facebook.com/docs/development/create-an-app/app-dashboard/data-deletion-callback] | MEDIUM |

결론: U9는 「공개 문서로는 사용 사례 앱의 비즈니스 인증 필요 여부를 정할 수 없고, 콘솔의 권한별 상태 라벨이 정한다」로 기록하고, D-02에서 읽은 라벨(예: email·public_profile이 「Ready for live mode」인지 「Verification required」인지)로 「지금은 필요 없음 / 켤 때 필요」를 닫습니다(D-07). 사이트의 `/data-deletion/#facebook` 삭제 안내 URL 방식은 문서가 말하는 「삭제 안내 URL」에 해당한다고 봅니다(MEDIUM, 실제 심사 판단은 켤 때 확인).

## Apple 릴레이 답장 시험 (D-08~D-12, SUP-05)

### 무엇을 등록하나 (D-08 2번)

| 사실 | 출처 |
|---|---|
| 경로: Certificates, Identifiers & Profiles → Services → Sign in with Apple for Email Communication → Configure → Email Sources의 (+) | [CITED: Apple Account Help 「Configure private email relay service」, 원문 확인] |
| 도메인·하위 도메인을 쉼표로, 또는 개별 주소를 쉼표로 등록. 조직 계정은 최대 100개 | 같은 문서 |
| "All registered domains must create Sender Policy Framework (SPF) DNS TXT records in order to transit Apple's private mail relay." | 같은 문서 |
| "All outbound emails sent through the Private Email Relay service must be authenticated with the Sender Policy Framework (SPF) and/or DomainKeys Identified Mail (DKIM) protocol." 둘 다 권장 | 같은 문서 |
| SPF: 봉투 발신자(MAIL FROM, Return-Path)의 도메인이 등록돼 있고 SPF를 통과하며 "must match exactly to pass the private relay service SPF check" | 같은 문서, 원문 확인 |
| DKIM: 서명의 `d=` 도메인과 헤더 From 도메인이 "must match exactly" | 같은 문서, 원문 확인 |
| 도메인 등록에 확인 파일이 필요 없음: "You don't need to upload a file on your server to complete the registration process for domains and subdomains." 별도 TXT도 문서에 없음(SPF TXT만) | 같은 문서, 원문 확인 |
| 등록 뒤 표에 "passed an SPF check" 여부가 보임. 표시의 모양(아이콘·글자)은 문서에 없음 | 같은 문서, 원문 확인. 모양은 `[ASSUMED]` → 실행 때 화면 문구 그대로 기록 |
| 등록하지 않은 발신처에서 보내면 반송됨 | 같은 문서 |
| 권한: Account Holder 또는 Admin | 같은 문서 |

**권장:** 도메인 `runningpencil.com`을 등록합니다. 도메인을 등록하면 그 도메인의 주소(지원 주소 포함)가 함께 덮입니다(문서 예: `example.com`을 등록하거나 `john@example.com`을 등록). 성공 기준 5는 「그 도메인과 주소가 발신처로 등록」이라고 적으므로, 기준 문장 그대로 채우려면 지원 주소도 개별로 하나 더 등록합니다(한도 100개 중 2개). 둘 다 등록해도 문서상 충돌은 없습니다 `[ASSUMED]`.

### 이 도메인에서 시험 전에 볼 것 (D-08 1번, 5번)

- 이 세션의 `dig`(2026-12-06, 개수와 있음 여부만 출력) [VERIFIED: live]: `runningpencil.com` TXT에 `v=spf1`로 시작하는 줄이 하나(`include:_spf.google.com`), `google._domainkey.runningpencil.com` TXT에 `v=DKIM1` 레코드가 있음, `_dmarc.runningpencil.com` TXT 없음, MX는 `smtp.google.com` 하나. CONTEXT의 오늘 확인과 같습니다. 기록에는 레코드가 있다는 것만 적고 DKIM 공개키 값은 적지 않습니다(D-10).
- **핵심 위험 — 봉투 발신자 도메인:** Gmail 「다른 주소에서 메일 보내기」(작업 5, 별칭으로 처리)로 지원 주소에서 보낼 때 Return-Path의 도메인이 `runningpencil.com`인지는 문서로 확인하지 못했습니다 `[ASSUMED]`. Return-Path가 운영자 계정의 기본 도메인이면 Apple SPF 검사는 「등록 도메인 = 봉투 도메인」이 아니어서 실패하고, DKIM(`d=runningpencil.com` = From 도메인)만으로 통과해야 합니다(문서는 「SPF and/or DKIM」). 그래서 D-08 5번의 기록은 「pass」 한 단어가 아니라 **Return-Path 도메인, SPF 판정, DKIM 판정과 `d=` 도메인**을 함께 적게 합니다(값 원문·헤더 원문은 적지 않음, 도메인 이름만).
- 시험 전 미리 보기(권장, 묻지 않아도 되는 준비): 작업 6의 8번처럼 지원 주소에서 다른 Gmail로 한 통 보내 원본 보기에서 Return-Path 도메인과 `dkim=pass header.d=` 도메인을 먼저 봅니다. Return-Path가 다른 도메인이면 Apple Email Sources에 그 도메인을 더할지 사용자에게 묻는 대신, 시험을 그대로 돌려 DKIM만으로 통과하는지 봅니다(이 판단은 계획이 checkpoint로 둠).

### 릴레이 주소의 범위 (D-09)

- "They're the same for a user across all apps written by a single development team, and different for the same user across apps written by different development teams." [CITED: developer.apple.com/documentation/signinwithapple/communicating-using-the-private-email-relay-service, 원문 확인]
- Email Sources는 앱이나 Bundle ID가 아니라 계정(팀)의 Services 아래에 있습니다 [CITED: Account Help].
- 그래서 dev·prod 앱이 **같은 개발자 팀**에 있으면 같은 Apple 계정의 릴레이 주소는 두 앱에서 같고, Email Sources 등록도 하나로 덮입니다. 두 앱이 같은 팀인지는 이 세션에서 확인하지 않았습니다 `[ASSUMED]`(D-02 읽기나 앱 기록으로 확인). prod로 시험한다는 D-09 결정은 그대로이고, 시험이 증명하는 범위가 팀 전체라는 점만 기록에 적으면 됩니다.
- 릴레이 주소 하나에 하루 100통 한도(보내고 받는 것 합계) [CITED: 같은 문서]. 시험에는 영향이 없습니다.
- **새 릴레이 도메인:** Apple은 2026-08-24에 새 Sign in with Apple 주소를 `private.icloud.com`으로 발급한다고 알렸습니다. 기존 `privaterelay.appleid.com` 주소는 계속 동작합니다 [CITED: developer.apple.com/news/?id=1ptvdtcm]. 절차서 작업 13의 9번을 고칠 때(D-11) 「가리기 주소」를 도메인 하나로 판정하는 글이 있으면 두 도메인을 함께 적어야 합니다. 사이트 본문은 도메인을 적지 않으므로 고칠 일이 없습니다 [VERIFIED: `data-deletion/index.html`은 D-11에 따라 고치지 않음].

### DMARC (D-12)

Apple 문서는 SPF·DKIM만 요구하고 DMARC를 요구하지 않습니다 [CITED: Account Help]. D-12(지금 넣지 않음)와 맞습니다. `USER-TASKS.md` 작업 6 레코드 표의 `_dmarc` 줄(지금 「이번 단계에 필요한지는 확인하지 않았습니다」) [VERIFIED: `.planning/baseline/USER-TASKS.md:217`]을 D-12 결정 문장으로 바꿉니다.

## D-21 항목

| 항목 | 사실 | 출처 |
|---|---|---|
| Google Play 판매자 상태 선언(Trader status declaration) | 모든 활성 개발자 계정이 trader/non-trader를 선언. 기존 계정 기한 2027-02-01, 새 계정은 만들 때. 계정 단위: Manage account > Account details > About you. trader이면 앱마다: Monitor and improve > Policy and programs > App content. 2027-03-01부터 연락처(전 세계)와 trader 이름(EEA·UK의 「Offered by」)이 이용자에게 보임. EEA·UK에 배포하지 않으면 non-trader 선언 가능. 기한을 놓치면 업데이트 차단·삭제가 될 수 있음 | [CITED: support.google.com/googleplay/android-developer/answer/17594752] |
| 체크리스트에 적는 꼴 | 선언은 사용자가 콘솔에서 하고, 체크리스트에는 기한·메뉴 경로·「선언함/안 함」 칸만 둡니다. 공개될 연락처가 사이트 푸터 값(`_data/company.yml` 키)과 같은지 대조 칸을 둡니다 | CONTEXT D-21 |
| App Store Connect 약관 동의 대기 | 메뉴 이름은 이번에 확인하지 않음 | `[ASSUMED]` → D-02 읽기 |
| App Store 판매자 이름 = Apple 법인명, Play 개발자 이름 대조 | `legal_name_en`·`store_developer_name`(키로만) | 09-CONTEXT D-03 [VERIFIED: 파일 읽음] |
| 콘솔 도메인 소유 확인 파일 | Google(Search Console, 끝남)·Apple Email Sources(파일 불필요)는 HTML 확인 파일이 필요 없음. 다른 콘솔이 요구하면 DNS TXT·메타 태그 먼저, HTML 파일이면 09-REVIEW IN-02대로 `scripts/check-site.sh` 15번 앞 예외 목록 | [CITED: Apple Account Help], [VERIFIED: `09-REVIEW-DISPOSITION.md:47`] |

## 라이브 확인 스크립트 설계 (D-15, D-16, SUBMIT-03, SITE-04)

### 이 세션에서 확인한 라이브 동작 [VERIFIED: live, 2026-12-06]

| 요청 | 결과 |
|---|---|
| URL 대장 라이브 행 10개(`/`, `/privacy-policy/`, 보관본 4개, `/terms/`, `/data-deletion/`, `/support/`, `/location-terms/`)에 `?cb=` 붙여 GET (뼈대 `check-live.sh` 실행으로 10개 모두, 따로 `curl`로 7개) | 모두 200, `redirect_url` 빈 값, 고정 6경로 제목 일치 |
| `/privacy-policy`(끝 슬래시 없음) | 301 → `/privacy-policy/` |
| `http://runningpencil.com/`, `https://www.runningpencil.com/` | 301 → `https://runningpencil.com/` |
| `/CLAUDE.md`, `/README.md`, `/Gemfile`, `/_config.yml`, `/_data/company.yml`, `/.planning/ROADMAP.md`, `/scripts/check-site.sh`, `/en/` | 404 |
| `gh api 'repos/{owner}/{repo}/pages'` | `build_type` `legacy`, source `main` `/`, `https_enforced` true, `cname` `runningpencil.com` |
| `gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit'` | `built` + 원격 main과 같은 40자 커밋 |
| 세 페이지와 다른 페이지 front matter의 `permalink`, `_config.yml`의 `permalink` | 없음(경로는 디렉터리 `index.html`로 정해짐) |

### 권장 구조

- **이름:** `scripts/check-live.sh` (D-15 예시 그대로, 실행 비트, `#!/usr/bin/env bash`, macOS bash 3.2 호환: 연관 배열·`mapfile` 금지 — `check-site.sh` 머리 주석과 같은 규칙) [VERIFIED: `scripts/check-site.sh:20`].
- **인자:** `scripts/check-live.sh [커밋]`. 커밋을 주지 않으면 `git ls-remote origin refs/heads/main`의 커밋을 씁니다. 새 푸시 없이 지금 바로 돌릴 수 있어 성공 기준 3의 기록을 지금 만들 수 있습니다(지금 빌드된 커밋 = 원격 main).
- **대상 목록:** 고정 목록이 아니라 URL 대장 `.planning/baseline/URLS.md` 표에서 「현재 상태」 열이 `라이브`로 시작하는 행의 URL을 그대로 읽습니다(예약 행 `/en/…`은 「예약」이라 자동으로 빠짐). 보관본이 늘 때 대장만 고치면 스크립트가 따라갑니다. 대장 문자열(끝 슬래시 포함)을 그대로 요청합니다 — 슬래시 없는 경로는 301이라 실패로 잡힙니다.
- **대장 드리프트 점검(권장):** 확인하는 커밋의 추적 파일 가운데 `*/index.html`과 루트 `index.html`이 모두 대장 라이브 행에 있고, 대장 라이브 행이 모두 그 커밋에 파일로 있는지 봅니다(`git ls-tree -r --name-only <커밋>`). 페이지를 더하고 대장을 고치지 않으면 잡힙니다.
- **제목 기대값:** 새로 두지 않고 `scripts/check-site.sh`의 `EXPECTED_TITLES` 블록을 awk로 읽습니다(한 곳 원칙: `.planning/codebase/TESTING.md:15` 「기대 제목과 금지 경로는 `scripts/check-site.sh` 맨 위 한 곳」) [VERIFIED: `scripts/check-site.sh:26-31`]. 고정 여섯 경로만 제목을 봅니다(보관본은 200과 리디렉션 없음만).
- **리디렉션:** `curl -sS -o <파일> -w '%{http_code} %{redirect_url}' "<URL>?cb=<값>"`에 `-L`을 주지 않습니다. 기대는 `200 `(뒤 빈 값). 캐시를 피하려고 `?cb=`(커밋이나 시각)를 붙입니다(09 `livemode`와 같음) [VERIFIED: `09-verify.sh:580`].
- **404 대상:** `check-site.sh`의 `FORBIDDEN` 목록 [VERIFIED: `scripts/check-site.sh:33`]에서 이끌어 냅니다. 항목이 파일이면 그대로, 디렉터리이면 `git ls-files -- <항목> | head -n 1`의 첫 추적 파일을 요청합니다(`vendor`·`prepare`처럼 추적 파일이 없으면 건너뜀). `_data/company.yml`도 더합니다(밑줄 폴더는 `FORBIDDEN`에 없음). 기대는 `404`.
- **호스팅 대기 분리(D-16):** Pages 빌드 대기를 함수 하나(`wait_pages_build <커밋>`)로 두고, 머리 주석에 「호스팅을 옮기면 이 함수만 바꾼다」고 적습니다. 루프는 `gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit'`이 `built <커밋>`이면 끝, `errored`이면 실패, 시간(권장 600초, 30초 간격 — GitHub Pages 게시까지 최대 10분, CONTEXT D-14 조사 메모)을 넘기면 종료 코드 3. 빌드가 끝난 뒤에도 CDN 캐시가 남을 수 있으니 페이지 요청이 실패하면 같은 시간 안에서 다시 봅니다(09 `livemode`의 구조) [VERIFIED: `09-verify.sh:586-608`].
- **바이트 대조(선택):** 09 `livemode`는 그 커밋의 production 빌드와 라이브를 바이트까지 비교했습니다. 이 스크립트는 기본으로 하지 않고(빌드 도구 의존을 피함), 필요하면 `--strict`로 둘 수 있습니다. 「출력이 그대로인 푸시」(D-14)의 확인은 푸시 전 빌드 비교(아래 10-verify `same` 모드)로 합니다.
- **출력 꼴:** `scripts/` 형제인 `check-site.sh`와 맞춰 `check-live: 실패 — …`(stderr)·`check-live: 통과 (커밋 앞 12자, N개 URL, …)`로 씁니다 [VERIFIED: `scripts/check-site.sh:35, 437`]. CONTEXT가 적은 `RESULT pass/fail`은 단계 검증 스크립트(`09-verify.sh`)의 꼴입니다 [VERIFIED: `09-verify.sh:652-653`]; 단계 스크립트 `10-verify.sh`는 그 꼴을 씁니다. 종료 코드는 0 통과, 1 점검 실패, 2 도구 오류, 3 시간 초과.
- **pre-push와 분리:** `.githooks/pre-push`는 고치지 않습니다(D-15). `scripts/`는 이미 `_config.yml` `exclude`에 있습니다.
- **값을 찍지 않음:** 출력에 페이지 본문을 찍지 않습니다(제목과 상태 코드만). `_data/company.yml` 값은 읽지 않습니다.

### 마일스톤 시작 대비 경로 대조 (성공 기준 3 뒷문장)

- **마일스톤 시작 커밋:** `3530c42` — `git log`의 첫 GSD 커밋 「docs: 프로젝트 초기화」(2026-11-14). 그 앞 커밋 `c4cb26d`가 마일스톤 전 마지막 사이트 변경이고, 두 커밋의 `.planning` 밖 차이는 `_config.yml` 한 줄뿐입니다 [VERIFIED: `git diff --stat c4cb26d 3530c42`]. 마일스톤 시작 커밋을 적어 둔 문서는 찾지 못했으므로(STATE·ROADMAP·PROJECT grep), 계획이 이 커밋을 근거와 함께 기록에 적습니다.
- **이 세션의 확인** [VERIFIED: git]: `3530c42`에 `privacy-policy/index.html`, `terms/index.html`, `data-deletion/index.html`이 있고, `c4cb26d` 빌드 전 원본의 `<title>`이 「개인정보처리방침 - 러닝펜슬」「서비스 이용약관 - 러닝펜슬」「데이터 삭제 안내 - 러닝펜슬」로 지금 `EXPECTED_TITLES`와 같습니다. `git log --diff-filter=DR 3530c42..HEAD -- <세 파일>`은 0건입니다. `CNAME`은 그때도 `runningpencil.com`.
- 이 대조는 마일스톤에 묶인 일이라 재사용 스크립트(`check-live.sh`)가 아니라 단계 검증 스크립트(`10-verify.sh`)의 모드로 두고, 결과를 `10-EVIDENCE.md`에 남기는 것을 권장합니다(D-16: 호스팅 이전 뒤 재실행은 `check-live.sh`만).

## D-17 데이터 목록 편집 대상

앱 저장소를 읽기 전용으로 읽었습니다(`git show <커밋>:<경로>`). 앱 HEAD는 `719fc111`이고 `699fb87c..719fc111`에서 `functions/`는 바뀌지 않았습니다 [VERIFIED: `git diff --stat 699fb87c 719fc111 -- functions/` 빈 출력]. 그래서 함수 사실은 `699fb87c`로 읽어도 HEAD와 같습니다. 다만 `docs/kit-fork.md`는 그 사이에 바뀌었습니다.

### 바뀐 사실 (결과만)

- 탈퇴 정리 트리거 `cleanupUserData`(Auth 계정 삭제 이벤트로 도는 함수)가 공유 정리 함수를 부른 뒤 `deleteIdentityIndexAndUserDoc`을 불러 `identity_index` 중 `firebaseUid == uid`인 문서 전부와 `users/{uid}` 문서를 지웁니다. 이 단계가 실패하면 throw 없이 `cleanup_user_data_failed` 로그(step 이름 `identity_index_and_user_doc`)를 남기고, 마지막 로그에 지운 `identity_index` 수가 실립니다 [VERIFIED: 앱 `699fb87c`의 `functions/src/running_pencil/cleanup_user_data.ts:34-41, 84-86, 191-201, 213, 227`].
- `deleteIdentityIndexAndUserDoc` 본문: `functions/src/running_pencil/operator/account_deletion_steps.ts:130-172`(주석 130-144, 함수 145-172) [VERIFIED: 앱 `699fb87c`].
- 공유 정리 함수(`deleteRunningPencilUserData`)의 동작은 그대로이고 머리 주석만 바뀌었습니다 [VERIFIED: `1bfa4795..699fb87c` diff].

### 고칠 행 (DATA-INVENTORY.md, 이 세션의 줄 번호)

| 줄 | 행 | 지금 삭제 방식 칸(요약) | 더할 것 |
|---|---|---|---|
| 286~291 | `users/{uid}.termsAccepted`·`signUpProviderId`·`customPhotoUrl`·`linkedProviders[]`·`providerLinkedAt`·`email`/`emailVerified` | 「탈퇴 시 `deleteUserAccount`가 `users/{uid}` 문서를 삭제」 | 두 번째 삭제 주체: Auth 계정 삭제 때 도는 탈퇴 정리 트리거 `cleanupUserData`도 `users/{uid}` 문서를 지움. 근거 칸에 새 인용 |
| 292 | `users/{uid}.recordsDeletedAt` | 「탈퇴와 운영자 도구 `account` 범위가 `users/{uid}` 문서와 함께 지움」 | 탈퇴 정리 트리거도 같음(선택. `users/{uid}` 문서와 함께 지워지므로 같은 문장) |
| 293 | `identity_index/{provider}:{providerUserId}` | 「탈퇴 시 `deleteUserAccount`가 `firebaseUid`가 같은 문서를 모두 삭제」 | 탈퇴 정리 트리거도 같은 문서를 모두 지움 |
| 354 | 구간 C 아래 불릿 「탈퇴 정리(`deleteRunningPencilUserData`)는 기록, 뱃지, 공개하지 않은 코스, 확인자료를 지우고…」 | — | 트리거가 공유 함수 뒤에 `identity_index`와 `users/{uid}`도 지움. 인용 줄 번호 갱신 |
| 412 | 구간 G `identity_index` 중 `firebaseUid == uid` | 「삭제」 / `delete_user_account.ts:325-346` | 근거에 트리거 인용 추가 |
| 413 | 구간 G `users/{uid}` 문서 | 「삭제」 / `delete_user_account.ts:325-346` | 같음 |
| 419 | 구간 G `users/{uid}.recordsDeletedAt` | 「삭제 (`users/{uid}` 문서와 함께)」 | 필요하면 근거 추가 |

새 인용으로 권장하는 줄(앱 `699fb87c`): `functions/src/running_pencil/cleanup_user_data.ts:84-86`(호출), `functions/src/running_pencil/cleanup_user_data.ts:191-201`(실패 로그), `functions/src/running_pencil/operator/account_deletion_steps.ts:145-172`(지우는 범위). 근거 경로 두 파일은 이미 「근거로 삼은 경로」에 있습니다 [VERIFIED: `DATA-INVENTORY.md:106, 163`].

### 줄 번호 이동표 (`1bfa4795` → `699fb87c`, 이 세션에서 범위별 내용 대조로 확인)

| 파일 | 지금 인용 | 새 줄 | 비고 |
|---|---|---|---|
| `cleanup_user_data.ts` | `31-32` | `32-33` | 같은 글 |
| `cleanup_user_data.ts` | `58-68` | `72-83` | 72-76 같은 글, 77에 한 줄 더해짐. 트리거의 새 단계까지 덮으려면 `72-86` |
| `cleanup_user_data.ts` | `63-68` | `78-83` | 79번 줄이 `db: getFirestore(),`에서 `db,`로 바뀜(뜻 같음) |
| `cleanup_user_data.ts` | `67` | `82` | 같은 글 |
| `cleanup_user_data.ts` | `70-171` | `88-189` | 같은 글. 새 실패 로그까지 덮으려면 `88-201` |
| `cleanup_user_data.ts` | `103-110` | `121-128` | 같은 글 |
| `user_data_cleanup.ts` | `10-24` | `10-28` | 내용이 바뀜(옛 23-24 → 새 23-28 머리 주석). 남는 것 목록의 뜻은 같음 |
| `user_data_cleanup.ts` | `195-290`, `203-212`, `221-231`, `236-243`, `265-273` | `+4` (`199-294`, `207-216`, `225-235`, `240-247`, `269-277`) | 같은 글 |
| `account_deletion_steps.ts` | `85-92`, `115-125` | `+2` (`87-94`, `117-127`) | 같은 글 |

이 표의 인용이 있는 줄: 329~333, 354, 368, 400, 415~418, 420~421, 428 [VERIFIED: `grep -n` 결과].

### 기준 커밋 처리 (열린 질문, 아래 Open Questions 1)

데이터 목록 머리는 「이 목록의 행 번호는 모두 기준 앱 커밋 `1bfa4795` 기준」이라고 적습니다 [VERIFIED: `DATA-INVENTORY.md:6, 20`]. `1bfa4795..699fb87c` 사이 앱 커밋은 83개이고, 「근거로 삼은 경로」 가운데 바뀐 파일은 여덟입니다: 위 세 함수 파일, `docs/guide.md`(인용 3곳), `docs/kit-fork.md`(인용 3곳), `docs/operator-delete-tool.md`(한 줄 바뀜, 줄 수 같음), `pubspec.yaml`, `pubspec.lock` [VERIFIED: `git diff --name-only` 대조]. 두 길이 있습니다.

- **좁은 갱신(권장, 묻지 않아도 되는 범위로 보임):** 머리의 기준 커밋은 `1bfa4795` 그대로 두고, 변경 기록 문단 하나(「탈퇴 정리 트리거 반영 (Phase 10 D-17, 날짜)」)에 「세 함수 파일의 인용은 앱 `699fb87c` 기준」이라고 적은 뒤 위 이동표대로 세 파일의 인용만 고칩니다. 08.1 이전 「처리방침 첫 개정 반영」 문단이 같은 꼴을 썼습니다 [VERIFIED: `DATA-INVENTORY.md:49`]. CONTEXT D-17 「`cleanup_user_data.ts` 인용 줄 번호를 고칩니다」와 맞습니다.
- **전체 재기준:** 머리를 `699fb87c`(또는 앱 HEAD)로 올리고 여덟 파일의 인용을 모두 다시 맞춥니다. 재확인 규칙 3번은 「앱이 알린 확정 커밋」으로 올리라고 하는데, `699fb87c`가 앱이 알린 확정 커밋인지는 이 세션에서 확인하지 않았고, CONTEXT Deferred는 앱 Phase 10의 새 확정 커밋이 곧 올 수 있다고 적습니다.

공개 문서에는 결과만 적고, 앱 쪽 작업 이름·내부 번호·변경 이유는 옮기지 않습니다(D-17).

## `CLAUDE.md`와 Ground Rules 편집 위치 (D-14, D-15, D-22)

### ROADMAP Notes 네 가지의 현재 자리 [VERIFIED: 두 `CLAUDE.md`와 원본 맵 grep·읽기]

| Notes 항목 | 이미 있는 곳 | 판단 |
|---|---|---|
| 공통 블록 방식 | 루트 `CLAUDE.md` 「Pages」 절의 include 네 개 설명과 「법적 페이지 4종은 `_layouts/legal.html`」 문단, `.claude/CLAUDE.md` 생성 구간(Conventions 「Module Design」, Architecture 「Anti-Patterns」) | 있음, 그대로 |
| `{% raw %}` 규칙 | 루트 「raw 규칙」 불릿, 원본 맵 `CONVENTIONS.md:205`, `ARCHITECTURE.md:146` | 있음, 그대로 |
| 로컬 미리보기 | 루트 「## Local preview」, `STACK.md` Runtime(생성 구간) | 있음, 그대로 |
| 운영 규칙 | 방침 구간 「작업 규칙」(main 푸시 = 배포, 다섯 URL 확인, 로컬 빌드 등), 루트 「## Deploy」(pre-push 15가지) | 부분. **빠진 것: 심사 중 푸시 규칙(D-14), 배포 뒤 라이브 확인 스크립트(D-15)** |

### 넣을 곳

1. **두 `CLAUDE.md`의 방침 구간 「작업 규칙」** — 같은 커밋에서 같은 글로. 지금 두 사본의 방침 구간은 글자까지 같습니다 [VERIFIED: diff 빈 출력]. 「작업 규칙」 끝 문장 「마지막 규칙(데이터 목록)과 그 앞 두 규칙(법적 문서 개정·이전 버전 보관, 법적 문서 앵커)을 뺀 나머지 규칙의 원본은 ROADMAP Ground Rules」은 규칙을 **위치로** 가리키므로, 새 두 불릿은 끝 세 불릿보다 앞에 넣어야 이 문장이 참으로 남습니다. 권장 자리: 두 번째 불릿(다섯 URL 확인) 바로 뒤에 D-15 불릿(「배포한 뒤 `scripts/check-live.sh`로 …」), 그 뒤에 D-14 불릿(심사 중 출력 변경 푸시 멈춤, 출력이 그대로인 푸시는 빌드 출력 동일 확인 뒤 허용, 반려 대응은 묶어서 한 번에 올리고 바로 라이브 확인, 「지금 열린 심사」 칸은 체크리스트에). 또는 두 번째 불릿의 「배포할 때마다 … 확인합니다」 문장에 스크립트 이름을 붙이고 D-14만 새 불릿으로.
2. **ROADMAP Ground Rules** — 위 규칙의 원본이므로 같은 뜻의 줄을 더합니다(D-14). 지금 Ground Rules 두 번째 불릿 「배포할 때마다 다섯 URL이 200과 같은 문서 제목을 돌려주는지 확인합니다. … 마일스톤 전체 URL 확인은 Phase 10에서 합니다」 [VERIFIED: `.planning/ROADMAP.md:12`]는 스크립트 이름으로 바로잡을 수 있습니다.
3. **루트 `CLAUDE.md` 「## Deploy」** — 부르는 법 한두 줄(「푸시한 뒤 `scripts/check-live.sh`를 돌린다. 빌드 대기 최대 10분」). 루트 `CLAUDE.md`는 생성 구간이 없는 수동 문서입니다.
4. **생성 구간 원본** (직접 고치지 않고 원본을 고친 뒤 `node ~/.claude/gsd-core/bin/gsd-tools.cjs generate-claude-md`) [VERIFIED: 도구 파일 있음, `.claude/CLAUDE.md:33-108, 110-312, 314-474`의 마커]:
   - `.planning/codebase/STACK.md` Configuration의 `scripts/check-site.sh` 줄 다음에 `scripts/check-live.sh` 줄 (`:73-74` 근처).
   - `.planning/codebase/ARCHITECTURE.md` System Overview 「푸시 전 점검」 불릿(`:15`) 옆에 「배포 뒤 라이브 확인」 불릿, Component Responsibilities 표(`:46`)에 행 하나.
   - `.planning/codebase/CONVENTIONS.md` Commit Messages의 「`main` 푸시가 곧 배포이므로 …」(`:235`) 뒤에 한 줄.
   - 생성 구간에 들어가지 않지만 같은 원본 맵: `STRUCTURE.md:40-41`의 `scripts/` 트리, `TESTING.md:12-23`의 점검 명령.
   - `.planning/PROJECT.md`의 Validated 줄은 단계 전환 때 고칩니다.
5. **이름 표·결정 목록:** D-06 결과로 `NAMES.md` 「표시명 규칙」 첫 불릿과 09-CONTEXT D-01 바로잡기, `DECISIONS.md` U9·U13의 상태(한눈에 보기 표 `:24, :27`)와 결정 줄.

## Standard Stack

이 단계는 새 라이브러리를 들이지 않습니다. 쓰는 도구는 이미 있는 것뿐입니다.

| 도구 | 버전(이 기기) | 용도 |
|---|---|---|
| bash | 3.2.57 (macOS `/bin/bash`) | 스크립트는 3.2 호환으로 씀 |
| curl | 시스템 `/usr/bin/curl` | 라이브 요청 |
| gh | Homebrew, 로그인됨 | Pages 빌드 상태 |
| dig | 시스템 `/usr/bin/dig` | SPF·DKIM·DMARC·MX 확인 |
| git | — | 원격 main, 추적 파일, 마일스톤 대조 |
| Jekyll 3.10.0 (`bundle exec`) | Gemfile 고정 | `check-site.sh`와 10-verify의 빌드 비교 |

**Installation:** 없음.

## Package Legitimacy Audit

이 단계는 외부 패키지를 설치하지 않습니다. 감사 대상이 없습니다.

**Packages removed due to [SLOP] verdict:** none
**Packages flagged as suspicious [SUS]:** none

## Architecture Patterns

### System Architecture Diagram

```
 [푸시 승인(SHA)] ──> git push main ──> (pre-push: check-site.sh, 빌드 출력 점검)
                                              │
                                              v
                                   GitHub Pages legacy 빌드
                                              │  gh api pages/builds/latest
                                              v      == "built <SHA>" ? ──아니오(≤600s)──> 다시 대기 / errored → 실패
 scripts/check-live.sh [SHA] ──────────────> 예
        │ 읽기: URLS.md 라이브 행, check-site.sh EXPECTED_TITLES·FORBIDDEN
        v
   각 라이브 URL ?cb= GET (no -L) ──> 200 & redirect 없음? ──> 고정 6경로는 <title> 대조
   내부 파일 URL GET ───────────────> 404?
        │
        v
   check-live: 통과/실패 (종료 0/1/2/3) ──> 10-EVIDENCE 기록 (10-verify.sh가 마일스톤 대조와 함께)

 콘솔 대조 (D-02, 사람 확인)
   앱 기록(kit-fork) ─출발점─> Claude in Chrome 읽기 전용 ─> 사용자 확인(하나씩)
        └─> 대조표: 지금 값 | 사이트 정본(URLS·NAMES·company.yml 키) | 같음/다름 ─> 다름이면 고칠 쪽(D-03)

 Apple 릴레이 (D-08)
   dig(SPF·DKIM) ─> 사용자: Email Sources 등록 ─> prod 앱 「이메일 가리기」 가입 ─> 지원 주소에서 답장
        ─> 받은편지함 도착·반송 없음·헤더 판정(Return-Path 도메인, SPF, DKIM d=) ─> 앱 탈퇴로 정리
```

### Recommended Project Structure (이 단계가 더하거나 고치는 파일)

```
scripts/
├── check-site.sh        # 그대로 (기대 제목·금지 경로의 정본)
└── check-live.sh        # 새로: 배포 뒤 라이브 확인
.planning/baseline/
├── <체크리스트>.md       # 새로 (이름은 계획이 정함): 콘솔 8곳 대조표·남은 제출·켤 때 할 일·소개 자료 목록·설명 문구 초안
├── DATA-INVENTORY.md    # D-17
├── USER-TASKS.md        # 작업 6 `_dmarc`(D-12), 작업 13 9번(D-11)·한 줄(D-18)
├── DECISIONS.md         # U9·U13
└── NAMES.md             # D-06 결과(표시명 규칙)
.planning/phases/10-submission-readiness/
├── 10-verify.sh         # 단계 검증 (모드 아래)
└── 10-EVIDENCE.md       # 커밋 해시·실행 결과 기록
CLAUDE.md, .claude/CLAUDE.md, .planning/ROADMAP.md, .planning/codebase/*.md
prepare/                 # 비공개 보조(git 제외): 콘솔 식별자·캡처가 필요하면
```

### Anti-Patterns to Avoid

- **대장과 따로 노는 고정 URL 목록:** 보관본이 늘 때마다 두 곳을 고쳐야 합니다. 대장을 읽습니다.
- **`curl -L`로 200 확인:** 리디렉션을 따라가 200이 되므로 「리디렉션 금지」 규칙을 못 잡습니다.
- **콘솔 값을 체크리스트에 글자로 적기:** 식별자·계정 이메일은 공개 저장소에 남습니다(D-13, one-way).
- **릴레이 시험 결과를 「pass」 한 단어로 기록:** Apple 검사는 도메인 정확 일치라 Return-Path·`d=` 도메인을 함께 적어야 다음에 원인을 압니다.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| 기대 제목·금지 경로 목록 | 새 스크립트 안의 사본 | `check-site.sh`의 `EXPECTED_TITLES`·`FORBIDDEN`을 awk로 읽기 | 한 곳 원칙, 드리프트 방지 |
| 라이브 대상 목록 | 하드코딩 | URL 대장 라이브 행 | 대장이 정본(BASE-02) |
| Pages 빌드 완료 판정 | 시간만 기다리기(`sleep 600`) | `gh api …/pages/builds/latest` 상태·커밋 | 커밋 단위로 정확, 09에서 검증됨 |
| 메일 인증 판정 | 헤더를 사람이 눈으로만 | 받은 메일 「원본 보기」의 `Authentication-Results` 줄에서 `spf=`, `dkim=`, `header.d=`, Return-Path 도메인 | Apple 기준이 도메인 정확 일치 |

## Common Pitfalls

### Pitfall 1: Gmail 「다른 주소에서 보내기」의 봉투 발신자가 다른 도메인
**What goes wrong:** Apple SPF 검사가 실패하고, DKIM까지 맞지 않으면 반송됩니다.
**Why:** Apple은 봉투 발신자 도메인 = 등록 도메인, DKIM `d=` = From 도메인을 정확히 봅니다 [CITED: Apple Account Help]. Workspace가 별칭 도메인 발신의 Return-Path를 무엇으로 두는지는 확인하지 못했습니다 `[ASSUMED]`.
**How to avoid:** 시험 전에 지원 주소에서 Gmail로 한 통 보내 Return-Path와 `dkim=pass header.d=`를 봅니다. 기록에 도메인을 적습니다.

### Pitfall 2: 끝 슬래시 없는 URL
**What goes wrong:** 콘솔에 `…/privacy-policy`를 넣으면 301이 됩니다 [VERIFIED: live]. Google 홈페이지 URL은 "static and cannot redirect" (SITE-LANGUAGE-REQUIREMENTS 인용).
**How to avoid:** 대조표는 대장 문자열을 글자 그대로 비교합니다(끝 슬래시 포함).

### Pitfall 3: 심사 중 출력이 바뀌는 푸시
**What goes wrong:** 심사자가 보는 사이트가 중간에 바뀌거나 깨집니다(PITFALLS 「커밋 = 배포」).
**How to avoid:** D-14 규칙. 출력이 그대로인 푸시는 두 커밋의 production 빌드를 바이트 비교한 뒤 허용합니다(10-verify `same` 모드).

### Pitfall 4: 공개 저장소 유출
**What goes wrong:** 체크리스트·EVIDENCE·커밋 메시지에 콘솔 식별자·계정·릴레이 주소·사업자 값이 들어갑니다.
**How to avoid:** D-13. 푸시 전 공개될 추가 줄과 커밋 메시지 전부에 `grep -i -F -f prepare/publish-deny.txt`가 0건이고, `_data/company.yml` 값 누출 점검(09-verify의 `leaks`처럼)을 돌립니다. 값 점검은 09-verify처럼 파일마다 「추가된 줄 − 지워진 줄」 순증으로 셉니다. CONTEXT에서 글자 그대로 옮긴 줄이 걸리면, 이미 공개된 글인지 확인한 뒤 계획이 예외로 다룹니다.

### Pitfall 5: D-17 기준 커밋 혼동
**What goes wrong:** 머리는 `1bfa4795`인데 일부 줄 번호가 `699fb87c` 기준이 되어 다음 재기준 때 잘못 옮깁니다.
**How to avoid:** 변경 기록 문단에 어느 파일이 어느 커밋 기준인지 적습니다(Open Questions 1).

### Pitfall 6: Google User Support Email에 지원 주소를 넣으려다 막힘
**What goes wrong:** 드롭다운에는 로그인한 계정의 이메일이나 그 계정이 관리하는 Google 그룹만 나옵니다. Gmail이 아닌 주소를 쓰려면 그 Workspace 계정으로 콘솔에 로그인하거나, 그 주소를 Google 계정으로 등록해야 한다고 문서가 적습니다 [CITED: 15549049, 원문 확인]. 사용자 별칭(지원 주소)은 따로 로그인할 계정이 아니라 나오지 않을 수 있습니다 `[ASSUMED]`.
**How to avoid:** 대조표에서 이 칸은 「공개, 종류: 운영자 계정 또는 그룹」으로 적고, 지원 주소와 다르면 「다름 — 콘솔 제약」으로 기록합니다(고칠 일로 만들지 않음).

## Code Examples

### `scripts/check-live.sh` 뼈대 (bash 3.2, 계획이 다듬음)

```bash
#!/usr/bin/env bash
# 배포 뒤 라이브 확인. URL 대장의 라이브 행이 200이고 리디렉션이 없는지, 고정 여섯 경로의 <title>이 기대와 같은지,
# 사이트에 올리지 않는 파일이 404인지 본다. 호스팅에 따른 부분은 wait_pages_build 하나다(호스팅을 옮기면 이것만 바꾼다).
# 사용법: scripts/check-live.sh [커밋]   커밋이 없으면 원격 main. 종료 코드 0 통과, 1 실패, 2 도구 오류, 3 시간 초과
set -u
SITE='https://runningpencil.com'
WAIT_MAX=600; WAIT_STEP=30
fail() { printf 'check-live: 실패 — %s\n' "$*" >&2; exit 1; }
tool() { printf 'check-live: 도구 오류 — %s\n' "$*" >&2; exit 2; }
errors=0; problem() { printf 'check-live: %s\n' "$*" >&2; errors=$((errors + 1)); }
TOP=$(git rev-parse --show-toplevel 2> /dev/null) || tool '저장소 안에서 실행하세요.'
cd "${TOP}" || tool 'cd'
if [ $# -ge 1 ]; then SHA=$(git rev-parse --verify --quiet "${1}^{commit}") || tool "커밋을 찾을 수 없습니다: ${1}"
else SHA=$(git ls-remote origin refs/heads/main) || tool 'ls-remote'; SHA=${SHA%%[[:space:]]*}; fi
[ "${#SHA}" -eq 40 ] || tool '커밋 해시가 40자가 아닙니다.'
W=$(mktemp -d "${TMPDIR:-/tmp}/rp-live.XXXXXX") || tool mktemp; trap 'rm -rf "${W:?}"' EXIT

# 호스팅에 따른 부분: GitHub Pages 빌드가 그 커밋으로 끝날 때까지 기다린다
wait_pages_build() {
    start=${SECONDS}
    while :; do
        got=$(gh api 'repos/{owner}/{repo}/pages/builds/latest' --jq '.status + " " + .commit' 2> /dev/null) || got='gh api 실패'
        case "${got}" in
            "built ${1}") return 0 ;;
            errored*) fail "Pages 빌드가 errored입니다: ${got}" ;;
        esac
        if [ $((SECONDS - start + WAIT_STEP)) -gt "${WAIT_MAX}" ]; then
            printf 'check-live: 시간 초과 — %s\n' "${got}" >&2; exit 3
        fi
        sleep "${WAIT_STEP}"
    done
}

# URL 대장의 라이브 행 (「현재 상태」 열이 「라이브」로 시작)
awk -F'|' 'index($2, "`https://runningpencil.com/") {
    u = $2; s = $4; gsub(/^[ `]+|[ `]+$/, "", u); gsub(/^ +| +$/, "", s)
    if (index(s, "라이브") == 1) print u }' .planning/baseline/URLS.md > "${W}/urls" || tool 'URL 대장 읽기'
[ -s "${W}/urls" ] || tool 'URL 대장에서 라이브 행을 찾지 못했습니다.'
# 기대 제목: check-site.sh의 EXPECTED_TITLES 블록 (경로|제목)
awk -v q="'" 'index($0, "EXPECTED_TITLES=" q) == 1 { f = 1; $0 = substr($0, length("EXPECTED_TITLES=" q) + 1) }
    f { if (substr($0, length($0)) == q) { print substr($0, 1, length($0) - 1); exit } print }' \
    scripts/check-site.sh > "${W}/titles" || tool 'EXPECTED_TITLES 읽기'

wait_pages_build "${SHA}"
while IFS= read -r url; do
    r=$(curl -sS -o "${W}/page" -w '%{http_code} %{redirect_url}' "${url}?cb=${SHA}") || { problem "${url}: curl 실패"; continue; }
    [ "${r}" = '200 ' ] || { problem "${url}: ${r}"; continue; }
    path=${url#"${SITE}/"}; want=$(awk -F'|' -v p="${path}index.html" '$1 == p { print $2 }' "${W}/titles")
    [ -z "${want}" ] && continue
    got=$(sed -n 's:.*<title>\(.*\)</title>.*:\1:p' "${W}/page" | head -n 1)
    [ "${got}" = "${want}" ] || problem "${url}: 제목이 다릅니다"
done < "${W}/urls"
# 내부 파일 404 (FORBIDDEN 항목마다 첫 추적 파일, 그리고 _data/company.yml) — 계획이 FORBIDDEN 읽기를 더함
[ "${errors}" -eq 0 ] || fail "${errors}건 (커밋 ${SHA:0:12})"
printf 'check-live: 통과 (커밋 %s, %s개 URL)\n' "${SHA:0:12}" "$(wc -l < "${W}/urls" | tr -d ' ')"
```

주의: 루트 URL은 `path`가 빈 값이라 `index.html`과 대조됩니다(EXPECTED_TITLES 첫 줄). 위 뼈대는 `bash -n`을 통과했고, 대장 읽기 awk(라이브 행 10개)·`EXPECTED_TITLES` 읽기 awk(6줄)·제목 sed(라이브 `/terms/`)는 이 세션에서 macOS 기본 도구로 실제 파일과 라이브에 돌려 확인했습니다 [VERIFIED: 실행]. 404 점검과 대장 드리프트 점검은 계획이 더합니다.

### 메일 헤더에서 볼 것 (D-08 5번, 값은 기록하지 않음)

```
Return-Path: <…@도메인>                       → 도메인만 기록
Authentication-Results: …; spf=pass … smtp.mailfrom=도메인; dkim=pass header.d=도메인 …
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Sign in with Apple 릴레이 주소는 `@privaterelay.appleid.com` | 새 주소는 `@private.icloud.com`, 기존 주소는 계속 동작 | 2026-08-24 공지, 「later this year」 | 운영 절차서에서 가리기 주소를 도메인으로 판정한다면 두 도메인 모두 [CITED: developer.apple.com/news/?id=1ptvdtcm] |
| Meta 앱 유형(Consumer/Business) 기준 Access Levels | 사용 사례 방식 앱: 권한별 상태 라벨(Ready for live mode / Ready for testing / Verification required) | — | U9는 콘솔 라벨로 닫음 [CITED: facebook-login-use-case] |
| Google Cloud 「OAuth consent screen」 | Google Auth Platform → Branding(앱 이름·로고·App Domain·Authorized domains), 브랜드 확인은 자동 평가 후 필요하면 추가 검토 | — | 체크리스트 메뉴 경로를 새 이름으로 [CITED: 15549049] |
| Play 판매자 상태 선언 없음 | 모든 개발자 계정 선언, 기존 계정 2027-02-01 기한 | — | D-21 항목 [CITED: 17594752] |

## Runtime State Inventory

이 단계는 이름 바꾸기·리팩터·이전 단계가 아닙니다. 다만 D-06에서 선택지 C·D(콘솔 앱 이름을 `RunningPencil`로)를 고르면 저장소 밖에 바뀌는 상태가 하나 생깁니다: Google Auth Platform의 App Name(사용자가 콘솔에서 바꿈, 코드 변경 아님). 그 밖에 저장 데이터·OS 등록·비밀값·빌드 산출물에서 바뀌는 것은 없습니다(사이트 출력과 `_data`를 바꾸지 않음).

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| bash | 스크립트 | ✓ | 3.2.57 | — |
| curl | 라이브 확인 | ✓ | 시스템 | — |
| gh (로그인) | Pages 빌드 대기 | ✓ | Homebrew, 로그인 상태 확인 | 없으면 대기 함수가 시간 초과(3) — 수동으로 Pages 화면 확인 |
| dig | SPF·DKIM 확인 | ✓ | `/usr/bin/dig` | — |
| Ruby/Bundler/Jekyll 3.10.0 | `check-site.sh`, 빌드 비교 | ✓ | ruby 4.0.10, `bundle` | — |
| Claude in Chrome(조직 관리자 계정으로 로그인한 브라우저) | D-02 콘솔 읽기 | 미확인 | — | 사용자가 읽어 줌(D-02) |
| 앱 저장소 `~/dv/woody/running_pencil` | D-17 | ✓ | HEAD `719fc111` | — |
| iPhone 실기기 + Safari + VoiceOver | D-20 | 사용자 | — | 없음(사람 확인) |
| Apple 계정(이메일 가리기 가입) + prod 앱 빌드 | D-08 | 사용자 | — | 없음 |

**Missing dependencies with no fallback:** 없음(사람 확인 항목은 checkpoint).

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | 없음(테스트 러너 없음). bash 점검 스크립트 + grep 단언 + 라이브 `curl` + 사람 확인 |
| Config file | 없음 — `scripts/check-site.sh`(pre-push), 단계 스크립트 `10-verify.sh`(Wave 0) |
| Quick run command | `bash scripts/check-site.sh` / `bash scripts/check-live.sh` |
| Full suite command | `bash .planning/phases/10-submission-readiness/10-verify.sh final <sha>` 뒤 푸시, 그다음 `... live <sha>` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| SITE-04 | 대장 라이브 행 10개 200·리디렉션 없음·고정 6경로 제목·내부 파일 404 | live | `bash scripts/check-live.sh` | ❌ Wave 0 |
| SITE-04 | 기존 3경로가 마일스톤 시작(`3530c42`)과 같은 파일 경로·제목, 지우거나 옮긴 커밋 0 | git 대조 | `bash 10-verify.sh paths` | ❌ Wave 0 |
| SUBMIT-03 | 두 `CLAUDE.md` 방침 구간이 같고 D-14·D-15 불릿이 끝 세 불릿보다 앞에 있음, Ground Rules에 같은 뜻, 생성 구간이 재생성본과 같음 | grep·cmp | `bash 10-verify.sh docs` | ❌ Wave 0 |
| SUBMIT-03 | 스크립트 음성 대조: 슬래시 없는 URL을 넣은 대장 사본·틀린 제목 사본·없는 경로 사본에서 실패, 원본에서 통과 | 음성·양성 | `bash 10-verify.sh livecheck` | ❌ Wave 0 |
| SUBMIT-01 | 체크리스트 파일에 콘솔 8곳 절, 필드마다 「지금 값/사이트 정본/같음·다름」, 필수 사실값·이메일 게이트 칸, 「켤 때 할 일」 절, D-21 항목이 있음 | grep 구조 | `bash 10-verify.sh checklist` | ❌ Wave 0 |
| SUBMIT-01 | 콘솔 값 자체가 맞는지 | 사람 | D-02 checkpoint(콘솔 하나씩 사용자 확인) | — |
| SUBMIT-02 | 카카오·네이버 「낸 것」·「다시 낼 목록」 절과 공식 문서 출처 | grep | `bash 10-verify.sh checklist` | ❌ Wave 0 |
| SUP-05 | SPF·DKIM 레코드 있음 | dig | `dig +short runningpencil.com TXT \| grep -c '^"v=spf1'`가 1, `dig +short google._domainkey.runningpencil.com TXT`가 비지 않음 | — |
| SUP-05 | Email Sources 등록·SPF 통과 표시, 답장 도착·반송 없음·헤더 판정 | 사람 | checkpoint(사용자 화면·받은편지함), 결과는 10-EVIDENCE 꼴로 | — |
| D-17 | 고친 행에 트리거 인용이 있고 이동표의 옛 줄 번호가 남지 않음, 인용 줄이 앱 커밋에서 실제로 그 글 | grep + `git -C 앱 show` | `bash 10-verify.sh inventory` | ❌ Wave 0 |
| 공개 범위 | 공개될 추가 줄·커밋 메시지에 deny 목록 0건, `_data` 값 순증 0 | grep | `bash 10-verify.sh leaks`(모든 모드가 먼저 돌림, 09 꼴) | ❌ Wave 0 |
| D-14 | 출력이 그대로인 푸시: 원격 main 빌드와 후보 빌드가 바이트까지 같음 | 빌드 비교 | `bash 10-verify.sh same <sha>` | ❌ Wave 0 |
| D-20 | iPhone VoiceOver로 표 이름 읽기·가로 밀기·다음 요소 | 사람(UAT) | 단계 끝 UAT | — |

### Sampling Rate
- **Per task commit:** `bash 10-verify.sh <그 계획의 모드>` + `bash scripts/check-site.sh`
- **Per wave merge:** `bash 10-verify.sh leaks`와 바뀐 문서 모드
- **Phase gate:** `final` 통과 → 사용자 SHA 승인 → 푸시 → `bash scripts/check-live.sh <sha>`와 `10-verify.sh live <sha>` 통과 → `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `.planning/phases/10-submission-readiness/10-verify.sh` — 모드 `leaks`(공통, 먼저), `paths`, `livecheck`, `docs`, `inventory`, `checklist`, `same`, `final`, `live`. 09-verify의 공통부(종료 코드 0/1/2/3, `RESULT pass/fail`, `bad`/`die`, EVIDENCE `ev` 읽기)를 따름
- [ ] `.planning/phases/10-submission-readiness/10-EVIDENCE.md` — `MILESTONE_BASE=3530c42…`, 각 커밋 SHA, 실행 결과
- [ ] `scripts/check-live.sh` — 이 단계의 산출물이자 검증 도구

## Security Domain

`security_enforcement`가 켜져 있고(ASVS 1) 사이트 런타임은 바뀌지 않습니다. 이 단계의 보안 주제는 공개 저장소 유출과 메일 발신 인증입니다.

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | 사이트에 인증 없음 |
| V3 Session Management | no | — |
| V4 Access Control | no | — |
| V5 Input Validation | 부분 | 스크립트가 대장·`check-site.sh`를 읽을 때 따옴표·`${VAR}` 꼴, `curl`에 외부 입력을 넘기지 않음 |
| V6 Cryptography | no | DKIM은 Workspace가 서명(손대지 않음) |
| V8 Data Protection / V14 Configuration | yes | D-13 공개 범위, deny 목록 0건, 값 누출 점검 |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| 콘솔 식별자·계정 이메일·릴레이 주소가 공개 저장소에 커밋 | Information Disclosure | D-13, `prepare/` 비공개 보조, 푸시 전 전부 읽기 + deny grep + `_data` 값 순증 점검 |
| 내부 파일이 사이트로 공개 | Information Disclosure | `check-site.sh` 2번 + `check-live.sh` 404 점검 |
| 지원 주소 사칭(발신 도메인 위조) | Spoofing | SPF·DKIM(있음). DMARC는 D-12로 보류 |
| 심사 중 깨진 사이트 배포 | Denial of Service(심사 반려) | D-14, pre-push, 배포 뒤 `check-live.sh` |
| 시험 계정이 남음 | Information Disclosure | D-19: 앱 탈퇴로만 정리, 탈퇴 정리 확인 |

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | 웹 문서의 「확인 전에는 도메인만 보임」이 앱의 네이티브 Google 로그인(iOS·Android) 화면에도 같은지 | D-06 1 | 선택지 A·D의 「이용자에게 보이는 것」 칸이 틀림 → 사용자 화면 확인으로 닫음 |
| A2 | 보이는 「도메인」이 `runningpencil.com`인지 다른 도메인인지 | D-06 1 | 같은 |
| A3 | 확인받지 않은 상태에서 이름을 바꾸면 다시 확인할 일이 생기지 않음 | D-06 2 | 선택지 D의 비용 |
| A4 | 한글 이름 「러닝펜슬」로 브랜드 확인을 받을 수 있음(규칙 없음) | D-06 3 | 선택지 B가 반려될 수 있음 |
| A5 | 브랜드 확인에 로고가 필수가 아님 | D-06 3 | B·C에 로고 준비가 필요해짐 |
| A6 | 선택지 C에서 자동 평가가 `<title>`·OG의 한국어 이름과 대조해 불일치를 낼 수 있음 | D-06 선택지 | C의 위험 평가 |
| A7 | Google App Domain 하위 칸 라벨, Play Data safety의 계정 삭제 URL 칸 라벨, Play 연락처 칸 라벨, Apple Services ID 라벨, App Store Connect 약관 메뉴 이름, 네이버 한국어 라벨 | 콘솔별 필드 | 체크리스트 라벨이 화면과 다름 → D-02 읽기로 화면 글자를 적음 |
| A8 | Workspace 사용자 별칭(지원 주소)이 Google User Support Email 드롭다운에 나오지 않음 | 담당 이메일 | 대조표 「다름」 판정 |
| A9 | Gmail 「다른 주소에서 보내기」의 Return-Path 도메인이 `runningpencil.com`인지 | SUP-05 | Apple SPF 검사 실패 → DKIM만으로 통과해야 함 |
| A10 | dev·prod 앱이 같은 Apple 개발자 팀 | D-09 | 시험이 증명하는 범위 |
| A11 | Email Sources에 도메인과 개별 주소를 둘 다 등록해도 충돌 없음 | SUP-05 | 등록 절차 |
| A12 | Meta 사용 사례 앱에서 `public_profile` 「Increase access」에 비즈니스 인증이 필요한지 | Meta | U9 결론 → D-02로 닫음 |
| A13 | Search Console에서 확인한 계정이 Cloud 프로젝트에 연결돼 있어야 함(PITFALLS가 [공식]으로 적었으나 이 세션에서 원문 재확인 안 함), Firebase 기본 도메인이 승인 도메인에 있으면 검증이 막힐 수 있음(커뮤니티) | D-06 3 | B·C 신청 때 도메인 확인 실패 |
| A14 | `699fb87c`가 앱이 알린 확정 커밋인지 | D-17 | 전체 재기준 여부 |

## Open Questions (RESOLVED)

네 질문 모두 2026-12-06 plan-phase에서 사용자 결정으로 닫혔습니다(`10-CONTEXT.md` D-06·D-23·D-24·D-26).

1. **D-17 기준 커밋을 좁게 고칠까, 전체 재기준할까**
   - What we know: 함수 세 파일만 사실이 바뀌었고 이동표를 만들었습니다. 여덟 파일이 바뀌었고 앱의 새 확정 커밋이 곧 올 수 있습니다(CONTEXT Deferred).
   - What's unclear: `699fb87c`를 기준 커밋으로 삼을 근거(앱이 알린 확정 커밋인지).
   - Recommendation: 좁은 갱신(머리 `1bfa4795` 유지, 변경 기록 문단에 세 파일의 기준 커밋 명시). 전체 재기준은 앱의 다음 확정 커밋 알림 때. CONTEXT D-17 문장과 맞아 묻지 않아도 되지만, 계획이 바꿀 경우 근거를 적습니다.
   - RESOLVED: D-23 — 좁은 갱신(머리 `1bfa4795` 유지, 함수 세 파일 인용만 `699fb87c` 기준).
2. **Apple Email Sources에 개별 주소도 등록할까**
   - Recommendation: 성공 기준 5 문장(「그 도메인과 주소」)을 그대로 채우려면 둘 다. 도메인만으로도 문서상 덮임.
   - RESOLVED: D-24 — 도메인 `runningpencil.com`과 지원 주소(`support_email`) 둘 다 등록.
3. **D-06 답이 B·C이면 로고를 올릴까**
   - What we know: 로고 규격은 있음, 필수 여부는 문서에 없음. 앱 아이콘 원본은 앱 저장소 `docs/brand/icon-1024.svg`(CLAUDE.md Assets).
   - Recommendation: D-06 질문에 함께 묻거나, B·C일 때 실행 checkpoint로.
   - RESOLVED: D-06 — A(이름 `러닝펜슬` 유지, 브랜드 확인은 지금 신청하지 않음)로 정해져 로고를 올릴 일이 없음.
4. **「지금 열린 심사」 칸의 시작 시점**
   - Recommendation: 체크리스트에 칸을 두고, 이 단계의 최종 푸시가 첫 제출보다 먼저 끝나게 계획합니다(이 단계 푸시가 D-14에 걸리지 않게).
   - RESOLVED: D-26 — 이 단계의 마지막 푸시는 첫 콘솔·스토어 제출 전에 끝냄. 「지금 열린 심사」 칸은 그 뒤 첫 제출부터 채움.

## Sources

### Primary (HIGH — 이 세션에서 직접 확인)
- 이 저장소 파일(전부 읽음): `10-CONTEXT.md`, `10-DISCUSSION-LOG.md`, `baseline/URLS.md`·`NAMES.md`, `research/SITE-LANGUAGE-REQUIREMENTS.md`, `scripts/check-site.sh`(머리와 끝), `.githooks/pre-push`, 두 `CLAUDE.md`(대화 맥락)
- 이 저장소 파일(필요한 부분만 읽음): `ROADMAP.md`(머리·Ground Rules·Phase 10·External Gates), `REQUIREMENTS.md`·`STATE.md`(grep과 머리), `baseline/DECISIONS.md`(U9·U13), `baseline/USER-TASKS.md`(머리·작업 5~8·12·13), `baseline/DATA-INVENTORY.md`(머리·재확인 규칙·구간 A·G와 해당 인용 줄), `research/PITFALLS.md`(제목 grep, Pitfall 10 전문), `09-CONTEXT.md`(D-01~D-03, D-11, Phase 10에 넣을 것), `09-REVIEW-DISPOSITION.md`(IN-02), `09-verify.sh`(머리·`livemode`), `08.1-RESEARCH.md`(머리, 문서 꼴), `.planning/codebase/*.md`(grep), `index.html`(head), `_includes/header.html`, `favicon/site.webmanifest`
- 앱 저장소(읽기 전용 `git show`/`git diff`): `1bfa4795`, `699fb87c`, HEAD `719fc111`
- 라이브: `curl`(2026-12-06), 뼈대 `check-live.sh` 실행(통과), `gh api …/pages`·`…/pages/builds/latest`, `dig`(이 세션 실행, 개수·있음 여부만)
- 원문 HTML에서 글자를 다시 확인한 공식 문서 문장: support.google.com/cloud/answer/15549049(「only your application domain will be visible」, 「will be displayed on the OAuth consent screen only if」, 「a new draft version will be created」, 「within 7 days」, 「120px」, 「You must add the link of your privacy policy to your homepage」, User Support Email 선택지, Developer contact information), developer.android.com/identity/sign-in/credential-manager-siwg(「Your brand must be verified for your app」), developer.apple.com/help/account/configure-app-capabilities/configure-private-email-relay-service/(「passed an SPF check」, 「must match exactly」, 「don't need to upload a file」), developer.apple.com/tutorials/data/documentation/signinwithapple/communicating-using-the-private-email-relay-service.md(팀 단위)

### Secondary (MEDIUM — 공식 문서, 요약 도구로 읽음, 2026-12-06 접속)
- https://developers.google.com/identity/protocols/oauth2/production-readiness/brand-verification
- https://support.google.com/cloud/answer/13804963
- https://developers.google.com/identity/siwg/best-practices
- https://developers.facebook.com/docs/facebook-login/overview
- https://developers.facebook.com/docs/graph-api/overview/access-levels/
- https://developers.facebook.com/docs/development/create-an-app/facebook-login-use-case
- https://developers.facebook.com/docs/development/create-an-app/app-dashboard/basic-settings/
- https://developers.facebook.com/docs/development/create-an-app/app-dashboard/data-deletion-callback
- https://developer.apple.com/news/?id=1ptvdtcm
- https://developer.apple.com/help/app-store-connect/reference/app-information/app-information/
- https://developer.apple.com/help/app-store-connect/reference/app-information/platform-version-information/
- https://developers.line.biz/en/docs/line-login/getting-started/
- https://developers.kakao.com/docs/ko/kakaologin/prerequisite
- https://developers.kakao.com/docs/ko/app-setting/app
- https://github.com/naver/naver-openapi-guide (`ko/login/verify/verify.md`, `ko/login/devguide/devguide.md`) — 네이버 공식 저장소. developers.naver.com은 이 세션에서 열리지 않음
- https://support.google.com/googleplay/android-developer/answer/9859455
- https://support.google.com/googleplay/android-developer/answer/13327111
- https://support.google.com/googleplay/android-developer/answer/17594752

### Tertiary (LOW — 비공식, 확인 필요)
- https://discuss.google.dev/t/brand-verification-the-consent-screen-shows-our-domain-not-the-configured-app-name-is-that-the-string-compared-against-the-home-page/388051 (2026-08-06, 개발자 글, Google 답 없음)
- Play 도움말 113477(Store listing contact details) — 검색 결과 요약으로만 읽음

## Metadata

**Confidence breakdown:**
- D-06 사실: 웹 동의 화면·이름 변경 재확인·로고 규격은 HIGH(원문 확인), 한글 이름·로고 필수·네이티브 화면은 LOW(`[ASSUMED]`)
- 콘솔 필드 이름: MEDIUM(문서 표기), 화면 라벨은 D-02로 확정
- 라이브 확인 설계: HIGH(라이브와 `gh api`를 직접 확인, 09 `livemode`가 같은 방법으로 통과)
- Apple 릴레이: 요건 HIGH, Gmail 봉투 발신자 LOW
- D-17: HIGH(앱 커밋 두 개의 해당 줄을 직접 대조)

**Research date:** 2026-12-06
**Valid until:** 2026-12-20 (콘솔 문서는 자주 바뀜. Google·Meta 절은 7일 안에 다시 볼 것을 권장)
