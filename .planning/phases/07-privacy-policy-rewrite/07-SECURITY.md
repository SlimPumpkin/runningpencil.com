---
phase: "07"
slug: "privacy-policy-rewrite"
status: verified
# threats_open = count of OPEN threats at or above workflow.security_block_on severity (the blocking gate)
threats_open: 0
asvs_level: 1
created: "2026-11-30"
---

# Phase 07 — Security

> Per-phase security contract: threat register, accepted risks, and audit trail.
> 근거: 계획 07-01~07-14의 `<threat_model>`(계획 단계에 작성, 51행·고유 ID 38개, `T-07-SC`는 14개 계획 공통). SUMMARY의 Threat Flags 절은 07-10·07-11·07-14 세 곳에 있고 모두 「없음」이다. 나머지 11개 SUMMARY에는 그 절이 없다.
> 이 단계에서 한 일: 처리방침 `/privacy-policy/`를 다시 써서 게시했고(사이트 푸시 1 `54e3bc9d12d8`), 데이터 목록 구간 B·G 기준으로 삭제 안내 다섯 줄을 보정했다(사이트 푸시 2 `e95432b9c76b`). 점검 스크립트에 9번 항목(처리방침 본문의 지원 이메일 경로·개인정보 보호책임자·위치정보관리책임자 줄, 검색 제외·임시 표시 없음)을 더했다(B1 `28520f62d05e`). 데이터 목록(구간 A~I, 앱 커밋 `f2c86631`로 재기준)·결정 목록·ROADMAP 게이트·원본 맵·두 CLAUDE.md·README를 고쳤다. 푸시는 세 번 했다: `54e3bc9d12d8`, `e95432b9c76b`, 점검·문서 `7fa681e80df4`.
>
> 검증은 ASVS L1(grep 수준)로 했다. gsd-security-auditor가 감사했고 감사 시점은 HEAD `90d5a6d7489d`, origin/main `7fa681e80df4`다. HEAD가 원격보다 앞선 커밋 6개는 모두 `.planning/`만 고쳤다. 증거는 `07-EVIDENCE.md`(EV)의 판정 줄, 저장소 파일과 git 객체, 앱 커밋 `f2c86631`의 코드(읽기만 함), 감사자의 재계수·음성 시험·재빌드다. 사실값(`_data/company.yml`)은 화면에 찍지 않고 키별 건수로만 셌다. 스크래치 도구는 `$W`, 앱 저장소는 `$APP`로 적는다. 감사자는 `$W`를 읽기만 했고 `refs/p7-scratch/*`(12개)를 건드리지 않았다. 재빌드·음성 시험·생성기 재실행은 감사자 스크래치의 `git archive` 사본과 임시 클론에서 했고, 끝난 뒤 저장소 `git status`는 비어 있었다.

---

## Trust Boundaries

| Boundary | Description | Data Crossing |
|----------|-------------|---------------|
| 로컬 `main` → 원격 `main` (배포) | 푸시가 곧 배포다. CI가 없어 pre-push 훅(점검 9번 포함)과 사람의 SHA 승인이 마지막 관문이다 (07-10·07-11·07-12·07-14) | 사이트 출력 전체 (공개) |
| `_data/company.yml` 값 → 출력 HTML | 빌드 때 Liquid가 값을 HTML로 내보낸다 (07-09) | 상호·대표자·지원 이메일·전화 (공개 의도) |
| 앱 코드·공식 문서 → 데이터 목록 → 원고 | 목록 문장이 처리방침에 그대로 나가 심사 제출 문서가 된다 (07-03·07-04·07-08) | 앱 데이터 처리 사실 |
| 이 저장소 → 앱 저장소 | 읽기만 한다 (07-01·07-07·07-08) | 코드 사실 (읽기) |
| 외부 공식 페이지 → 원고 | 데이터센터 나라와 구제기관 번호는 바뀔 수 있어 게시 직전에 다시 조회한다 (07-04·07-10) | 국외 이전 국가, 기관 연락처 |
| 사용자 콘솔 → 기록 | 콘솔 값은 사람이 옮긴다. 키·비밀은 넘어오지 않는다 (07-05) | 제공자 필수/선택, 콘솔 설정 |
| 외부 회사(네이버클라우드) 답 → 기록 | 출처를 함께 적는다 (07-05) | 처리 위치·계약 (모두 unknown) |
| 사용자 답 → 데이터 목록 → 원고 | 사실과 법적 구분이 심사 제출 문서로 나간다 (07-06) | 처리 근거, 관리적 조치 |
| 사용자 보고 → 기록 | 앱 작업이 끝났다는 보고는 07-08이 코드로 확인하기 전까지 사실로 쓰지 않는다 (07-07) | 앱 작업 해시·경로 |
| 스크래치 원고 → 승인 | 승인한 blob만 07-10 후보의 바탕이 된다 (07-09) | 처리방침 원고 |
| 스크래치 → 저장소 | 시험 원고·음성 객체는 `refs/p7-scratch/*`나 ref 없는 객체로만 들어가고 브랜치에 붙지 않는다 (07-01) | 시험 객체 |
| Phase 6 스크래치 → Phase 7 스크래치 | 승인된 Playwright 사본을 복사만 한다 (07-01) | 패키지 |
| 계획 문서 → 실행 | ROADMAP 게이트 표가 뒤 계획과 실행자가 따르는 정본이다 (07-02) | 게이트 |
| 문서 → 다음 단계 계획·실행 | CLAUDE.md와 원본 맵이 Phase 8·9의 규칙 원본이다 (07-13) | 작업 규칙 |

