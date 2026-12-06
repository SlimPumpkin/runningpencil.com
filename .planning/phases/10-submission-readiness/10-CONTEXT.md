# Phase 10: 제출 준비와 최종 점검 (Submission Readiness) - Context

**Gathered:** 2026-12-06
**Status:** 계획할 수 있음 (D-06과 D-23~D-26은 2026-12-06 plan-phase에서 연구 뒤 계획자를 띄우기 전에 물어 정함)

<domain>
## Phase Boundary

운영자가 콘솔 8곳(카카오·네이버·Google·Apple·Facebook·LINE, App Store Connect·Google Play Console)에 넣을 이름·URL·문구를 사이트와 같은 글자로 확인하고, 남은 제출을 체크리스트만 보고 할 수 있게 합니다. 배포 뒤 URL 대장의 모든 주소가 라이브에서 열리는지 확인하는 절차와 심사 중 운영 규칙을 `CLAUDE.md`에 둡니다. Apple 「이메일 가리기」(Private Email Relay) 주소로 보낸 지원 답장이 반송되지 않는지 시험합니다. 범위와 성공 기준 1~5는 `.planning/ROADMAP.md` §Phase 10에 있고, 이 문서는 그 범위 안에서 정한 방법만 적습니다. 실제 제출과 심사 통과는 이 단계의 성공 기준이 아닙니다(Milestone Acceptance).

### 전제가 바뀐 점 (2026-12-06 확인)

ROADMAP은 콘솔 8곳에 「한 번에 제출」하는 것을 그렸지만, 앱 쪽에서 제공자 콘솔 작업이 대부분 끝났습니다. 출처는 앱 저장소 `docs/kit-fork.md`의 prod 제공자 표와 `infra/release/README.md`의 배포 기록(앱 08-20 결과, 2026-12-04)입니다.

| 콘솔 | 지금 상태 |
|---|---|
| 카카오 | 비즈 앱 전환, 이메일 필수 동의 승인 |
| 네이버 | 검수 통과(개발 상태 「서비스 적용」) |
| LINE | 채널 Published, 이메일 권한 신청됨 |
| Apple | Sign in with Apple prod 구성, 두 폰 로그인 통과 |
| Google | 동의 화면 사용자 유형 「외부」·「프로덕션 단계」, 앱 이름 `러닝펜슬`, 로고 없음(브랜드 확인 안 함), 범위 openid·email·profile |
| Facebook | 개발 모드, 게시·검수 신청 안 함, 앱에서 버튼을 숨김. 켜는 계획은 아직 없음 |
| App Store Connect | TestFlight 외부 그룹 베타 심사 승인까지. App Store 심사 제출은 아직 |
| Google Play Console | 내부 테스트까지. 기본 스토어 등록정보는 초안(한국어, 앱 이름 「러닝펜슬」) |

그래서 성공 기준 1은 「지금 등록된 값이 사이트와 같은지 대조하고, 남은 제출만 단계로 안내」하는 것으로 채웁니다(D-01). 성공 기준 2는 두 곳이 이미 통과했으므로 「낸 것」과 「다시 낼 목록」으로 채웁니다(D-04).

### 오늘 직접 확인한 것

- 라이브 여섯 URL(`/`, `/privacy-policy/`, `/terms/`, `/data-deletion/`, `/support/`, `/location-terms/`)이 모두 HTTP 200입니다.
- `dig`: `runningpencil.com`의 SPF는 한 줄(`include:_spf.google.com`), `google._domainkey` DKIM 레코드가 있고, `_dmarc`는 없습니다. MX는 `smtp.google.com` 하나입니다.
- 작업 6(DKIM)은 끝났습니다. 사용자가 2026-12-06에 「인증 시작을 했고 받은 메일 헤더에서 `DKIM=pass`를 봤다」고 답했습니다.

### 성공 기준별로 채우는 방법

| 성공 기준 | 채우는 방법 |
|---|---|
| 1. 콘솔별 체크리스트(필드·URL·이름·로고·설명 문구·담당 이메일·도메인 인증), 필수 사실값·이메일 게이트 충족 여부 | 대조표 + 남은 제출 단계(D-01~D-03, D-05~D-07, D-13) |
| 2. 카카오·네이버 소개 자료 목록 | 낸 것 기록 + 다시 낼 목록(D-04) |
| 3. URL 대장의 모든 라이브 URL 200, 기존 3개 경로가 마일스톤 시작 때와 같다는 기록 | 새 라이브 확인 스크립트(D-15)와 그 실행 기록 |
| 4. 배포 후 URL 확인 절차와 심사 중 운영 규칙을 `CLAUDE.md`에서 찾음 | D-14·D-15·D-22 |
| 5. Apple 릴레이 답장 반송 없음, SPF·DKIM `dig`, Apple Developer 발신처 등록 | D-08~D-12 |

</domain>

<decisions>
## Implementation Decisions

결정의 출처는 두 가지입니다. 과정은 `10-DISCUSSION-LOG.md`에 있습니다.

- **제목 괄호에 「질문」:** 사용자가 고른 결정입니다. Claude가 권고(내 의견이라고 밝힘)를 붙인 선택지 가운데서 골랐고, 권고와 다른 답은 없었습니다.
- **제목 괄호나 문장 끝에 「묻지 않음」:** Claude가 기존 규칙이나 앞의 답에서 이끌어 정한 결정이나 문장입니다. 연구와 계획이 근거를 들어 바꿀 수 있습니다. 「질문」 결정 안에서도 이렇게 표시한 문장은 묻지 않은 것입니다.

### 체크리스트의 꼴과 채우는 법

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

### Google 동의 화면과 Facebook

- **D-06 (Google 동의 화면 이름과 U13 — 계획 전에 묻기, 질문):** 연구가 아래 세 가지를 확인한 뒤, **계획자를 띄우기 전에** 오케스트레이터가 사용자에게 이름과 U13(브랜드 확인 신청 여부)을 **한 질문으로 함께** 묻습니다. 답을 CONTEXT에 더한 뒤 계획합니다. 계획자에게 조건부 갈래를 넘기지 않습니다.
  1. 브랜드 확인 없이 「프로덕션 단계」인 지금 동의 화면에 실제로 무엇이 보이는지(앱 이름인지 도메인인지)
  2. 프로덕션 앱의 이름을 바꾸면 다시 확인받아야 하는지
  3. 한글 이름 「러닝펜슬」로도 브랜드 확인을 받을 수 있는지, 로고 요건
  - 사실: 콘솔 앱 이름은 `러닝펜슬`입니다. Phase 9 D-01(`RunningPencil`)은 콘솔 값을 모른 채 정했습니다. 홈페이지 헤더에는 두 이름이 모두 있어(Phase 9 D-05) 어느 쪽이든 「동의 화면 이름 = 홈페이지에 보이는 이름」 조건은 맞습니다. 이 결정이 나면 09 D-01과 이름 표의 표시명 줄을 결과에 맞게 바로잡습니다.
  - 조사 메모(2026-12-06): 민감하지 않은 범위만 쓰면 앱 검증은 필수가 아니지만, 동의 화면에 앱 이름과 로고를 보이려면 브랜드 확인이 필요하다고 Google이 안내합니다. 브랜드 확인 신청 때 동의 화면의 앱 이름은 제출한 이름과 같아야 합니다.
  - **Reversibility:** costly — 이름이나 브랜드 상태를 바꾸면 Google 재확인이 걸릴 수 있습니다(연구 2번).
  - **결정 (2026-12-06 plan-phase, 질문): A.** Google 동의 화면의 앱 이름은 콘솔 값 `러닝펜슬` 그대로 둡니다. 브랜드 확인(U13)은 지금 신청하지 않고, 체크리스트에 「선택, 나중에」 단계로 둡니다(신청할 때의 요건: 홈페이지 처리방침 링크, 승인된 도메인의 소유 확인, 로고 규격, 이름 일치). 이 결과로 이름 표 `.planning/baseline/NAMES.md`의 「로그인 동의 화면의 앱 표시명」 문장과 09 D-01을 「Google 동의 화면 = `러닝펜슬`」로 바로잡고, `.planning/baseline/DECISIONS.md`의 U13을 「지금은 신청하지 않음」으로 닫습니다. 사이트 출력은 바뀌지 않습니다.
    - 근거 사실: 연구(`10-RESEARCH.md` §D-06)는 브랜드 확인 전에는 웹 동의 화면에 앱 이름 없이 도메인만 보인다는 Google 공식 문서를 확인했습니다. 앱이 쓰는 네이티브 로그인 화면은 문서에 없었습니다. 사용자는 prod 앱으로 Google 로그인을 할 때 화면 위쪽에 「러닝펜슬」이 보였다고 답했습니다. 그 글자가 Google 동의 화면에서 나온 것인지 iOS·Android 시스템 창의 앱 이름인지는 확인하지 않았습니다.
    - 과정: 사실 질문을 먼저 한 뒤 A~D 네 선택지를 보였습니다. Claude가 A를 권고했고(내 의견이라고 밝힘) 사용자가 권고를 골랐습니다. 권고의 이유는 세 가지였습니다. 네이티브 화면에 이미 이름이 보이고, 민감하지 않은 범위만 써서 브랜드 확인은 선택이며, 신청하면 외부 검토가 열려 D-14 푸시 멈춤과 이 단계 마지막 푸시의 순서가 얽힌다는 것입니다.
    - 나중에 웹 로그인을 붙이거나 제공자·심사자가 브랜드 확인을 요구하면, 이름은 `러닝펜슬` 그대로 두고 신청하는 쪽(선택지 B)을 다시 봅니다.