---

## Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation (계획) | Evidence | Status |
|-----------|----------|-----------|----------|-------------|-------------------|----------|--------|
| T-07-01 | Tampering | 기준 없이 판정 (회귀를 못 봄) | medium | mitigate | `BASE_SHA` 빌드와 `TREE`를 기록하고 뒤 계획이 같은 기준으로 비교한다 (07-01) | EV `## 07-01 기준` `BASE_SHA=256fa25e26d5`·`BASE_LIVE`·`APP_BASE`. `$W/base/TREE` = `256fa25e26d5^{tree}`(감사자 재확인). 07-08 스크래치 재확인 줄이 같은 비교를 다시 함 | closed |
| T-07-02 | Information Disclosure | 공개 저장소에 대표자·사업자등록번호·주소 값 노출 | high | mitigate | `vals` 기준(0건)을 세우고 문서 커밋·푸시 후보마다 같은 점검을 돌린다. 도구는 값을 찍지 않는다 (07-01) | EV 기준 `vals filled=3 emitted=3`·`leak .planning=0 messages=0`, 계획마다 같은 줄(07-02~07-14). 감사자 재계수(키별 건수만): `representative`·`biz_reg_no`·`address`가 HEAD `.planning` 파일 0, `.planning` 밖 추적 파일 0, BASE..HEAD 커밋별 패치(70커밋)의 추가 줄 0, 값이 들어가거나 빠진 커밋(`git log -S`) 0, 커밋 메시지 0, 미푸시 6커밋의 추가 줄·메시지 0. `_data/company.yml`은 그 범위에서 바뀌지 않음. `phone`은 값 없음 | closed |
| T-07-03 | Repudiation | 판정 도구가 아무것도 안 보고 통과 | medium | mitigate | 기준(FAIL)·양성(PASS)·음성(FAIL) 세 대조로 도구가 실제로 잡는지 보인다 (07-01) | EV `## 07-01 도구`: 기준 `FAIL pp draft`·`FAIL privacy`(rc=1), 양성 `PASS pp fixture`·`PASS privacy`(rc=0), 음성 `FAIL pp fixture`·`FAIL privacy`(rc=1). 도구 보정 뒤 같은 판정, `TOOLS_BASE=OK`. 시험 객체 `refs/p7-scratch/07-01-fix`·`07-01-neg` 있음 | closed |
| T-07-SC | Tampering | npm/pip/cargo installs | high | mitigate | 패키지를 설치하지 않는다. Phase 6에서 사람이 승인해 설치한 1.59.1 사본을 복사하고 버전을 확인한다. 사본이 없으면 멈춘다(새 설치는 blocking-human 승인이 필요) (07-01). 07-02~07-14는 「이 계획은 패키지를 설치하지 않는다」 | EV `PW_VERSION=1.59.1`·`PW_SOURCE=copy-p6`. 감사자: `$W/pw`의 `package.json`·`pnpm-lock.yaml`이 Phase 6 스크래치 사본과 바이트 같고(수정 시각도 같음, `cp -p`), 설치본 버전 1.59.1. BASE..HEAD `Gemfile`·`Gemfile.lock` 변경 0, 추적되는 패키지 매니페스트 0 | closed |
| T-07-04 | Repudiation | 낡은 게이트를 따른 커밋 (U3·U5·U7만 보고 처리방침 게시) | high | mitigate | ROADMAP을 게이트를 다루는 첫 문서 커밋으로 고치고 verify가 D-28 열 가지와 옛 문장 부재를 본다 (07-02) | `ROADMAP_SHA=8f86a5dbfbbe`(`.planning/ROADMAP.md` 한 파일, 부모 `cb1df190a19d`). BASE부터 그 앞까지 ROADMAP을 고친 커밋은 `3a2be42`(진행 수 두 줄)뿐. HEAD ROADMAP Phase 7 External gates 줄에 D-28 ①…⑩과 `D-07(①~⑤)` 있음, 옛 문장 「보호책임자 값이 들어온 뒤」 0 | closed |
| T-07-05 | Information Disclosure | 결정 기록에 사업자 값 기재 | medium | mitigate | 키 이름과 결정 번호로만 적는다(07-01 「공개 저장소다」). 계획 끝 문서 커밋 전 값 누출 점검 (07-02) | EV `## 07-02 결정 목록` `leak .planning=0 messages=0`. 감사자 재계수는 T-07-02와 같음(DECISIONS·USER-TASKS를 포함한 `.planning` 0) | closed |
| T-07-06 | Repudiation | 처리방침이 앱의 실제 처리와 다름 (심사 반려·법적 위험) | high | mitigate | 사실마다 기준 앱 커밋의 경로:행이나 공식 문서 URL·조회일을 `SRC` 줄로 남기고, 확인하지 못한 사실은 쓰지 않는다 (07-03) | EV `SRC` 67줄(앱 커밋 경로:행 40, 공식 문서 URL·조회일 5, 07-08 항목·메뉴 21, 결정 1), `OK trace inventory-rows=93 paired=83 excluded=10 unpaired=0`. 확인하지 못한 네이버클라우드 칸(처리 위치·지도 SDK 전송 항목·보유 기간·API HUB 처리 위치·네이버㈜)은 쓰지 않았다(국외 이전·보유 기간·항목 표에 행 없음). 위수탁 계약 여부(`NCP_DPA=unknown`)가 확인되지 않은 채 처리 위탁 표에 네이버클라우드 한 행(확인된 용도 「지도 표시, 주소·장소 검색」)이 남은 것은 사용자 지시 `NCP_DIRECTIVE`(확인된 이용 사실만 씀)와 07-09 승인의 결과다(참고 참조). 데이터 목록 기준 앱 커밋 `f2c86631` | closed |
| T-07-07 | Repudiation | 보호 수준을 부풀린 조치 문장 (솔트 없는 해시) | medium | mitigate | 해시 행 표현을 고정하고 verify가 그 행에서 부풀린 낱말 부재를 본다 (07-03) | 데이터 목록 구간 I (마) 행이 솔트 없음을 적고 처리방침 표현을 「변환한 값」까지로 묶음, 그 행에 「암호화」·「가명」 0. 처리방침 「변환한 값」 3곳, 해시 줄에 「암호화」·「가명」 0, 「가명」 전체 0 | closed |
| T-07-08 | Tampering | `_data` 값의 HTML 주입 | medium | mitigate | 모든 출력에 `\| escape`, 07-09 변형 빌드 `escape`로 확인 (07-04) | `privacy-policy/index.html`의 `site.data.company.*` 출력 11곳 모두 `\| escape`(삭제 안내 8/8, 푸터 7/7). EV `OK variant escape esc=1 raw=0`(07-09), `OK variant3 escape esc=1 raw=0`(07-14, 라이브 SHA) | closed |
| T-07-09 | Repudiation | 게이트 답 없이 짐작한 문장이 원고에 남음 | high | mitigate | 게이트 자리를 표식으로 두고 `final` 모드가 표식 0을 요구한다(07-10 후보) (07-04) | 표식 꼴 `@@GATE:<n>@@`·`@@DATE@@`(07-04 context). EV 게이트 표식 수 38→23→3→0(07-04·07-06·07-07·07-08), 07-10 후보 `OK pp markers gates=0 date=0 … file-date=0`·`PASS pp final`. HEAD 처리방침 `@@` 0. 승인 blob과 게시 blob의 차이는 날짜 네 줄뿐(T-07-22) | closed |
| T-07-10 | Repudiation | 국외 이전 국가가 낡음 | medium | mitigate | 조회일을 함께 적고 게시 직전에 다시 조회한다(D-28 ⑩, 07-10) (07-04) | EV `## 07-10 후보` 재조회 `DC_RECHECK=same`·`REMEDY_RECHECK=same`·`DC_CHECKED=2026년 11월 30일`(게시일과 같음). 처리방침 국외 이전 표에 14개국과 「2026년 11월 30일 조회」, 「~등」 축약 0 | closed |
| T-07-11 | Repudiation | 짐작한 필수/선택·처리 위치가 심사 제출 문서에 실림 | high | mitigate | 답 표식 꼴을 verify가 보고, 확인하지 못한 칸은 사용자 지시나 보류로만 넘긴다 (07-05) | EV `## 07-05 콘솔 답` `PROV_*` 여섯 줄과 값마다의 갈래(A 콘솔에서 읽음 ~ D 권고 뒤 사용자 선택), `## 07-05 네이버클라우드 답` `NCP_*=unknown`·`NCP_ANSWERS=user-directed`·`NCP_DIRECTIVE`. 처리방침 제공자 표 필수/선택 칸이 `PROV_*`와 같음(네이버 「별명」은 「닉네임」으로 표기, EV 07-06에 기록). 네이버클라우드 미확인 칸은 쓰지 않음 | closed |
| T-07-12 | Information Disclosure | 콘솔 키·계정 주소가 공개 저장소에 기록됨 | medium | mitigate | 받을 것을 값 꼴로 한정하고 화면 캡처·키를 받지 않는다 (07-05) | EV `OK home=0 email=0`(07-05·07-06). 감사자 재계수(커밋별 패치 기준): BASE..HEAD 추가 줄의 이메일 꼴은 시험용 가짜 주소(`example.invalid`) 1건뿐, 메시지의 이메일 꼴은 attribution `noreply`뿐, 토큰 꼴(API 키·GitHub·Slack·AWS·개인 키) 0, 추가된 이미지·캡처 파일 0 | closed |
| T-07-13 | Repudiation | 처리 근거·법적 구분을 계획자·실행자가 정함 | high | mitigate | 선택지를 같은 무게로 보이고 사용자 답 표식만 쓴다. 법률 검토 전 초안이라는 사실을 함께 보인다 (07-06) | EV `## 07-06 처리 근거` 「묻는 과정」: 초안이라는 사실과 D-33 어긋남을 먼저 보임(`F7_NOTED=yes`), 선택지를 같은 무게로 출처와 함께 보이고 권고하지 않음. `BASIS=proposal`·`DISCONNECT=user-request`·`REFUSAL=proposal`·`NAVER_CORP_CLASS=not-listed`는 사용자 답 | closed |
| T-07-14 | Repudiation | 하지 않는 안전 조치를 처리방침에 적음 | high | mitigate | `yes` 답만 데이터 목록에 옮긴다(07-07). verify가 답 표식을 본다 (07-06) | EV `ADM_1`·`ADM_3`·`ADM_6`=yes, `ADM_2`·`ADM_4`·`ADM_5`·`ADM_7`·`ADM_8`·`PHYS_*`=no. 데이터 목록 구간 I 관리적 3행(자·차·카)과 물리적 「없음」 2행(타·파), no 답 조치는 행 없음. 처리방침 관리적·물리적 5줄이 같고, 2단계 인증·내부관리계획·접속기록·「3년」·「1년」 낱말 0 | closed |
| T-07-15 | Information Disclosure | 결정 목록·기록에 사업자 값 기재 | medium | mitigate | 문서 커밋 전 값 누출 점검 (c) (07-06) | EV `## 07-06 반영`·`## 07-06 관리적 조치` `leak(c) staged=0`. 감사자 재계수는 T-07-02와 같음 | closed |
| T-07-16 | Repudiation | 하지 않는 조치·없는 거부 방법을 처리방침에 적음 | high | mitigate | `yes` 답만 구간 I에 옮기고(행 수 = yes 수), 거부 메뉴는 07-08이 코드에서 확인한 뒤 채운다 (07-07) | EV `## 07-07 반영` `OK inv adm rows=5 expected=5`. 기대 수는 07-07 계획 Task 1 4번의 정의 「(`ADM_<n>=yes` 수) + 2」(물리적 행 둘)이고, `ADM_1`·`ADM_3`·`ADM_6` yes 3 + 물리적 「없음」 2(타·파)다. 거부 메뉴는 07-08 `APP_MENU_*`(AW의 ARB 글자) 뒤에 채움: `OK draft4 menu analytics`·`marketing`·`transfer-refusal` | closed |
| T-07-17 | Spoofing | 「끝났다」는 말만으로 앱 게이트 통과 | medium | mitigate | 해시·경로를 받아 07-08이 읽기 전용으로 확인한다 (07-07) | EV `APP_WORK_HEAD=f2c86631410f`·`APP_ITEM_1~5` 경로. 07-08 `OK app head descends 92e986c3`, 항목 ①~⑤ OK 줄과 SRC 줄(②는 「실행할 때 다시 부름」이 코드에 없어 FAIL로 멈춘 뒤 사용자 결정 `APP_ITEM2_BASIS=accept-sdk`). 감사자: `$APP`에서 `f2c86631`이 커밋이고 `92e986c3`의 후손 | closed |
| T-07-18 | Repudiation | 앱에 없는 거부 방법·메뉴를 처리방침이 약속 | high | mitigate | 항목 다섯을 `AW` 코드에서 확인하고 메뉴는 ARB 글자 그대로 쓴다. 다르면 멈춘다 (07-08) | EV `APP_FACTS=OK`, `APP_MENU_ANALYTICS`·`APP_MENU_MARKETING`과 ARB `SRC menu` 4줄. 감사자 재확인(`$APP` `f2c86631`, 읽기만): ARB 244·625·626·628행 글자가 처리방침 「설정 → 개인정보 → 분석 · 오류 정보 보내기」(2곳)·「설정 → 개인정보 → 마케팅 정보 수신」(1곳)과 같음, `lib`의 수집 설정 호출 6줄 | closed |
| T-07-19 | Repudiation | 광고 식별자·연령·성별을 모으는데 처리방침에 없음 | high | mitigate | Android 광고 ID 끔(매니페스트 값 false)과 iOS가 IDFA를 읽을 수 없음을 `AW`의 커밋 사실로 확인한다(D-37). 하나라도 깨지면 멈춘다. 연령·성별·관심분야는 Google 신호가 꺼진 경우에만 뺀다 (07-08) | 감사자 재확인(`$APP` `f2c86631`): 매니페스트 72-73행 `google_analytics_adid_collection_enabled` false, Facebook 키 넷(매니페스트 64-68행, `Info.plist` 91-94행) false, iOS 세 사실은 T-07-37. EV `G5_SIGNALS=off` → `AGE_GENDER=excluded`. 처리방침 「광고」·「IDFA」·「연령」·「성별」·「관심」 0 | closed |
| T-07-20 | Tampering | 재기준 누락으로 낡은 행 번호·사실이 남음 | medium | mitigate | 근거 경로 전체로 `92e986c3..AW` 차이를 돌리고 인용 수를 기록한다 (07-08) | EV `## 07-08 재기준`: 근거 경로 93개로 차이(바뀐 경로 6), `REBASE_CITES checked=41 fixed=34`, `REBASE7_SHA=e5ffd52789c1`. 데이터 목록 머리의 기준 앱 커밋 `f2c86631` | closed |
| T-07-21 | Tampering | `_data` 값의 HTML 주입 | medium | mitigate | 변형 `escape`에서 `esc=1 raw=0`을 확인한다 (07-09) | EV `OK variant escape esc=1 raw=0`(07-09)·`OK variant3 escape esc=1 raw=0`(07-14). 원본 출력 11/11 `\| escape`(T-07-08) | closed |
| T-07-22 | Repudiation | 승인하지 않은 글이 게시됨 | high | mitigate | 승인 blob을 40자리로 남기고 07-10 후보가 날짜 줄만 다른지 본다 (07-09) | EV `## 07-09 승인`: Task 3 blocking-human checkpoint에서 미리보기 전문·대조표·공개 앵커 17개를 보였고 사용자가 `approve`를 입력함(실행자는 고르거나 권하지 않음), `DRAFT_APPROVED=d35e064c144addfc2bd0449f2e4550d0a812996b`. 07-10 `OK cand blob = approved + date`. 감사자: 그 blob과 `54e3bc9d12d8:privacy-policy/index.html`의 차이는 네 덩이(front matter `updated`, 국외 이전 조회일, 시행일 문장, 변경 이력 첫 줄)뿐. 처리방침 blob이 `54e3bc9d12d8`·`e95432b9c76b`·`7fa681e80df4`·HEAD에서 같음(`f82782242698`) | closed |
| T-07-23 | Information Disclosure | 변형 빌드·기록에 실제 사업자 값 | medium | mitigate | 가짜 값만 쓰고 `OK variant no-real-values`로 확인한다 (07-09) | EV `OK variant no-real-values`(07-09). 감사자: `$W/v-*`·`$W/v3-*` 변형 빌드 열둘에서 대표자·사업자등록번호·주소 값이 든 파일 0 | closed |
| T-07-24 | Repudiation | 승인하지 않은 글·SHA가 배포됨 | high | mitigate | 후보 blob 차이를 허용한 줄로 묶고, 승인 표식 = 후보 = 푸시 SHA를 verify가 본다. 무커밋 규칙으로 HEAD가 움직이지 않게 한다 (07-10) | EV `## 07-10 승인`: Task 2 blocking-human checkpoint에서 사용자가 2026-11-30에 push를 고름(이 SHA의 푸시 한 번에만 씀). `PP_CAND` = `PP_APPROVED` = `PP_SHA` = `54e3bc9d12d8`, `OK nocommit 07-10-t1/t2 head=ca0fe29ab297`, `OK origin = pp-prev`, `OK ff main = cand`. 감사자: `54e3bc9d12d8`의 부모는 `ca0fe29ab297` 하나이고 origin/main first-parent 위에 있음, BASE..HEAD merge 커밋 0 | closed |
| T-07-25 | Denial of Service | 깨진 HTML·문서 누락이 라이브에 감 | high | mitigate | 후보의 스크립트 사본 check-site, 실제 훅 경로, 배포 뒤 다섯 문서 바이트 비교, 실패하면 `<rollback_procedure>` (07-10) | 07-10 계획 `<rollback_procedure>`. EV 후보 `PASS pp final`·`OK hook cand pass`, 라이브 다섯 문서 `200 … bytes=same`. 감사자: `core.hooksPath=.githooks`, HEAD·origin/main check-site 통과, 감사 시점 라이브 다섯 URL 200·제목 일치·origin/main 재빌드와 바이트 같음 | closed |
| T-07-26 | Information Disclosure | 푸시 범위의 기록·메시지에 사업자 값·로컬 경로 | high | mitigate | 범위 값 누출 점검과 로컬 경로 점검 (07-10) | EV `## 07-10 후보` `leak range .planning=0 messages=0`·`OK localpaths 0`. 감사자 재계수: BASE..HEAD 커밋별 추가 줄·커밋 메시지에 홈 경로·사용자 경로·임시 폴더 경로 0, 사업자 값은 T-07-02 | closed |
| T-07-27 | Repudiation | 삭제 안내와 처리방침의 제공자 항목이 다름 | medium | mitigate | 두 문서 모두 데이터 목록 구간 B 글자를 쓴다. verify가 세 문장을 글자로 본다 (07-11) | 삭제 안내에 07-11 verify의 세 문장(Google·Apple·Facebook 「… 계정의 회원번호, …」) 각 1회, `<li>공개하지 않은 코스</li>` 1, 「검수 대기」 0. 처리방침 제공자 표의 Google·Apple·Facebook 받는 항목이 회원번호부터 시작. 데이터 목록 구간 B의 세 행에 회원번호. EV `OK dd words oldstate=0 member=google,apple,facebook` | closed |
| T-07-28 | Denial of Service | 보정이 삭제 안내 앵커·점검 8번을 깸 | high | mitigate | 앵커 순서 verify, 후보 스크립트 사본 check-site, 라이브 앵커 32줄, 실패면 되돌리기 (07-11) | 07-11 계획 `<rollback_procedure>`. EV `OK dd diff lines=5`, `OK hook dd pass`, 후보·라이브 `PASS deletion`, `LIVE_DD=OK`. 감사자: 원본과 라이브 삭제 안내의 앵커 순서 request,location,google,apple,facebook,kakao,naver,line, HEAD check-site 8번 통과 | closed |
| T-07-29 | Denial of Service | `representative`·`support_email` 값이 지워져 보호책임자·연락처가 빠진 처리방침이 배포됨 | high | mitigate | 9번이 두 책임자 줄과 본문 mailto를 보고, 음성 시험 객체로 거부를 증명한다 (07-12) | `scripts/check-site.sh` 9번(161-190행), `.githooks/pre-push`, `core.hooksPath=.githooks`. EV `GUARD9=OK`·`HOOK9=OK`. 감사자가 HEAD 스크립트로 다시 돌림: 음성 객체 일곱(검색 제외 둘·임시 표시·대표자 값 삭제 둘·지원 이메일 값 삭제·U10) 모두 실패하고 해당 항목 줄을 냄. 감사자 임시 클론 시험: 처리방침 본문 mailto 세 곳만 지우고 푸터 mailto를 남겨도 실패, 「개인정보 보호책임자: 」 글자만 바꿔도 실패(목차·제목의 같은 낱말로 거짓 통과하지 않음), 바탕은 통과 | closed |
| T-07-30 | Repudiation | 점검 grep 오류가 통과로 읽힘 | medium | mitigate | 종료 코드 2 이상을 실패로 센다(6·7·8번 규칙) (07-12) | 9번 항목에 grep 종료 코드 `-gt 1` 분기 다섯과 awk 종료 코드 확인 하나(169-189행), 6·7·8번과 같은 꼴. EV `OK bash32 main pass`(macOS `/bin/bash` 3.2) | closed |
| T-07-31 | Repudiation | 두 CLAUDE.md 방침 구간이 서로 다름 | medium | mitigate | 같은 커밋에서 고치고 verify가 두 구간을 글자로 비교한다 (07-13) | 두 파일의 마지막 변경 커밋이 같은 `890a39b6cf87`(`DOCS_CLAUDE_SHA`), EV `OK policy identical`. 감사자: 방침 구간 31줄이 두 파일에서 바이트 같음(`.claude/CLAUDE.md` 생성 구간 머리 주석 앞까지) | closed |
| T-07-32 | Tampering | `.claude/CLAUDE.md` 생성 구간 손 편집 | low | mitigate | 생성기로만 만들고 verify가 재생성 사본과 바이트를 비교한다 (07-13) | EV `OK regenerated`·`OK regen still same`. 감사자: HEAD를 `git archive`로 푼 사본에서 `generate-claude-md`를 돌린 결과가 `.claude/CLAUDE.md`와 바이트 같음(저장소는 건드리지 않음) | closed |
| T-07-33 | Information Disclosure | 문서에 사업자 값·로컬 경로 | medium | mitigate | 값 누출·로컬 경로 점검을 계획 범위로 돌린다 (07-13) | EV `## 07-13 나머지` `leak .planning=0 messages=0`·`OK localpaths 0`. 감사자: 07-13이 고친 두 CLAUDE.md·README·원본 맵을 포함한 BASE..HEAD 커밋별 추가 줄에 사업자 값 0, 로컬 경로 0 | closed |
| T-07-34 | Denial of Service | 문서·점검 푸시가 사이트 출력을 바꿈 | medium | mitigate | 범위에 사이트 파일 0과 빌드 출력 `diff -r` 빈 출력을 확인하고, 배포 뒤 바이트 비교, 실패면 되돌리기 (07-14) | EV `OK p3 scope files=17 site=0`·`OK p3 output same as live`·`LIVE_P3=OK`(다섯 문서 `bytes=same`), 07-14 계획 `<rollback_procedure>`. 감사자: `e95432b9c76b..7fa681e80df4`의 `.planning` 밖 변경은 두 CLAUDE.md·`README.md`·`scripts/check-site.sh`(모두 빌드 밖), 두 커밋의 빌드 출력 `diff -r` 빈 출력 | closed |
| T-07-35 | Information Disclosure | 공개되는 문서·메시지에 사업자 값·로컬 경로 | high | mitigate | 범위 값 누출·로컬 경로 점검 (07-14) | EV `## 07-14 후보` `leak range .planning=0 messages=0`·`OK localpaths 0`(범위 `e95432b9c76b..7fa681e80df4`). 감사자 재계수는 HEAD까지 커밋별 패치로(아직 푸시하지 않은 `.planning` 6커밋 포함): 사업자 값 0, 로컬 경로 0, 토큰 꼴 0 | closed |
| T-07-36 | Repudiation | 앱에 없는 동의(개인위치정보 수집 동의 등)나 데이터 목록에 없는 제3자 제공을 처리방침이 근거로 적음 | high | mitigate | Task 1 5번이 `INV_E_SHA` 데이터 목록의 동의 키·처리 행과 대조해 `CHECK basis` 줄을 남기고, `in-app=no`면 원고를 채우기 전에 멈춰 사용자에게 다시 묻는다. verify가 `mismatches=0`을 요구한다 (07-07) | EV `## 07-07 반영`: 처음 `LOC_BASIS`(개인위치정보 수집 동의 포함)가 `in-app=no`로 멈춤(그 줄은 `HOLD1_`로 무효), 사용자가 다시 답해 `LOC_BASIS=①4호`, `OK basis-vs-inventory checked=5 mismatches=0`. 처리방침 위치 기록 근거 「제15조제1항제4호」, 「개인위치정보 수집 동의」·「제18조」 0. 감사자: `$APP` `f2c86631` `firestore.rules` `termsShape` 키는 version·service·privacy·marketing·acceptedAt뿐 | closed |
| T-07-37 | Repudiation | iOS 앱이 IDFA를 읽을 수 있는 채로 처리방침이 광고 식별자를 적지 않음 | high | mitigate | Task 2는 iOS에 대해 사용자 말을 근거로 받지 않는다. 07-08 Task 1이 `AW`에서 최소 iOS 14.5 이상, `ios/`에 `NSUserTracking` 키 없음, ATT 요청 코드·패키지 없음을 기계로 확인하고, 하나라도 깨지면 멈춘다(D-37, D-32) (07-07) | EV `OK app item 4 ga-adid=off ios-idfa=unreadable ios-min=15.6 tracking-desc=0 att-refs=0`. 감사자 재확인(`$APP` `f2c86631`, 읽기만): `ios/`의 `IPHONEOS_DEPLOYMENT_TARGET` 12줄 모두 15.6, `NSUserTracking` 없음(종료 코드 1), ATT 식 없음(종료 코드 1) | closed |