- **D-07 (Facebook, U9, 질문):** 등록된 값(처리방침 `/privacy-policy/`, 약관 `/terms/`, 데이터 삭제 안내 `/data-deletion/#facebook`)은 다른 콘솔처럼 **지금 대조**합니다. 게시(Live), 비즈니스 인증, 앱 도메인은 체크리스트의 **「켤 때 할 일」 절**에 단계로 적습니다.
  - U9는 콘솔에서 읽은 사실(요청 권한 email·public_profile, 비즈니스 포트폴리오 보안 센터 문구)로 「지금은 필요 없음, 켤 때 다시 확인」으로 닫고 `.planning/baseline/DECISIONS.md`의 U9를 고칩니다. 앱 기록에는 보안 센터에 「단체를 인증할 필요가 없습니다」가 떠 있었다고 적혀 있습니다. D-02로 다시 읽어 확인합니다.
  - 켜는 결정은 앱의 일이라 사이트가 기다리지 않습니다. 처리방침 `#providers`와 삭제 안내 `#facebook`의 Facebook 글은 그대로 둡니다(08.1 D-18).
  - 조사 메모(2026-12-06): email·public_profile만 쓰면 앱 검수 없이 게시할 수 있고 다른 권한의 고급 액세스에만 비즈니스 인증이 필요하다는 Meta 안내는 옛 「Consumer 앱」 기준입니다. 지금의 사용 사례 방식 앱에도 맞는지는 연구가 확인합니다.

### Apple 릴레이 답장 시험 (SUP-05)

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

### 공개 범위와 운영 규칙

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

### 넘어온 일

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

### plan-phase에서 정한 것 (2026-12-06, 연구 뒤 계획 전)

연구(`10-RESEARCH.md`)가 답을 낸 작은 결정 넷입니다. Claude가 넷 모두 연구 결과대로 하자고 권고했고(내 의견이라고 밝힘), 사용자가 한 번에 「넷 다 권고대로」를 골랐습니다.

- **D-23 (D-17의 범위, 질문):** 데이터 목록은 **좁게** 고칩니다. 머리의 기준 앱 커밋은 `1bfa4795` 그대로 둡니다. 변경 기록 문단 하나에 「탈퇴 정리 트리거 반영(Phase 10 D-17)」과 「함수 세 파일(`cleanup_user_data.ts`, `user_data_cleanup.ts`, `account_deletion_steps.ts`)의 인용은 앱 `699fb87c` 기준」을 적습니다. 그 뒤 연구의 줄 번호 이동표대로 세 파일의 인용만 고칩니다. 앱 HEAD `719fc111`과 비교해 `functions/`는 바뀌지 않았습니다(연구 확인). 전체 재기준(머리 기준 커밋 올림, 근거 경로 여덟 파일 전부)은 앱이 다음 확정 커밋을 알려 올 때 합니다.
- **D-24 (Apple Email Sources 등록 대상, 질문):** D-08 2번에서 사용자가 도메인 `runningpencil.com`과 지원 주소(`support_email`)를 **둘 다** 등록합니다. 도메인만 등록해도 문서상 그 도메인의 주소가 덮입니다. 둘 다 넣는 것은 성공 기준 5의 문장(「그 도메인과 주소가 발신처로 등록」)을 그대로 채우기 위해서입니다. 시험 기록(D-10)에는 Return-Path 도메인, SPF 판정, DKIM 판정과 `d=` 도메인을 도메인 이름만으로 함께 적습니다(연구 Pitfall 1).
- **D-25 (성공 기준 3의 「마일스톤 시작」 기준, 질문):** 마일스톤 시작 커밋은 `3530c42`(2026-11-14 「docs: 프로젝트 초기화」)로 정합니다. 이 커밋을 적어 둔 문서가 없어 이번에 정했습니다. 경로 대조 기록은 이 커밋과 비교합니다.
- **D-26 (이 단계 마지막 푸시의 순서, 질문):** 이 단계의 마지막 푸시는 콘솔·스토어에 처음 제출하기 **전에** 끝냅니다. 이 단계의 푸시가 D-14(심사 중 사이트 출력 변경 푸시 금지)에 걸리지 않게 하기 위해서입니다. 체크리스트의 「지금 열린 심사」 칸은 이 푸시 뒤 첫 제출 때부터 채웁니다.

### Claude's Discretion

- 체크리스트 파일 이름과 대조표의 열 구성, 콘솔을 읽는 순서
- 성공 기준 1의 「담당 이메일」 칸: 콘솔마다 그 칸에 지원 주소가 들어가는지 운영자 계정 이메일이 들어가는지를 **종류로만** 적습니다(지원 주소는 이름 표의 공개 값과 대조, 운영자 계정 이메일은 값을 적지 않음, D-13). 칸마다 무엇이 맞는지는 연구가 콘솔 요건으로 확인합니다
- 라이브 확인 스크립트의 이름과 구현 세부(URL 대장에서 행을 읽을지 고정 목록으로 둘지, 제목 기대값을 두는 곳, Pages 빌드 대기 방식). 단계마다 만든 검증 스크립트의 live 모드(예: `09-verify.sh`의 `livemode`)를 참고합니다
- 설명 문구 초안의 길이와 말투(홈페이지 소개 문장을 기준으로 씀). 영어 등록정보 문구는 영어 등록정보를 더할 때만 씀(제목 `RunningPencil`, Phase 9 D-02)
- 커밋 나누기: 문서·스크립트·`CLAUDE.md`를 리팩터·시각·내용 변경과 섞지 않는 범위에서 정함

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### 범위와 기준
- `.planning/ROADMAP.md` §Phase 10 — 목표, 성공 기준 1~5, External gates, Research flag, Notes(CLAUDE.md 최종 갱신, VoiceOver). §Ground Rules — 운영 규칙 원본(D-14)
- `.planning/REQUIREMENTS.md` — SUBMIT-01~03, SITE-04, SUP-05 원문
- `.planning/baseline/URLS.md` — URL 대장. 콘솔 필드 범주와 도메인만 받는 칸(대조표의 사이트 정본, 라이브 확인 스크립트의 대상)
- `.planning/baseline/NAMES.md` — 이름 표. 표시명 규칙과 앱 쪽 표시명 위치(대조표의 사이트 정본, D-06 결과로 표시명 줄을 바로잡음)
- `.planning/baseline/DECISIONS.md` — U9(D-07로 닫음), U13(D-06)
- `.planning/baseline/USER-TASKS.md` — 작업 5(지원 주소로 보내기), 작업 6(DKIM, `_dmarc` 줄은 D-12), 작업 13(9번은 D-11, 한 줄은 D-18)
- `.planning/baseline/DATA-INVENTORY.md` — D-17 재기준 대상, D-05 개인정보 답안의 대조 근거
- `.planning/research/SITE-LANGUAGE-REQUIREMENTS.md` — Google 동의 화면 이름 = 홈페이지 이름, Play 처리방침·삭제 URL 하나(인용·출처)
- `.planning/research/PITFALLS.md` — 「커밋 = 배포」, 심사 중 잦은 푸시, 등록 URL 404 복구(D-14·D-15의 배경)