*Status: open · closed · open — below high threshold (non-blocking)*
*Severity: critical > high > medium > low — only open threats at or above workflow.security_block_on count toward threats_open*
*Disposition: mitigate (implementation required) · accept (documented risk) · transfer (third-party)*

---

## Accepted Risks Log

| Risk ID | Threat Ref | Rationale | Accepted By | Date |
|---------|------------|-----------|-------------|------|

이 단계의 위협 목록에는 accept·transfer 처리가 없다. 38개 모두 mitigate다.

*Accepted risks do not resurface in future audit runs.*

---

## Security Audit Trail

| Audit Date | Threats Total | Closed | Open | Run By |
|------------|---------------|--------|------|--------|
| 2026-11-30 | 38 (계획 고유 ID 38, Flag 0) | 38 | 0 | gsd-security-auditor (ASVS L1) |

Unregistered flags: 없음. BASE..HEAD에서 `.planning` 밖에서 바뀐 파일은 `privacy-policy/index.html`·`data-deletion/index.html`·`scripts/check-site.sh`·`CLAUDE.md`·`.claude/CLAUDE.md`·`README.md` 여섯뿐이고, 새로 더한 파일은 모두 `.planning` 안이다. `_data/company.yml`·`_layouts`·`_includes`는 바뀌지 않았고 새 끝점·인증 경로·스키마·외부 스크립트는 없다.