### 앞 단계 결정
- `.planning/phases/09-english-names-on-korean-pages/09-CONTEXT.md` — D-01(동의 화면 이름, D-06에서 다시 정함), D-02(Play 등록정보 한국어 기본·「러닝펜슬」), D-03(`legal_name_en`과 `store_developer_name`은 다른 콘솔과 대조), 「Phase 10 체크리스트에 넣을 것」
- `.planning/phases/09-english-names-on-korean-pages/09-REVIEW-DISPOSITION.md` — IN-02(D-21)
- `.planning/phases/08.1-privacy-policy-revision/08.1-CONTEXT.md` — D-18(Facebook 글 그대로)
- `.planning/phases/06-data-deletion-rewrite/06-CONTEXT.md` — D-08·D-30(가리기 주소 계정 본인 확인, D-11에서 닫음)
- `.planning/phases/05-business-info-support-contact/05-CONTEXT.md` — 지원 주소·이메일 게이트, DKIM을 Phase 10에 넘김

### 앱 저장소 (`~/dv/woody/running_pencil`, PRIVATE — 식별자·계정은 공개 문서에 옮기지 않음, D-13)
- `docs/kit-fork.md` 「prod 소셜 로그인」 표(수단별 prod에 만든 것과 08-20 결과) — 콘솔 대조의 출발점(D-02)
- `infra/release/README.md` 「지인 배포 기록」 — TestFlight·Play 내부 테스트 상태, 로그인 버튼 숨김
- `docs/operator-delete-tool.md` — 작업 13이 부르는 운영자 삭제 도구

### 사이트 파일
- `scripts/check-site.sh` — pre-push 점검 15가지(점검 15번 앞 예외는 D-21)
- `.githooks/pre-push` — `main` 푸시 때 위 점검을 부름
- `_config.yml` — `exclude`에 `scripts/`·`.planning/`이 있음(새 스크립트·체크리스트가 사이트에 나가지 않음)
- `data-deletion/index.html` `#request` — D-11에 따라 고치지 않음
- `CLAUDE.md`, `.claude/CLAUDE.md` — 방침 구간 「작업 규칙」(D-14·D-22)

### 외부 문서 (2026-12-06 조사, 연구가 다시 확인)
- Google 브랜드 확인: https://developers.google.com/identity/protocols/oauth2/production-readiness/brand-verification , OAuth 앱 검증 도움말 https://support.google.com/cloud/answer/13463073
- Meta 권한·액세스 수준: https://developers.facebook.com/docs/permissions , https://developers.facebook.com/docs/graph-api/overview/access-levels/
- Apple Private Email Relay 설정: https://developer.apple.com/help/account/configure-app-capabilities/configure-private-email-relay-service/
- 카카오 로그인 사전 준비(동의항목 신청 캡처): https://developers.kakao.com/docs/latest/ko/kakaologin/prerequisite
- GitHub Pages 한도: https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `scripts/check-site.sh`: 푸시 전 빌드 점검. 새 라이브 확인 스크립트는 이 파일과 따로 두되, 출력 메시지 꼴(`RESULT pass/fail`)과 bash 안전 규칙(변수 따옴표, `${VAR}` 꼴)을 맞춥니다.
- `.planning/phases/09-english-names-on-korean-pages/09-verify.sh`의 `livemode`: 라이브 경로 목록(`LIVEP`), 캐시를 피하는 `?cb=` 쿼리, `gh api 'repos/{owner}/{repo}/pages/builds/latest'`로 빌드 상태와 커밋 확인. 새 스크립트의 출발점입니다.
- URL 대장 표: 라이브 행과 예약 행이 「현재 상태」 열로 나뉘어 있어 스크립트 대상 목록을 뽑을 수 있습니다.

### Established Patterns
- 사실값은 `_data/company.yml` 한 곳에만 있고 `.planning`·커밋 메시지에는 키 이름으로만 씁니다.
- 공개 저장소: 푸시 전에 공개될 추가 줄과 커밋 메시지를 전부 읽고, `prepare/publish-deny.txt`의 글이 0건인지 봅니다. SHA는 매번 새로 승인받습니다.
- 방침 구간은 두 `CLAUDE.md`를 같은 커밋에서 똑같이 고칩니다. 생성 구간은 원본을 고친 뒤 다시 만듭니다.
- 사람 확인이 필요한 콘솔 값은 하나씩 묻고, 브라우저로 읽은 사실을 보인 뒤 고르게 합니다.

### Integration Points
- 체크리스트는 `.planning/baseline/`의 다른 기준 문서(URL 대장·이름 표·결정 목록·절차서·데이터 목록)를 사이트 정본으로 가리킵니다.
- 라이브 확인 스크립트는 `CLAUDE.md` 「Deploy」·「Local preview」 근처의 운영 규칙에서 부릅니다.
- 사이트 출력은 이 단계에서 바뀌지 않는 것이 기본입니다. 바뀌면(D-03, D-21의 확인 파일) 별도 커밋과 D-14를 따릅니다.

</code_context>

<specifics>
## Specific Ideas

- 사용자는 콘솔 메뉴 위치를 모르는 경우가 많으므로, 콘솔 값은 Claude가 브라우저로 먼저 읽어 사실과 출처를 보인 뒤 하나씩 확인받습니다(D-02).
- 연구로 답이 준비되는 결정(D-06)은 실행 checkpoint로 미루지 않고 계획 전에 묻습니다. 실행 checkpoint에는 그때만 할 수 있는 것(콘솔 읽기, Apple 등록·릴레이 시험, VoiceOver, 푸시 SHA 승인)만 남깁니다.
- 계획은 작게 짭니다. 콘솔 8곳의 대조를 콘솔마다 계획 하나로 쪼개지 않아도 됩니다. PLAN 수가 비슷한 이전 단계(Phase 9: 4개)보다 크게 늘면 검사로 넘기기 전에 사용자에게 알립니다.

</specifics>

<deferred>
## Deferred Ideas

- **호스팅 이전(백로그 999.1):** 사용자가 2026-12-01에 「출시 전에 Google Cloud로 옮길 예정」이라고 했고, 999.1은 「다음 마일스톤」으로 적혀 있습니다. 이번 논의에서는 Phase 10을 GitHub Pages 기준으로 끝내고 이전은 따로 하기로 했습니다(D-16). 이전 뒤 D-15 스크립트를 다시 돌립니다. 999.1의 시점 줄은 이전을 계획할 때 고칩니다.
- **Facebook 켜기:** 앱이 정할 일입니다. 켤 때 체크리스트 「켤 때 할 일」 절을 따릅니다(D-07).
- **DMARC `p=none`:** 릴레이 시험이 반송되거나 스팸함으로 갈 때 검토합니다(D-12).
- **스토어 개인정보 답안의 실제 작성:** 앱 세션이 합니다. 사이트는 대조 근거만 줍니다(D-05).
- **앱 Phase 10(지인 배포)의 새 확정 커밋:** 앱 ROADMAP에 따르면 앱은 Kit 새 판을 반영한 뒤 새 확정 커밋을 만들고, 사이트에 처리방침(08.1) 재확인을 알립니다. 이 알림이 이 단계 동안 오면 D-17의 기준(`699fb87c`)이 바뀔 수 있습니다. 처리방침 개정이 필요해지면 사이트 출력이 바뀌는 푸시이므로, 그때 열린 스토어 심사가 있으면 D-14에 걸립니다. 알림이 오면 이 단계의 계획과 순서를 다시 봅니다.

### Reviewed Todos (not folded)
- **스토어 정식 공개 전에 정식 법률 검토 받기** (`.planning/todos/pending/2026-12-01-prelaunch-legal-review.md`): 시점이 「스토어 정식 공개 전」으로 정해져 있고(2026-12-01), Phase 10은 제출 준비까지만 하므로 넣지 않았습니다.

</deferred>

---

*Phase: 10-submission-readiness*
*Context gathered: 2026-12-06*