참고(판정에 영향 없음):
- EV `## 07-10 라이브`의 `FAIL link www.kopico.go.kr default=400`·`FAIL link privacy.kisa.or.kr default=599`는 기본 요청 머리에 대한 서버 응답이고, T-07-25의 완화 조치(다섯 문서 바이트 비교)에 들지 않는다. 감사 시점에 브라우저 요청 머리로 처리방침의 외부 링크 다섯(구제기관 셋, Google 데이터센터 위치 페이지, Firebase 지원 문의 페이지)이 모두 200이었다.
- 처리방침의 「위치정보 동의 철회」(보유 기간 표, `#location` 파기 줄)는 처리 근거가 아니라 파기 계기이고, 삭제 안내 `#location`으로 이어진다. 그 절의 근거는 데이터 목록 구간 C(앱에 위치정보 동의만 끄는 설정이 없고 기기 위치 권한과 기록 삭제로 멈추거나 철회)다. T-07-36 판정에 영향이 없다.
- 지원 이메일 주소 문자열은 BASE에 이미 `.planning` 15개 파일에 있었고 Phase 7 추가 줄에는 0이다. 상호(`trade_name`)와 스토어 개발자 이름(`store_developer_name`)은 각각 공개된 운영사 이름·GitHub 조직 이름과 같아 누출 대상이 아니다. Phase 7 커밋별 추가 줄에 각각 2곳·8곳이 있고, 모두 결정 목록 U3 질문 행, 데이터 목록 Analytics 행·Analytics 계정 이름, 푸시 로그의 원격 주소다(같은 줄을 고친 커밋이 겹쳐 셈).
- dev Firebase 프로젝트 ID 문자열은 Phase 1부터 저장소에 있었고(BASE 3개 파일) 키나 비밀이 아니다. Phase 7에서는 `07-EVIDENCE.md` 한 파일에 더해졌다.
- `_data/company.yml`을 고친 음성 시험 객체(`9c0e1f898a6f`, `e4c4f66dc761`, `95fa18e92427`)는 ref 없이 로컬 객체 저장소에만 있다. 원격 ref는 `refs/heads/main` 하나다. 실제 값이 보이는 `$W/cap/` 캡처는 저장소 밖이고, BASE..HEAD에 더해진 이미지 파일은 0이다.
- 07-08 항목 ②는 「앱이 실행할 때 수집 설정을 다시 부른다」는 코드 사실이 없어 FAIL로 멈췄고, 사용자가 SDK가 값을 유지한다는 공식 문서에 기대는 `accept-sdk`를 골랐다. 처리방침은 오류 보고가 「다음에 실행할 때부터」 멈춘다고만 적는다. 앱 스위치 표시값과 SDK 안 값이 이론상 어긋날 수 있다는 점은 EV에 「처리방침에 쓰지 않는 확신 낮은 점」으로 남아 있다.
- 07-06이 07-09 승인 때 볼 것으로 남긴 두 곳(LINE 행의 「받는 항목」에 이메일이 남고 「필수/선택」 칸은 「이메일: 지금 받지 않음」, 위수탁 계약이 확인되지 않은 네이버클라우드 처리 위탁 행)은 07-09에서 보인 미리보기 전문에 들어 있었고 사용자가 `approve`했다. 승인 기록은 두 곳을 따로 짚지 않는다. 위수탁 계약 체결 여부(`NCP_DPA=unknown`)와 법적 구분은 법률 검토 전 초안 범위로 남는다.
- 07-10·07-11·07-14 승인은 모두 blocking-human checkpoint에서 사용자가 고른 push이고, 오케스트레이터가 자기 의견이라고 표시한 권고를 붙였다(EV 각 「답이 나온 과정」). 승인마다 그 SHA의 푸시 한 번에만 쓴다고 적혀 있다.
- `.planning/codebase/STRUCTURE.md`의 삭제 안내 noindex 줄 미갱신(`deferred-items.md`, 07-13)은 문서 정확성 항목이고 위협 목록 밖이다.

---

## Sign-Off

- [x] All threats have a disposition (mitigate / accept / transfer) — 38개 모두 mitigate
- [x] Accepted risks documented in Accepted Risks Log — 해당 없음
- [x] `threats_open: 0` confirmed
- [x] `status: verified` set in frontmatter

**Approval:** verified 2026-11-30

## Security Audit 2026-11-30

| Metric | Count |
|---|---|
| Threats found | 38 |
| Closed | 38 |
| Open | 0 |
