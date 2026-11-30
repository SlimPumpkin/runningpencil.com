# Phase 7 검증 기록

공개 저장소 규칙 (Phase 5 D-02):
- `_data/company.yml`의 값(상호·대표자·사업자등록번호·주소·지원 이메일·전화·스토어 개발자 이름)은 이 파일에 적지 않는다. 키 이름(`site.data.company.<키>`)으로만 가리킨다.
- 행이 있다/없다, 건수, 사용자 대조 결과만 적는다.
- 스크래치는 `$W`, 앱 저장소는 `$APP`으로 적고, 해시는 12자리로 적는다. 로컬 경로·토큰·계정 이메일은 적지 않는다.

표식 줄 규칙:
- 표식 줄은 줄 머리부터 `이름=값`으로 쓴다. 읽을 때는 줄 머리가 정확히 그 이름인 줄만 읽는다.
- 보류·중단된 시도의 표식은 줄 머리에 `HOLD<n>_`을 붙여 무효로 하고, 구간 머리 `## 07-NN …`을 `## (보류 <n>) 07-NN …`으로 바꾼다.
- `OK …`·`FAIL …` 판정 줄은 그 계획 구간 안에서만 읽는다.

## 07-01 기준

BASE_SHA=256fa25e26d5
BASE_LIVE=a7e96c9c4201
APP_BASE=86f88157b3dc

```
OK scratch beside-repo
check-site: 통과 (커밋 256fa25e26d5, jekyll 3.10.0)
OK HTTP / 200 title=러닝펜슬 - 달리고 걷는 길이 아트가 됩니다
OK HTTP /privacy-policy/ 200 title=개인정보처리방침 - 러닝펜슬
OK HTTP /terms/ 200 title=서비스 이용약관 - 러닝펜슬
OK HTTP /data-deletion/ 200 title=데이터 삭제 안내 - 러닝펜슬
OK HTTP /support/ 200 title=고객 지원 - 러닝펜슬
OK base privacy robots=1 temp=1 u10=15 docmailto=0 ids=0 srcvalues=1
appcheck7 86f88157b3dc fb-autolog-android=0 fb-adid-android=0 fb-autolog-ios=0 fb-adid-ios=0 ga-adid-android=0 collection-calls=0 privacy-url=0 ios-min=15.6 ios-tracking-desc=0 ios-att-refs=0
vals filled=3 emitted=3
leak .planning=0 messages=0
OK site-clean 07-01-t1 256fa25e26d5
```

- 앱 HEAD는 계획 때(`645a5b4efa9e`, iOS 세 필드는 `bdaff01f9f53`)보다 앞선 `86f88157b3dc`이다. 받은 값을 그대로 적었다. D-07 앱 작업 전이라 앞 다섯 값은 0이다.

## 07-01 도구

PW_VERSION=1.59.1
PW_SOURCE=copy-p6

- Playwright는 설치하지 않았다. Phase 6 스크래치 `pw/`의 `package.json`·`pnpm-lock.yaml`·`node_modules`를 `cp -pR`로 `$W/pw/`에 복사했고 `p6-deletion.mjs`도 복사했다(고치지 않음).
- 기준 처리방침(`BASE_SHA` 빌드) 음성 판정: `bash "$W/p7-check.sh" "$W/base/site/privacy-policy/index.html" privacy-policy/index.html draft`

```
FAIL pp structure ids=0 order=differs h2first=6 numbered=0 toc=0/0
FAIL pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=15 robots=1 temp=1 placeholder=0
FAIL pp figures 0/0
OK pp markers gates=0 date=0 gate-ids=
FAIL pp PRIV-01 section=missing(items)
FAIL pp PRIV-02 missing=section=missing(purpose),section=missing(retention),section=missing(destruction)
FAIL pp PRIV-03 section=missing(processors)
FAIL pp PRIV-04 section=missing(transfer)
FAIL pp PRIV-05 section=missing(security)
FAIL pp PRIV-06 section=missing(rights) mailto=0
FAIL pp PRIV-07 officer=0 section=missing(officer)
FAIL pp PRIV-08 section=missing(auto-collection)
FAIL pp PRIV-09 section=missing(children)
FAIL pp PRIV-10 section=missing(providers)
FAIL pp PRIV-11 section=missing(history)
FAIL pp D-30 locofficer=0 section=missing(location)
FAIL pp D-34 section=missing(remedies)
skip pp D-31
FAIL pp source values=1 refs=0
FAIL pp draft
rc=1
```

- 기준 처리방침 음성 판정: `serve base 4701` 뒤 `pnpm --dir "$W/pw" exec node p7-privacy.mjs http://127.0.0.1:4701`

```
FAIL chromium 375 privacy robots=1
FAIL chromium 375 privacy ids=0 order=set-differs missing=contents,purpose,items,providers,children,retention,destruction,third-party,processors,transfer,location,security,auto-collection,rights,officer,remedies,history extra=-
FAIL chromium 375 privacy toc=0 matched=0
FAIL chromium 375 anchor contents missing
FAIL chromium 375 anchor purpose missing
FAIL chromium 375 anchor items missing
FAIL chromium 375 anchor providers missing
FAIL chromium 375 anchor children missing
FAIL chromium 375 anchor retention missing
FAIL chromium 375 anchor destruction missing
FAIL chromium 375 anchor third-party missing
FAIL chromium 375 anchor processors missing
FAIL chromium 375 anchor transfer missing
FAIL chromium 375 anchor location missing
FAIL chromium 375 anchor security missing
FAIL chromium 375 anchor auto-collection missing
FAIL chromium 375 anchor rights missing
FAIL chromium 375 anchor officer missing
FAIL chromium 375 anchor remedies missing
FAIL chromium 375 anchor history missing
FAIL chromium 1280 privacy robots=1
FAIL chromium 1280 privacy ids=0 order=set-differs missing=contents,purpose,items,providers,children,retention,destruction,third-party,processors,transfer,location,security,auto-collection,rights,officer,remedies,history extra=-
FAIL chromium 1280 privacy toc=0 matched=0
FAIL chromium 1280 anchor contents missing
FAIL chromium 1280 anchor purpose missing
FAIL chromium 1280 anchor items missing
FAIL chromium 1280 anchor providers missing
FAIL chromium 1280 anchor children missing
FAIL chromium 1280 anchor retention missing
FAIL chromium 1280 anchor destruction missing
FAIL chromium 1280 anchor third-party missing
FAIL chromium 1280 anchor processors missing
FAIL chromium 1280 anchor transfer missing
FAIL chromium 1280 anchor location missing
FAIL chromium 1280 anchor security missing
FAIL chromium 1280 anchor auto-collection missing
FAIL chromium 1280 anchor rights missing
FAIL chromium 1280 anchor officer missing
FAIL chromium 1280 anchor remedies missing
FAIL chromium 1280 anchor history missing
FAIL webkit 375 privacy robots=1
FAIL webkit 375 privacy ids=0 order=set-differs missing=contents,purpose,items,providers,children,retention,destruction,third-party,processors,transfer,location,security,auto-collection,rights,officer,remedies,history extra=-
FAIL webkit 375 privacy toc=0 matched=0
FAIL webkit 375 anchor contents missing
FAIL webkit 375 anchor purpose missing
FAIL webkit 375 anchor items missing
FAIL webkit 375 anchor providers missing
FAIL webkit 375 anchor children missing
FAIL webkit 375 anchor retention missing
FAIL webkit 375 anchor destruction missing
FAIL webkit 375 anchor third-party missing
FAIL webkit 375 anchor processors missing
FAIL webkit 375 anchor transfer missing
FAIL webkit 375 anchor location missing
FAIL webkit 375 anchor security missing
FAIL webkit 375 anchor auto-collection missing
FAIL webkit 375 anchor rights missing
FAIL webkit 375 anchor officer missing
FAIL webkit 375 anchor remedies missing
FAIL webkit 375 anchor history missing
FAIL webkit 1280 privacy robots=1
FAIL webkit 1280 privacy ids=0 order=set-differs missing=contents,purpose,items,providers,children,retention,destruction,third-party,processors,transfer,location,security,auto-collection,rights,officer,remedies,history extra=-
FAIL webkit 1280 privacy toc=0 matched=0
FAIL webkit 1280 anchor contents missing
FAIL webkit 1280 anchor purpose missing
FAIL webkit 1280 anchor items missing
FAIL webkit 1280 anchor providers missing
FAIL webkit 1280 anchor children missing
FAIL webkit 1280 anchor retention missing
FAIL webkit 1280 anchor destruction missing
FAIL webkit 1280 anchor third-party missing
FAIL webkit 1280 anchor processors missing
FAIL webkit 1280 anchor transfer missing
FAIL webkit 1280 anchor location missing
FAIL webkit 1280 anchor security missing
FAIL webkit 1280 anchor auto-collection missing
FAIL webkit 1280 anchor rights missing
FAIL webkit 1280 anchor officer missing
FAIL webkit 1280 anchor remedies missing
FAIL webkit 1280 anchor history missing
FAIL privacy
rc=1
```

### 양성·음성 시험 객체 (Task 3)

FIX_OBJ=0c2ee926fd31
NEG_OBJ=d07c3dd21897

- 양성 원고 `$W/fix/privacy-policy.html`: 지금 처리방침 front matter에서 `updated`·`noindex`를 빼고, 본문을 소개 `<p>`(`trade_name`이 있을 때만) + 「원고 구조」 17개 `section`으로 바꿨다. `officer`·`location`에 대표자·이메일·전화 Liquid 줄, `processors`에 `figure` 감싼 2열 표 하나. 음성 원고 `$W/fix/privacy-neg.html`: `rights`의 `<p>`에 `class="x"`, `history` 구간 삭제.
- 두 객체는 `BASE_SHA` 위 `mkobj`로 만들었고 `refs/p7-scratch/07-01-fix`·`refs/p7-scratch/07-01-neg`에 붙였다(gc 방지, 푸시 안 함).
- `build fix`가 `$W/fix`를 통째로 지우므로 두 원고를 빌드 뒤 시험 객체에서 `git show`로 같은 경로에 되살렸다(내용은 객체 blob과 같다).
- 관찰(07-09 참고): 0열 `{% comment %}` 줄 바로 다음 줄을 `{%- if`로 시작해도, 주석 줄 앞 텍스트의 줄바꿈은 지워지지 않아 `officer` 출력의 `h2` 다음에 빈 줄이 하나 생긴다. 판정(`h2first`·`sect`)에는 영향이 없다.
- 도구 보정: 음성 판정 뒤 `p7-check.sh` structure의 목차 대조를 기대 목록이 아니라 출력의 실제 id(목차 뒤 16개)와 맞추도록 고쳤다(음성에서 `toc=16/15`). 기준 처리방침 structure 줄은 고친 뒤에도 위와 같다.

```
check-site: 통과 (커밋 0c2ee926fd31, jekyll 3.10.0)
check-site: 통과 (커밋 d07c3dd21897, jekyll 3.10.0)
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 1/1
OK pp markers gates=0 date=0 gate-ids=
skip pp PRIV-01
skip pp PRIV-02
skip pp PRIV-03
skip pp PRIV-04
skip pp PRIV-05
skip pp PRIV-06
OK pp PRIV-07 officer=1
skip pp PRIV-08
skip pp PRIV-09
skip pp PRIV-10
skip pp PRIV-11
OK pp D-30 locofficer=1
skip pp D-34
skip pp D-31
OK pp source values=0 refs=16
PASS pp fixture
rc=0
FAIL pp structure ids=16 order=differs h2first=16 numbered=15 toc=16/15
FAIL pp rules class=1 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 1/1
OK pp markers gates=0 date=0 gate-ids=
skip pp PRIV-01
skip pp PRIV-02
skip pp PRIV-03
skip pp PRIV-04
skip pp PRIV-05
skip pp PRIV-06
OK pp PRIV-07 officer=1
skip pp PRIV-08
skip pp PRIV-09
skip pp PRIV-10
skip pp PRIV-11
OK pp D-30 locofficer=1
skip pp D-34
skip pp D-31
OK pp source values=0 refs=16
FAIL pp fixture
rc=1
FAIL pp structure ids=0 order=differs h2first=6 numbered=0 toc=0/0
FAIL pp draft
```

- 양성 `serve fix 4702` 뒤 `p7-privacy.mjs http://127.0.0.1:4702`

```
OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=1/1 overflow=0
OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok-end
OK chromium 375 anchor history ok-end
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=1/1 overflow=0
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok
OK chromium 1280 anchor remedies ok-end
OK chromium 1280 anchor history ok-end
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=1/1 overflow=0
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok-end
OK webkit 375 anchor history ok-end
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=1/1 overflow=0
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok
OK webkit 1280 anchor remedies ok-end
OK webkit 1280 anchor history ok-end
PASS privacy
rc=0
```

- 음성 `serve neg 4702` 뒤 `p7-privacy.mjs http://127.0.0.1:4702`

```
FAIL chromium 375 privacy ids=16 order=set-differs missing=history extra=-
OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok-end
FAIL chromium 375 anchor history missing
FAIL chromium 1280 privacy ids=16 order=set-differs missing=history extra=-
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok-end
OK chromium 1280 anchor remedies ok-end
FAIL chromium 1280 anchor history missing
FAIL webkit 375 privacy ids=16 order=set-differs missing=history extra=-
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok-end
FAIL webkit 375 anchor history missing
FAIL webkit 1280 privacy ids=16 order=set-differs missing=history extra=-
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok-end
OK webkit 1280 anchor remedies ok-end
FAIL webkit 1280 anchor history missing
FAIL privacy
rc=1
```

TOOLS_BASE=OK

```
OK site-clean 07-01-t3 256fa25e26d5
```

### 도구 보정 (계획 끝 검토 뒤)

- `p7-check.sh`: 하위 셸 `$(occ …)`에서 난 grep 오류(종료 코드 2 이상)가 사라져 0으로 읽히던 것을 고쳤다. 오류는 스크래치 오류 파일에 남기고 끝에서 `tool-error`로 센다. `extra-elements`·`u10`의 둘째 grep도 종료 코드를 본다. 잘못된 정규식으로 시험해 오류 한 줄이 남는 것을 확인했다(`occ-test n=0 errlines=1`).
- `p7-check.sh` markers 줄: `gates`·`date`는 본문 블록의 수로 정했다. 07-04 원고는 front matter `updated` 자리에도 날짜 표식을 두는데 그 자리는 본문 밖이라 세지 않는다(07-08이 기대하는 `date=2`). 원본 전체·출력 파일 전체 수를 `src-gates`·`src-date`·`file-gates`·`file-date`로 같은 줄 끝에 더 찍고, `final` 모드는 여섯 수가 모두 0이어야 통과한다. 일회 시험 객체(양성 원고에 `updated`·`purpose`·`history` 표식을 넣은 것, 기록하지 않음)에서 `gates=1 date=2 gate-ids=5 src-gates=1 src-date=3 file-gates=1 file-date=3`, `final`은 FAIL이었다.
- `lib.sh` `appcheck7`: 경로가 없으면 `git grep`이 1(없음)을 내 0으로 읽히므로, 매니페스트·`Info.plist`·`lib`·`ios`가 그 커밋에 있는지 먼저 보고 없으면 `FAIL appcheck7 missing=<경로>`를 찍는다. `APP_BASE`에서 줄은 위와 같다.
- 보정 뒤 기준·양성·음성을 다시 돌렸다. markers 줄 끝 필드만 늘었고 나머지 줄과 판정(기준 FAIL, 양성 PASS, 음성 FAIL)은 위와 같다.

```
appcheck7 86f88157b3dc fb-autolog-android=0 fb-adid-android=0 fb-autolog-ios=0 fb-adid-ios=0 ga-adid-android=0 collection-calls=0 privacy-url=0 ios-min=15.6 ios-tracking-desc=0 ios-att-refs=0
FAIL pp structure ids=0 order=differs h2first=6 numbered=0 toc=0/0
FAIL pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=15 robots=1 temp=1 placeholder=0
FAIL pp figures 0/0
OK pp markers gates=0 date=0 gate-ids= src-gates=0 src-date=0 file-gates=0 file-date=0
FAIL pp PRIV-01 section=missing(items)
FAIL pp PRIV-02 missing=section=missing(purpose),section=missing(retention),section=missing(destruction)
FAIL pp PRIV-03 section=missing(processors)
FAIL pp PRIV-04 section=missing(transfer)
FAIL pp PRIV-05 section=missing(security)
FAIL pp PRIV-06 section=missing(rights) mailto=0
FAIL pp PRIV-07 officer=0 section=missing(officer)
FAIL pp PRIV-08 section=missing(auto-collection)
FAIL pp PRIV-09 section=missing(children)
FAIL pp PRIV-10 section=missing(providers)
FAIL pp PRIV-11 section=missing(history)
FAIL pp D-30 locofficer=0 section=missing(location)
FAIL pp D-34 section=missing(remedies)
skip pp D-31
FAIL pp source values=1 refs=0
FAIL pp draft
rc=1
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 1/1
OK pp markers gates=0 date=0 gate-ids= src-gates=0 src-date=0 file-gates=0 file-date=0
skip pp PRIV-01
skip pp PRIV-02
skip pp PRIV-03
skip pp PRIV-04
skip pp PRIV-05
skip pp PRIV-06
OK pp PRIV-07 officer=1
skip pp PRIV-08
skip pp PRIV-09
skip pp PRIV-10
skip pp PRIV-11
OK pp D-30 locofficer=1
skip pp D-34
skip pp D-31
OK pp source values=0 refs=16
PASS pp fixture
rc=0
FAIL pp structure ids=16 order=differs h2first=16 numbered=15 toc=16/15
FAIL pp rules class=1 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 1/1
OK pp markers gates=0 date=0 gate-ids= src-gates=0 src-date=0 file-gates=0 file-date=0
skip pp PRIV-01
skip pp PRIV-02
skip pp PRIV-03
skip pp PRIV-04
skip pp PRIV-05
skip pp PRIV-06
OK pp PRIV-07 officer=1
skip pp PRIV-08
skip pp PRIV-09
skip pp PRIV-10
skip pp PRIV-11
OK pp D-30 locofficer=1
skip pp D-34
skip pp D-31
OK pp source values=0 refs=16
FAIL pp fixture
rc=1
```

## 07-02 ROADMAP

ROADMAP_SHA=8f86a5dbfbbe

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
OK site-clean 07-02-t1 8f86a5dbfbbe
```

- ROADMAP 커밋은 `.planning/ROADMAP.md` 한 파일만 담는다. 07-01 기록 커밋(`cb1df190a19d`) 다음, 게이트를 다루는 이 단계의 첫 문서 커밋이다 (D-29).
- §Phase 7 External gates 줄은 D-28 열 가지(①~⑩)와 D-07(①~⑤)로 썼다. CONTEXT D-29의 「게이트 여섯」·「D-07 ①②③」 괄호는 연구 뒤 결정 전에 쓰인 것이라 따르지 않았다(계획 context 「이 계획의 결정 범위」).

## 07-02 결정 목록

DEC_SHA=20061a12ad2d

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
OK site-clean 07-02-t2 20061a12ad2d
```

- 결정 목록 커밋은 `.planning/baseline/DECISIONS.md`·`.planning/baseline/USER-TASKS.md` 두 파일만 담고 ROADMAP 커밋(`ROADMAP_SHA`) 뒤에 있다.
- 계획이 「막는 단계」 칸을 준 것은 U3뿐이다. U5·U7·P1의 「막는 단계」 칸이 「Phase 7」로 남으면 결정 목록 머리 규칙(정본은 ROADMAP)과 어긋나므로 ROADMAP 새 칸에 맞춰 U5 「없음 (결정됨)」, U7 「Phase 8 (Phase 7은 막지 않음)」, P1 「없음 (결정됨)」으로 고쳤다. P1 주석 줄에 「이미 결정된 항목」으로 옮겨졌다는 한 문장을 더했다.
- 작업 12의 6~8번 화면 이름은 계획 글 그대로이고, 콘솔 표시를 따른다는 줄을 더했다. 사업자 값은 적지 않았다.

```
vals filled=3 emitted=3
leak .planning=0 messages=0
```

- 값 누출 점검은 07-02 문서 커밋 넷 뒤 HEAD에서 bash로 다시 돌렸다((a) 종료 코드 1·파일 0, (b) `BASE_SHA..HEAD` 메시지 0건). (c) staged diff 점검은 SUMMARY 문서 커밋·STATE 기록 커밋·이 보충 커밋 직전마다 0건이었다.

## 07-03 정정 A

기준 앱 커밋 `92e986c3`에서만 읽었다(`git -C "$APP" show`·`grep`). 공식 문서 조회일 2026-11-28.

```
SRC b-google-signin lib/features/auth/data/auth_repository.dart:545-548 @92e986c3
SRC b-google-link lib/features/auth/data/auth_repository.dart:492 @92e986c3
SRC b-apple-signin lib/features/auth/data/auth_repository.dart:723-731 @92e986c3
SRC b-apple-link lib/features/auth/data/auth_repository.dart:673 @92e986c3
SRC b-facebook-signin lib/features/auth/data/auth_repository.dart:907-911 @92e986c3
SRC b-facebook-link lib/features/auth/data/auth_repository.dart:853 @92e986c3
SRC b-userinfo doc https://firebase.google.com/docs/reference/admin/node/firebase-admin.auth.userinfo 2026-11-28
SRC c-visibility-enum lib/features/courses/domain/course_visibility.dart:9-17 @92e986c3
SRC c-visibility-values lib/shared/firestore/firestore_limits.dart:122 @92e986c3
SRC c-pending-comment firestore.rules:317-318 @92e986c3
SRC c-cleanup-nonpublic functions/src/running_pencil/user_data_cleanup.ts:198-208 @92e986c3
SRC u7-confirm-row lib/features/onboarding/presentation/app_terms_confirmations.dart:22-25 @92e986c3
SRC u7-required-checked lib/features/onboarding/presentation/onboarding_screen.dart:92 @92e986c3
SRC u7-accept-call lib/features/onboarding/presentation/onboarding_screen.dart:129-130 @92e986c3
SRC u7-arb lib/l10n/app_ko.arb:606-607 @92e986c3
SRC u7-router-unauth lib/core/router/auth_guard.dart:196-202 @92e986c3
SRC u7-router-anon lib/core/router/auth_guard.dart:272-297 @92e986c3
SRC u7-router-regular lib/core/router/auth_guard.dart:333-352 @92e986c3
SRC u7-email-gate lib/core/router/auth_guard.dart:160-161 @92e986c3
SRC u7-terms-shape firestore.rules:54-64 @92e986c3
SRC d11-functions-region functions/src/shared/region.ts:2 @92e986c3
SRC d30-recording-only lib/core/location/location_platform.dart:107-190 @92e986c3
SRC d30-snap-points functions/src/running_pencil/snap_route.ts:32-41 @92e986c3
SRC d30-officer decision 07-CONTEXT D-30 (키 이름 representative·support_email·phone만)
OK inv old-state-word=0
```

- 다섯 정정: (1) 구간 B Google·Apple·Facebook 회원번호, (2) 구간 C 코스 행·구간 G 공개하지 않은 코스 행의 공개 범위 낱말, (3) 구간 A U7 14세 확인 글머리, (4) 「### prod 전제」 아래 「Phase 7 D-11에 따른 추가 전제」, (5) 구간 C 위치정보관리책임자·제3자 제공과 통보 글머리.
- 옛 상태 이름 낱말 수는 `grep -c` 0이다(정정 뒤 데이터 목록 전체). 새 괄호는 앱의 공개 범위 값 `private`·`public`과 탈퇴 정리가 지우는 「`public`이 아닌 값」(`pending`·값 없음)을 적는다.
- 위치정보관리책임자는 앱 코드 사실이 아니라 사용자 결정(D-30)이라 근거를 결정으로 적었다. 값은 적지 않고 키 이름만 적었다.
- 제3자 제공 글머리에 네이버 지도 SDK 전송 항목이 미확인(구간 D, U8)이라는 단서를 붙였다. 「제공하지 않는다」는 D-30 결정이고, 앱 코드로 본 것은 서버 저장이 기록 중 궤적뿐이라는 점과 경로 스냅이 웨이포인트만 보낸다는 점이다.
- 「Phase 7 D-11에 따른 추가 전제」는 「위 항목은 06-06 사용자 결정…」 문단 뒤에 두었다(그 문단의 「위 항목」이 D-11을 가리키지 않게). 번호 다섯은 고치지 않았다.

INV_A_SHA=f17171eeb4d3

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak(c) staged=0
OK site-clean 07-03-t1 f17171eeb4d3
```

- Task 1 verify 명령을 bash로 두 번 돌려 둘 다 exit 0이었다(tracer 확인. `human_verify_mode` end-of-phase, verify가 자동 판정뿐이라 checkpoint 없이 Task 2로 넘어감).

## 07-03 정정 B

공식 문서를 2026-11-28에 `curl -sSL`로 받아 태그를 지운 글로 읽었다(받은 파일은 저장소 밖 스크래치, 커밋 안 함).

```
SRC ga-auto-events doc https://support.google.com/analytics/answer/9234069 2026-11-28
SRC ga-user-dims doc https://support.google.com/analytics/answer/9268042 2026-11-28
SRC fb-privacy-auth doc https://firebase.google.com/support/privacy 2026-11-28
SRC ga-sdk-deps pubspec.yaml:45-56 @92e986c3
NOTE ua-retention unclear
```

- 받은 응답: 세 문서 모두 HTTP 200. Firebase 「Privacy and Security in Firebase」는 「Last updated 2026-11-18 UTC」.
- 구간 E Analytics 행: 「SDK가 스스로 모으는 기본 이벤트와 기기 정보는 미확인」 문장을 지우고 문서의 앱 이벤트 이름·기본 매개변수·사용자 차원·앱 인스턴스 ID를 적었다. 광고·인앱 결제·Dynamic Links·In-App Messaging이 발생 조건인 이벤트는 따로 묶고, 기준 커밋 `pubspec.yaml` 직접 의존성에 그 SDK가 없다고 적었다(`firebase_messaging`은 있어 알림 이벤트는 앞 묶음에 둠).
- 07-RESEARCH 인용과의 차이: (1) F5는 나이·성별·관심분야를 「광고 ID·Google 신호에 기댐」으로 읽었으나, 문서 문장은 「iOS 앱은 IDFA를 모아야 이 세 차원을 만든다」와 「Google 신호를 켜면 더 많은 인구통계·관심분야 데이터」뿐이고 Android 광고 ID 의존 문장은 없다. 그래서 행에는 문서 문장대로 적고 D-32 처리 조건은 계획 글 그대로 두었다. (2) 사용자 차원 문서는 F5가 든 것 밖에 앱 스토어, 대륙·하위 대륙, 기기 카테고리, 신규/기존, 운영체제, 플랫폼과 앱 인스턴스 ID를 더 적는다. 문서에 있는 것을 모두 적었다. (3) F6(Firebase Authentication의 User agents, 보안·남용 방지 용도)은 문서와 같다.
- 구간 H: 「Firebase Authentication 보존」 행을 「Firebase Authentication 처리 항목과 보존」으로 넓혀 사용자 에이전트와 보존 문장 원문 한 줄을 적었다. 보존 문장은 「logged IP addresses」와 「other authentication information」만 이름을 대므로, 사용자 에이전트가 어느 쪽인지 문서로 정할 수 없다(`NOTE ua-retention unclear`, 07-05 요청서가 다룸). 처리 항목 표의 전화번호는 이 앱 사실이 아니어서 옮기지 않았다.

INV_B_SHA=dbb932ae352f

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak(c) staged=0
OK site-clean 07-03-t2 dbb932ae352f
```

## 07-03 정정 C

TLS_SRC=doc

```
SRC i-ga-owner-rules firestore.rules:387-398 @92e986c3
SRC i-ga-runs-rules firestore.rules:347-351 @92e986c3
SRC i-ga-courses-rules firestore.rules:320-321 @92e986c3
SRC i-ga-storage-rules storage.rules:12-20 @92e986c3
SRC i-na-identity-index firestore.rules:290-291 @92e986c3
SRC i-na-mail firestore.rules:299-300 @92e986c3
SRC i-na-location-use-records firestore.rules:364-365 @92e986c3
SRC i-da-appcheck functions/src/index.ts:36 @92e986c3
SRC i-ra-operator-claim functions/src/running_pencil/operator/operator_delete_user_data.ts:23-36 @92e986c3
SRC i-ma-ip-hash functions/src/shared/client_ip_hash.ts:13-28 @92e986c3
SRC i-ma-email-hash functions/src/email/email_hash.ts:11-27 @92e986c3
SRC i-ba-router-log infra/router/Caddyfile:24-41 @92e986c3
SRC i-sa-password lib/features/auth/data/auth_repository.dart:368 @92e986c3
SRC i-a-tls doc https://firebase.google.com/support/privacy 2026-11-28
SRC i-a-ncp-https functions/src/running_pencil/search_places.ts:94-101 @92e986c3
SRC i-a-router-https functions/src/running_pencil/snap_route.ts:3-4 @92e986c3
OK appcheck-callables total=22 enforced=22
```

- App Check 행: 기준 커밋 `functions/src`에서 `onCall(` 정의를 찾아 각 정의의 옵션에 `enforceAppCheck: true`가 있는지 봤다. 파일 이름에 `test`가 든 `send_test_push.ts`(시험 푸시, 391행)는 따로 봤고 역시 있다. 그래서 22곳 모두다. Firestore·Storage의 App Check 강제는 콘솔 설정이라 행에서 「확인하지 않음」으로 적었다.
- 전송 구간 보호 행(아)은 Firebase 문서 「Security information > Data encryption」 문장이 있어 넣었다(`TLS_SRC=doc`). 문서 문장은 Firebase 서비스만 말하므로, 서버 함수의 바깥 호출은 코드의 `https://` 주소와 머리 주석으로 따로 근거를 댔고, 앱이 Firebase 밖과 주고받는 구간(네이버 지도 SDK, 로그인 제공자 SDK)은 행에 넣지 않았다. 처리방침 표현도 그 범위로 좁혔다(계획 글 「인터넷 구간의 송수신은 HTTPS로 암호화」에서 바꿈).
- 해시 행(마)의 사실·표현 칸에는 보호 수준을 높여 부르는 낱말을 쓰지 않았다(verify 판정과 같은 grep 0건).
- 관리적·물리적 조치는 적지 않았다(D-27, 07-06 ④ 뒤 07-07).
- 새 근거 경로는 없다(인용한 경로가 모두 「## 근거로 삼은 경로」에 이미 있음).

INV_C_SHA=4dfae0811fc1

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak(c) staged=0
OK site-clean 07-03-t3 4dfae0811fc1
```

```
vals filled=3 emitted=3
leak .planning=0 messages=0
```

- 값 누출 점검은 task 커밋 셋 뒤 HEAD(`4dfae0811fc1`)에서 bash로 돌렸다((a) 종료 코드 1·파일 0, (b) `BASE_SHA..HEAD` 메시지 0건). (c) staged diff 점검은 task 커밋 셋 직전마다 0건이었고, SUMMARY 문서 커밋 직전에도 돌린다.
- 데이터 목록 머리의 기준 앱 커밋은 `92e986c3` 그대로다(재기준은 07-08).

## 07-03 보충

INV_FIX_SHA=2d91b42970fc

```
SRC d11-router-zone infra/router/deploy.sh:43 @92e986c3
SRC u7-anon-mirror lib/core/router/auth_guard.dart:596-601 @92e986c3
OK appcheck-callables-rerun total=22 enforced=22
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak(c) staged=0
OK site-clean 07-03-fix 2d91b42970fc
```

- 완료 뒤 검토에서 고친 것(데이터 목록 한 파일 문서 커밋 `INV_FIX_SHA`, task 커밋 셋 뒤):
  - D-11 글머리 마지막 문장 「Firestore·Storage·라우터 VM 리전은 … 코드에 없다」는 읽지 않은 파일에 대한 단정이었다. 기준 커밋에서 `infra/router/deploy.sh:43`이 dev 라우터 zone을 적고 있어 틀린 문장이다. 「라우터 VM zone은 배포 스크립트가 dev 프로젝트 값으로 적는다」, 「Firestore·Storage 위치의 dev 값은 CLI로 확인했다」로 고쳤다(배포 스크립트의 호스트·프로젝트 이름은 옮기지 않음).
  - `정정 C`의 `OK appcheck-callables total=22 enforced=22`는 파일 경로 필터(`test`)로 빠진 `send_test_push.ts`를 손으로 더해 적은 줄이었다. 필터 없이 다시 돌려 찍힌 줄이 위 `OK appcheck-callables-rerun total=22 enforced=22`다. 구간 I (다) 행의 「22곳」은 그대로 맞다.
  - 구간 A U7 근거의 미러 호출 줄 범위를 596-600에서 596-601로 고쳤다(호출 줄 601).
  - 「읽는 법」의 「미확인」 표기에 맞춰 사용자 에이전트 보존 기간(구간 H), Firestore·Storage App Check 강제 여부(구간 I (다)), 비밀번호 보관 방식(구간 I (사))을 「미확인」으로 적고 「확인할 것」 표에 세 행을 더했다.
- Task 1~3 verify를 보충 커밋 뒤 다시 돌려 모두 exit 0이었다(verify는 `INV_A/B/C_SHA` 커밋 내용을 본다).

## 07-04 원고 골격

DRAFT0_OBJ=ca9a21d4c32e

- 스크래치 재확인 (가)~(라): `$W/lib.sh` 함수 열넷, 복사한 Playwright 1.59.1, `$W/pw/p7-privacy.mjs`·`$W/p7-check.sh` 있음, `$W/base/TREE`가 `BASE_SHA` 트리와 같음. 다시 만든 것 없음(`REGEN` 없음). `INV_C_SHA`는 HEAD의 조상이다.
- 원고 `$W/draft/privacy-policy.html`: front matter `title`은 고정값, `updated`는 날짜 표식, 검색 제외 줄과 임시 표시 끝 안내 없음. 본문은 소개 `<p>`(`trade_name`이 있을 때만) + 「원고 구조」 17개 `section`, 표 다섯(항목과 처리 근거, 제공자, 보유 기간, 처리 위탁, 국외 이전) 모두 `figure` 감쌈. 사업자 값과 지원 주소는 모두 `site.data.company.<키>`로 읽는다.
- 시험 객체 `DRAFT0_OBJ`는 HEAD 위 `mkobj`(처리방침 한 파일만 바꿈)로 만들고 `refs/p7-scratch/07-04-draft0`에 붙였다(gc 방지, 푸시 안 함, 브랜치에는 없음).
- `build draft`가 `$W/draft`를 통째로 지우므로 빌드 뒤 원고를 시험 객체에서 `git show`로 같은 경로에 되살렸다(내용은 객체 blob과 같다).
- 판정 명령: `scripts/check-site.sh "$D0"`, `build draft "$D0"`, `bash "$W/p7-check.sh" "$W/draft/site/privacy-policy/index.html" "$W/draft/privacy-policy.html" draft`, `git diff --name-only "$B" "$D0" -- . ':(exclude).planning'`

```
check-site: 통과 (커밋 ca9a21d4c32e, jekyll 3.10.0)
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=38 date=2 gate-ids=1,2,3,4,5,8,9 src-gates=38 src-date=3 file-gates=38 file-date=3
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
skip pp D-31
OK pp source values=0 refs=19
PASS pp draft
rc=0
OK diff draft0 only=privacy-policy/index.html
```

- 화면 판정: `serve draft 4703` 뒤 `$W/pw`에서 `node p7-privacy.mjs http://127.0.0.1:4703 '' --shot "$W/cap/draft0"` (캡처 네 장은 `$W/cap/draft0/`)

```
OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok
OK chromium 375 anchor history ok-end
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok
OK chromium 1280 anchor remedies ok
OK chromium 1280 anchor history ok-end
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok
OK webkit 375 anchor history ok-end
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok
OK webkit 1280 anchor remedies ok
OK webkit 1280 anchor history ok-end
PASS privacy
rc=0
```

```
OK draft0 gate-ids=1,2,3,4,5,8,9
OK site-clean 07-04-t1 ee5116a20593
```

- 게이트 표식 자리(번호별): 1은 항목 표 Analytics 행의 나이·성별·관심분야 자리, 자동 수집 장치의 거부 방법, 권리 조항의 마케팅 수신 철회 경로. 2는 제공자 표의 필수/선택 칸 여섯. 3은 항목 표 「지도 표시」 행의 항목 칸, 보유 기간 표 「네이버클라우드에 보낸 정보」 행, 처리 위탁 표 네이버클라우드 행의 세부, 국외 이전 표 아래 문단(네이버클라우드가 국외로 나가는지). 4는 파기 조항의 종이 문서 문장과 안전성 확보 조치의 관리적·물리적 문단. 5는 항목 표 위 동의/동의 없이 구분 문단과 처리 근거 칸 열다섯, 제3자 제공 조항의 연결 해제·네이버㈜ 문장, 국외 이전의 거부 방법·절차·효과. 8은 국외 이전 표의 이전받는 자 칸 둘. 9는 제3자 제공 조항의 Analytics 문장과 처리 위탁 표 Google 행의 이용 분석 괄호.
- 날짜 표식은 front matter `updated` 하나와 `history`의 시행 문장·변경 이력 첫 줄 둘이다(본문 `date=2`, 원본 `src-date=3`).
- 국외 이전 표 그 밖의 Firebase 서비스 행의 국가 칸은 Firebase 개인정보 문서가 가리키는 데이터센터 위치 페이지 링크와 「나라」 한 줄이다. Task 2가 나라 이름으로 바꾼다.
- 원고에 넣지 않은 것(게이트 번호가 없는 열린 사실, 07-05·07-09가 다룸):
  - Firebase Authentication 사용자 에이전트의 보존 기간(데이터 목록 구간 H 「미확인」, `NOTE ua-retention unclear`). 항목·국외 이전 표에는 사용자 에이전트를 적었고, 보유 기간 표에는 로그의 접속 IP 「몇 주」만 적었다.
  - 경로 계산 서버 접속 기록의 보존 기간(구간 D 「미확인」). 접속 IP는 Cloud Functions의 것이라 이용자 항목에는 넣지 않았다.
  - 둘러보기(익명) 계정의 보유 기간. prod 전제의 자동 정리는 상한이 없다(구간 H). 항목 표는 Analytics의 둘러보기 여부만 적었다.
  - 개발용 시험 이벤트 `dev_tools_test_event`(출시 빌드 노출 여부 「미확인」).
  - 지원 이메일로 받은 문의·삭제 요청 메일 자체는 데이터 목록 항목이 아니어서 항목 표에 행을 두지 않았다(처리 목적에는 계획대로 「문의와 삭제 요청 처리」를 적었다).
- 조문 번호는 계획이 정한 것만 적었다(제28조의8제1항제3호 가목, 위치정보법 제16조제2항, 「위치정보의 관리적·기술적 보호조치 기준」 제6조제5항). 처리 근거 칸은 모두 표식 5다.

## 07-04 조회

조회일 2026-11-28 (KST). 받은 방법은 모두 `curl -sSL`(gsd-executor에는 WebFetch가 없음)이고, 받은 파일은 저장소 밖 스크래치에만 두었다(커밋 안 함).

DC_URL=https://www.google.com/about/datacenters/inside/locations/index.html
DC_FINAL=https://datacenters.google/locations/
DC_COUNTRIES=미국,칠레,우루과이,아일랜드,네덜란드,덴마크,핀란드,독일,벨기에,영국,대만,일본,말레이시아,싱가포르
DC_CHECKED=2026-11-28

```
OK dc http 200
```

- `DC_URL`: Firebase 「Privacy and Security in Firebase」(`https://firebase.google.com/support/privacy`, HTTP 200, 「Last updated 2026-11-18 UTC」) HTML의 데이터센터 링크(`href`)가 이 주소 하나다. `.md.txt` 원문 236행의 링크도 같다.
- `DC_FINAL`: `curl -sSIL`로 따라가면 `DC_URL`이 302로 `DC_FINAL`에 가고 그 주소가 200이다.
- 나라를 읽은 방법: 받은 정적 HTML(177,881바이트) 안의 지도 데이터 레코드 72개(시설마다 `location`·`inDevelopment`·`continent`). 같은 HTML에 화면 표시 글 「(in development)」가 34번 나온다. `inDevelopment`가 false인 시설이 있는 나라만 모았다. 미국 시설은 주 이름(예: Iowa, Oregon)으로 적혀 있어 미국으로 묶었다. 운영 중인 나라는 14개다(미국 23곳, 네덜란드 3곳, 나머지 12개 나라 각 1곳).
- 개발 중으로만 표시된 나라(뺌): 인도, 태국, 스웨덴, 오스트리아, 노르웨이. 말레이시아는 개발 중인 곳 셋과 운영 중인 곳 하나(Sungai Buloh, Selangor)가 있어 넣었다.
- 페이지에 갱신일은 없다. 게시 직전에 다시 조회한다(D-28 ⑩, 07-10).

REMEDY_kopico=found
REMEDY_kisa=found
REMEDY_police=found

- 개인정보 분쟁조정위원회: `https://www.kopico.go.kr`가 200으로 `https://kopico.go.kr/`의 스크립트 이동 페이지를 준다. 그 이동 대상 `https://kopico.go.kr/main/main.do`(200)의 바닥글(HTML 주석 밖)에 「전화번호 1833-6972」가 있다.
- 개인정보침해 신고센터: `https://privacy.kisa.or.kr`가 200으로 스크립트 이동 페이지를 준다. 이동 대상 `https://privacy.kisa.or.kr/main.do`(200)의 바닥글(HTML 주석 밖)에 「개인정보침해 신고센터 TEL. 118」이 있다.
- 경찰청 사이버범죄 신고시스템: `https://ecrm.police.go.kr`가 200으로 `https://ecrm.police.go.kr/minwon/main`에 가고, 페이지 글(HTML 주석 밖)에 「민원상담 182(유료)」와 「민원대표전화 182(유료)」가 있다.
- 세 번호 모두 작성지침 값과 같아 `REMEDY_NUMBERS` 표식은 더하지 않았다(p7-check `D-34`는 작성지침 값을 쓴다).

DRAFT1_OBJ=950e9db36cc2

- 원고 `transfer`의 그 밖의 Firebase 서비스 행 국가 칸을 위 14개 나라 전부와 「(Google 데이터센터 위치 페이지 기준, 2026년 11월 28일 조회)」, `DC_URL` 링크로 바꿨다. Firebase Authentication 행은 「미국」 그대로다. 구제기관 구간은 바꾸지 않았다(번호가 같음).
- `DRAFT1_OBJ`는 HEAD 위 `mkobj`로 만들고 `refs/p7-scratch/07-04-draft1`에 붙였다. 빌드 뒤 원고를 객체에서 되살렸다.
- 판정: `scripts/check-site.sh "$D1"`, `build draft "$D1"`, `p7-check.sh … draft`, `sect`로 뽑은 `transfer`에서 `DC_COUNTRIES` 나라마다 고정 문자열 찾기와 「~등」 축약 찾기

```
check-site: 통과 (커밋 950e9db36cc2, jekyll 3.10.0)
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=38 date=2 gate-ids=1,2,3,4,5,8,9 src-gates=38 src-date=3 file-gates=38 file-date=3
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
skip pp D-31
OK pp source values=0 refs=19
PASS pp draft
rc=0
OK dc countries=14/14
OK dc abbrev=0
```

- 계획 밖으로 화면 판정도 한 번 더 돌렸다(`serve draft 4703` 뒤 `node p7-privacy.mjs http://127.0.0.1:4703`, 캡처 없음): 두 엔진 × 두 폭 `OK … overflow=0` 네 줄, 앵커 68줄 ok, `PASS privacy`.
- 07-10에 넘길 것: `p7-check.sh` `final` 모드의 `D-31` 줄은 `transfer`에서 `DC_CHECKED` 값 글자(`YYYY-MM-DD`) 그대로를 찾는다. 이 계획이 정한 원고 표기는 「YYYY년 M월 D일 조회」라 `final` 모드에서는 지금 꼴로 `D-31`이 FAIL한다. 07-10이 게시 직전 재조회 때 원고 표기나 도구 쪽 비교 꼴을 맞춰야 한다(이 계획은 도구를 고치지 않았다).

```
OK site-clean 07-04-t2 ee5116a20593
```

## 07-04 보충

DRAFT1R_OBJ=3e796c028490

- 완료 뒤 검토에서 원고 문장 둘을 고쳤다(스크래치 원고만. 07-06~07-08은 `$W/draft/privacy-policy.html`을 이어 고치므로 지금 고친다). 고친 원고로 시험 객체 `DRAFT1R_OBJ`를 HEAD 위 `mkobj`로 다시 만들고 `refs/p7-scratch/07-04-draft1r`에 붙였다. 빌드 뒤 원고를 이 객체에서 되살렸다(지금 스크래치 원고 = `DRAFT1R_OBJ` blob). `DRAFT0_OBJ`·`DRAFT1_OBJ`와 그 판정 줄은 그대로 둔다.
  - `security` 기술적 조치 다섯째 줄: 「IP 주소와 이메일은 원문을 저장하지 않고 변환한 값만 요청 횟수 제한에 씁니다」는 원고 전체에 대한 말로 읽힌다(항목 표는 이메일과 Firebase Authentication 로그의 접속 IP를 처리한다고 적음). 데이터 목록 구간 I (마) 행의 범위대로 「요청 횟수 제한 기록에는 IP 주소와 이메일의 원문을 저장하지 않고 변환한 값만 씁니다」로 좁혔다.
  - `providers` 표 아래 문단: 「제3자에게 제공하지 않습니다」를 지우고 「제3자 제공에 관한 내용은 개인정보의 제3자 제공에 있습니다」(링크 `#third-party`)로 바꿨다. 탈퇴 때 연결 해제 요청(회원번호·토큰을 제공자에게 보냄)의 법적 구분이 게이트 ⑤라서, 그 답 전에 이 문단이 단정하지 않게 했다.
- 다시 판정: `scripts/check-site.sh "$DR"`, `build draft "$DR"`, `p7-check.sh … draft`, `transfer` 나라 대조, 그리고 `serve draft 4703` 뒤 `node p7-privacy.mjs http://127.0.0.1:4703`

```
check-site: 통과 (커밋 3e796c028490, jekyll 3.10.0)
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=38 date=2 gate-ids=1,2,3,4,5,8,9 src-gates=38 src-date=3 file-gates=38 file-date=3
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
skip pp D-31
OK pp source values=0 refs=19
PASS pp draft
rc=0
OK dc countries=14/14
OK dc abbrev=0
OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
PASS privacy
OK anchors 68/68 ok
OK site-clean 07-04-fix 5dce9f78e3c4
```

- 값 누출 점검(07-01 「값 누출 점검」): 첫 문서 커밋(`e35cf99`) 직전과 STATE·ROADMAP 기록 커밋(`5dce9f7`) 직전에 bash로 돌렸다. (a) `git grep -l -F -f` 종료 코드 1·파일 0, (b) `BASE_SHA..HEAD` 메시지 0건, (c) staged diff 0건. 로컬 경로·토큰 꼴(Phase 6 정규식)과 홈 경로 문자열도 staged 추가 줄에서 0건이었다. 이 보충 커밋 직전에도 같은 점검을 돌린다.

```
vals filled=3 emitted=3
leak .planning=0 messages=0
leak(c) staged=0
OK localpaths 0
```

- 07-09에 넘길 것(원고를 고치지 않음):
  - `purpose`의 「지원 이메일로 받은 문의와 계정·데이터 삭제 요청」과 `rights` 끝 문단의 「이의는 지원 이메일로 제기할 수 있습니다」는 `support_email` 조건 밖의 글이다. 변형 `noemail`·`empty`(07-09)에서는 연락 수단이 없는 문장이 남는다. 변형 판정 줄(`mailto` 수)에는 걸리지 않으므로 07-09 원고 승인 때 사람이 본다.
  - 항목 표는 데이터 목록 필드를 범주로 묶어 적었고, 아래 필드는 이름을 따로 적지 않았다: `runs`의 출발 지점 순서(`startCheckpointIndex`)·통과 비율(`checkpointHitRatio`)·정책 버전(`policyVersion`), `courses`의 뱃지 모양 값(`badgeTemplateId`·`badgeRotationDegrees`)과 공개 시각(`publishedAt`), `badges`의 기록 식별자(`runId`)·뱃지 모양 값, `region`의 세부 필드, `fcmTokens`의 갱신·만료 시각, `identity_index`의 마지막 확인 시각(`lastSeenAt`). 07-09 대조표(`$W/draft/trace.md`)가 행마다 대조할 때 넣을지 정한다.

## 07-05 요청서

처리방침(`privacy-policy/index.html`) 커밋을 막는 게이트 열 가지(D-28 ①~⑩)의 할 일을 한 장에 모았다. 선택지는 모두 같은 무게로 적었고, 어느 쪽이 낫다는 표시는 붙이지 않았다. 답은 아래 「답을 받는 계획」의 멈춤에서 받는다.

APP_PRE=6374d5e2a7d6

| 게이트 | 할 일 | 누가·어디서 | 답할 꼴 | 답을 받는 계획 |
|---|---|---|---|---|
| ① D-07 앱 작업 묶음(①~⑤)과 D-10 데이터 목록 재기준 | 아래 「앱 작업 요청」 다섯 항목을 앱 저장소에 넣고, Meta 앱 대시보드의 자동 이벤트 로깅 토글을 끈다 | 사용자 또는 앱 쪽 GSD. 앱 저장소(`$APP`)와 Meta 앱 대시보드 | 앱 커밋 해시, ①~⑤ 항목별 주요 파일 경로, `meta=off`, `mkt=added` 또는 `mkt=not-added`, `d32=not-needed`·`include`·`fixed` 가운데 하나 | 07-07 Task 2 (재기준과 코드 판정은 07-07·07-08) |
| ② 제공자 콘솔의 동의항목 필수/선택 (PRIV-10) | 제공자 여섯마다 받는 항목별 값과 적는 방법(as-is 또는 align-first)을 확인한다 | 사용자. 카카오·네이버·LINE·Meta·Google·Apple 콘솔 | `PROV_<제공자>=<항목>:<필수·선택·이용자 선택>;…`, `PROV_STYLE=as-is` 또는 `PROV_STYLE=align-first` | 07-05 Task 2 |
| ③ 네이버클라우드 처리 위치·전송 항목·보유 기간 (D-14) | 아래 「네이버클라우드 확인」 (a)~(e)를 확인한다. ⑦과 같은 물음으로 받는다 | 사용자. NCP 콘솔·고객지원 문의·약관 | `NCP_DPA=`·`NCP_LOCATION=`·`NCP_SDK_ITEMS=`·`NCP_RETENTION=`·`NCP_HUB=`(확인하지 못한 칸은 `unknown`과 사용자 지시, 또는 hold) | 07-05 Task 3 |
| ④ 관리적 조치 확인 목록 답, U3 사실 대조, 「1인 사업장」 전제 (D-27, D-01) | 아래 「관리적 조치 확인 목록」에 한다/하지 않는다로 답한다 | 사용자 | `ADM_1`~`ADM_8=yes·no`, `PHYS_ROOM=`, `PHYS_MEDIA=`, `U3_SMALL=yes·no·unknown`, `ONE_PERSON=yes·no` | 07-06 Task 3 |
| ⑤ 연결 해제의 법적 구분과 처리 근거 표기 (D-15) | 아래 「처리 근거·법적 구분」의 제안 표와 물음을 보고 답한다 | 사용자 | `basis=`·`disconnect=`·`refusal=`·`loc=`·`naver=`·`ga=` (07-06 resume 꼴) | 07-06 Task 2 |
| ⑥ 시행일 (D-19) | 푸시하는 날을 그때 정한다 | 사용자 (푸시 승인 때) | 날짜 | 07-10 |
| ⑦ Maps 약관의 네이버㈜ 저장·활용 (G2) | 아래 「네이버클라우드 확인」 (f)를 확인한다. ③과 같은 물음으로 받는다 | 사용자. NCP 고객지원·약관 | `NAVER_CORP=`(확인하지 못하면 `unknown`과 사용자 지시, 또는 hold) | 07-05 Task 3 |
| ⑧ 국외 이전받는 자 (Google 법인 이름과 연락처, G4) | 아래 「콘솔 확인」 ⑧을 확인한다 | 사용자. Firebase 콘솔(데이터 처리 약관)·Google Cloud 결제 계정 | `G4_ENTITY=<법인 이름>`, `G4_CONTACT=<연락 경로>` | 07-05 Task 2 |
| ⑨ Analytics 데이터 공유·데이터 처리 약관·Google 신호 (G5, D-32) | 아래 「콘솔 확인」 ⑨를 확인한다 | 사용자. Google Analytics 관리 화면 | `G5_SHARING=off·on`, `G5_DPA=accepted`, `G5_SIGNALS=off·on` | 07-05 Task 2 |
| ⑩ 게시 직전 국가 목록(D-31)과 구제기관 연락처(D-34) 재확인 | 푸시 직전에 다시 조회한다 | Claude가 조회하고 사용자가 푸시 승인 때 본다 | 조회 결과 줄 | 07-10 |

지금 모두 시작할 수 있습니다. 답은 차례로 멈추는 자리에서 받습니다.

### 앱 작업 요청 (D-07 ①~⑤)

앱 저장소(`$APP`)는 이 저장소 계획이 읽기만 한다. 작업은 사용자나 앱 쪽 GSD가 하고, 07-07이 보고를 받고 07-08이 그 앱 커밋을 읽어 아래 사실을 판정한다. 요청서는 앱 작업 방법을 고르지 않는다. 항목마다 앱 커밋에서 참이 되어야 할 사실은 이렇다.

- 앱 작업 ① Meta 자동 이벤트·광고 ID 끄기 (D-06, 07-RESEARCH 항목 10)
  - Android `android/app/src/main/AndroidManifest.xml`의 `com.facebook.sdk.AutoLogAppEventsEnabled` 값 false, `com.facebook.sdk.AdvertiserIDCollectionEnabled` 값 false
  - iOS `ios/Runner/Info.plist`의 `FacebookAutoLogAppEventsEnabled` 값 false, `FacebookAdvertiserIDCollectionEnabled` 값 false
  - Meta 앱 대시보드(앱 설정 또는 Events Manager)의 자동 이벤트 로깅 토글 끔 (코드에 흔적이 없으므로 사용자 보고 `meta=off`로 받음. Meta 문서는 둘 가운데 하나라도 끄면 꺼진다고 적지만 결정은 둘 다 끔)
- 앱 작업 ② 분석·오류 보고 끄기 스위치 (D-09, N5)
  - 앱 설정에 스위치가 있고, 끄면 `setAnalyticsCollectionEnabled(false)`와 `setCrashlyticsCollectionEnabled(false)`를 부른다
  - 기본값은 켜짐이고, 바꾼 값이 다음 실행에도 유지되어 그 값으로 다시 부른다
  - 메뉴 경로와 ARB 키: 처리방침 「자동 수집 장치」 조항이 거부 방법으로 이 메뉴 이름을 그대로 쓴다. 07-08이 앱 ARB에서 직접 읽는다
- 앱 작업 ③ 「마케팅 정보 수신」 스위치 (D-08, N4)
  - 앱 설정의 「마케팅 정보 수신」 스위치가 `termsAccepted.marketing`을 바꾼다
  - `firestore.rules`의 규칙(`termsShape`, version 비감소)이 그 쓰기를 허용한다
  - 메뉴 경로와 ARB 키: 처리방침 「정보주체의 권리」 조항이 철회 경로로 쓴다
  - 수신 동의를 바꾼 결과와 날짜를 화면에 보일지는 앱 작업에서 사용자가 정한다. 관련 법 조항: 정보통신망법 제50조⑦과 시행령 제62조의2(수신동의·거부·철회 의사를 표시한 날부터 14일 안에 전송자 명칭, 의사 표시 사실과 날짜, 처리 결과를 알림, 07-RESEARCH 항목 7). 07-07에서 `mkt=added` 또는 `mkt=not-added`로 받는다
- 앱 작업 ④ Firebase Analytics 광고 ID 수집 끄기 (D-32, D-37)
  - Android `android/app/src/main/AndroidManifest.xml`의 `google_analytics_adid_collection_enabled` 값 false
  - iOS는 앱이 IDFA 값을 읽을 수 없는 상태를 지킨다(D-37). 07-08이 앱 작업 커밋에서 기계로 확인하는 사실 셋:
    - (가) 최소 iOS 버전: `ios/` 안에서 `IPHONEOS_DEPLOYMENT_TARGET`이 든 모든 줄의 값이 14.5 이상 숫자다(`ios/Runner.xcodeproj/project.pbxproj`에 그 줄이 하나 이상 있고, `$(inherited)`·다른 변수·조건부 설정 같은 숫자 아닌 값이 없음)
    - (나) `ios/` 어디에도 `NSUserTracking`으로 시작하는 키가 없다: `Info.plist`의 `NSUserTrackingUsageDescription`, 빌드 설정 `INFOPLIST_KEY_NSUserTrackingUsageDescription`, EU용 `NSUserTrackingMarkdownUsageDescription`
    - (다) `ios/`·`lib/`·`packages/`·`pubspec.yaml`·`pubspec.lock`에 ATT 권한 요청 코드(`ATTrackingManager`, `requestTrackingAuthorization`)와 ATT 패키지(`app_tracking_transparency` 등, Dart `Permission.appTrackingTransparency` 포함)가 없다
  - 근거 (Apple 문서 사실 둘, 07-08 context 「iOS 광고 식별자 판정」에서 옮김): Apple `advertisingIdentifier` 문서는 iOS·iPadOS 14.5 이상 기기에서 앱이 App Tracking Transparency로 추적 권한을 요청하지 않았으면 광고 식별자가 모두 0이라고 적는다. Apple `NSUserTrackingUsageDescription` 문서는 이 키 없이 App Tracking Transparency 프레임워크를 쓰면 앱이 종료된다고 적는다. (가)는 14.5 미만 기기에 설치되지 않게 하고, (나)는 권한을 받을 수 없게 하고, (다)는 앱 저장소 안의 요청 코드를 막는다
  - 지금 상태: 아래 `appcheck7` 줄의 iOS 세 필드(`ios-min`, `ios-tracking-desc`, `ios-att-refs`)다. 이 셋이 이미 참이면 iOS에서 새로 할 일은 없고, 앱 작업이 셋을 깨지 않으면 된다
  - 광고 식별자 지원 모듈이 빌드에 연결되는지는 판정 기준이 아니다(D-37)
  - 앱 작업이 셋 가운데 하나라도 깨면 07-08이 멈추고 깨진 줄을 보여 사용자에게 다시 묻는다
  - 사용자가 iOS에 대해 따로 보고할 것은 없다(07-07 Task 2)
  - D-32는 앱에서 광고 ID를 끄는 것을 전제로 처리방침에 광고 식별자를 적지 않는다
- 앱 작업 ⑤ 온보딩의 처리방침 링크 (D-33)
  - 온보딩 약관 동의의 「개인정보처리방침」 「상세 보기」가 앱 안 임시 개요 대신 `https://runningpencil.com/privacy-policy/`를 연다
  - 체크 행 문구(동의/확인)는 앱 작업에서 정한다

지금 상태 (앱 저장소 HEAD 커밋의 탐침, 작업 트리 변경은 보지 않음. 판정은 07-08이 앱 작업 커밋의 코드를 읽어 정한다):

appcheck7 6374d5e2a7d6 fb-autolog-android=0 fb-adid-android=0 fb-autolog-ios=0 fb-adid-ios=0 ga-adid-android=0 collection-calls=6 privacy-url=0 ios-min=15.6 ios-tracking-desc=0 ios-att-refs=0

### 콘솔 확인 (②⑧⑨)

절차서 `.planning/baseline/USER-TASKS.md` 작업 12의 2번(②), 6~8번(⑨·⑧)이다. 메뉴 이름은 실행하는 날 콘솔에 보이는 표시를 따른다. 콘솔의 앱 키·비밀·계정 주소·화면 캡처는 넘기지 않는다.

- ② 제공자 여섯의 동의항목. 데이터 목록 구간 B의 「서버·앱이 읽는 항목」을 제공자마다 나열했다. 항목마다 「필수」·「선택」·「이용자 선택」 가운데 하나로 답한다. 콘솔에 항목별 설정이 없는 제공자(07-RESEARCH는 Google·Apple일 수 있다고 봄, 확인 안 됨)는 「이용자 선택」으로 답할 수 있다. 항목 이름은 콘솔에 보이는 이름을 써도 되고, `:`와 `;`는 넣지 않는다.
  - 카카오 (OIDC): 회원번호, 이메일(인증 여부 포함), 닉네임, 프로필 사진
  - 네이버 (프로필 API): 회원번호, 이메일, 별명, 프로필 사진
  - Google (기본 범위): 회원번호, 이메일, 이름, 프로필 사진
  - Apple (`email`, `name`): 회원번호, 이메일(가리기 주소일 수 있음), 이름
  - Facebook (`email`, `public_profile`): 회원번호, 이메일, 이름, 프로필 사진
  - LINE (`openid`, `profile`, `email`): 회원번호, 이름, 프로필 사진, 이메일
  - 답 꼴: `PROV_KAKAO=회원번호:필수;이메일:선택;…`처럼 제공자마다 한 줄 (`PROV_KAKAO`·`PROV_NAVER`·`PROV_GOOGLE`·`PROV_APPLE`·`PROV_FACEBOOK`·`PROV_LINE`)
  - 출시 전과 출시 때 값이 달라질 수 있는 제공자(예: 비즈앱 전환 전이라 일부 항목을 필수로 둘 수 없는 제공자)를 적는 방법 둘 (07-RESEARCH 「필수/선택 쓰는 법 제안」):
    - as-is: 게시할 때의 콘솔 값을 그대로 적고, 콘솔 값을 바꾸면 처리방침을 개정한다(개정 절차 D-16). 「바뀔 수 있음」은 본문에 쓰지 않는다
    - align-first: 콘솔을 먼저 출시 때 의도한 값으로 맞추고(가능한 범위에서) 그 값을 적는다. 비즈앱 전환이 끝나지 않은 제공자는 지금 가능한 값을 적는다. 이 방법이면 맞춘 뒤의 값을 `PROV_*`로 넘긴다
    - 답 꼴: `PROV_STYLE=as-is` 또는 `PROV_STYLE=align-first`
  - 참고 사실(앱 기준, 07-RESEARCH 항목 16): 이메일이 없어도 가입이 된다.
- ⑧ Google 계약 법인과 연락 경로 (작업 12의 8번). Firebase 콘솔 프로젝트 설정의 개인정보 보호(데이터 처리 약관) 화면이나 Google Cloud 결제 계정 정보에서 계약 당사자가 어느 법인인지 본다. Firebase 데이터 처리 약관의 당사자 목록은 Google LLC, Google Ireland Limited, Google Asia Pacific Pte. Ltd.이고 어느 법인이 어느 고객과 계약하는지는 약관에 「as applicable」로만 적혀 있다(07-RESEARCH 항목 6). 연락 경로는 콘솔이나 약관에서 본 것을 그대로 넘긴다(연구가 읽은 약관 12.1은 Firebase Data Protection Team 페이지를 가리킨다). 답 꼴: `G4_ENTITY=<법인 이름>`, `G4_CONTACT=<연락 경로>`
- ⑨ Analytics 설정 (작업 12의 6·7번)
  - 데이터 공유 설정의 「Google 제품 및 서비스」 꺼짐/켜짐 → `G5_SHARING=off` 또는 `G5_SHARING=on`. 켜져 있으면 그대로 넘긴다. 처리방침에서 Analytics를 위탁이 아니라 제3자 제공으로 볼지는 ⑤에서 묻는다
  - 데이터 처리 약관 수락 여부 → 기록할 수 있는 값은 `G5_DPA=accepted` 하나다. 수락하지 않았으면 콘솔에서 수락한 뒤 넘기거나 hold로 답한다(수락하지 않은 채로는 Analytics를 수탁자로 적을 근거가 없다)
  - Google 신호 데이터 수집 꺼짐/켜짐 → `G5_SIGNALS=off` 또는 `G5_SIGNALS=on`. 켜져 있으면 그대로 넘긴다. 연령·성별·관심분야를 어떻게 할지는 07-07에서 `d32=`로 묻는다(D-32)

### 네이버클라우드 확인 (③⑦)

연구는 Maps 서비스 이용약관 원문(§7③④⑤, §10②, §11②)을 읽었지만 처리 위치, 지도 SDK가 보내는 항목, 보유 기간, API HUB 처리 위치는 공식 문서에서 찾지 못했다(07-RESEARCH 항목 12). 확인하는 곳은 NCP 콘솔, NCP 고객지원(문의), 약관이다. 답마다 출처(콘솔 화면 이름, 고객지원 답장 날짜, 약관 조항)를 함께 넘긴다.

- (a) 네이버클라우드와 위수탁 계약(데이터 처리 계약)을 맺었는지 → `NCP_DPA=signed`·`not-signed`·`unknown`
- (b) Maps(지도 SDK, Geocoding·Reverse Geocoding)의 이용자 데이터 처리 위치(국내 또는 국외 나라 이름) → `NCP_LOCATION=`
- (c) 지도 SDK가 기기에서 보내는 항목(IP·기기 정보 등) → `NCP_SDK_ITEMS=`
- (d) 보유 기간 → `NCP_RETENTION=`
- (e) NAVER API HUB 지역검색의 처리 위치 → `NCP_HUB=`
- (f) Maps 약관 §7④⑤가 말하는 네이버㈜가 받는 정보와 저장 위치 → `NAVER_CORP=` (§7④는 서비스 이용정보가 「‘회사’와 네이버㈜, 기타 ‘회사’가 지정하는 자」의 서버에 저장·보관되어 운영과 품질 향상에 쓰일 수 있다고 적는다)

확인하지 못한 칸은 처리방침에 쓸 수 없다(D-14). 「미확인」 글자를 원고에 넣지 않는다. 확인하지 못한 칸이 있으면 그 칸을 처리방침에서 어떻게 할지 사용자가 지시하거나(예: 문의 답을 기다림 = hold, 또는 사용자가 정한 다른 방법) hold로 답한다. 실행자는 짐작으로 채우지 않는다.

### 관리적 조치 확인 목록 (④)

07-RESEARCH 「D-27 확인 목록 초안」(「개인정보의 안전성 확보조치 기준」 고시 제2026-9호 조문 기준) 1~8번이다. 9번(위치정보관리책임자)은 D-30이 정했으므로 묻지 않는다. 「한다」고 답한 것만 데이터 목록 구간 I에 넣고 처리방침에 쓴다(D-27).

1. U3 사실 대조: 소상공인(상시 근로자 5명 미만 등) 또는 「개인」에 해당하는가 → 해당하면 내부관리계획 생략 가능(제4조① 단서). 「1인 사업장」 전제 확인(D-01) → `ADM_1`
2. 내부관리계획을 문서로 두었는가(생략 대상이 아니면 의무) → `ADM_2`
3. Firebase·GCP·네이버클라우드 콘솔 접근자는 누구인가, 사람마다 계정을 따로 쓰는가(제5조①④) → `ADM_3`
4. 권한 부여·변경·말소 내역을 기록해 3년 보관하는가(제5조③) → `ADM_4`
5. 운영자 Google 계정 등 외부 접속에 2단계 인증을 쓰는가(제6조②) → `ADM_5`
6. 업무용 컴퓨터·휴대폰에 잠금이 있는가(제6조⑤), 보안 업데이트를 하는가(제9조) → `ADM_6`
7. 운영자의 개인정보처리시스템 접속기록(운영자 삭제 도구 실행 기록, 콘솔 접근 기록)을 1년 이상 남기는가(제8조①). 남기지 않으면 처리방침에 쓰지 않음 → `ADM_7`
8. 개인정보가 든 종이·외장 저장장치를 따로 두는가(제10조②③) → `ADM_8`

더해 묻는 것:
- U3 사실 대조(결정 목록 U3): 상시 근로자 수·매출·업종으로 소상공인 또는 개인에 해당하는지 → `U3_SMALL=yes·no·unknown`
- 「1인 사업장」 전제(D-01): 이 말은 사용자가 준 사실이 아니라 Claude가 둔 전제다. 맞는지 → `ONE_PERSON=yes·no` (no면 보호책임자 표기 꼴 D-02를 07-06에서 다시 묻는다)
- 물리적 조치: 별도 전산실·서버실이 있는지 → `PHYS_ROOM=no` 또는 `yes:<그 시설의 보호 조치>`. 개인정보가 든 종이·외장 저장장치를 따로 두는지 → `PHYS_MEDIA=no` 또는 `yes:<보관·파기 방법>`

### 처리 근거·법적 구분 (⑤)

07-RESEARCH 「처리 근거 제안 표」를 열 그대로 옮겼다. 법률 판단이고 연구의 제안이며 법률 자문을 거치지 않았다. 「동의를 받아 처리」 칸은 앱 동의 화면 문구와 맞아야 한다. 07-06에서 `basis=proposal` 또는 `basis=custom:<행별 근거>`로 받는다.

| 묶음 | 항목(데이터 목록 근거) | 제안 근거 | 대안 / 메모 |
|---|---|---|---|
| 회원 가입·관리 | 회원번호(제공자 고유 ID)·이메일·이름·프로필 사진(제공자에게서 받음, A·B), Firebase uid, 가입 수단, 연결된 로그인 수단·연결 시각, 이메일 사본·인증 여부, `identity_index` | 보호법 제15조①4호(계약 체결·이행) | 작성지침 「간편 로그인」 예시와 같은 꼴. 「정보주체 이외로부터 제공받는 경우」로 따로 적기 |
| 이메일 가입 | 이메일·비밀번호(Firebase Authentication 보관), 인증·비밀번호 재설정 메일 발송 | ①4호 | D-05 |
| 약관 동의 기록 | `termsAccepted`(버전·동의 여부·시각) | ①4호 | 동의 사실 입증 목적이면 ①6호도 가능 |
| 코스·기록·뱃지 | 코스(경로·출발점·지역), 기록(궤적 외 시간·거리 등), 뱃지, 법정동 지역 | ①4호 | — |
| 위치 기록 | 기록 중 GPS 궤적 `runs.path` | ①4호 + (위치정보법상 개인위치정보 수집 동의: 앱에 아직 없음, Phase 8) | 사용자 결정 필요. 위치정보법 제18조 동의를 근거로 적으려면 앱에 그 동의가 먼저 있어야 함(결정 목록 U2: 「앱에는 이 동의가 아직 없습니다」) |
| 확인자료 | `location_use_records` | ①2호(법령상 의무) + 위치정보법 제16조② | 보유 기간 근거는 고시 제6조⑤(U2 초안) |
| 프로필 사진 | 직접 올린 사진, `customPhotoUrl` | ①4호 | 사용자가 고르는 기능이라 ①1호로 볼 수도 있음 |
| 알림 | FCM 등록 토큰, 플랫폼, 언어, installation ID | ①4호 | 기기 알림 권한은 OS 동의 |
| 안전한 운영 | App Check 토큰, Auth 로그 IP·사용자 에이전트(F6), Cloud Functions 로그의 uid, `rate_limits`(uid·IP·이메일 해시) | ①4호 | 작성지침 예시 「회원 가입 및 관리 … 서비스 부정이용 방지」가 계약 묶음에 있음. ①6호도 가능 |
| 서비스 개선·오류 | Analytics(uid, 이벤트, 자동 수집 차원 F5), Crashlytics(uid, 오류·스택) | ①6호(정당한 이익) + 앱 설정 스위치로 거부(D-09) | ①4호로 묶는 안도 흔함. 동의(①1호)로 바꾸려면 앱에 사전 동의 화면이 필요 |
| 마케팅 | 마케팅 정보 수신 동의 여부 | ①1호(동의) + 정보통신망법 제50조① | D-08. 선택 동의 |
| 탈퇴 때 연결 해제 | 제공자별 토큰·회원번호를 그 제공자 API로 보냄 | ①4호(계약 해지 과정의 정보주체 요청 조치). 제3자 제공 아님 | D-15 기본 방향과 같음. 받는 쪽이 이미 그 정보를 가진 원 제공자이고 목적이 이용자 요청 처리 |
| 국외 이전 | 위탁·보관 이전 전부 | 제28조의8①3호 가목(처리방침 공개) | — |

함께 묻는 것 (각 답 꼴은 07-06 Task 2의 resume 꼴):
- 연결 해제의 구분: 탈퇴 때 제공자 연결을 끊는 요청(데이터 목록 구간 D 「소셜 연결 끊기」)을 이용자 요청에 따른 처리로 볼지(`disconnect=user-request`), 제3자 제공으로 볼지(`disconnect=third-party`, 그 근거를 `tp-basis-disconnect=`로 덧붙임)
- 국외 이전 거부 방법·효과 문장: D-15 기본 방향은 「국외 이전을 거부하려면 회원탈퇴를 해야 하고, 거부하면 서비스를 이용할 수 없다. 분석·오류 수집은 앱 설정 스위치(D-09)로 끌 수 있다」이다. 작성지침 예시(47쪽)는 「국외 이전을 원치 않을 경우 … 회원 탈퇴를 진행하거나 고객센터 … 를 통하여 회원 탈퇴를 요청할 수 있습니다」 꼴이다. 이 문장을 그대로 쓸지(`refusal=proposal`), 다른 문장을 쓸지(`refusal=custom:<문장>`)
- 위치 기록 근거: 위 표 「위치 기록」 행. 위치정보법 제18조 동의가 앱에 아직 없다(Phase 8). 처리방침에 적을 근거를 `loc=<근거>`로
- 네이버㈜ 구분: ③⑦ 답을 받은 뒤 묻는다. Maps 약관 §7④⑤·§11②의 네이버㈜를 재수탁으로 적을지(`naver=subprocessor`), 제3자 제공으로 적을지(`naver=third-party`), 적지 않을지(`naver=not-listed`), 다른 지시(`naver=other:<지시>`)
- Analytics 구분: ⑨에서 「Google 제품 및 서비스」 공유가 켜져 있으면 Analytics를 위탁으로 둘지(`ga=processor`) 제3자 제공으로 볼지(`ga=third-party`). 꺼져 있으면 `ga=na`
- D-33 알림: 앱 온보딩은 「개인정보처리방침」을 필수 동의 체크로 받는다. 그런데 위 제안 표는 대부분 계약 이행(①4호) 근거라, 처리방침이 「동의 없이 처리」로 적는 항목과 앱 화면의 「필수 동의」가 어긋난다. 앱 작업 ⑤에서 체크 행 문구(동의/확인)를 정할 때와 이 ⑤ 답을 정할 때 함께 본다

### 게시 직전 (⑥⑩)

- ⑥ 시행일은 푸시하는 날이다(D-19). 07-10이 커밋 직전에 정하고, 변경 이력 첫 줄과 front matter `updated`에 같은 날짜를 쓴다.
- ⑩ 국외 이전 국가 목록(Google 데이터센터 공식 페이지의 운영 중 국가, D-31)과 구제기관 세 곳의 번호·누리집(D-34)은 07-04에서 조회했고(`DC_CHECKED`, `REMEDY_*`), 07-10이 푸시 직전에 다시 조회한다. 사용자가 따로 할 일은 없고, 바뀐 것이 있으면 푸시 승인 때 보인다.

### 게이트 밖 열린 사실 (참고)

D-28 게이트가 아니어서 처리방침 커밋을 막지 않는다. 07-04가 원고에서 뺐고(`## 07-04 원고 골격`), 07-09 원고 승인 때 다시 본다. 콘솔이나 문의에서 함께 보이면 넘겨 주면 되고, 지금 답할 필요는 없다.

- Firebase Authentication 사용자 에이전트의 보존 기간(데이터 목록 구간 H, `NOTE ua-retention unclear`)
- 경로 계산 서버 접속 기록의 보존 기간(구간 D)
- 둘러보기(익명) 계정의 보유 기간(구간 H, prod 자동 정리 상한 없음)
- 개발용 시험 이벤트 `dev_tools_test_event`가 출시 빌드에 나가는지

OK sheet gates=10
OK site-clean 07-05-t1 fd2385aaba1f

## 07-05 콘솔 답

게이트 ②⑧⑨의 답이다. 사용자가 2026-11-28에 오케스트레이터와 물음 하나씩 답했다. 실행자는 값을 고르거나 짐작하지 않았고, 아래 값은 사용자 답을 그대로 옮겼다.

PROV_KAKAO=회원번호:필수;이메일:필수;닉네임:필수;프로필 사진:선택
PROV_NAVER=회원번호:필수;이메일:필수;별명:필수;프로필 사진:선택
PROV_GOOGLE=회원번호:필수;이메일:필수;이름:필수;프로필 사진:필수
PROV_APPLE=회원번호:필수;이메일:필수;이름:필수
PROV_FACEBOOK=회원번호:필수;이메일:선택;이름:필수;프로필 사진:필수
PROV_LINE=회원번호:필수;이름:필수;프로필 사진:필수
PROV_STYLE=as-is
G4_ENTITY=Google LLC
G4_CONTACT=Firebase 지원 문의 페이지 https://firebase.google.com/support/troubleshooter/contact
G5_SHARING=off
G5_DPA=accepted
G5_SIGNALS=off
CONSOLE_ANSWERS=reported

### 값의 출처와 과정

값마다 어디서 왔는지 넷으로 나눠 적는다. 콘솔에서 읽은 값과 사용자가 고른 값을 섞지 않는다.

(A) 사용자가 콘솔에서 읽어 보고한 값
- 카카오 동의항목: 이메일 필수, 닉네임 필수, 프로필 사진 선택. 회원번호는 「동의항목 목록에 보이지 않음」.
- 네이버 제공 정보: 이메일 필수, 별명 필수, 프로필 사진 선택(네이버 화면의 「추가」). 회원번호 「보이지 않음」.

(B) 사용자 요청(「브라우저에서 직접 찾아봐」)으로 오케스트레이터가 사용자 브라우저에서 읽고, 그 뒤 사용자가 정한 값
- Google: dev Firebase 프로젝트의 Google 인증 플랫폼 → 데이터 액세스에 범위 0개, 항목별 필수/선택 설정 없음. 앱은 google_sign_in v7 `authenticate()` 기본 로그인 범위를 쓴다. Google 문서: 로그인 범위(openid·email·profile)에는 세분화 동의가 적용되지 않아 이용자는 로그인 요청 전체를 승인하거나 거부한다(https://developers.google.com/identity/protocols/oauth2/resources/granular-permissions). 이름과 사진은 같은 profile 범위다. 사용자가 「이메일·이름 필수, 프로필 사진 선택」이 가능한지 물었고, 콘솔로는 불가(앱 작업으로만 가능)라는 설명을 들은 뒤 「네 항목 모두 필수」를 골랐다.
- Apple: 콘솔에 항목별 설정 없음. 앱이 email·name 범위를 요청한다. 이용자는 이름을 공유 전에 고칠 수 있고 이메일을 가리기(전달) 주소로 바꿀 수 있다(https://www.apple.com/legal/privacy/data/en/sign-in-with-apple/). 이름을 비울 수 있는지는 확인하지 못했다. 사용자가 「세 항목 모두 필수」를 골랐다.
- Facebook: Meta 앱 대시보드 Facebook 로그인 권한 email·public_profile(테스트 준비 완료), public_profile은 「이 권한은 자동으로 모든 앱에 부여됩니다」, 항목별 설정 없음. Meta 문서: public_profile 외 권한은 이용자가 거절할 수 있다(https://developers.facebook.com/documentation/facebook-login/guides/permissions/handle-declined). 사용자가 「이메일만 선택, 나머지 필수」를 골랐다.
- LINE: LINE Developers 채널(LINE Login, 개발 중) OpenID Connect 「Email address permission」 = Unapplied. 앱은 openid·profile·email을 요청한다. LINE 문서: 동의 화면의 profile·openid는 Required이고, email 범위는 권한 신청·승인 뒤에만 쓸 수 있다(https://developers.line.biz/en/docs/line-login/integrate-line-login/). 사용자가 「이메일 빼고 나머지 필수」를 골랐다. 그래서 LINE 이메일은 지금 받지 않는 것으로 기록한다(권한 미신청, 이메일 권한을 받으면 처리방침 개정). 이것은 콘솔 상태와 문서에 근거한 것이고, 실제 로그인을 관찰한 결과가 아니다.
- ⑨ Analytics: 사용자가 dev Firebase 프로젝트에서 Google 애널리틱스를 직접 사용 설정했다(이전에는 Analytics 미사용). SlimPumpkin Analytics 계정에 새 속성이 생겨 연결됐다. 오케스트레이터가 읽은 값: 계정 정보 → 데이터 공유 「Google 제품 및 서비스」 체크 안 됨(off). 속성 → 데이터 수집 → Google 신호에 「사용」 버튼(꺼짐, off). 데이터 처리 약관은 처음 「수락되지 않았습니다」였고, 사용자가 직접 수락한 뒤 「이 계정은 2026년 11월 28일에 데이터 처리 약관에 동의했습니다」로 다시 확인했다(accepted). 참고로 같은 화면의 참여 모델링 및 비즈니스 통계·기술 지원·비즈니스를 위한 추천은 켜져 있다(⑨ 대상 아님).
- ⑧ Google 계약 법인: dev 프로젝트가 연결된 Cloud 결제 계정의 2026-10 청구서 판매자는 Google Cloud Korea LLC(국내 법인)다. 사용자 허락을 받고 청구서를 열어 판매자 이름만 읽었다. Firebase 데이터 처리 약관 당사자(07-RESEARCH 항목 6)는 Google LLC·Google Ireland Limited·Google Asia Pacific Pte. Ltd.(as applicable)다. 법률 판단이라 오케스트레이터는 권고하지 않았고, 사용자가 Google LLC를 골랐다.
- ⑧ 연락 경로: 약관 12.1이 가리키는 firebase.google.com/support/privacy/dpo는 지금 Firebase 개인정보 도움말 목록이고, 거기서 유일한 연락 수단이 위 지원 문의 페이지임을 확인했다. 사용자가 그것을 골랐다(다른 후보는 고르지 않았다).

(C) 사용자가 고른 값 (콘솔에서 읽은 값이 아님)
- 카카오·네이버 회원번호: 오케스트레이터가 「동의항목 목록에 없지만 로그인하면 앱이 늘 받는다(데이터 목록 구간 B)」를 알리고 물었고, 사용자가 「필수」로 답했다.
- Google·Apple 전부 필수: 콘솔에 항목별 설정이 없어 (B)의 콘솔 상태와 문서를 본 뒤 사용자가 고른 값이다. (Facebook·LINE 값은 (B)에 적은 콘솔 상태와 문서를 바탕으로 사용자가 정한 값이다.)
- `G4_ENTITY`: 사용자가 골랐다.

(D) 오케스트레이터가 자기 의견이라고 밝힌 권고와 함께 물었고, 사용자가 권고안을 고른 값
- `PROV_STYLE`: 권고 as-is(확신 낮음이라고 밝힘), 사용자가 as-is를 골랐다.
- Analytics 계정: 권고 SlimPumpkin, 사용자가 SlimPumpkin 계정을 골랐다.

### 뒤 계획에 넘길 것

- 07-06·07-10 다시 확인 (dev 기준): Google 범위·청구서·Analytics 세 값은 모두 dev Firebase 프로젝트 기준이다. 운영 프로젝트는 아직 없다(앱 prod 설정이 placeholder). as-is는 게시 때 콘솔 값을 적는 방법이므로, 운영 프로젝트가 생기면 다시 확인한다. 특히 Google 신호는 속성 설정이라 새 속성마다 다시 본다(데이터 공유와 데이터 처리 약관은 계정 설정).
- 07-06 확인 (LINE 이메일): 이 답의 LINE 줄에는 이메일이 없다(권한 미신청, 지금 받지 않음). 데이터 목록 구간 B의 LINE 행은 `email`을 받는 항목으로 적고 있어 서로 어긋난다. 이 계획은 데이터 목록을 고치지 않았다(이 계획의 수정 파일이 아님). 07-06이 구간 B를 옮길 때 이 어긋남을 다룬다.
- 07-06 참고 (데이터 처리 약관): Analytics 데이터 처리 약관은 2026-11-28에 수락됐다.

```
OK site-clean 07-05-t2 afa6467fdbbe
```

## 07-05 네이버클라우드 답

게이트 ③⑦의 답이다. 여섯 칸 모두 확인하지 못했고, 사용자가 그 칸을 어떻게 할지 지시했다.

NCP_DPA=unknown
NCP_LOCATION=unknown
NCP_SDK_ITEMS=unknown
NCP_RETENTION=unknown
NCP_HUB=unknown
NAVER_CORP=unknown
NCP_ANSWERS=user-directed
NCP_DIRECTIVE=확인된 것만 쓰자

- 지시의 범위 (사용자에게 지시가 무슨 뜻인지 물어 받은 답): 사용자 확인 「여섯 칸 모두 빼고 확인된 것만」 — 처리 위치·지도 SDK 전송 항목·보유 기간·API HUB 처리 위치·네이버㈜ 칸과 위수탁 계약 체결 여부를 처리방침에 쓰지 않고, 네이버클라우드는 확인된 사실(Maps·NAVER API HUB 이용, 앱 용도: 지도 표시·주소↔좌표 변환·지역 검색)만 쓴다.
- 물을 때 오케스트레이터가 알린 사실: 확인된 것은 NCP 콘솔의 이용 계약(Maps·NAVER API HUB), 데이터 목록 구간 D의 용도, Maps 약관 §7④ 문구뿐이다. 보호법 제26조①상 처리 위탁은 문서로 해야 하고, NCP 「개인정보의 처리와 보호에 관한 합의서」 양식이 그 문서에 해당한다.

### 확인 과정

- (a) 위수탁 계약: 오케스트레이터가 사용자 로그인 뒤 NCP 콘솔 대시보드에서 이용 서비스 Maps(계약 1)·NAVER API HUB(계약 1)만 확인했다. 계정 관리는 재로그인 인증이 필요해 더 보지 못했다. 사용자 답은 unknown.
- (b)~(f): 연구와 2026-11-28 검색 모두 공식 자료를 찾지 못했다.
- 사용자가 「다른 사람들은 어떻게 했는지 검색해 봐」를 지시해 조사했다. 지도 용도로 네이버클라우드를 적은 앱 처리방침 사례는 0건이었다. 지도가 아닌 용도의 사례 2건은 「네이버클라우드㈜ | 클라우드 인프라 제공… | 위탁계약 종료 시까지」, 「… | 국내 | 위탁 계약 종료시 까지」 꼴이었다.
- 오케스트레이터는 「문의 + hold」를 자기 의견으로 권고했고, 사용자는 권고와 다르게 「확인된 것만 쓰자」로 답했다.

출처: NCP 콘솔 대시보드 (2026-11-28)
출처: https://www.ncloud.com/intro/gdpr (GDPR 고객용 DPA 제공)
출처: https://privacy.navercloudcorp.com/ko/ncp/PrivacyPolicy/ncp-p (회원에 한해 적용, Maps 항목 없음)
출처: NCP 「개인정보의 처리와 보호에 관한 합의서」 양식 https://xv-ncloud.pstatic.net/images/faq/개인정보처리와보호에관한합의서_1731034113357_1732524776187.docx
출처: Maps 서비스 이용약관 §7④ (07-RESEARCH 항목 12에서 읽음)

### 뒤 계획에 넘길 것

- 07-06: `NCP_ANSWERS=user-directed`이므로 지시 그대로만 옮긴다. `NCP_DPA=unknown`과 지시를 함께 보고, 처리방침의 처리 위탁(`processors`)·국외 이전(`transfer`) 표에서 네이버클라우드를 어떻게 적을지는 07-06에서 정한다. 네이버㈜ 구분 물음(⑤의 `naver=`)도 이 답 뒤에 07-06이 묻는다.

```
OK site-clean 07-05-t3 afa6467fdbbe
```

## 07-05 보충

- 완료 뒤 검토에서 `## 07-05 콘솔 답` (C) 갈래의 둘째 줄을 고쳤다. 처음 문장은 Facebook·LINE 값까지 (C)(콘솔에서 읽은 값이 아님)에 넣고 넷 모두 콘솔에 항목별 설정이 없다고 적었다. 사용자 답의 갈래는 (C)가 Google·Apple 전부 필수뿐이고, Facebook·LINE은 (B)(오케스트레이터가 읽은 콘솔 상태와 문서를 본 뒤 사용자가 정함)다. 특히 LINE 이메일 제외는 콘솔의 이메일 권한 미신청 상태에 따른다. (C) 줄을 Google·Apple만으로 좁히고, 「이용자 선택」으로 바꿔 적지 않는다는 문장(사용자 지시가 아님)을 지웠다. 같은 뜻의 문장을 `07-05-SUMMARY.md`와 STATE 결정 줄에서도 고쳤다. 표식 줄은 바뀌지 않았다.
- 값 누출 점검(07-01 「값 누출 점검」): 문서 커밋 `9c8e65a`(EVIDENCE·SUMMARY)와 `1a2ae41`(STATE·ROADMAP) 직전에 bash로 돌렸다. (a) `git grep -l -F -f` 종료 코드 1·파일 0, (b) `BASE_SHA..HEAD` 메시지 0건, (c) staged diff 0건. 로컬 경로·토큰 꼴(Phase 6 정규식)과 홈 경로 문자열, 이메일 꼴 문자열도 staged 추가 줄에서 0건이었다. 이 보충 커밋 직전에도 같은 점검을 돌린다.

```
vals filled=3 emitted=3
leak .planning=0 messages=0
leak(c) staged=0
OK localpaths 0
OK home=0 email=0
```

## 07-06 반영

07-05 답(게이트 ②③⑦⑧⑨)을 데이터 목록과 결정 목록 U8에 먼저 옮겨 커밋하고, 그 커밋이 HEAD의 조상인 것을 본 뒤 원고 표식 2·3·8·9를 채웠다(context 「원고 고치기 절차」). 값의 출처는 `## 07-05 보충`이 고친 갈래를 따랐다.

INV_D_SHA=1e6930c0d6eb

- 데이터 목록 구간 B: 소셜 여섯 행의 「필수/선택」 칸을 `PROV_*` 답 그대로 「필수: …. 선택: …」 꼴로 채우고 괄호에 「Phase 7 D-28 ②, 2026-11-28, 적는 방법 as-is」와 값의 갈래를 적었다. 카카오·네이버는 이메일·닉네임(별명)·프로필 사진을 사용자가 콘솔에서 읽었고 회원번호는 사용자가 정했다. Facebook·LINE은 오케스트레이터가 읽은 콘솔 상태와 제공자 문서를 본 뒤 사용자가 정했다. Google·Apple은 콘솔에 항목별 설정이 없어 사용자가 골랐다(Google은 dev Firebase 프로젝트 기준). 구간 B 글머리 하나를 더했다.
- 데이터 목록 구간 D: 장소 검색 행과 네이버 지도 SDK 행의 네이버클라우드 칸(저장·처리 위치, 전송 항목, 보유 기간, 수탁 관계, 국외 이전)마다 「07-05에서 확인하지 못함 `NCP_*=unknown`, 사용자 지시 「확인된 것만 쓰자」로 처리방침에 쓰지 않음」을 덧붙이고 근거 칸에 출처(NCP 콘솔 대시보드, `## 07-05 네이버클라우드 답`)를 적었다. 네이버㈜(`NAVER_CORP=unknown`)는 지도 SDK 행 목적 칸에 적었다. 구간 D 글머리 하나(지시의 범위)를 더했다.
- 데이터 목록 구간 E: Firebase Analytics 행 수탁자 칸에 「데이터 공유(Google 제품 및 서비스) 꺼짐, 데이터 처리 약관 수락, Google 신호 꺼짐 (콘솔 확인 2026-11-28, Phase 7 D-28 ⑨ …)」와 dev 기준·다시 확인 조건을 더했다.
- 데이터 목록 구간 H: 글머리 「국외 이전받는 자 (Phase 7 D-28 ⑧): Google LLC, 연락 경로 …」를 더하고, 법인 이름이 콘솔에서 읽은 값이 아니라 사용자가 고른 값이라는 것을 적었다.
- 데이터 목록 「확인할 것」: 제공자 필수/선택 행은 「확인함 (2026-11-28, 07-05)」, 네이버 지도 SDK 행은 「확인하지 못함 (2026-11-28, 07-05, `NCP_SDK_ITEMS=unknown`) …」.
- 결정 목록 U8: 「Phase 7 확인 (2026-11-28): 위수탁 계약 unknown, 처리 위치 unknown, 네이버㈜ unknown … 고지 의무 판단은 Phase 8」 한 줄.
- 커밋 전 작업 트리 `scripts/check-site.sh` 통과, 값 누출 점검 (a)(b)(c) 0건.

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak .planning=0 messages=0
leak(c) staged=0
OK home=0 email=0
```

원고 표식 (`$W/draft/privacy-policy.html`, 바탕 `DRAFT1R_OBJ` blob과 같음을 확인한 뒤 고침):

- 표식 2: 제공자 표 「필수/선택」 칸 여섯을 데이터 목록 구간 B 글자로 채웠다. 네이버는 원고 「받는 항목」 칸의 낱말 「닉네임」을 썼다(데이터 목록 「닉네임(콘솔 표시 이름 「별명」)」). LINE은 「필수: 회원번호, 이름, 프로필 사진. 이메일: 지금 받지 않음」.
- 표식 3: 사용자 지시 「확인된 것만 쓰자」(범위: 여섯 칸 모두 빼고 확인된 것만)에 따라 여섯 칸 가운데 하나를 담는 자리는 행·문단째 뺐다. 항목 표 「지도 표시」 행(항목 칸이 지도 SDK 전송 항목, 처리 근거 칸 표식 5 하나가 함께 빠짐), 보유 기간 표 「네이버클라우드에 보낸 정보」 행, 국외 이전 표 아래 문단(네이버클라우드가 국외로 나가는지)을 뺐고, 처리 위탁 표 네이버클라우드 행은 표식만 지워 「지도 표시, 주소·장소 검색」이 남았다. 국외 이전 표에 네이버클라우드 행을 더하지 않았다(처리 위치 unknown).
- 표식 8: 국외 이전 표 이전받는 자 칸 둘을 「Google LLC (연락처: Firebase 지원 문의 페이지 링크)」로 채웠다.
- 표식 9: `G5_SHARING=off`이므로 처리 위탁 표 Google 행은 「이용 분석(Firebase Analytics)」, 제3자 제공 조항은 「… 공유하는 설정은 꺼 두었으므로 제3자에게 제공하지 않습니다」 문단으로 채웠다.
- 시험 객체를 `refs/p7-scratch/07-06-draft2`에 붙였다. `build`가 `$W/draft`를 비우므로 빌드 뒤 원고를 이 객체에서 되살렸다(지금 스크래치 원고 = `DRAFT2_OBJ` blob). 고치기 전 원고는 `$W/draft/privacy-policy.pre-07-06.html`(`refs/p7-scratch/07-04-draft1r`에서 다시 꺼냄).

DRAFT2_OBJ=7b564afdaece

```
OK inv-d ancestor 1e6930c0d6eb
check-site: 통과 (커밋 7b564afdaece, jekyll 3.10.0)
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=23 date=2 gate-ids=1,4,5 src-gates=23 src-date=3 file-gates=23 file-date=3
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
skip pp D-31
OK pp source values=0 refs=19
PASS pp draft
rc=0
```

OK draft2 gate-ids=1,4,5

### 계획 글과 다르게 한 것 (deviation)

- 데이터 목록 출처 표기: 계획은 여섯 행 모두 「(콘솔 확인 <날짜>, …)」로 적게 했으나 `## 07-05 보충`이 고친 갈래대로 행마다 콘솔에서 읽은 값과 사용자가 고른 값을 나눠 적었다. 이전받는 자 글머리도 「콘솔 확인」이 아니라 「사용자가 고른 값」으로 적었다.
- 「확인할 것」 네이버 지도 SDK 행: 계획은 「확인함」으로 바꾸게 했으나 `NCP_SDK_ITEMS=unknown`이라 「확인하지 못함 …」으로 적었다. 결정 목록 U8 줄도 확인값 대신 unknown과 지시를 적었다.
- 표식 3 자리의 행·문단 빼기: 절차는 「그 번호 표식만 바꾸고 다른 문장은 바꾸지 않는다」이지만, 지시가 여섯 칸을 쓰지 않는 것이라 표식만 지우면 빈 칸·빈 문단이 남는다. 그래서 그 칸을 담은 행 둘과 문단 하나를 뺐다. 이 때문에 항목 표 처리 근거 칸 표식 5가 열다섯에서 열넷이 됐다(원고 표식 5는 모두 18개: 항목 표 위 문단 1, 처리 근거 칸 14, 제3자 제공 문단 2, 국외 이전 거부 문단 1). 07-07이 표식 5를 채울 때 이 수를 쓴다.
- LINE 이메일: 데이터 목록은 왼쪽 칸(앱이 요청하고 서버가 읽는 항목)에 `email`을 남기고 「필수/선택」 칸에 「지금 받지 않음」을 적었다. 원고도 「받는 항목」 칸은 그대로 두고 표식 2 칸에만 같은 글을 썼다.

### 07-09 원고 승인 때 볼 것 (원고를 고치지 않음)

- LINE 행: 「받는 항목」 칸에 이메일이 남고 「필수/선택」 칸은 「이메일: 지금 받지 않음」이다. 「용도」 칸의 「계정 이메일 표시와 확인」도 LINE에는 지금 해당하지 않는다. 받는 항목에서 이메일을 뺄지 사람이 본다.
- 네이버 행: 콘솔 표시 이름은 「별명」, 원고는 「닉네임」. 카카오 「이메일 인증 여부」는 「받는 항목」 칸에 따로 있고 「필수/선택」 칸은 「이메일(인증 여부 포함)」로 적었다.
- 네이버클라우드: 항목 표에 지도 표시 행이 없고 보유 기간 표에도 행이 없다. 처리 위탁 표에만 「지도 표시, 주소·장소 검색」으로 남는다(사용자 지시의 결과).

OK site-clean 07-06-t1 1e6930c0d6eb

## 07-06 처리 근거

처음 실행은 Task 2(⑤) 물음을 checkpoint로 오케스트레이터에 넘기고 「답 대기」로 멈췄다(2026-11-28, 커밋 `8ada2f1dcf14`). 아래는 이어받은 실행이 적은 게이트 ⑤의 답이다. 사용자가 2026-11-28에 오케스트레이터와 물음 하나씩 답했다. 실행자는 답을 고르거나 바꾸거나 다르게 풀지 않았고, 아래 값은 사용자 답을 그대로 옮겼다.

BASIS=proposal
DISCONNECT=user-request
REFUSAL=proposal
HOLD1_LOC_BASIS=①4호 + 위치정보법상 개인위치정보 수집 동의(앱에 아직 없음, Phase 8)
NAVER_CORP_CLASS=not-listed
GA_CLASS=na
F7_NOTED=yes

`BASIS_EDIT`·`REFUSAL_TEXT`·`TP_BASIS_*`는 없다(custom·third-party 답이 없음).

### 묻는 과정

- 오케스트레이터가 AskUserQuestion 창으로 물음을 하나씩 냈다.
- 물음을 내기 전에, 그리고 첫 물음 글 안에 다시 두 사실을 보였다.
  - (1) 처리 근거·법적 구분은 법률 검토 전 초안이다(07-RESEARCH Metadata: 처리 근거·법적 구분 LOW).
  - (2) D-33 어긋남: 앱 온보딩은 「개인정보처리방침」을 필수 동의로 받는데, 제안 표는 대부분 동의 없이 처리하는 ①4호(계약 이행) 근거다.
- 07-RESEARCH 「처리 근거 제안 표」 전체(`## 07-05 요청서` 「처리 근거·법적 구분 (⑤)」 표와 같음)를 보였다. 선택지는 모두 같은 무게로 출처와 함께 적었다.
- 법률 판단이라 권고하지 않는다고 밝혔다(물으면 의견을 내겠다고 함). 사용자는 묻지 않았고, Task 2의 어느 물음에도 권고를 내지 않았다. 아래 답은 모두 사용자가 고른 것이다.
- 첫 물음(answer 또는 hold): 사용자가 `answer`를 골랐다.
- (가) 항목별 처리 근거: 「제안 표 그대로 (proposal)」 → `BASIS=proposal`.
- (나) 탈퇴 때 제공자 연결 해제: 「이용자 요청 처리 (user-request)」 → `DISCONNECT=user-request`. 제3자 제공 답이 아니므로 근거 표식(`TP_BASIS_DISCONNECT`)은 받지 않았다.
- (다) 국외 이전 거부 방법·효과: 「D-15 기본 방향 그대로 (proposal)」 → `REFUSAL=proposal`.
- (라) 위치 기록(`runs.path`) 근거
  - 계획은 (라)에 선택지 목록을 주지 않는다. 오케스트레이터가 선택지 둘을 만들어 냈다.
    - 「제안 표 행 그대로」: 07-RESEARCH 제안 표 「위치 기록」 행 「①4호 + (위치정보법상 개인위치정보 수집 동의: 앱에 아직 없음, Phase 8)」
    - 「다르게 적음」: 자유 글
  - 물음 글에 보인 사실: 결정 목록 U2 「앱에는 이 동의가 아직 없습니다」. 위치정보법 제18조 동의를 근거로 적으려면 앱에 그 동의가 먼저 있어야 한다. 답이 데이터 목록에 없는 동의를 전제하면 07-07이 멈추고 다시 묻는다.
  - 사용자가 「제안 표 행 그대로」를 골랐다. `LOC_BASIS`는 그 행 글자를 그대로 옮겼다. 이 실행은 이 답을 판정하지 않는다(07-07 Task 1의 CHECK가 판정).
- (마) 네이버㈜
  - 물음 글에 보인 사실: `NAVER_CORP=unknown`. `NCP_DIRECTIVE` 「확인된 것만 쓰자」와 그 범위(`## 07-05 네이버클라우드 답`). 네이버㈜에 개인정보가 가는지는 아무도 확인하지 않았다. not-listed 선택지 설명은 「개인정보가 가지 않아 적지 않음」이지만 그것은 확인된 사실이 아니다. 제3자 제공이면 이용자 동의가 필요하다(Maps 약관 §11②).
  - 사용자가 「적지 않음 (not-listed)」을 골랐다 → `NAVER_CORP_CLASS=not-listed`.
- (바) Analytics: `G5_SHARING=off`(`## 07-05 콘솔 답`)라 묻지 않았다 → `GA_CLASS=na`.
- `F7_NOTED=yes`: D-33 어긋남과 법률 검토 전 초안이라는 사실을 답을 받기 전에 보였다(위 둘째 줄).

### 07-07에 넘길 것

- `LOC_BASIS`는 앱에 아직 없는 위치정보법상 개인위치정보 수집 동의를 함께 적는다(결정 목록 U2, 데이터 목록 구간 A). 07-07 Task 1의 `CHECK basis`가 이것을 판정하고, `in-app=no`면 원고 표식 5를 채우기 전에 멈춰 사용자에게 다시 묻는다.
- `NAVER_CORP_CLASS=not-listed`: 원고에 네이버㈜를 적지 않는다. 네이버㈜에 개인정보가 가지 않는다는 것은 확인된 사실이 아니고, 사용자는 그 사실을 본 뒤 이 답을 골랐다.
- 원고 표식 5는 모두 18개다(`## 07-06 반영` 「계획 글과 다르게 한 것」).

OK site-clean 07-06-t2 8ada2f1dcf14

## 07-06 관리적 조치

게이트 ④(관리적·물리적 조치, U3 사실 대조, 「1인 사업장」 전제)의 답이다. 사용자가 2026-11-28에 오케스트레이터와 물음 하나씩 답했다. 실행자는 답을 고르거나 짐작하지 않았고, 아래 값은 사용자 답을 그대로 옮겼다. 사업자 값(대표자 이름 등)은 적지 않는다.

U3_SMALL=yes
ONE_PERSON=yes
ADM_1=yes
ADM_2=no
ADM_3=yes
ADM_4=no
ADM_5=no
ADM_6=yes
ADM_7=no
ADM_8=no
PHYS_ROOM=no
PHYS_MEDIA=no
ADM_ANSWERS=reported

`ONE_PERSON=yes`라 `D02_FORM`은 받지 않았다.

### 묻는 과정

- 물음을 내기 전에 계획 Task 3 「함께 보일 사실」을 보였다.
  - 접속기록 1년 이상 보관(제8조①)과 권한 내역 3년 보관(제5조③)은 규모와 상관없는 의무다.
  - 하지 않으면 처리방침에 쓰지 않지만 운영 의무는 남는다.
  - 운영자 삭제 도구 실행 기록은 지금 30일 로그 버킷에만 남는다(07-RESEARCH F8).
  - 처리방침 문장 문제가 아니라 운영 문제다.
  - 「한다」고 답한 것만 데이터 목록과 처리방침에 쓴다(D-27).
- 아래 차례로 하나씩 물었다. 답은 물은 글 그대로의 뜻으로 읽는다.
- `U3_SMALL`: 소상공인 요건(소상공인기본법 제2조①, 같은 법 시행령 제3조①), 고시 제4조① 단서, 고시가 「개인」을 정의하지 않는다는 것을 보였다. 사용자가 「해당한다 (yes)」를 골랐다.
- `ONE_PERSON`: 「1인 사업장」은 사용자가 준 사실이 아니라 Claude가 둔 전제라는 것, 틀려도 D-01·D-03은 그대로이고 아니면 D-02의 근거를 다시 본다는 것을 보였다. 사용자가 「맞다 (yes)」를 골랐다.
- `ADM_1`: 요청서 1번이 위 두 답과 같은 사실을 묻는다고 알린 뒤 `ADM_1`을 어떻게 적을지 물었다. 사용자가 「예 (yes)」를 골랐다.
- `ADM_2` (내부관리계획 문서): `U3_SMALL=yes`면 제4조① 단서로 생략할 수 있다는 것을 보이고, 지금 문서로 두었는지만 물었다. 사용자가 「두지 않았다 (no)」를 골랐다.
- `ADM_3`: 표식 값이 `yes|no`뿐이라 「사람마다 계정을 따로 쓰고 공유하지 않는가」(제5조①④)로 물었다. 사용자가 처음에는 「아니요 (no)」를 골랐다.
  - 요청서의 「콘솔 접근자는 누구인가」 부분은 자유 글로 덧붙일 수 있게 했지만 그때는 사용자가 적지 않았다.
  - 정정 (2026-11-28, Wave 6 보고 뒤): 오케스트레이터가 보고에서 `ADM_3=no`가 `ONE_PERSON=yes`와 함께 보면 어색하다며 잘못 읽었는지 물었다. 사용자가 「1인 사업장이라 다 혼자 해」라고 답했다. 오케스트레이터가 제5조④의 뜻(취급자마다 계정을 따로 주고 다른 사람과 공유하지 않음)과, 콘솔 접근자가 대표 1명뿐이고 그 계정을 아무와도 나눠 쓰지 않으면 사실상 「한다」 쪽이라는 것을 보이고 예/아니요를 다시 물었다. 사용자가 「예로 고침 (yes)」을 골랐다. 그래서 `ADM_3=yes`다.
  - 콘솔 접근자: 대표 1명(사용자 답 「다 혼자 해」). 이름은 적지 않는다.
- `ADM_4` (권한 부여·변경·말소 내역을 기록해 3년 보관, 제5조③): 사용자가 「하지 않는다 (no)」를 골랐다.
- `ADM_5` (콘솔 계정 2단계 인증, 제6조②): 「Firebase·Google Cloud와 네이버클라우드 계정 모두에 적용되어 있을 때만 yes」로 물었다. 사용자가 「쓰지 않는다 (no)」를 골랐다.
- `ADM_6` (업무용 컴퓨터·휴대폰 잠금과 보안 업데이트, 제6조⑤·제9조): 둘 다 할 때만 yes로 물었다. 사용자가 「한다 (yes)」를 골랐다.
- `ADM_7` (접속기록 1년 이상, 제8조①)
  - 사용자의 첫 답은 「모르겠음」이었다.
  - 오케스트레이터가 Google Cloud 콘솔을 읽기만 해서 보겠다고 제안했고, 사용자가 그렇게 하기로 골랐다.
  - 읽은 사실(아래 「콘솔에서 읽은 사실」)을 보인 뒤 사용자가 「남기지 않는다 (no)」를 골랐다.
- `ADM_8`과 `PHYS_MEDIA`: 요청서 8번과 물리적 조치의 매체 물음(개인정보가 든 종이·외장 저장장치를 따로 두는가)이 같은 사실을 묻는다고 알리고 한 번 물었다. 사용자가 「두지 않는다」를 골랐고, 이 답 하나로 두 표식을 채웠다 → `ADM_8=no`, `PHYS_MEDIA=no`.
- `PHYS_ROOM` (별도 전산실·서버실): 고시 제10조가 「별도로 두고 있는 경우」에만 적용된다는 것을 보였다. 사용자가 「없다 (no)」를 골랐다.

### 콘솔에서 읽은 사실 (`ADM_7` 물음 때)

출처는 줄마다 적는다. 화면에서 읽은 것은 2026-11-28에 사용자가 고른 뒤 오케스트레이터가 읽기만 한 Google Cloud 콘솔 두 화면이다.

- 로그인한 계정에 보이는 프로젝트 가운데 RunningPencil 프로젝트는 `running-pencil-dev`(이름 「RunningPencil dev」) 하나였다. 운영(prod) 프로젝트는 이 목록에 없었다. (화면: Google Cloud 콘솔 리소스 관리 `cloud-resource-manager`)
- `_Default` 버킷(설명 「Default bucket」): 보존 30일, 리전 global, Unlocked. (화면: 로깅 › 로그 스토리지, `running-pencil-dev`)
- `_Required` 버킷(설명 「Audit bucket」): 보존 400일, 리전 global, Locked. (화면: 로깅 › 로그 스토리지, `running-pencil-dev`)
- 운영자 삭제 도구 실행 기록을 포함한 Cloud Functions 로그는 `_Default`에 남는다. (화면이 아니라 데이터 목록 구간 G가 근거)
- 관리 활동(Admin Activity) 감사 로그(설정·권한 변경)가 `_Required`에 남는다는 것은 Google 문서의 설명이다. 화면에는 버킷 설명 「Audit bucket」만 보였고 어떤 로그가 들어가는지는 화면에서 확인하지 않았다. (보충: 오케스트레이터가 처음 적은 글이 이 줄을 화면에서 읽은 것처럼 보이게 해서 고쳤다)
- 데이터 액세스(Data Access) 감사 로그가 `_Default`로 가고 기본으로 꺼져 있다는 것은 Google 문서의 설명이다. 이 화면에서 확인한 것은 아니다.

출처 정정 보충(오케스트레이터, `f1a1352`와 그다음 커밋) 값 누출 점검: `vals filled=3 emitted=3`, `leak .planning=0 messages=0`, `leak(c) staged=0`. 답 표식은 바꾸지 않았다.

### 07-07에 넘길 것

- `yes` 답은 `ADM_1`·`ADM_3`·`ADM_6` 셋이다(`ADM_3`은 Wave 6 보고 뒤 사용자 정정). 07-07 Task 1은 이 셋만 데이터 목록 구간 I(관리적·물리적)에 옮기고 원고 표식 4를 채운다. 물리적 조치 두 표식은 모두 `no`다.
- `no`로 답한 조치(`ADM_2`·`ADM_4`·`ADM_5`·`ADM_7`)와 물리적 조치는 데이터 목록과 처리방침에 하는 것처럼 적지 않는다(D-27).
- 이 실행은 데이터 목록과 결정 목록을 고치지 않았다.

OK site-clean 07-06-t3 f77279edc7e9

## 07-07 반영

게이트 ④ 답(`## 07-06 관리적 조치`)을 데이터 목록 구간 I와 결정 목록 U3에 옮겨 커밋했다(Task 1 1~4번). 이어 5번 동의·제공 대조에서 `in-app=no`가 나와 원고(표식 4·5·9)를 채우기 전에 멈췄다. 원고 `$W/draft/privacy-policy.html`은 고치지 않았다(지금도 `DRAFT2_OBJ` blob과 같음).

INV_E_SHA=eaaaf6ce72b2

- 데이터 목록 구간 I: 관리적 행 셋 (자) 개인정보 취급자 최소화(물음 1), (차) 관리 계정을 공유하지 않음(물음 3), (카) 업무용 기기 잠금과 보안 업데이트(물음 6)와 물리적 행 둘 (타) 별도 전산실·서버실 없음(`PHYS_ROOM`), (파) 종이·외장 저장장치 없음(물음 8과 `PHYS_MEDIA`)을 더했다. 「하지 않는다」고 답한 물음 2·4·5·7은 행으로 만들지 않았다(D-27).
- (타)의 저장 사업자: 구간 A~H 「수탁자」 칸에서 개인정보 저장이 확인된 곳은 Google (Firebase·GCP)뿐이다. 네이버클라우드는 저장 여부를 확인하지 못해(`NCP_LOCATION=unknown`) 넣지 않았다. Google 시설의 보호 조치는 데이터 목록에 사실이 없어 적지 않았다.
- 구간 I 머리 글과 표 아래 글머리를 사용자 답(2026-11-28) 기준으로 고쳤다.
- 머리 인용문 두 문장(법적 구분, Meta)을 고쳤다. Meta 문장은 「앱에서 끕니다(D-06)」 뒤에 「앱 작업(D-07)이 끝났는지는 07-08이 앱 커밋에서 확인하고, 그 전까지 구간 E의 Facebook SDK 행은 기준 앱 커밋의 사실 그대로」를 덧붙였다(계획 글과 다르게 한 것: 앱 작업 보고 전이라 「끔」을 이미 된 사실로 적지 않음, 계획 threat model 「사용자 보고 → 기록」).
- 결정 목록 U3: 절 끝에 「사실 대조 답 (2026-11-28, 07-06): 소상공인·개인 해당 yes, 1인 사업장 yes」 줄을 더하고, `U3_SMALL=yes`라 한눈에 보기 상태 칸을 「사실 대조 끝남(2026-11-28)」으로 고쳤다.
- 커밋은 두 파일만 담았다. 커밋 전 작업 트리 `scripts/check-site.sh` 통과, 값 누출 점검 (a)(b)(c) 0건.

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak .planning=0 messages=0
leak(c) staged=0
```

OK inv adm rows=5 expected=5

### 동의·제공 대조 (5번)

`INV_E_SHA`의 데이터 목록으로 판정했다. 구간 A 약관 동의 행 `termsAccepted`의 키는 `version`·`service`·`privacy`·`marketing`·`acceptedAt`이다. 동의 키는 `service`(이용약관)·`privacy`(개인정보처리방침)·`marketing`(마케팅 정보 수신) 셋이다. 구간 C 글머리는 「약관 동의 기록(`termsAccepted`)의 키는 … 뿐이고, … 위치정보 동의를 끄거나 철회하는 화면 요소가 없음」이라고 적는다.

CHECK basis BASIS kind=consent row=A consent-key=marketing in-app=yes
HOLD1_CHECK basis LOC_BASIS kind=consent row=C consent-key=none in-app=no
CHECK basis DISCONNECT kind=other row=n/a consent-key=n/a in-app=n/a
CHECK basis NAVER_CORP_CLASS kind=other row=n/a consent-key=n/a in-app=n/a
CHECK basis GA_CLASS kind=other row=n/a consent-key=n/a in-app=n/a

- `BASIS=proposal`: 제안 표에서 동의를 근거로 둔 행은 「마케팅」(①1호 동의 + 정보통신망법 제50조①)과 「위치 기록」이다. 마케팅 수신 동의는 구간 A `termsAccepted.marketing`으로 받으므로 `in-app=yes`다. 「위치 기록」 행의 근거 칸은 6번이 `LOC_BASIS`로 채우므로 아래 `LOC_BASIS` 줄에서 한 번만 판정했다.
- `LOC_BASIS=①4호 + 위치정보법상 개인위치정보 수집 동의(앱에 아직 없음, Phase 8)`: 처리(기록 중 GPS 궤적 `runs/{runId}.path`)는 구간 C에 있다. 답은 위치정보법상 개인위치정보 수집 동의를 근거로 함께 적는다. 이 동의는 따로 받아야 하는 동의라 `privacy`·`service`로 갈음하지 않는다(계획 5번 (가)). `termsAccepted`에 그 동의를 받는 키가 없다 → `consent-key=none`, `in-app=no`.
- `DISCONNECT=user-request`: 이용자 요청에 따른 처리라 동의 근거도 제3자 제공도 아니다.
- `NAVER_CORP_CLASS=not-listed`: 원고에 네이버㈜를 적지 않는 답이라 동의 근거도 제3자 제공도 아니다.
- `GA_CLASS=na`: `G5_SHARING=off`라 묻지 않은 답이다.

`in-app=no`가 하나(`LOC_BASIS`)라 `OK basis-vs-inventory` 줄을 적지 않고, 6번(원고 표식 4·5·9 채우기)을 하지 않고 멈췄다. 보류가 아니라 사용자 답을 기다리는 멈춤이라 `HOLD` 머리를 붙이지 않았다.

사용자에게 보일 사실(계획 5번):
- 표식: `LOC_BASIS` (`## 07-06 처리 근거`)
- 답이 전제한 동의: 위치정보법상 개인위치정보 수집 동의(답 글 안에 「앱에 아직 없음, Phase 8」)
- 데이터 목록(`INV_E_SHA`)에서 없는 것: 구간 A `termsAccepted`에 개인위치정보 수집 동의를 받는 키가 없다(키는 `service`·`privacy`·`marketing`뿐). 결정 목록 U2도 「앱에는 이 동의가 아직 없습니다」라고 적는다.
- 선택지 (실행자는 고르지 않음): (ㄱ) 그 답을 바꾼다 — 07-06의 `LOC_BASIS` 줄과 이 구간의 `CHECK basis LOC_BASIS` 줄 머리에 `HOLD<n>_`을 붙이고, 이 구간에 같은 표식 이름 `LOC_BASIS=`로 새 답을 적은 뒤 5번을 다시 한다. (ㄴ) hold — 07-01 보류 규칙.
- 앱에 없는 동의를 더하는 일은 이 단계 범위가 아니다(개인위치정보 수집 동의는 Phase 8, CONTEXT Deferred).

다시 시작할 곳: 사용자 답을 받은 뒤 Task 1 5번. (ㄱ)이면 새 `LOC_BASIS`로 5번을 다시 하고 6번으로, (ㄴ)이면 보류 규칙으로 끝낸다. 1~4번(`INV_E_SHA`)은 다시 하지 않는다.

OK site-clean 07-07-t1 eaaaf6ce72b2

### 답 바꿈과 5번 다시 (2026-11-28)

사용자가 위 멈춤에 (ㄱ)로 답했다. 07-06의 `LOC_BASIS` 줄과 이 구간의 처음 `CHECK basis LOC_BASIS` 줄 머리에 `HOLD1_`을 붙여 무효로 했다(이 파일에 `HOLD<n>_`이 처음 쓰여 n=1). 새 답은 아래 한 줄이다.

LOC_BASIS=①4호

#### 묻는 과정

- 오케스트레이터가 AskUserQuestion 창으로 물음을 하나씩 냈다(2026-11-28). 이 물음과 아래 (자) 물음 두 개다.
- `LOC_BASIS` 물음 전에 보인 사실
  - 위의 `CHECK basis` 다섯 줄.
  - 빠진 동의 키: `termsAccepted`의 동의 키는 `service`·`privacy`·`marketing`뿐이다. 구간 C는 위치정보 동의 화면 요소가 없다고 적는다. 결정 목록 U2는 「앱에는 이 동의가 아직 없습니다」라고 적는다.
  - 그 동의를 앱에 더하는 일은 이 단계 범위가 아니다(Phase 8).
  - 「①4호」만 고르면 처리방침의 위치 기록 근거에 위치정보법상 동의가 나오지 않는다.
  - hold를 고르면 07-07이 미완료로 끝나고 Task 1부터 다시 한다.
- 오케스트레이터는 법률 판단이라 권고하지 않는다고 밝혔다. 계획도 어느 답이 낫다고 말하지 못하게 한다. 물으면 의견을 내겠다고 했고, 사용자는 묻지 않았다.
- 사용자가 고른 선택지 이름은 「「①4호」만 적음」이다. 뜻은 제안 표 「위치 기록」 행에서 앱에 없는 동의 부분만 뺀 것이다. 그래서 `LOC_BASIS=①4호`다.
- 구간 I (자) 물음 전에 보인 사실
  - (자) 표현 「개인정보를 다루는 사람을 대표자 1명으로 최소화」는 실행자가 `ADM_1`(소상공인·1인 사업장)과 `ADM_3` 보충 「다 혼자 해」로 지은 글이다.
  - 「취급자 최소화」를 하는지는 물은 적이 없다.
  - 나머지 네 칸 (차)(카)(타)(파)는 답한 물음을 그대로 옮긴 것이다.
- 오케스트레이터는 (자)에 대해 자기 의견이라고 밝히고 권고했다. 권고는 사실 문장으로 다시 쓰는 것이고, 그쪽이 D-27 「한다고 답한 것만」에 더 가깝다는 이유였다. 사용자가 그 안을 골랐다.
  - 표현 칸: 「개인정보는 대표자 1명만 다룸」.
  - 조치 이름 칸: 「최소화」를 빼고 「(자) 개인정보를 다루는 사람은 대표자 1명」.
  - 사실 칸: 사용자 말 그대로 둔다.
  - 이미 한 커밋 `INV_E_SHA`는 고치지 않고 새 문서 커밋에 담는다(아래 `INV_E2_SHA`). `INV_E_SHA`는 그대로다.
  - 나머지 네 칸은 사용자가 바꾸라고 하지 않아 그대로 둔다.

#### 5번 다시 (`INV_E_SHA` 데이터 목록 기준)

새 `LOC_BASIS=①4호`는 개인정보 보호법 제15조제1항제4호(계약 이행)만 근거로 적는다. 동의를 근거로 삼지 않고 제3자 제공도 아니다. 그래서 계획 5번 (다)에 따라 `kind=other`로 판정했다. 처리(기록 중 GPS 궤적 `runs/{runId}.path`)는 구간 C에 있다. 나머지 네 줄(`BASIS`·`DISCONNECT`·`NAVER_CORP_CLASS`·`GA_CLASS`)은 답이 바뀌지 않아 위 판정 그대로다.

CHECK basis LOC_BASIS kind=other row=n/a consent-key=n/a in-app=n/a

이 구간에서 머리에 `HOLD1_`이 없는 `CHECK basis` 줄은 다섯이고, 그 가운데 `in-app=no`는 없다.

OK basis-vs-inventory checked=5 mismatches=0

#### 구간 I (자) 고침 커밋

사용자 답대로 데이터 목록 구간 I (자) 행의 조치 이름 칸과 표현 칸을 고쳤다. 이 커밋은 `DATA-INVENTORY.md` 하나만 담았다. 커밋 전 작업 트리 `scripts/check-site.sh`를 통과했고 값 누출 점검 (a)(b)(c)는 0건이었다. 행 수는 바뀌지 않았다(관리적 3, 물리적 2).

INV_E2_SHA=c78d7e3c0a68

```
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak .planning=0 messages=0
leak(c) staged=0
```

### 원고 표식 채우기 (6번)

원고 고치기 절차를 따랐다. (1) `INV_E_SHA`와 `INV_E2_SHA`는 HEAD의 조상이다. (2) 고치기 전 원고는 `DRAFT2_OBJ` blob과 같았고 `$W/draft-pre-07-07.html`로 남겼다. 표식 5 열여덟 자리와 표식 4 두 자리만 바꿨다. 표식 9는 07-06에서 채워 원고에 없다(`GA_CLASS=na`).

표식 5 (처리 근거·법적 구분)
- 표 위 문단(동의/동의 없이 구분): 「처리 근거 칸에 법률 이름 없이 적은 조항은 개인정보 보호법의 조항입니다. 마케팅 정보 수신 동의 여부는 이용자의 동의를 받아 처리하고(선택), 나머지 항목은 이용자의 동의 없이 처리 근거 칸의 근거에 따라 처리합니다.」 아래 처리 근거 칸이 동의를 근거로 두는 행은 마케팅 하나다.
- 처리 근거 칸 열넷: `BASIS=proposal`이라 07-RESEARCH 「처리 근거 제안 표」의 「제안 근거」 열을 그대로 옮겼다(대안·메모 열은 쓰지 않음).
  - 제15조제1항제4호(계약 체결·이행): 회원 정보, 이메일 가입, 약관 동의 기록, 프로필 사진, 코스, 뱃지, 검색과 경로 맞춤 요청, 알림, 서비스 이용 중 자동으로 생기는 정보(「안전한 운영」 묶음).
  - 위치 기록: 새 `LOC_BASIS=①4호` → 제15조제1항제4호(계약 체결·이행).
  - 마케팅: 제15조제1항제1호(동의), 정보통신망 이용촉진 및 정보보호 등에 관한 법률 제50조제1항.
  - 확인자료: 제15조제1항제2호(법령상 의무), 위치정보의 보호 및 이용 등에 관한 법률 제16조제2항.
  - 이용 분석과 오류 기록: 제15조제1항제6호(정당한 이익), 앱 설정에서 거부 가능.
- 연결 해제 문단(`DISCONNECT=user-request`): 「회원탈퇴 전에 이용자가 로그인 제공자와 이 앱의 연결 해제를 진행하면, 연결을 끊으려고 그 로그인 제공자에게 그 제공자의 회원번호와 토큰을 보냅니다. 이것은 이용자의 요청에 따른 처리이고(개인정보 보호법 제15조제1항제4호) 제3자 제공이 아닙니다.」 항목과 받는 곳은 데이터 목록 구간 D 「소셜 연결 끊기」 행이고, 근거는 제안 표 「탈퇴 때 연결 해제」 행이다.
- 네이버㈜ 문단(`NAVER_CORP_CLASS=not-listed`): `<p>` 줄째 지웠다.
- 국외 이전 거부 문단(`REFUSAL=proposal`): D-15 기본 방향 문장 「국외 이전을 거부하려면 회원탈퇴를 해야 하고, 거부하면 서비스를 이용할 수 없습니다.」에 두 문장을 붙였다. 하나는 회원탈퇴 방법 링크(`/data-deletion/#request`)이고, 다른 하나는 「이용 분석과 오류 보고를 위한 수집은 앱 설정에서 끌 수 있습니다」와 `#auto-collection` 링크다.

표식 4 (관리적·물리적 조치)
- 안전성 확보 조치의 관리적·물리적 자리: `INV_E2_SHA`의 구간 I 표현 칸 다섯을 차례대로 `ul` 다섯 `li`로 옮겼다. 표현 칸 글자를 그대로 쓰고 끝만 「…합니다」로 맺었다. 기술적 조치 목록과 같은 꼴이다. (타)는 쌍점 대신 두 문장으로 나눴다.
- 파기 조항의 종이 문장: `PHYS_MEDIA=no`이므로 (파) 행 표현 그대로 「개인정보가 든 종이 문서나 외장 저장장치를 두지 않습니다.」로 썼다.

시험 객체는 HEAD(`INV_E2_SHA`) 위에 `mkobj`로 만들어 `refs/p7-scratch/07-07-draft3`에 붙였다. `build`가 `$W/draft`를 비우므로 빌드하기 전에 원고를 `$W/draft3-src.html`로 복사해 두었다가 빌드 뒤 되살렸다. 지금 스크래치 원고는 `DRAFT3_OBJ`의 blob과 같다.

DRAFT3_OBJ=5117c3755491

```
OK inv-e ancestor eaaaf6ce72b2
OK inv-e2 ancestor c78d7e3c0a68
check-site: 통과 (커밋 5117c3755491, jekyll 3.10.0)
OK draft restored = DRAFT3 blob
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=3 date=2 gate-ids=1 src-gates=3 src-date=3 file-gates=3 file-date=3
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
skip pp D-31
OK pp source values=0 refs=19
rc=0
```

PASS pp draft

OK draft3 gate-ids=1

남은 표식은 1(셋: 항목 표 Analytics 행의 D-32 자리, 자동 수집 장치 거부 방법, 마케팅 수신 동의 철회 경로)과 날짜 표식(07-10)뿐이다.

#### 계획 글과 다르게 한 것 (deviation)

- 「검색과 경로 맞춤 요청」 행의 처리 근거: 제안 표에는 이 행을 이름으로 가리키는 묶음이 없다. 07-04-PLAN과 07-RESEARCH에도 행과 근거의 대응이 없다. 그래서 데이터 목록 구간 D가 이 처리를 둔 자리를 따라 「코스·기록·뱃지」 묶음(①4호)으로 채웠다. 장소 검색 행 목적 칸은 「코스 에디터의 장소·주소 검색」이고, 경로 스냅 행 목적 칸은 「그린 코스를 걷는 길에 맞춤」이다. 사용자가 이 행의 근거를 따로 본 적은 없으므로 07-09 원고 승인 때 보인다.
- 처리 근거 칸의 법률 이름: 열네 칸마다 「개인정보 보호법」을 되풀이하지 않았다. 대신 표 위 문단에 「법률 이름 없이 적은 조항은 개인정보 보호법의 조항」이라고 적었다. 다른 법률(정보통신망법, 위치정보법)은 칸 안에 정식 이름으로 적었다. 위치정보법 줄임말은 `#location`에서 처음 정의되므로 그보다 앞인 표에서는 쓰지 않았다.
- 관리적·물리적 자리: 표식이 `<p>` 하나였지만 다섯 행을 한 문단에 잇지 않고 `ul`로 바꿨다(기술적 조치 목록과 같은 꼴, 허용 요소 안).
- 국외 이전 거부 문단: D-15 기본 방향 문장 뒤에 회원탈퇴 방법 링크 한 문장을 더했다. 제목이 「방법, 절차와 거부의 효과」라서 넣었고, 사이트에 이미 있는 링크(`#destruction`과 같은 `/data-deletion/#request`)를 썼다.

#### 앱 작업에 기대는 문장 (07-08이 확인)

이용 분석·오류 기록 행의 「앱 설정에서 거부 가능」과 국외 이전 거부 문단의 「앱 설정에서 끌 수 있습니다」는 앱 작업 ②(D-09 스위치)가 있어야 참이다. 메뉴 이름·경로는 표식 1 자리라 쓰지 않았고 `#auto-collection` 링크로만 가리켰다. 07-08이 앱 커밋에서 스위치를 확인하기 전에는 사이트 커밋이 없다(D-28 ①).

### 07-09 원고 승인 때 볼 것 (원고를 고치지 않음)

- `#location` 「파기 절차와 방법」 줄은 07-04 원고 그대로이고 표식 자리가 아니다. 그 줄은 「위치정보 동의를 철회하거나 …」로 시작하고 `/data-deletion/#location` 「위치정보 동의 철회」로 잇는다. 이번 `LOC_BASIS=①4호`로 항목 표의 위치 기록은 「동의 없이」 처리하는 항목이 됐다. 앱에는 개인위치정보 수집 동의가 없다(U2). 두 글이 함께 읽힐 때 어긋나 보이지 않는지 사람이 본다.
- 「검색과 경로 맞춤 요청」 행의 처리 근거(위 deviation 첫째).

### Task 2 대기

Task 1 verify가 exit 0이다. Task 2(D-07 앱 작업 보고, gate blocking-human)는 사용자가 앱 저장소 작업을 마칠 때까지 기다린다. 받을 것은 다음과 같다.
- 앱 커밋 해시와 ①~⑤ 항목별 주요 파일 경로.
- `meta=off`.
- `mkt=added` 또는 `mkt=not-added`.
- `d32=`: `G5_SIGNALS=off`(`## 07-05 콘솔 답`)이므로 해당하는 답은 `not-needed`다.
- 또는 hold.

④ iOS는 보고를 받지 않는다. 07-08이 앱 커밋에서 D-37의 세 사실을 확인한다. 받은 답은 `## 07-07 앱 작업 보고` 구간에 적는다. 다시 시작할 곳은 Task 2이고, Task 1은 다시 하지 않는다.

OK site-clean 07-07-t1 c78d7e3c0a68

## 07-07 앱 작업 보고

사용자가 앱 저장소(`$APP`)에서 D-07 ①~⑤를 마치고 보고했다(Task 2, gate blocking-human). 아래 표식은 사용자 보고를 그대로 옮긴 것이다. 항목마다 요청서(`## 07-05 요청서` 「앱 작업 요청 (D-07 ①~⑤)」)의 사실이 그 앱 커밋의 코드에서 참인지는 07-08 Task 1이 읽기 전용으로 판정한다. 그 전까지 이 보고는 사실로 쓰지 않는다(계획 threat model 「사용자 보고 → 기록」).

APP_WORK_HEAD=f2c86631410f
APP_ITEM_1=android/app/src/main/AndroidManifest.xml, ios/Runner/Info.plist
APP_ITEM_2=lib/features/privacy/presentation/analytics_collection_setting_row.dart, lib/features/privacy/application/analytics_collection_notifier.dart:42-91
APP_ITEM_3=lib/features/privacy/presentation/marketing_consent_setting_row.dart, lib/features/privacy/data/marketing_consent_repository.dart:67
APP_ITEM_4=android/app/src/main/AndroidManifest.xml
APP_ITEM_5=lib/features/terms/presentation/app_terms_documents.dart
META_TOGGLE=off
MKT_NOTICE=added
D32_ANSWER=not-needed
APP_WORK=reported

- `APP_ITEM_2`의 두 번째 경로는 사용자가 「끄기 호출·기본값·유지」를 담은 곳으로 함께 적은 파일과 줄 범위다.
- `APP_ITEM_3`의 두 번째 경로는 사용자가 「`termsAccepted.marketing` 쓰기」를 담은 곳으로 적은 파일과 줄이다.
- `APP_ITEM_4`는 ④의 Android 쪽(`google_analytics_adid_collection_enabled`)이다. ④ iOS는 보고를 받지 않았다(아래).
- `MKT_NOTICE=added`: 사용자 보고는 「바꾸는 순간 스낵바로 앱 이름·날짜·결과를 보임, 날짜는 저장 안 함」이다.
- `D32_ANSWER=not-needed`: 07-05의 마지막 `G5_SIGNALS`가 `off`(`## 07-05 콘솔 답`)라 사용자가 `not-needed`로 답했다.

### 받은 과정

- 2026-11-28, `meta=off` (오케스트레이터 대화).
  - 사용자는 처음에 토글을 찾지 못했다. 이 앱은 Facebook을 로그인에만 쓴다.
  - 오케스트레이터가 Meta 문서 사실을 보였다. 코드의 `AutoLogAppEventsEnabled` 플래그와 대시보드 토글 가운데 하나라도 끄면 자동 이벤트 로깅이 꺼지고, 둘이 다르면 대시보드 설정이 앞선다.
  - 사용자가 Meta 앱 대시보드에서 「Facebook SDK 자동 이벤트 로깅」 설정(드롭다운, 그때 값 「지정되지 않음」)을 찾았다. 화면 설명은 이 옵션 값이 `AutoLogAppEventsEnabled` 플래그와 다르면 이 옵션 값이 앞선다고 적는다. 사용자가 이 설정을 끄고 `meta=off`로 답했다.
  - 대시보드 값은 코드에 흔적이 없으므로 사용자 보고로만 받는다(요청서 ①).
- 2026-11-30, 앱 작업 보고 (사용자가 오케스트레이터에 붙여 넣은 글).
  - 앱 커밋 `f2c86631410f`. 사용자 설명은 「①~⑤ 모두 담은 커밋, 기준 `92e986c3`·`f60763a9`의 자손」이다.
  - 항목별 경로는 위 `APP_ITEM_1`~`APP_ITEM_5` 그대로다.
  - `mkt=added`, `d32=not-needed`(사이트 기록 `G5_SIGNALS=off`).
- 오케스트레이터가 `$APP`에서 읽기 전용으로 본 것 (07-08 검증이 아니다).
  - `f2c86631410f`가 커밋으로 풀린다. 커밋 날짜는 2026-11-30이고, 제목은 약관 「상세 보기」와 설정 약관 행을 사이트 이용약관·개인정보처리방침으로 여는 앱 쪽 quick 작업이다.
  - 그 커밋은 `92e986c3`·`f60763a9`의 자손이고 앱 `main`의 조상이다.
  - 보고한 경로 일곱 개가 그 커밋에 모두 있다.
  - 그 커밋의 `app_terms_documents.dart`에 `privacy: Uri.parse('https://runningpencil.com/privacy-policy/')` 줄이 있다.
  - 2026-11-28에 앱의 `marketing_consent_setting_row.dart`에서 스위치를 바꾸는 데 성공하면 「{앱 이름} 마케팅 정보 수신 동의/거부를 처리했어요 ({날짜})」 스낵바를 띄우는 코드를 읽었다(날짜는 저장하지 않음). `mkt=added` 보고와 맞는다.
- 실행자가 이 기록 전에 `$APP`에서 다시 본 것 (읽기 전용 `cat-file`·`merge-base`·`rev-parse`·`log`).
  - `f2c86631410f`가 커밋으로 풀린다.
  - `92e986c3`·`f60763a9`의 자손이다.
  - 경로 일곱 개가 그 커밋에 있다.
  - 앱 저장소는 고치지 않았다(D-07).
- 사용자 참고 (확인하지 않은 사용자 말).
  - 「이 커밋에는 Kit rc.17 merge가 들어 있지만 로그인 이벤트 함수는 비어 있어 새로 모으는 정보는 없음」.
  - 실행자와 오케스트레이터 모두 이 말을 코드로 확인하지 않았다. 07-08이 `APP_WORK_HEAD`에서 그 merge가 새 수집을 더하지 않는지 데이터 목록 재기준 때 함께 본다. 그 전까지 사실로 쓰지 않는다.
- ④ iOS (D-37).
  - 사용자에게 따로 묻지 않았다.
  - 07-08 Task 1이 `APP_WORK_HEAD`에서 세 사실을 기계로 확인한다. 최소 iOS 14.5 이상, `ios/`에 `NSUserTracking` 키 없음, ATT 요청 코드·패키지 없음이다.
  - 하나라도 깨지면 07-08이 멈추고 사용자에게 다시 묻는다.
- 이 기록에는 비밀·토큰·계정 값과 사업자 값을 적지 않았다.

OK site-clean 07-07-t2 8ffa762d5c34

## 07-08 앱 사실

07-08 Task 1 (tracer). 근거는 `APP_WORK_HEAD`(`f2c86631410f`, `## 07-07 앱 작업 보고`)의 커밋 사실뿐이다. 앱 저장소는 `git -C "$APP"`의 `cat-file`·`merge-base`·`show`·`grep`·`diff --name-only`·`rev-parse`로 읽기만 했고 고치지 않았다(D-07). 앱 HEAD와 앱 작업 트리는 사실의 근거로 쓰지 않았다.

- 스크래치 재확인 (가)~(라): `$W/lib.sh` 함수 열넷(도움 함수 `_yvals` 하나는 따로 있음), 복사한 Playwright 1.59.1, `$W/pw/p7-privacy.mjs`·`$W/p7-check.sh` 있음, `$W/base/TREE`가 `BASE_SHA` 트리와 같음. 다시 만든 것 없음(`REGEN` 없음).
- 표식 이름 겹침: 이 기록 전 EVIDENCE에 `APP_MENU_`·`AGE_GENDER=`·`APP_FACTS=`·`REBASE7_SHA=`·`DRAFT4_OBJ=`로 시작하는 줄이 없었다.

OK app head descends 92e986c3
appcheck7 f2c86631410f fb-autolog-android=1 fb-adid-android=1 fb-autolog-ios=1 fb-adid-ios=1 ga-adid-android=1 collection-calls=6 privacy-url=1 ios-min=15.6 ios-tracking-desc=0 ios-att-refs=0
OK app drift 8a37edc653c3 commits=44 evidence-paths=3

- `appcheck7` 줄은 탐침이다. 판정은 아래 항목별 코드 읽기로 했다(07-01 scratch_contract).
- drift 줄의 `commits=`는 계획 action 1의 정의대로 `git -C "$APP" diff --name-only "$AW" HEAD`의 줄 수(바뀐 파일 수)다. 그 가운데 데이터 목록 「근거로 삼은 경로」에 있는 것은 `docs/kit-fork.md`, `infra/router/deploy.sh`, `lib/l10n/app_ko.arb` 셋이다. 파일 이름만 쟀고, 그 내용은 사실의 근거로 쓰지 않았다.
- `lib/l10n/app_ko.arb`가 `AW` 뒤에 바뀌었다. 아래 메뉴 경로는 `AW`의 ARB 글자이고, 앱 HEAD의 ARB에서는 다시 확인하지 않았다(근거는 `AW`뿐, Phase 6 D-36).
- 체크포인트 전 실행이 잰 앱 HEAD는 `933be1b8b716`(11줄, 모두 앱 문서)이었다. 그 뒤 앱 HEAD가 더 나아가 이번에 다시 쟀다.

### 항목별 판정 (D-07 ①~⑤)

OK app item 1 fb-autolog=off fb-adid=off android,ios meta-toggle=off
SRC item 1 android/app/src/main/AndroidManifest.xml:64
SRC item 1 android/app/src/main/AndroidManifest.xml:67
SRC item 1 ios/Runner/Info.plist:91
SRC item 1 ios/Runner/Info.plist:93

- ① 매니페스트의 `com.facebook.sdk.AutoLogAppEventsEnabled`(64-65행)와 `com.facebook.sdk.AdvertiserIDCollectionEnabled`(67-68행)의 값이 `false`다. `Info.plist`의 `FacebookAutoLogAppEventsEnabled`(91-92행)와 `FacebookAdvertiserIDCollectionEnabled`(93-94행)가 `<false/>`다. Meta 대시보드 토글은 코드에 흔적이 없어 사용자 보고 `META_TOGGLE=off`(07-07)로 받았다.

OK app item 2 switch default-on persists calls=analytics,crashlytics
SRC item 2 lib/features/privacy/application/analytics_collection_notifier.dart:45
SRC item 2 lib/features/privacy/application/analytics_collection_notifier.dart:74
SRC item 2 lib/features/privacy/application/analytics_collection_notifier.dart:75
SRC item 2 lib/features/privacy/presentation/analytics_collection_setting_row.dart:75
SRC item 2 lib/features/settings/presentation/app_settings_sections.dart:43
APP_ITEM2_BASIS=accept-sdk

- ② 이 OK 줄은 사용자 결정 `accept-sdk`(2026-11-30)에 기댄다. 줄의 `persists`는 SDK가 수집 설정을 스스로 유지한다는 공식 문서 사실에 근거한다. 앱이 실행할 때 그 값으로 SDK를 다시 부른다는 코드 사실이 아니다.
- 코드 사실 (`AW`):
  - 스위치: 설정의 「개인정보」 묶음 첫 행이다. 둘러보기(익명)와 정식 회원 모두에게 보인다(`app_settings_sections.dart:40-45`). 스위치를 바꾸면 `analytics_collection_setting_row.dart:75`가 `change(isEnabled: …)`를 부른다.
  - 끌 때: `analytics_collection_notifier.dart` 74행 `setAnalyticsCollectionEnabled(false)`, 75행 `setCrashlyticsCollectionEnabled(false)`, 77행 `deleteUnsentReports()`(기기에 남은 미전송 오류 보고 삭제). 켤 때는 70-72행(미전송 보고 삭제 뒤 두 SDK를 켬)이다. 어느 단계든 실패하면 86·91행에서 두 SDK를 이전 값으로 되돌리고 저장값은 바꾸지 않는다.
  - 기본값: `build()`(42-50행)가 앱 소유 SharedPreferences 키를 읽는다. 값이 없거나 읽기에 실패하면 켜짐이다(45행 `?? true`, 48행).
  - 실행할 때 다시 부르지 않음: `build()`는 SharedPreferences만 읽고 SDK를 부르지 않는다. `lib`에서 두 호출이 든 줄은 이 파일 `change()` 안의 여섯 줄(71·72·74·75·86·91행)뿐이다(`appcheck7` `collection-calls=6`). `lib/core/bootstrap.dart`에는 수집 설정 호출이 없다. 매니페스트·`Info.plist`·`firebase.json`에 수집 기본값을 바꾸는 키가 없다(`AW`에서 `CollectionEnabled`·`collection_enabled` 검색에 걸린 것은 ①·④의 광고 ID 키 셋뿐).
- 체크포인트 전 실행의 판정: 요청서(`## 07-05 요청서` 「앱 작업 요청」 ②)의 「바꾼 값이 다음 실행에도 유지되어 그 값으로 다시 부른다」 가운데 「다시 부른다」가 코드에 없었다. 그래서 앞 실행자가 기록 전에 멈추고 「item 2 판정 실패(FAIL)」로 보고했다. 그 checkpoint는 결정(gate blocking-human)이었고 선택지는 `app-fix`·`accept-sdk`·`hold`였다. 그 실행은 커밋도 파일 변경도 하지 않았다.
- 받은 과정: 오케스트레이터가 사실과 선택지를 사용자에게 보였다. 그리고 자기 의견이라고 밝힌 권고(「accept-sdk, 조건부」)와 조건을 따로 붙였다. 사용자는 그 권고를 듣고 2026-11-30 질문 창에서 `accept-sdk`를 골랐다. 실행자는 고르지 않았다.
- `accept-sdk`의 뜻 (사용자 결정): 앱이 실행할 때 `set*CollectionEnabled`를 다시 부르지 않고, 두 SDK가 수집 설정을 스스로 유지하는 것을 ② 충족으로 받는다. 앱 코드 주석(`analytics_collection_notifier.dart:7-10`)도 같은 근거로 Kit `bootstrap.dart`를 고치지 않았다고 적는다.
- SDK 유지 근거 (공식 문서, `AW` 밖, 2026-11-30 조회):
  - Firebase Analytics Android 참조, `FirebaseAnalytics.setAnalyticsCollectionEnabled`: "Sets whether analytics collection is enabled for this app on this device." / "This setting is persisted across app sessions. By default it is enabled." https://firebase.google.com/docs/reference/android/com/google/firebase/analytics/FirebaseAnalytics (오케스트레이터 조회)
  - Firebase Analytics Apple(Swift) 참조, `Analytics.setAnalyticsCollectionEnabled`: 위와 같은 두 문장. https://firebase.google.com/docs/reference/swift/firebaseanalytics/api/reference/Classes/Analytics (오케스트레이터 조회)
  - Crashlytics Apple(Swift) 참조, `Crashlytics.setCrashlyticsCollectionEnabled(_:)`: "When you set a value for this method, it persists across runs of the app. The value does not apply until the next run of the app." https://firebase.google.com/docs/reference/swift/firebasecrashlytics/api/reference/Classes/Crashlytics (실행자 조회)
  - Crashlytics Android 참조, `FirebaseCrashlytics.setCrashlyticsCollectionEnabled`: "When set to false, the new value does not apply until the next run of the app." https://firebase.google.com/docs/reference/android/com/google/firebase/crashlytics/FirebaseCrashlytics (실행자 조회)
  - FlutterFire `firebase_crashlytics` API 참조, `setCrashlyticsCollectionEnabled`: "When you set a value for this method, it persists across runs of the app." https://pub.dev/documentation/firebase_crashlytics/latest/firebase_crashlytics/FirebaseCrashlytics/setCrashlyticsCollectionEnabled.html (실행자 조회)
- 사용자가 받아들인 권고의 조건을 사실로 옮긴다. Crashlytics는 끈 그 실행이 끝날 때까지 켜진 채이고, 다음 실행부터 꺼진다(위 Crashlytics 참조 두 곳). 그래서 데이터 목록과 원고에는 오류 보고가 끄는 즉시 멈춘다고 쓰지 않는다(Task 2·3). Analytics가 언제부터 멈추는지는 위 문서에 없으므로 따로 쓰지 않는다.
- 처리방침에 쓰지 않는 확신 낮은 점: 앱 스위치 표시값(SharedPreferences)과 SDK 안에 유지되는 값은 따로 저장되어, 이론상 어긋날 수 있다.

OK app item 3 marketing-switch rules-allow
SRC item 3 lib/features/privacy/data/marketing_consent_repository.dart:67
SRC item 3 firestore.rules:54
SRC item 3 firestore.rules:398
SRC item 3 lib/features/settings/presentation/app_settings_sections.dart:44

- ③ 스위치를 바꾸면 `marketing_consent_setting_row.dart:70`이 `change(isAccepted: …)`를 부른다. 저장소의 트랜잭션은 `termsAccepted`가 맵일 때만 `termsAccepted.marketing` 하나를 update한다(`marketing_consent_repository.dart:64-69`).
- 규칙: `clientKeys()`(48-50행)에 `termsAccepted`가 있다. update(398-402행)는 바뀐 키가 `clientKeys()` 안이고 `termsOk`(67-73행)를 지켜야 한다. `termsOk`는 `termsShape`(54-64행: 다섯 필드, `marketing is bool`, `acceptedAt <= request.time`)와 version 비감소(72행)다. `marketing`만 바꾸면 나머지 필드와 version이 그대로라 허용된다.
- 이 스위치는 정식 회원에게만 보이고 둘러보기(익명)에서는 숨는다(`app_settings_sections.dart:44` `if (!isAnonymous)`). 바꾸는 데 성공하면 스낵바로 결과를 보인다(`MKT_NOTICE=added`, 07-07).

OK app item 4 ga-adid=off ios-idfa=unreadable ios-min=15.6 tracking-desc=0 att-refs=0
SRC item 4 android/app/src/main/AndroidManifest.xml:72
SRC item 4 ios ios/Runner.xcodeproj/project.pbxproj:472

- ④ Android: 매니페스트 72-73행 `google_analytics_adid_collection_enabled`의 값이 `false`다.
- iOS (context 「iOS 광고 식별자 판정」, D-37):
  - (1) `ios/` 아래 `IPHONEOS_DEPLOYMENT_TARGET` 줄은 12개이고 모두 `ios/Runner.xcodeproj/project.pbxproj`에 있다(첫 줄 472행). 값은 모두 숫자 15.6이고 xcconfig에는 없다. 가장 낮은 값 `ios-min`은 15.6이다.
  - (2) `git grep -F NSUserTracking "$AW" -- ios/`의 종료 코드가 1이다(없음).
  - (3) `ios/`·`lib/`·`packages/`·`pubspec.yaml`·`pubspec.lock`에서 ATT 식(`git grep -i -E`)의 종료 코드가 1이다(없음).
  - 셋이 모두 참이라 `unreadable`이다. 광고 식별자 지원 모듈이 빌드에 연결되는지는 판정하지 않았다(D-37).

OK app item 5 privacy-detail=site
SRC item 5 lib/features/terms/presentation/app_terms_documents.dart:22
SRC item 5 lib/features/onboarding/presentation/_widgets/terms_checkbox_group.dart:145

- ⑤ 온보딩 약관 동의의 「개인정보처리방침」 행의 「상세 보기」가 `openTermsDocument(context, TermsType.privacy)`를 부른다(`terms_checkbox_group.dart:145`). 그 문서 주소는 `privacy: Uri.parse('https://runningpencil.com/privacy-policy/')`이다(`app_terms_documents.dart:22`). `terms_document_opener.dart`는 주소가 있으면 앱 안 브라우저 보기(`LaunchMode.inAppBrowserView`)로 열고, 주소가 없을 때만 앱 안 화면으로 간다.

### 메뉴 이름 (ARB 글자 그대로)

APP_MENU_ANALYTICS=설정 → 개인정보 → 분석 · 오류 정보 보내기
APP_MENU_MARKETING=설정 → 개인정보 → 마케팅 정보 수신
SRC menu settingsTitle lib/l10n/app_ko.arb:244
SRC menu privacySettingSection lib/l10n/app_ko.arb:625
SRC menu privacyAnalyticsToggle lib/l10n/app_ko.arb:626
SRC menu privacyMarketingToggle lib/l10n/app_ko.arb:628

- 설정 화면 제목은 `settingsTitle`(`settings_screen.dart:136` 앱 바), 묶음 제목은 `privacySettingSection`(`app_settings_sections.dart:41`)이다. 스위치 이름은 `privacyAnalyticsToggle`(`analytics_collection_setting_row.dart:54`)과 `privacyMarketingToggle`(`marketing_consent_setting_row.dart:49`)이다.
- 경로 글자는 `AW`의 ARB 값을 프로그램으로 이어 만들었다. 가운뎃점(U+00B7)과 그 앞뒤 공백도 ARB 그대로다. 경로 꼴 「설정 → <구획> → <스위치 이름>」은 계획 action 3의 꼴이다.

### D-32

AGE_GENDER=excluded

- ④가 `OK app item 4 ga-adid=off ios-idfa=unreadable …`이고, 줄 머리가 `G5_SIGNALS=`인 마지막 줄이 `off`(`## 07-05 콘솔 답`)다. 그래서 `excluded`다. 07-07의 `D32_ANSWER=not-needed`와도 맞는다. 실행자는 어느 쪽도 고르지 않았다.

APP_FACTS=OK

OK site-clean 07-08-t1 0d7a29c19215

## 07-08 재기준

07-08 Task 2. 데이터 목록을 `APP_WORK_HEAD`(`f2c86631410f`)로 재기준하고 결정 목록 N1·N4·N5를 고쳤다(D-10). 두 파일만 한 문서 커밋으로 남겼다.

REBASE_CITES checked=41 fixed=34
OK devjson same enabledAuthProviders=config/dev.json:18 emailDelivery=config/dev.json:19

- 재확인: 「근거로 삼은 경로」 93개를 `while IFS= read -r` 루프로 배열에 담아 `git -C "$APP" diff --name-only 92e986c3 "$AW" -- <경로들>`을 돌렸다. 바뀐 근거 경로는 여섯이다: `android/app/src/main/AndroidManifest.xml`, `docs/guide.md`, `docs/kit-fork.md`, `ios/Runner/Info.plist`, `lib/features/settings/presentation/app_settings_sections.dart`, `lib/l10n/app_ko.arb`.
- 인용 수: `checked`는 데이터 목록에서 이 여섯 파일을 `경로:행` 꼴로 가리킨 인용 수다. 인용마다 `92e986c3`의 그 행 묶음과 내용이 똑같은 줄 묶음을 `AW`에서 찾아 새 행 번호로 바꿨다. `fixed`는 행 번호가 달라진 인용 수이고, 나머지 7곳은 행 번호가 같았다. `docs/guide.md:2629`는 같은 명령 줄이 `AW`에 두 번(2630·2675행) 나온다. 앞뒤 글(「⑦ 확장 함수에 호출 권한을 준다」)이 같은 2630행으로 골랐다. 이번에 새로 더한 인용은 이 수에 넣지 않았다.
- `config/dev.json`(앱이 추적하지 않는 로컬 파일, 재확인 규칙 4)을 직접 열어 두 키만 봤다. 값이 데이터 목록 인용과 같고 행도 18·19행 그대로다. 값은 여기에 옮기지 않았다.
- 07-07에서 넘어온 사용자 말 「Kit rc.17 merge가 새 수집을 더하지 않음」을 `92e986c3..AW` 범위에서 확인했다. 그 merge(`4994a0be`)는 로그인 화면·시트가 로그인 이벤트를 앱 함수 `handleAppLoginEvent`로 넘기는 자리를 더했다. 그 함수의 본문은 비어 있다(`lib/features/auth/presentation/app_login_events.dart:15`). 같은 범위에서 `lib`·`functions/src`에 더해진 줄 가운데 `logEvent`·`setUserProperty`·`setUserId`·`setCustomKey`·`recordError`·`collection(` 같은 수집·쓰기 호출은 마케팅 스위치의 `users/{uid}` update(이미 있던 `termsAccepted.marketing`)와 분석 스위치의 SharedPreferences 키 하나뿐이다. 그래서 사용자 말은 코드와 맞는다.
- 앱 작업 행 (계획 action 2):
  - 구간 E Facebook SDK 행: 자동 이벤트 기록·광고 ID 수집 끔(Android 매니페스트·iOS Info.plist 키 false, Meta 대시보드 토글 끔, Phase 7 D-06)과 근거 행(매니페스트 64-68행, `Info.plist` 91-94행).
  - Analytics·Crashlytics 행: 「수집을 끄는 스위치가 앱에 없음」을 「앱 설정 스위치로 끌 수 있음: 「`APP_MENU_ANALYTICS`」 (Phase 7 D-09)」로 고쳤다.
  - Analytics 행에 광고 ID 수집 끔(D-32)과 D-37 문장(「광고 식별자 지원 모듈은 연결되지만 ATT 권한 요청이 없어 값을 받지 못함」, 최소 iOS 15.6)을 더했다. 근거 칸에 Task 1의 `SRC item 4` 두 곳(매니페스트 72-73행, `ios/Runner.xcodeproj/project.pbxproj:472`)을 더했다. 연령·성별·관심분야는 `AGE_GENDER=excluded`라 「수집하지 않음(Android 광고 ID 끔·iOS 광고 식별자 값 없음·Google 신호 꺼짐, D-32·D-37)」이다.
  - Crashlytics 행과 표 아래 글머리에 「끄면 다음 실행부터 수집이 멈추고, 끈 그 실행 동안은 켜진 채임 (공식 문서)」를 적었다. 이것은 사용자가 받아들인 권고의 조건이다(`## 07-08 앱 사실` ②). 「끌 때 앱이 기기에 남은 미전송 오류 보고를 지움」(notifier 77행)도 적었다. Analytics가 언제부터 멈추는지는 문서에 없어 쓰지 않았다.
  - 「끈 값은 SDK가 다음 실행에도 유지함」의 근거는 공식 문서와 사용자 결정 `accept-sdk`이다. 앱이 실행할 때 다시 부른다고 쓰지 않았다.
  - 구간 A 약관 동의 행: 「마케팅 정보 수신은 앱 설정 「`APP_MENU_MARKETING`」에서 바꿀 수 있음 (Phase 7 D-08 …)」과 「온보딩 「상세 보기」는 사이트 처리방침을 엶 (D-33)」을 더했다. 스위치가 정식 회원에게만 보인다는 사실도 함께 적었다.
  - 표 아래 Analytics·Crashlytics 글머리의 「호출은 … 어디에도 없습니다」 문장을 새 사실로 고쳤다. `setConsent`는 `AW`에도 없다(`git grep` 종료 코드 1).
  - Facebook 글머리는 끄는 키와 대시보드 토글로 고쳤다. 끈 뒤의 실제 전송은 확인하지 않았다고 남겼다.
  - 「확인할 것」 표: 「Facebook SDK 실제 전송」 행은 「앱에서 끔」(Events Manager 확인은 아님)으로 고쳤다. 「마케팅 푸시 발송 여부」 행은 「정함 (D-08)」으로 고치고, `AW`의 `functions/src`에 마케팅 발송 코드가 없다고 적었다. 두 행의 막는 단계는 「없음」이다.
  - 구간 E 「기기 안 설정」 행에 분석 스위치 값(SharedPreferences, notifier 39행)을 더했다. 앱 작업이 더한 기기 안 키이고, 서버로 보내지 않는다(D-13: 처리 항목 아님).
- 머리: 「기준 앱 커밋」을 `f2c86631` (2026-11-30)으로 바꾸고, 「재확인 규칙」 본문과 명령의 `92e986c3`을 새 기준으로 고쳤다. 지난 정정·재기준 기록의 `92e986c3`·`3afb2085`는 역사 기록이라 그대로 두었다. 「재기준 (Phase 7, D-10)」 글을 Phase 6 기록 아래에 더했다(`tools/course-editor/` 범위 밖, 07-RESEARCH 항목 14). 구간 I 끝의 행 번호 기준 문장도 새 기준으로 고쳤다(그 구간이 인용한 파일은 바뀌지 않음). 새 근거 경로 여섯을 「근거로 삼은 경로」 끝에 더했다.
- 결정 목록: N1·N4·N5 성격 칸 끝의 「앱 반영 대기」를 「앱 반영됨 (앱 `f2c86631`)」로 고쳤다. 다른 행은 고치지 않았다.

```
git diff --cached --name-only → .planning/baseline/DATA-INVENTORY.md .planning/baseline/DECISIONS.md
vals filled=3 emitted=3
leak .planning=0 messages=0
check-site: 통과 (작업 트리, jekyll 3.10.0)
```

REBASE7_SHA=e5ffd52789c1

OK site-clean 07-08-t2 e5ffd52789c1

## 07-08 원고

07-08 Task 3. 07-06 「원고 고치기 절차」로 원고의 마지막 게이트 표식 1을 채웠다. 고친 것은 스크래치 원고 `$W/draft/privacy-policy.html`뿐이고 사이트 커밋은 없다(D-28: 사이트 커밋은 07-10·07-11). 고치기 전 원고는 `$W/draft-pre-07-08.html`(`DRAFT3_OBJ` blob과 같음)에 남겼다.

- (1) 데이터 목록에 이 사실이 들어간 커밋 `REBASE7_SHA`가 HEAD의 조상이다.
- (2) 표식 1 네 자리를 채웠다. 메뉴 경로는 EVIDENCE `APP_MENU_ANALYTICS`·`APP_MENU_MARKETING`의 글자(`AW`의 ARB 값)를 프로그램으로 그대로 넣었다. 다른 문장은 바꾸지 않았다.
  - 항목 표 이용 분석(Firebase Analytics) 행의 D-32 자리: `AGE_GENDER=excluded`이므로 표식째 지웠다(앞 공백 포함). 연령·성별·관심분야는 원고에 없다.
  - `#auto-collection` 「거부 방법」: 「앱의 「`APP_MENU_ANALYTICS`」에서 끌 수 있습니다. 오류 보고(Firebase Crashlytics)는 끈 뒤 앱을 다음에 실행할 때부터 멈춥니다.」 둘째 문장은 아래 deviation이다.
  - `#rights` 「마케팅 정보 수신 동의 철회」: 「앱의 「`APP_MENU_MARKETING`」」. 같은 목록의 다른 줄(「앱의 「설정 → 내 계정 → 회원탈퇴」」)과 같은 꼴이다.
  - `#transfer` 국외 이전 거부 문단: 「앱 설정에서 끌 수 있습니다」를 「앱의 「`APP_MENU_ANALYTICS`」에서 끌 수 있습니다」로 고쳤다(계획 action 1 마지막 문장).
- (3) 시험 객체는 HEAD(`REBASE7_SHA`) 위에 `mkobj`로 만들어 `refs/p7-scratch/07-08-draft4`에 붙였다(gc 방지, 푸시 안 함, 브랜치에는 없음). `build`가 `$W/draft`를 비우므로 빌드하기 전에 원고를 `$W/draft4-src.html`로 복사해 두었다가 빌드 뒤 되살렸다. 지금 스크래치 원고는 `DRAFT4_OBJ`의 blob과 같다. 객체가 HEAD와 다른 파일은 `privacy-policy/index.html` 하나다.
- 판정 명령: `scripts/check-site.sh "$D4"`, `build draft "$D4"`, `bash "$W/p7-check.sh" "$W/draft/site/privacy-policy/index.html" "$W/draft/privacy-policy.html" draft`, `sect`로 뽑은 `auto-collection`·`rights`·`transfer`에서 메뉴 경로 고정 문자열 찾기. 화면은 `serve draft 4703` 뒤 `$W/pw`에서 `node p7-privacy.mjs http://127.0.0.1:4703 '' --shot "$W/cap/draft4"`로 판정하고 `stop draft`. 캡처 네 장은 `$W/cap/draft4/`에 있다. 로그는 `$W/t-07-08-check.log`, `$W/t-07-08-pw.log`이다.

DRAFT4_OBJ=ae585c59ca65

```
OK rebase7 ancestor e5ffd52789c1
check-site: 통과 (커밋 ae585c59ca65, jekyll 3.10.0)
OK draft restored = DRAFT4 blob
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=0 date=2 gate-ids= src-gates=0 src-date=3 file-gates=0 file-date=3
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
skip pp D-31
OK pp source values=0 refs=19
PASS pp draft
```

OK draft4 gate-ids= date=2
OK draft4 menu analytics
OK draft4 menu marketing
OK draft4 menu transfer-refusal

- 게이트 표식이 0개다(`markers gates=0 gate-ids=`, 원본·출력 파일 모두 0). 남은 것은 날짜 표식뿐이다: 본문 2(시행 문장, 연혁 줄), front matter `updated`까지 원본 3. 날짜는 07-10이 채운다.

```
OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok
OK chromium 375 anchor history ok-end
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok
OK chromium 1280 anchor remedies ok
OK chromium 1280 anchor history ok-end
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok
OK webkit 375 anchor history ok-end
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok
OK webkit 1280 anchor remedies ok
OK webkit 1280 anchor history ok-end
PASS privacy
```

### 계획 글과 다르게 한 것 (deviation)

- `#auto-collection` 「거부 방법」에 문장 하나를 더했다: 「오류 보고(Firebase Crashlytics)는 끈 뒤 앱을 다음에 실행할 때부터 멈춥니다.」 계획의 꼴은 「앱 <APP_MENU_ANALYTICS>에서 끌 수 있다」까지다. 하지만 사용자가 `accept-sdk`를 고를 때 받아들인 권고에 조건이 있었다: 오류 보고가 끄는 즉시 멈춘다고 쓰지 않고 사실대로 적는다(`## 07-08 앱 사실` ②). 이 문장은 데이터 목록 구간 E Crashlytics 행(`REBASE7_SHA`)의 「끄면 다음 실행부터 수집이 멈추고」와 공식 문서(Crashlytics Apple·Android 참조)에 기댄다. 표식 1 자리 안에서만 쓴 글이고, 그 밖의 문장은 바꾸지 않았다. Analytics가 언제부터 멈추는지는 문서에 없어 쓰지 않았다.
- 원고 다른 자리(항목 표 「앱 설정에서 거부 가능」, 국외 이전 거부 문단 「끌 수 있습니다」)에는 끄는 즉시 멈춘다는 글이 없어 고치지 않았다.

### 07-09 원고 승인 때 볼 것 (원고를 고치지 않음)

- 「마케팅 정보 수신」 스위치는 정식 회원에게만 보이고 둘러보기(익명)에서는 숨는다(데이터 목록 구간 A). 원고의 철회 경로 줄은 메뉴 경로만 적었다. 둘러보기 이용자에게 이 줄이 어떻게 읽히는지 사람이 본다.
- 「분석 · 오류 정보 보내기」의 가운뎃점과 그 앞뒤 공백은 앱 ARB 글자 그대로다. 원고의 다른 가운뎃점(「설치·운영」)은 붙여 쓴다. 메뉴 이름은 다듬지 않는다(계획 prohibitions).
- `lib/l10n/app_ko.arb`는 `AW` 뒤 앱 HEAD에서 바뀌었다(`## 07-08 앱 사실` drift 줄). 메뉴 이름이 바뀌었는지는 `AW` 밖이라 보지 않았다. 게시 전에 앱 쪽에서 메뉴 이름이 바뀌면 재기준이 다시 필요하다.

OK site-clean 07-08-t3 e5ffd52789c1

## 07-08 보정 (재기준 뒤)

계획을 마친 뒤 검토했다. 재기준 커밋(`REBASE7_SHA`)은 행 번호를 내용 대조로 옮겼지만, 그 행 둘레의 문장이 앱 작업 ③·⑤ 뒤에도 참인지는 보지 않았다. 그래서 바뀐 근거 파일을 가리키는 행의 문장을 다시 읽었고, 아래 넷을 고쳤다. 데이터 목록 하나만 바꾼 문서 커밋이다. `REBASE7_SHA`와 그 기록은 그대로 둔다.

- 구간 A 마케팅 글머리: 「결정 목록 N4로 넘깁니다」를 고쳤다. 정식 회원은 앱 설정 「`APP_MENU_MARKETING`」에서 이 값을 바꿀 수 있고(`marketing_consent_repository.dart:64-69`), 처리방침에 선택 동의 목적으로 적기로 정했다(N4, D-08). 마케팅 푸시 발송 기능은 그대로 「미확인」이다.
- 만 14세 확인 글머리: 「약관 동의를 저장하는 곳(`accept`)은 온보딩 화면 하나다」 뒤에 한 문장을 더했다. 그 뒤 바꿀 수 있는 것은 정식 회원의 마케팅 수신 스위치가 `marketing` 하나를 바꾸는 것뿐이다.
- 구간 D 네이버 지도 SDK 행: 「앱 임시 문구가 …」 뒤에 괄호를 더했다. `AW`에서는 약관 「상세 보기」가 사이트 문서를 연다(`app_terms_documents.dart`의 두 주소). 그래서 임시 문구(`termsDetailPlaceholder`, `terms_detail_screen.dart`)는 문서 주소가 없을 때만 보인다(D-33).
- 구간 E Facebook SDK 행: 재기준 때 저장 위치·국외 이전·보유 기간·삭제 방식 네 칸을 「해당 없음」으로 썼다. 끈 뒤 실제 전송이 없음은 확인하지 않았으므로 「미확인 (자동 이벤트 기록을 끔)」으로 되돌렸다. 처리방침에 Meta로의 전송을 적지 않는 것(D-06)은 그대로다.

```
git diff --cached --name-only → .planning/baseline/DATA-INVENTORY.md
vals filled=3 emitted=3
leak .planning=0 messages=0
check-site: 통과 (작업 트리, jekyll 3.10.0)
```

REBASE7B_SHA=d446e30ec7bb

OK site-clean 07-08-fix d446e30ec7bb

## 07-09 후보

07-09 Task 1 (tracer). 07-08이 남긴 원고(`DRAFT4_OBJ` blob과 같음)를 그대로 승인 후보로 판정했다. 대조표를 만드는 동안 원고를 고칠 곳이 나오지 않아 후보 원고는 `DRAFT4_OBJ`의 blob과 같다. 사이트 커밋은 없다(D-10, D-28).

- 스크래치 재확인 (가)~(라): `$W/lib.sh` 함수 열넷(내부 도우미 `_yvals` 하나 더), Playwright 1.59.1, `$W/pw/p7-privacy.mjs`·`$W/p7-check.sh` 있음, `$W/base/TREE`가 `BASE_SHA`의 트리와 같음. 다시 만든 것 없음.
- 후보 객체: HEAD 위 `mkobj`로 만들었고 `refs/p7-scratch/07-09-cand`에 붙였다(gc 방지, 푸시 안 함, 브랜치 밖). `refs/p7-scratch/approved`는 만들지 않았다(Task 3 승인 뒤).
- `build`가 `$W/draft`를 비우므로 원고 원본은 `$W/approve/privacy-policy.html`에 두고, 빌드 뒤 `$W/draft/privacy-policy.html`로 되살렸다.

APPROVE_CAND=ced8ce9d1b67
DRAFT_BLOB=d35e064c144addfc2bd0449f2e4550d0a812996b

```
check-site: 통과 (커밋 ced8ce9d1b67, jekyll 3.10.0)
OK diff approve only=privacy-policy/index.html
OK draft restored = APPROVE_CAND blob
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=0 date=2 gate-ids= src-gates=0 src-date=3 file-gates=0 file-date=3
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
skip pp D-31
OK pp source values=0 refs=19
PASS pp draft
```

OK approve markers gates=0 date=2

- draft 모드 markers 줄: 본문 게이트 표식 0, 날짜 표식 2(시행 문장, 연혁 줄). 원본은 front matter `updated`까지 3이다.
- 시험 날짜 사본: 날짜 표식 세 곳(front matter `updated`와 본문 둘)을 모두 실행한 날(KST) 「2026년 11월 30일」로 바꾼 `$W/draft/final-test.html`(원본 `$W/approve/final-test.html`)을 HEAD 위 `mkobj`로 객체 bb5e649bc39c로 만들어 `build ftest` 했다. 계획 글은 「두 곳」이지만 final 모드는 원본·출력 파일의 날짜 표식도 0이어야 하고 PRIV-11이 머리의 `rp-legal-updated` 날짜와 연혁 날짜를 맞춰 보므로 셋을 같은 글로 바꿨다. 실제 시행일은 07-10이 정한다(D-19).
- final 모드 첫 실행(환경 변수 없이): `D-31` 한 줄만 실패했고(`missing=DC_CHECKED`) 판정 끝 줄도 그래서 실패였다. 나머지 줄은 아래와 같다. 원인은 07-04가 적어 둔 표기 차이다: 도구는 `transfer`에서 `DC_CHECKED` 값 글자(`2026-11-28`) 그대로를 찾고, 원고는 「2026년 11월 28일 조회」로 쓴다.
- 둘째 실행: 도구 머리 주석이 정한 대로 같은 이름의 환경 변수를 원고 표기 꼴로 주었다(`DC_CHECKED=2026년 11월 28일`, 같은 날짜). 도구와 원고는 고치지 않았고 EVIDENCE에 새 `DC_CHECKED` 표식 줄을 더하지 않았다. 07-10은 게시 직전 재조회 때 이 표기 차이를 맞춰야 한다(원고 표기나 도구 비교 꼴, 07-04 넘길 것과 같음).

```
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=0 date=0 gate-ids= src-gates=0 src-date=0 file-gates=0 file-date=0
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
OK pp D-31
OK pp source values=0 refs=19
PASS pp final
```

- 화면: `serve draft 4703` 뒤 `$W/pw`에서 `node p7-privacy.mjs http://127.0.0.1:4703 '' --shot "$W/cap/approve"`, `stop draft`. 캡처 네 장은 `$W/cap/approve/`에 있다(실제 값 빌드라 사업자 값이 보임, 저장소에 넣지 않음).

```
OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok
OK chromium 375 anchor history ok-end
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok
OK chromium 1280 anchor remedies ok
OK chromium 1280 anchor history ok-end
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok
OK webkit 375 anchor history ok-end
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok
OK webkit 1280 anchor remedies ok
OK webkit 1280 anchor history ok-end
PASS privacy
```

OK captures approve=4

- 대조표: `$W/draft/trace.md`(원본 `$W/approve/trace.md`). (가) 원고 → 근거는 16개 조항(목차 제외, 소개 문단은 따로)의 문장·표 행마다 데이터 목록 행, 게이트 답·조회 표식, 결정 번호를 짝지었다. 앱 데이터 사실이 아닌 법정 고지·약속 문장(소개 문단의 「최소한」, 파기 방법, 제3자 제공 원칙, 권리 행사 10일·이의 제기, 변경 공개)은 「데이터 목록 밖 근거」로 따로 표시하고 결정·07-RESEARCH 법령 인용 줄·07-04-PLAN 원고 골격을 적었다. 근거가 없는 문장은 없었다.
- (나) 데이터 목록 → 원고는 `REBASE7_SHA` 데이터 목록 구간 A~I 표의 데이터 행 93개(표 열 개, 머리 행·구분 행 뺌)를 awk로 순서대로 뽑아 한 줄씩 적었다. 짝 83, 뺌 10. 뺀 행: B 익명(받는 항목 없음), C 기기 안 원시 GPS 로그(D-24, 기기 안에만), E 기기 안 설정(D-13), E Facebook SDK 자동 이벤트(D-06), F `mail`·G `mail` 중·H Trigger Email(D-11 prod 전제), H Firestore PITR·백업 일정(prod 전제, Phase 6 D-42), H 익명 계정 자동 정리(prod 미확인, 둘러보기 계정 보유 기간은 07-04·07-05가 07-09 승인에서 다시 보기로 함). 보정 커밋 `REBASE7B_SHA`는 행 수(93)·첫 칸을 바꾸지 않았고 뺀 이유는 보정 뒤 글로도 참이다(Facebook SDK 행은 D-06으로 뺐다).
- 대조표의 원고 앵커(#…)가 모두 후보 원고에 있다(없는 앵커 0).

OK trace sections=16
OK trace inventory-rows=93 paired=83 excluded=10 unpaired=0

OK site-clean 07-09-t1 918d2b40e413

## 07-09 변형

07-09 Task 2. 승인 후보 `APPROVE_CAND`로 가짜 값 변형 여섯을 빌드해 render-if-present·전화 줄·이스케이프를 봤다(BIZ-06, 성공 기준 6). 사이트 커밋은 없다.

- 가짜 값 파일 `$W/yml/{full,nophone,noemail,norep,empty,escape}.yml`: 상호 「시험상호」, 대표 「시험대표」, 사업자등록번호 `000-00-00000`, 주소 「시험주소」, 지원 이메일 `test@example.invalid`, 전화 `000-0000-0000`, 스토어 개발자 이름 「Test Dev」. `nophone`·`noemail`·`norep`은 그 키 하나만 `""`, `empty`는 모두 `""`, `escape`는 `representative`에 꺾쇠 태그·앰퍼샌드·큰따옴표를 섞은 값(가짜 태그 이름 `xtest`)이다. 실제 사업자 값은 쓰지 않았다.
- 빌드: `variant v-<이름> <APPROVE_CAND> "$W/yml/<이름>.yml"`. yml sha256 앞 12자리(`$W/v-<이름>/YML`): full 766c4fa5b186, nophone c3c9be7f8f5b, noemail e80f86ecda43, norep 226807529103, empty 74d2cfa83604, escape 8969f770a147.
- 세는 곳은 출력 `privacy-policy/index.html`의 본문 블록(`doc`)이다. `intro`는 「(이하 "회사")」가 든 줄, `officer`·`locofficer`·`phone`은 「개인정보 보호책임자: 」·「위치정보관리책임자: 」·「전화: 」로 시작하는 `li` 줄, `mailto`는 `href="mailto:` 수, `esc`는 이스케이프된 가짜 태그(`&lt;xtest&gt;`)가 있으면 1, `raw`는 이스케이프되지 않은 가짜 태그(`<xtest`) 수다.
- `escape`의 두 책임자 줄에서 꺾쇠·앰퍼샌드·큰따옴표가 모두 문자 참조로 나왔다(`&lt;`·`&gt;`·`&amp;`·`&quot;`, 두 줄). 이스케이프되지 않은 가짜 태그는 본문과 출력 파일 전체에 0이다.
- `norep`에서 두 책임자 줄과 그 아래 이메일·전화 줄이 함께 빠지고, 남는 `mailto` 1은 `#rights`의 지원 이메일 줄이다. `empty`는 소개 문단까지 빠진다.

```
OK variant full intro=1 officer=1 locofficer=1 phone=2 mailto=3
OK variant nophone intro=1 officer=1 locofficer=1 phone=0 mailto=3
OK variant noemail intro=1 officer=1 locofficer=1 phone=2 mailto=0
OK variant norep intro=1 officer=0 locofficer=0 phone=0 mailto=1
OK variant empty intro=0 officer=0 locofficer=0 phone=0 mailto=0
OK variant escape esc=1 raw=0
```

- 실제 값 빌드(`$W/draft/site`, Task 1의 `build draft`)의 본문: 두 책임자 줄이 있고 `phone`은 지금 빈 값이라 전화 줄이 없다.

```
OK real officer=1 locofficer=1 mailto=3 phone=0
```

- 미리보기 `$W/draft/preview.txt`(원본 `$W/approve/preview.txt`, 183줄): 실제 값 빌드의 카드(머리·소개·조항·표)를 태그를 벗긴 글로 바꾼 것이다. 표는 행마다 `| … |` 한 줄, 링크는 바깥 주소만 `<…>`로 붙였다. 사용자에게 보일 자료이고 저장소에 넣지 않는다(실제 사업자 값이 들어 있음). 만든 도구는 `$W/tools/preview.py`다.
- 실제 값 누출: `vals`(키 넷 가운데 값이 있는 셋)에 `support_email` 값 한 줄을 더한 패턴으로 변형 빌드 출력 `$W/v-*/site` 여섯 곳을 `grep -rlF`했다. 종료 코드 1(걸린 파일 없음). 상호와 스토어 개발자 이름은 계획대로 뺐다.

```
vals filled=3 emitted=3
OK variant no-real-values
```

OK site-clean 07-09-t2 991a84af72f1

## 07-09 승인

07-09 Task 3 (checkpoint:decision, gate blocking-human). 승인 후보 `APPROVE_CAND`의 원고 글·표·대조표·공개 앵커 17개를 사용자에게 보이고 답을 받았다. 사이트 커밋은 없다(D-10). 원고는 저장소 밖 `$W/approve/privacy-policy.html`에 있고 저장소 작업 트리·브랜치에 넣지 않았다.

- 보인 것 (오케스트레이터가 한 메시지로):
  - (1) 미리보기 글 전체(183줄). 사업자 값은 `<representative 값>`·`<support_email 값>` 꼴로 가렸고, 실제 값이 든 원본 경로(`$W/approve/preview.txt`)를 함께 알렸다.
  - (2) 대조표 두 방향. 깨끗하지 않은 줄은 모두 보였다: 뺀 행 10개와 이유, 짝이 일부만 맞는 쌍 5개, 데이터 목록 밖 근거 문장, 다른 사실에서 이끈 문장, 발송 기능을 확인하지 않은 기능에 기대는 마케팅 문장.
  - (3) 공개 앵커 17개와 「공개 뒤 바꾸지 않음」(D-22).
  - (4) 판정 줄과 단서. 시험 날짜 사본은 날짜 표식 두 곳이 아니라 세 곳을 바꿨다. final 모드 D-31은 날짜 표기 환경 변수를 줄 때만 통과한다(도구는 `2026-11-28` 꼴, 원고는 「2026년 11월 28일」 꼴). 이 표기 차이는 07-10에서 맞춘다.
  - (5) 캡처 경로 `$W/cap/approve/`.
  - (6) 볼 곳 메모. 둘러보기(익명) 계정 공백을 한 문제로 보였다. 이 공백은 `#retention`, `#transfer`(회원탈퇴로 거부), `#rights`(회원탈퇴 줄)에 걸친다. prod 프로젝트가 아직 없어 prod 자동 정리 설정은 지금 확인할 수 없다(prod 생성 때 / Phase 10).
- 오케스트레이터는 질문 밖에 「내 의견 (Claude의 의견)」이라고 따로 붙인 구획에서 의견을 냈다.
  - 처리 근거·법적 구분·`#location`에는 의견을 내지 않았다.
  - approve 쪽으로 기울었다(확신 중간).
  - 둘러보기 공백은 알고 받아들인 것으로 기록하자고 권했고, hold가 나은 조건도 함께 적었다.
- 사용자가 `approve`라고 입력했다. 사용자가 한 말은 이것뿐이다. 실행자(이 실행과 앞 실행)는 고르거나 권하지 않았다.
- 둘러보기 계정 공백은 승인 전에 사용자에게 보였고, 열린 항목으로 넘긴다(prod 생성 때 / Phase 10 확인). 승인이 이 공백을 닫지 않는다.
- 스크래치 ref: `git update-ref refs/p7-scratch/approved <APPROVED_OBJ 전체 해시>`. 다시 읽어 `APPROVED_OBJ`와 같은 것을 확인했다. `refs/p7-scratch/07-09-cand`도 같은 객체다. 둘 다 푸시하지 않는다.
- 07-10 참고: 승인 blob과 07-10 후보 blob의 차이는 날짜 표식(원본에서 front matter `updated`, 시행 문장, 연혁 줄의 세 곳)과, 07-10 재조회로 바뀌는 줄과 조회일만이어야 한다. 그 밖의 변경은 다시 승인받는다.

DRAFT_APPROVED=d35e064c144addfc2bd0449f2e4550d0a812996b
APPROVED_OBJ=ced8ce9d1b67
ANCHORS_APPROVED=contents,purpose,items,providers,children,retention,destruction,third-party,processors,transfer,location,security,auto-collection,rights,officer,remedies,history

열린 항목 (07-10과 그 뒤로 넘김):

- 둘러보기(익명) 계정 보유 기간: `#retention`·`#transfer`·`#rights`에 걸림. prod 생성 때 / Phase 10에서 자동 정리 설정을 확인한다.
- Firebase Auth 사용자 에이전트 보존 기간.
- 경로 계산 서버 접속 기록 보존 기간.
- `dev_tools_test_event`가 출시 빌드에 노출되는지.
- 마케팅 발송 기능을 확인하지 않음.
- D-31 날짜 표기 차이(도구 비교 꼴과 원고 표기). 07-10에서 맞춘다.
- 앱 `lib/l10n/app_ko.arb`가 바뀌면 메뉴 경로 재기준.

OK site-clean 07-09-t3 86bb3ca6e326

## 07-10 후보

07-10 Task 1 (tracer). 게시 직전 재조회(D-28 ⑩)와 시행일(⑥)로 재작성 커밋 후보를 `git commit-tree -p HEAD`로 만들어 끝까지 판정했다. `main`에는 커밋하지 않았다(후보 무커밋 규칙). 이 구간은 fast-forward 전까지 저장소 밖 `$W/07-10-pending.md`에 있다.

- 스크래치 재확인 (가)~(라): `$W/lib.sh` 함수 열넷(내부 도우미 `_yvals` 하나 더), Playwright 1.59.1, `$W/pw/p7-privacy.mjs`·`$W/p7-check.sh` 있음, `$W/base/TREE`가 `BASE_SHA`의 트리와 같음. 다시 만든 것 없음.
- precondition: 07-09 구간에 `DRAFT_APPROVED`·`APPROVED_OBJ`가 있고 `refs/p7-scratch/approved`가 그 객체를 가리킨다. 작업 트리에 사이트 파일 변경 없음(`.planning/STATE.md`의 오케스트레이터 미커밋 변경만 있고 후보 트리에 들어가지 않음). `git fetch -q origin main` 뒤 `origin/main`이 HEAD의 조상이고 HEAD가 66커밋 앞선다.

PP_PREV=a7e96c9c4201

### 재조회 (D-28 ⑩, 2026-11-30 KST)

- 데이터센터: 07-04와 같은 방법(`curl -sSL`). `DC_URL`이 302로 `DC_FINAL`에 가고 200이다. 받은 정적 HTML은 177,881바이트로 07-04와 같은 크기이고, 지도 데이터 레코드 72개, 화면 글 「(in development)」 34번이다. `inDevelopment`가 false인 시설이 있는 나라는 14개(미국 23곳, 네덜란드 3곳, 나머지 12개 나라 각 1곳)로 07-04 목록과 같다. 개발 중으로만 표시된 나라도 07-04와 같다(인도, 태국, 스웨덴, 오스트리아, 노르웨이). 페이지에 갱신일은 없다.

DC_COUNTRIES=미국,칠레,우루과이,아일랜드,네덜란드,덴마크,핀란드,독일,벨기에,영국,대만,일본,말레이시아,싱가포르
DC_CHECKED=2026년 11월 30일
DC_RECHECK=same

- `DC_CHECKED`는 원고 표기 꼴(「YYYY년 M월 D일」)로 적었다. 같은 날짜의 ISO 꼴은 2026-11-30이다. 07-04 넘길 것과 07-09 열린 항목 「D-31 날짜 표기 차이」를 이 표식 꼴로 맞췄다: `p7-check.sh` `final` 모드의 `D-31` 줄은 `transfer`에서 `DC_CHECKED` 값 글자를 그대로 찾고, 원고는 「2026년 11월 30일 조회」로 쓴다. 원고 표기(승인 원고 밖 변경이 됨)와 도구는 고치지 않았다. 07-14가 EVIDENCE의 마지막 `DC_CHECKED=` 줄로 `final`을 다시 돌려도 통과한다.

- 구제기관: 세 번호가 모두 07-04·작성지침 값과 같다. `REMEDY_NUMBERS` 표식은 더하지 않았다.
  - 받는 방법이 07-04와 달랐다. 기본 `curl` 요청은 두 곳에서 차단 응답을 받았다(`www.kopico.go.kr`·`kopico.go.kr/main/main.do` HTTP 400 「Request Blocked」, `privacy.kisa.or.kr`·`/main.do` HTTP 599 「KISA 사이버대피소」 비정상 접근 차단 안내). 일반 브라우저 User-Agent와 `Accept-Language: ko-KR` 머리를 붙여 다시 받았다(개인 정보 없음). 두 누리집 루트도 그 머리로 한 번씩 받아 스크립트 이동 대상이 07-04와 같은 `/main/main.do`·`/main.do`인 것을 확인했다.
  - 개인정보 분쟁조정위원회: `https://kopico.go.kr/main/main.do`(200) 바닥글(HTML 주석 밖)에 「전화번호 1833-6972」.
  - 개인정보침해 신고센터: `https://privacy.kisa.or.kr/main.do`(200) 바닥글(HTML 주석 밖)에 「개인정보침해 신고센터 TEL. 118」.
  - 경찰청 사이버범죄 신고시스템: `https://ecrm.police.go.kr`(200, 기본 `curl`)가 `/minwon/main`으로 가고 글(HTML 주석 밖)에 「민원상담 182(유료)」·「민원대표전화 182(유료)」.
  - Task 3에 넘길 것: 라이브 외부 링크 확인(`curl -sIL`)이 기본 User-Agent로는 kopico·KISA에서 같은 차단 응답(400·599)을 받을 수 있다. 사이트 결함이 아니므로 되돌리지 않고 사용자에게 보인다(계획 Task 3 4번).

REMEDY_RECHECK=same

### 날짜 (D-28 ⑥, D-19)

PP_DATE=2026-11-30

- 승인 blob(`DRAFT_APPROVED`)을 `$W/draft/approved.html`로 꺼내 날짜 표식 `@@DATE@@` 세 곳(front matter `updated`, 시행 문장, 연혁 줄. 07-09 승인 메모의 세 곳)을 「2026년 11월 30일」로, 국외 이전 국가 칸의 조회일 「2026년 11월 28일 조회」를 「2026년 11월 30일 조회」로 바꿔 `$W/draft/final.html`을 만들었다. 재조회가 둘 다 same이라 나라 목록·구제기관 번호 줄은 그대로다.
- 차이는 네 줄(6·357·473·476행)이고, 두 파일에서 대치 글을 같은 자리표시로 되돌리면 같다(대치 밖 차이 0).

```
6c6
< updated: "@@DATE@@"
---
> updated: "2026년 11월 30일"
357c357
<                                         <td>미국, 칠레, 우루과이, 아일랜드, 네덜란드, 덴마크, 핀란드, 독일, 벨기에, 영국, 대만, 일본, 말레이시아, 싱가포르(<a href="https://www.google.com/about/datacenters/inside/locations/index.html">Google 데이터센터 위치 페이지</a> 기준, 2026년 11월 28일 조회)</td>
---
>                                         <td>미국, 칠레, 우루과이, 아일랜드, 네덜란드, 덴마크, 핀란드, 독일, 벨기에, 영국, 대만, 일본, 말레이시아, 싱가포르(<a href="https://www.google.com/about/datacenters/inside/locations/index.html">Google 데이터센터 위치 페이지</a> 기준, 2026년 11월 30일 조회)</td>
473c473
<                         <p>이 개인정보처리방침은 @@DATE@@부터 시행합니다.</p>
---
>                         <p>이 개인정보처리방침은 2026년 11월 30일부터 시행합니다.</p>
476c476
<                             <li>@@DATE@@ 제정·시행</li>
---
>                             <li>2026년 11월 30일 제정·시행</li>
```

OK cand blob = approved + date

### 후보

- 메시지 `$W/msg-pp.txt`: 제목 「feat: 개인정보처리방침을 데이터 목록 기준으로 재작성 (처리 위탁·국외 이전·보호책임자·제공자별 수신 항목)」, 본문에 U14·U10·시행일·법률 검토 전 초안 줄, 트레일러. 사업자 값 없음.
- 임시 인덱스(`GIT_INDEX_FILE`)로 HEAD 트리에서 `privacy-policy/index.html`만 `$W/draft/final.html` blob(f82782242698)으로 바꾼 트리 59c924627b20을 만들고 `git commit-tree -p HEAD -F "$W/msg-pp.txt"`. `git update-ref refs/p7-scratch/push1`(푸시 안 함). 후보 전체 해시 54e3bc9d12d81c0aee05f35c41bf8331df42335f.

PP_CAND=54e3bc9d12d8

OK cand only=privacy-policy/index.html

### 판정

- `T=$(mktemp); git show "${C}:scripts/check-site.sh" > "$T"; bash "$T" "$C"`, `build cand "$C"`, `DC_COUNTRIES=… DC_CHECKED='2026년 11월 30일' bash "$W/p7-check.sh" "$W/cand/site/privacy-policy/index.html" "$W/draft/final.html" final`. `REMEDY_NUMBERS`·`APP_MENU_ANALYTICS`는 환경 변수 없이 EVIDENCE 값(앞 것은 없음 → 작성지침 값)을 썼다.

```
check-site: 통과 (커밋 54e3bc9d12d8, jekyll 3.10.0)
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=0 date=0 gate-ids= src-gates=0 src-date=0 file-gates=0 file-date=0
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
OK pp D-31
OK pp source values=0 refs=19
PASS pp final
```

- 화면: `serve cand 4704` 뒤 `$W/pw`에서 `node p7-privacy.mjs http://127.0.0.1:4704 '' --shot "$W/cap/cand"`, `stop cand`. 캡처 네 장은 `$W/cap/cand/`(실제 값 빌드라 사업자 값이 보임, 저장소에 넣지 않음). 로그 `$W/t-07-10-pw.log`.

```
OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok
OK chromium 375 anchor history ok-end
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok
OK chromium 1280 anchor remedies ok
OK chromium 1280 anchor history ok-end
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok
OK webkit 375 anchor history ok-end
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok
OK webkit 1280 anchor remedies ok
OK webkit 1280 anchor history ok-end
PASS privacy
```

### 누출·로컬 경로·훅 경로

- 값 누출 (a)는 후보 트리의 `.planning`(= HEAD와 같음)과 작업 트리 `.planning` 둘 다 `git grep -l -F -f` 종료 코드 1·파일 0, (b)는 범위 `PP_PREV..후보` 메시지 0건. 로컬 경로·토큰 꼴은 `git diff PP_PREV 후보`의 더해진 줄 0건, 범위 메시지도 0건.
- 훅 경로(푸시하지 않음): `printf 'refs/heads/main <후보> refs/heads/main <origin/main>\n' | .githooks/pre-push` 종료 코드 0.
- 푸시 범위 `git log --oneline PP_PREV..후보`: 67커밋(그동안의 문서 커밋 66 + 재작성 커밋 1). 범위에서 사이트 출력을 바꾸는 커밋(`.planning`·`scripts`·`CLAUDE.md`·`.claude`·`README.md` 밖)은 재작성 커밋 하나다.

```
vals filled=3 emitted=3
check-site: 통과 (커밋 54e3bc9d12d8, jekyll 3.10.0)
```

leak range .planning=0 messages=0
OK localpaths 0
OK hook cand pass
OK nocommit 07-10-t1 head=ca0fe29ab297

## 07-10 승인

07-10 Task 2 (checkpoint:decision, gate blocking-human). 후보 SHA·시행일·재조회 결과·승인 원고와의 차이·푸시 범위·판정 요약·「법률 검토 전 초안」을 오케스트레이터에 돌려줬다(08:06 KST). 실행자는 고르거나 권하지 않았다.

OK nocommit 07-10-t2 head=ca0fe29ab297

- 답이 나온 과정: 오케스트레이터가 실행자의 Task 2 내용 전체(후보 전체 해시, 시행일 2026년 11월 30일, `DC_RECHECK=same`·`REMEDY_RECHECK=same`, 승인 원고와의 차이 네 줄, 푸시 범위 67커밋과 그 가운데 기존 66커밋이 `.planning/` 아래 문서만 바꾼다는 확인, 판정 요약, 「법률 검토 전 초안」)를 사용자에게 그대로 전했다. 오케스트레이터가(실행자가 아니라) 따로 표시한 조건부 권고를 덧붙였다: 「제 의견: 조건부 push. hold가 맞는 조건: 라이브 전에 법률 검토를 받기로 했거나 캡처를 직접 보고 싶을 때」. 사용자는 2026-11-30 08:10 KST 무렵 질문 창에서 「push (권고, 조건부)」로 표시된 선택지를 골랐다. 실행자는 고르거나 권하지 않았다.
- 답: push. 이 승인은 아래 SHA의 푸시 한 번에만 쓴다.
- 이어받는 실행(08:12 KST)에서 다시 확인: `refs/p7-scratch/push1`이 후보를 가리키고 그 부모가 HEAD(ca0fe29ab297), 후보가 바꾸는 파일은 `privacy-policy/index.html` 하나, KST 날짜 2026-11-30 = `PP_DATE`, `origin/main` = `PP_PREV`, 후보 빌드 `$W/cand/TREE`가 후보 트리(59c924627b20)와 같음.

PP_APPROVED=54e3bc9d12d8

## 07-10 라이브

07-10 Task 3. 승인받은 후보 SHA 하나로 `main`을 fast-forward하고 그 SHA만 한 번 푸시했다(훅이 돎). 배포 완료 뒤 라이브를 후보 빌드 `$W/cand/`(다시 만들지 않음, `$W/cand/TREE`가 후보 트리와 같음)와 비교했다.

- precondition: `PP_APPROVED` = `PP_CAND` = 54e3bc9d12d8, HEAD(ca0fe29ab297)가 후보의 부모, KST 날짜 2026-11-30 = `PP_DATE`. 한 bash 파일 안에서 fetch → origin 확인 → fast-forward → pending 이동을 이어서 했다. 오케스트레이터의 `.planning/STATE.md` 미커밋 변경은 건드리지 않았다(후보는 `privacy-policy/index.html`만 바꿈).

OK origin = pp-prev
OK ff main = cand
OK pending moved

- 푸시: `git push origin "${FULL}:refs/heads/main"`(전체 해시, 08:14 KST). pre-push 훅이 돌았고 종료 코드 0이다. 범위 `a7e96c9..54e3bc9`. 푸시 뒤 `git ls-remote origin refs/heads/main`이 후보 전체 해시다.

```
check-site: 통과 (커밋 54e3bc9d12d8, jekyll 3.10.0)
To github.com:SlimPumpkin/runningpencil.com.git
   a7e96c9..54e3bc9  54e3bc9d12d81c0aee05f35c41bf8331df42335f -> main
```

PP_SHA=54e3bc9d12d8

- 배포: `pages_wait`(GitHub Pages 최신 빌드).

OK 빌드 54e3bc9d12d8 built 2026-11-29T23:14:37Z

- 라이브 다섯 문서: `live live1 54e3bc9d12d8 cand`(`?cb=54e3bc9d12d8`). 라이브 처리방침 사본에서 `name="robots"`와 「임시 게시본」을 셌다(`p7-check.sh` rules 줄과 같은 식).

OK HTTP / 200 title=러닝펜슬 - 달리고 걷는 길이 아트가 됩니다 bytes=same
OK HTTP /privacy-policy/ 200 title=개인정보처리방침 - 러닝펜슬 bytes=same
OK HTTP /terms/ 200 title=서비스 이용약관 - 러닝펜슬 bytes=same
OK HTTP /data-deletion/ 200 title=데이터 삭제 안내 - 러닝펜슬 bytes=same
OK HTTP /support/ 200 title=고객 지원 - 러닝펜슬 bytes=same
OK live privacy robots=0 temp=0

- 화면: `$W/pw`에서 `node p7-privacy.mjs https://runningpencil.com "?cb=54e3bc9d12d8" --shot "$W/cap/live1"`. 캡처 네 장은 `$W/cap/live1/`(사업자 값이 보임, 저장소에 넣지 않음). 로그 `$W/t-07-10-pw-live.log`.

```
OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
```

OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok
OK chromium 375 anchor history ok-end
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok
OK chromium 1280 anchor remedies ok
OK chromium 1280 anchor history ok-end
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok
OK webkit 375 anchor history ok-end
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok
OK webkit 1280 anchor remedies ok
OK webkit 1280 anchor history ok-end
PASS privacy

- 외부 링크(원고의 링크 다섯: 데이터센터 위치 페이지, 구제기관 누리집 셋, Firebase 문의 페이지). 기본 `curl -sIL`과 일반 브라우저 User-Agent·`Accept-Language: ko-KR` 머리를 붙인 GET(개인 정보 없음)으로 받았다. kopico(기본 400 「Request Blocked」)와 KISA(기본 599 차단 안내)는 07-10 Task 1 재조회 때와 같이 기본 요청을 막고 브라우저 머리로는 200이다. ecrm은 HEAD 요청에 404, 기본 GET에 200이다. 사이트 결함이 아니므로 되돌림 사유가 아니다(계획 Task 3 4번). 기본 요청 결과는 아래 FAIL 줄로 남기고 사용자에게 보인다.

OK link www.google.com 200
OK link firebase.google.com 200
OK link ecrm.police.go.kr 200
FAIL link www.kopico.go.kr default=400 (브라우저 머리 GET 200, kopico.go.kr로 이동)
FAIL link privacy.kisa.or.kr default=599 (브라우저 머리 GET 200)

- 판정: HTTP 다섯 줄·바이트·검색 제외·임시 표시·두 엔진 × 두 폭 화면·앵커 68줄이 모두 OK라 되돌리지 않았다. 외부 링크 FAIL 두 줄은 상대 누리집의 자동 요청 차단이고 라이브 판정(HTTP·바이트·검색 제외·Playwright)에 들지 않는다.

LIVE_PP=OK

OK site-clean 07-10-t3 54e3bc9d12d8

## 07-11 후보

07-11 Task 1 (tracer). 삭제 안내 보정(D-35) 후보를 `git commit-tree -p HEAD`로 만들어 끝까지 판정했다. `main`에는 커밋하지 않았다(후보 무커밋 규칙). 이 구간은 fast-forward 전까지 저장소 밖 `$W/07-11-pending.md`에 있다.

- 스크래치 재확인 (가)~(라): `$W/lib.sh` 함수 열넷, Playwright 1.59.1, `$W/pw/p7-privacy.mjs`·`$W/p7-check.sh`·`$W/pw/p6-deletion.mjs` 있음, `$W/base/TREE`가 `BASE_SHA`의 트리와 같음. 다시 만든 것 없음.
- precondition: 07-10 라이브 구간에 `LIVE_PP=OK`가 있다. 07-03 `INV_A_SHA`(f17171eeb4d3)가 HEAD의 조상이다. 작업 트리에 사이트 파일 변경이 없다(`.planning/STATE.md`의 오케스트레이터 미커밋 변경만 있고 후보 트리에 들어가지 않음). `$W/pw/p6-deletion.mjs`가 있다.
- 근거 글자: `INV_A_SHA`의 데이터 목록 「## B.」 Google·Apple·Facebook 행의 받는 항목 첫 칸이 「회원번호(제공자 고유 ID …)」이고, 「## G.」 행 이름이 「공개하지 않은 코스」(앱의 공개 범위 값은 `private`·`public` 둘뿐)다.
- `git fetch -q origin main` 뒤 `origin/main` = 07-10 `PP_SHA`(54e3bc9d12d8).

DD_PREV=54e3bc9d12d8
DD_DATE=2026-11-30

### 보정 원고

- `git show HEAD:data-deletion/index.html`을 `$W/dd/head.html`로 꺼내, 정확한 문자열 다섯 개를 각각 한 번씩만 바꿔(바꿀 글이 정확히 한 번 나오는지 먼저 셈) `$W/dd/final.html`을 만들었다. 들여쓰기·끝 줄바꿈은 그대로다. `updated`는 `TZ=Asia/Seoul` 오늘 날짜다.
- 차이는 다섯 줄(7·50·142·149·156행)이다. 앵커 여덟 개와 다른 문장은 그대로다.

```
7c7
< updated: "2026년 11월 27일"
---
> updated: "2026년 11월 30일"
50c50
<                             <li>공개하지 않은 코스(비공개·검수 대기 등)</li>
---
>                             <li>공개하지 않은 코스</li>
142c142
<                         <p>Google로 로그인하면 러닝펜슬은 Google 계정의 이메일, 이름, 프로필 사진을 받습니다(제공에 동의한 경우).</p>
---
>                         <p>Google로 로그인하면 러닝펜슬은 Google 계정의 회원번호, 이메일, 이름, 프로필 사진을 받습니다(제공에 동의한 경우).</p>
149c149
<                         <p>Apple로 로그인하면 러닝펜슬은 Apple 계정의 이메일(「이메일 가리기」 주소일 수 있습니다)과 이름을 받습니다(제공에 동의한 경우).</p>
---
>                         <p>Apple로 로그인하면 러닝펜슬은 Apple 계정의 회원번호, 이메일(「이메일 가리기」 주소일 수 있습니다)과 이름을 받습니다(제공에 동의한 경우).</p>
156c156
<                         <p>Facebook으로 로그인하면 러닝펜슬은 Facebook 계정의 이메일, 이름, 프로필 사진을 받습니다(제공에 동의한 경우).</p>
---
>                         <p>Facebook으로 로그인하면 러닝펜슬은 Facebook 계정의 회원번호, 이메일, 이름, 프로필 사진을 받습니다(제공에 동의한 경우).</p>
```

OK dd diff lines=5

### 후보

- 메시지 `$W/msg-dd.txt`: 제목 「fix: 삭제 안내의 공개하지 않은 코스 낱말 정정과 Google·Apple·Facebook 회원번호 추가 (데이터 목록 구간 B·G 기준)」, 본문 세 줄(낱말 정정 D-39, 회원번호 D-35, 앵커·다른 문장 그대로), 트레일러 `Co-Authored-By` 한 줄(실행 세션 attribution 지시). 사업자 값 없음.
- 임시 인덱스(`GIT_INDEX_FILE`, `$W` 안)로 HEAD 트리에서 `data-deletion/index.html`만 `$W/dd/final.html` blob(58ff11e3e6f4)으로 바꾼 트리 6fb0f36d6c8d를 만들고 `git commit-tree -p HEAD -F "$W/msg-dd.txt"`. `git update-ref refs/p7-scratch/push2`(푸시 안 함). 후보 전체 해시 e95432b9c76bca58325b42c0c5e80bec25694ec4. 만든 뒤 HEAD는 그대로(7c9c88edc8cc)이고 메인 인덱스는 깨끗하다.

DD_CAND=e95432b9c76b

OK dd only=data-deletion/index.html

### 판정

- `T=$(mktemp); git show "${C}:scripts/check-site.sh" > "$T"; bash "$T" "$C"` 종료 코드 0(8번 삭제 안내 본문 점검 포함).
- `build dd "$C"`. `build`가 `$W/dd`를 새로 만들므로 빌드 뒤 `$W/dd/final.html`·`head.html`·`final.diff`를 후보와 그 부모에서 다시 꺼냈다(내용은 위와 같음). 출력 본문 블록(`doc`)에서 「검수」 0번, `sect`로 뽑은 `google`·`apple`·`facebook` 구간마다 「회원번호」가 있다. 출력 `rp-legal-updated` 줄은 「최종 업데이트: 2026년 11월 30일」.
- `serve dd 4705` 뒤 `pnpm --dir "$W/pw" exec node p6-deletion.mjs http://127.0.0.1:4705`(종료 코드 0), `stop dd`. 로그 `$W/t-07-11-pw.log`.

```
check-site: 통과 (커밋 e95432b9c76b, jekyll 3.10.0)
```

OK dd words oldstate=0 member=google,apple,facebook

```
OK chromium 375 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=na figures=1/1
OK chromium 375 anchor request ok
OK chromium 375 anchor location ok
OK chromium 375 anchor google ok
OK chromium 375 anchor apple ok
OK chromium 375 anchor facebook ok
OK chromium 375 anchor kakao ok
OK chromium 375 anchor naver ok
OK chromium 375 anchor line ok
OK chromium 1280 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=ok figures=1/1
OK chromium 1280 anchor request ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor google ok
OK chromium 1280 anchor apple ok
OK chromium 1280 anchor facebook ok
OK chromium 1280 anchor kakao ok
OK chromium 1280 anchor naver ok
OK chromium 1280 anchor line ok
OK webkit 375 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=na figures=1/1
OK webkit 375 anchor request ok
OK webkit 375 anchor location ok
OK webkit 375 anchor google ok
OK webkit 375 anchor apple ok
OK webkit 375 anchor facebook ok
OK webkit 375 anchor kakao ok
OK webkit 375 anchor naver ok
OK webkit 375 anchor line ok
OK webkit 1280 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=ok figures=1/1
OK webkit 1280 anchor request ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor google ok
OK webkit 1280 anchor apple ok
OK webkit 1280 anchor facebook ok
OK webkit 1280 anchor kakao ok
OK webkit 1280 anchor naver ok
OK webkit 1280 anchor line ok
PASS deletion
```

### 누출·로컬 경로·훅 경로

- 값 누출: `vals filled=3 emitted=3`. (a) 후보 트리의 `.planning`과 작업 트리 `.planning` 둘 다 `git grep -l -F -f` 종료 코드 1·파일 0, (b) 범위 `DD_PREV..후보` 메시지(`git log` 종료 코드 0) 0건.
- 로컬 경로·토큰 꼴(06-01 `LPX`·`LP`): `git diff DD_PREV 후보`(종료 코드 0)의 더해진 줄 0건, 범위 메시지 0건.
- 훅 경로(푸시하지 않음): `printf 'refs/heads/main <후보> refs/heads/main <origin/main>\n' | .githooks/pre-push` 종료 코드 0, 출력 「check-site: 통과 (커밋 e95432b9c76b, jekyll 3.10.0)」.
- 푸시 범위 `git log --oneline DD_PREV..후보`: 3커밋. 07-10 문서 커밋 둘(81da19d `docs(07-10): 처리방침 재작성 커밋 게시·라이브 확인 기록과 07-10 완료 요약`, 7c9c88e `docs(07-10): 07-10 완료를 STATE와 ROADMAP에 기록`)과 보정 후보 e95432b. 범위에서 사이트 출력을 바꾸는 커밋(`.planning`·`scripts`·`CLAUDE.md`·`.claude`·`README.md` 밖)은 후보 하나다.

leak range .planning=0 messages=0
OK localpaths 0
OK hook dd pass
OK nocommit 07-11-t1 head=7c9c88edc8cc

## 07-11 승인

07-11 Task 2 (checkpoint:decision, gate blocking-human). 후보 SHA·차이 다섯 줄 전체·푸시 범위·판정 요약을 오케스트레이터에 돌려줬다(08:32 KST). 실행자는 고르거나 권하지 않았다.

OK nocommit 07-11-t2 head=7c9c88edc8cc

- 답이 나온 과정: 오케스트레이터가 실행자의 Task 2 내용(후보 전체 해시, 차이 다섯 줄 전체, 푸시 범위 3커밋, 오케스트레이터가 직접 다시 돌린 Task 1 verify 종료 코드 0, 판정 요약)을 사용자에게 보였다. 오케스트레이터가(실행자가 아니라) 자기 의견이라고 표시한 「push 권고」를 덧붙였다. 요지: 처리방침이 이미 라이브에서 회원번호를 적고 있어 지금 두 문서가 다르다는 것이 이유이고, 낱말·문구를 다시 쓰고 싶으면 hold가 맞다는 조건을 함께 냈다. 사용자는 2026-11-30 08:33~08:35 KST 무렵 질문 창에서 「push (권고)」로 표시된 선택지를 골랐다. 곧 오케스트레이터의 권고를 받아들였다. 실행자는 고르거나 권하지 않았다.
- 답: push. 이 승인은 아래 SHA의 푸시 한 번에만 쓴다.
- 이어받는 실행(08:37 KST)에서 다시 확인: HEAD = 7c9c88edc8cc(후보의 부모), `refs/p7-scratch/push2` = 후보 전체 해시, `git fetch -q origin main` 뒤 `origin/main` = `DD_PREV`(54e3bc9d12d8), KST 날짜 2026-11-30 = `DD_DATE`, 후보 빌드 `$W/dd/TREE`가 후보 트리(6fb0f36d6c8d)와 같음.

DD_APPROVED=e95432b9c76b

## 07-11 라이브

07-11 Task 3. 승인받은 후보 SHA 하나로 `main`을 fast-forward하고 그 SHA만 한 번 푸시했다(훅이 돎). 배포 완료 뒤 라이브를 후보 빌드 `$W/dd/`(다시 만들지 않음, `$W/dd/TREE`가 후보 트리 6fb0f36d6c8d와 같음)와 비교했다.

- precondition: `DD_APPROVED` = `DD_CAND` = e95432b9c76b, HEAD(7c9c88edc8cc)가 후보의 부모, KST 날짜 2026-11-30 = `DD_DATE`. 한 bash 파일 안에서 fetch → origin 확인 → KST 날짜 확인 → fast-forward → pending 이동을 이어서 했다. 오케스트레이터의 `.planning/STATE.md` 미커밋 변경은 건드리지 않았다(후보는 `data-deletion/index.html`만 바꿈). 되돌리기 비교 빌드 `$W/cand/TREE`가 `DD_PREV`(54e3bc9d12d8)의 트리와 같은 것을 푸시 전에 확인했다.

OK origin = dd-prev
OK ff main = dd
OK pending moved

- 푸시: `git push origin "${FULL}:refs/heads/main"`(전체 해시, 08:39 KST). pre-push 훅이 돌았고 종료 코드 0이다. 범위 `54e3bc9..e95432b`(3커밋: 07-10 문서 커밋 둘과 보정 커밋). 푸시 뒤 `git ls-remote origin refs/heads/main`이 후보 전체 해시다. 로그 `$W/t-07-11-push.log`.

```
check-site: 통과 (커밋 e95432b9c76b, jekyll 3.10.0)
To github.com:SlimPumpkin/runningpencil.com.git
   54e3bc9..e95432b  e95432b9c76bca58325b42c0c5e80bec25694ec4 -> main
```

DD_SHA=e95432b9c76b

- 배포: `pages_wait`(GitHub Pages 최신 빌드). 푸시 전에 `gh api …/pages/builds/latest`가 읽히는 것(`54e3bc9…` built)을 먼저 확인했다.

OK 빌드 e95432b9c76b built 2026-11-29T23:39:05Z

- 라이브 다섯 문서: `live live2 e95432b9c76b dd`(`?cb=e95432b9c76b`). 라이브 삭제 안내 사본 `$W/live2/data-deletion/index.html`에 「회원번호」가 있고 「검수」는 없다(바이트가 후보 빌드와 같으므로 Task 1 판정 그대로).

OK HTTP / 200 title=러닝펜슬 - 달리고 걷는 길이 아트가 됩니다 bytes=same
OK HTTP /privacy-policy/ 200 title=개인정보처리방침 - 러닝펜슬 bytes=same
OK HTTP /terms/ 200 title=서비스 이용약관 - 러닝펜슬 bytes=same
OK HTTP /data-deletion/ 200 title=데이터 삭제 안내 - 러닝펜슬 bytes=same
OK HTTP /support/ 200 title=고객 지원 - 러닝펜슬 bytes=same

- 화면: `pnpm --dir "$W/pw" exec node p6-deletion.mjs https://runningpencil.com "?cb=e95432b9c76b"` 종료 코드 0. 로그 `$W/t-07-11-pw-live.log`.

OK chromium 375 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=na figures=1/1
OK chromium 375 anchor request ok
OK chromium 375 anchor location ok
OK chromium 375 anchor google ok
OK chromium 375 anchor apple ok
OK chromium 375 anchor facebook ok
OK chromium 375 anchor kakao ok
OK chromium 375 anchor naver ok
OK chromium 375 anchor line ok
OK chromium 1280 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=ok figures=1/1
OK chromium 1280 anchor request ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor google ok
OK chromium 1280 anchor apple ok
OK chromium 1280 anchor facebook ok
OK chromium 1280 anchor kakao ok
OK chromium 1280 anchor naver ok
OK chromium 1280 anchor line ok
OK webkit 375 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=na figures=1/1
OK webkit 375 anchor request ok
OK webkit 375 anchor location ok
OK webkit 375 anchor google ok
OK webkit 375 anchor apple ok
OK webkit 375 anchor facebook ok
OK webkit 375 anchor kakao ok
OK webkit 375 anchor naver ok
OK webkit 375 anchor line ok
OK webkit 1280 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=ok figures=1/1
OK webkit 1280 anchor request ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor google ok
OK webkit 1280 anchor apple ok
OK webkit 1280 anchor facebook ok
OK webkit 1280 anchor kakao ok
OK webkit 1280 anchor naver ok
OK webkit 1280 anchor line ok
PASS deletion

- 판정: HTTP 다섯 줄·바이트·두 엔진 × 두 폭 화면·앵커 32줄이 모두 OK라 되돌리지 않았다.

LIVE_DD=OK

OK site-clean 07-11-t3 e95432b9c76b

## 07-12 점검

- 작업 위치: 메인 체크아웃 `main`. 바탕 HEAD `4fc031270d80`(07-11 문서 커밋 뒤, `LIVE_PP=OK`·`LIVE_DD=OK` 뒤).
- 스크래치 재확인: `$W/lib.sh` 함수 열넷(보조 `_yvals` 따로), Playwright 1.59.1, `$W/pw/p7-privacy.mjs`·`$W/p7-check.sh` 있음, `$W/base/TREE`가 `BASE_SHA` 트리와 같음. REGEN 없음.
- 1. `scripts/check-site.sh` 고침: 머리 주석 「아홉 가지」, 6번 설명과 루프 대상에 `privacy-policy/index.html`, 6번 구획 주석 「약관은 Phase 8이 다시 쓴 뒤 더한다」, 8번 뒤에 `# ── 9. 처리방침 본문 (보호책임자·연락처, 검색 제외·임시 표시 없음, Phase 7) ──`(변수 `pp`·`pp_body`·`pp_rc`, 본문 블록 awk, mailto·「개인정보 보호책임자: 」·「위치정보관리책임자: 」는 본문 블록에서, 검색 제외·임시 표시는 파일 전체에서, 종료 코드 2 이상은 실패).
- 2. 양성: 후보 사본 `$W/neg9/check-site.cand.sh`로 HEAD 점검.

OK guard9 main pass
check-site: 통과 (커밋 4fc031270d80, jekyll 3.10.0)
OK bash32 main pass (/bin/bash 3.2.57로 같은 HEAD 통과)

- 3. 음성 시험 객체 다섯(`mkobj HEAD …`, 원본 `$W/neg9/`). 같은 사본으로 점검, 종료 코드 1과 기대 문구를 함께 봄.

NEG9_ROBOTS=e447d385537f
OK guard9 robots rejected
check-site: 처리방침에 검색 제외(noindex)가 남아 있습니다: /privacy-policy/ (U14)
NEG9_TEMP=3796a3f60e39
OK guard9 temp rejected
check-site: 처리방침에 임시 표시가 남아 있습니다: /privacy-policy/ (U14)
NEG9_REP=9c0e1f898a6f
OK guard9 rep rejected
check-site: 처리방침 본문에 개인정보 보호책임자 줄이 없습니다: /privacy-policy/ (PRIV-07, D-03)
check-site: 처리방침 본문에 위치정보관리책임자 줄이 없습니다: /privacy-policy/ (D-30)
NEG9_MAIL=e4c4f66dc761
OK guard9 mail rejected
check-site: 처리방침 본문에 지원 이메일 경로(mailto)가 없습니다: /privacy-policy/ (BIZ-06)
- 참고: mail 객체는 7번(지원 페이지 mailto)과 8번(삭제 안내 mailto)에도 함께 걸려 모두 3건이다.
NEG9_U10=9d2468265942
OK guard9 u10 rejected
check-site: 출시 범위 밖 기능 이름이 있습니다: /privacy-policy/index.html 1곳 (포인트·굿즈·코스북·배송지·전자상거래, U10)

- 4. build 커밋: `scripts/check-site.sh` 한 파일(`git diff --cached --name-only`가 그 한 줄), `git commit -F`, 트레일러 있음. 푸시는 07-14.

B1_SHA=28520f62d05e
GUARD9=OK

OK site-clean 07-12-t1 28520f62d05e

## 07-12 훅

- 작업 위치: 메인 체크아웃 `main`. 아무것도 푸시하지 않았고 `.githooks/pre-push`에 표준 입력만 주었다(`refs/heads/main <SHA> refs/heads/main <origin/main>`). 훅 출력은 `2>&1`로 받았다.
- 1. `git fetch -q origin main` 뒤 `origin/main`이 07-11 `DD_SHA`와 같다.
- 2. 작업 트리의 `scripts/check-site.sh`·`.githooks/pre-push`가 B1과 같고, 훅이 B1을 통과시킨다.
- 3. 음성 둘은 B1 위에 다시 만든 객체다(B1과 그 부모의 처리방침·사실값 파일이 같아 `$W/neg9/robots.html`·`rep.yml`을 그대로 씀). 07-12 점검의 `NEG9_*`와 이름을 겹치지 않게 `HNEG9_*`로 적는다.

OK origin = dd
OK hook files = b1
OK hook b1 pass
check-site: 통과 (커밋 28520f62d05e, jekyll 3.10.0)
HNEG9_ROBOTS=85b23ee37c2c
OK hook neg9-robots rejected
check-site: 처리방침에 검색 제외(noindex)가 남아 있습니다: /privacy-policy/ (U14)
check-site: 실패 — 1건 (커밋 85b23ee37c2c)
HNEG9_REP=95fa18e92427
OK hook neg9-rep rejected
check-site: 처리방침 본문에 개인정보 보호책임자 줄이 없습니다: /privacy-policy/ (PRIV-07, D-03)
check-site: 처리방침 본문에 위치정보관리책임자 줄이 없습니다: /privacy-policy/ (D-30)
check-site: 실패 — 2건 (커밋 95fa18e92427)
OK origin still dd

HOOK9=OK

OK site-clean 07-12-t2 28520f62d05e

## 07-13 원본 맵

Task 1(원본 맵 셋 `CONVENTIONS.md`·`ARCHITECTURE.md`·`STACK.md`를 처리방침의 현재 모습과 이전 버전 보관 규칙대로 고치고, 생성기 사본 시험으로 생성 구간까지 이어지는지 확인, tracer)의 기록이다. 바탕 HEAD `3a53d07afb3e`(07-12 완료 기록 뒤). precondition: `B1_SHA`가 HEAD의 조상이고 스테이징한 것이 없었다. 고치기 전 생성기 사본(작업 트리와 `git archive HEAD` 두 곳)이 저장소의 `.claude/CLAUDE.md`와 바이트가 같았다(출발점 일치). 사본 시험에서 바뀐 블록은 stack·conventions·architecture 셋이고, 방침 구간(`<!-- GSD:project-start` 앞)과 블록 밖 글은 그대로였다. 사본의 conventions 블록에 `/privacy-policy/<시행일>/`, 새 절 머리, 목차 `section` 규칙, Liquid 주석 규칙이 각 1곳 들어갔다(새 절은 목록 항목이라 생성기가 버리지 않음). 저장소의 `.claude/CLAUDE.md`는 이 task에서 고치지 않았다. 값은 이 구간에 없다.

OK gen copy changes=stack,conventions,architecture
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak(c) staged=0
DOCS_MAPS_SHA=af11288d8f7e
OK site-clean 07-13-t1 af11288d8f7e

## 07-13 CLAUDE

Task 2(두 `CLAUDE.md`의 방침 구간·작업 규칙과 루트 본문을 같은 커밋에서 고치고 `.claude/CLAUDE.md` 생성 구간을 다시 만듦, PRIV-11·성공 기준 5)의 기록이다. 방침 표 세 행(지원 이메일 공개, 포인트·굿즈·코스북 제거, `noindex` 해제)과 작업 규칙 두 글머리(법적 문서 개정·이전 버전 보관, 처리방침 앵커 17개), 목록 아래 원본 문장은 루트 `CLAUDE.md`에서 고친 뒤 그 구간을 `.claude/CLAUDE.md`에 그대로 옮겼다. 재생성 전 사본 시험에서 바뀐 블록은 stack·conventions·architecture 셋이고 방침 구간과 블록 밖 글은 그대로였다. 저장소에서 `--output` 없이 돌린 뒤 루트 `CLAUDE.md`는 생성기가 건드리지 않았고(바이트 같음), 저장소의 `.claude/CLAUDE.md`는 사본과 바이트가 같다. skills·workflow·profile 구간은 바뀌지 않았다. 옛 문장(처리방침·약관을 함께 묶은 옛 상태 문장 둘, 점검 수 여덟)은 두 사본 모두 0건이다. 값은 이 구간에 없다.

OK gen copy changes=stack,conventions,architecture
OK regenerated
OK policy identical
check-site: 통과 (작업 트리, jekyll 3.10.0)
vals filled=3 emitted=3
leak(c) staged=0
DOCS_CLAUDE_SHA=890a39b6cf87
OK site-clean 07-13-t2 890a39b6cf87

## 07-13 나머지

Task 3(`.planning/PROJECT.md`의 Active 목록·「현재 사이트」 문단·Key Decisions와 README를 고치고, 열 개 문서에서 옛 문장·값·로컬 경로를 훑음)의 기록이다. Active의 두 줄은 괄호 안만 고쳤고 체크 상태는 그대로다(요구사항 완료 처리는 단계 검증 몫). Key Decisions에는 새 행 다섯(보호책임자·위치정보관리책임자 = 대표자, 이전 버전 보관 꼴, 처리방침 앵커 17개 고정, prod 서울 리전 전제, 국외 이전 국가 모두 열거)을 더했고 기존 세 행(전용 지원 이메일, 포인트·굿즈 제거, `noindex` 해제)의 결과 칸에 처리방침 Phase 7 결과를 더했다. README는 점검 설명이 있어 아홉 가지로 고쳤다. `.planning/codebase/STRUCTURE.md` 디렉터리 배치의 처리방침 줄이 아직 `noindex`라고 적고 있어 지금 모습으로 고쳤다(계획 허용 파일, SUMMARY에 deviation으로 적음). 같은 표의 삭제 안내 줄(Phase 6 때부터 남은 `noindex` 표기)은 이 계획 범위 밖이라 고치지 않고 `deferred-items.md`에 적었다. 훑기 범위는 두 `CLAUDE.md`, README, PROJECT, 원본 맵 다섯(CONVENTIONS·ARCHITECTURE·STACK·STRUCTURE·TESTING), 데이터 목록이고 옛 문장 넷(처리방침·약관을 함께 묶은 옛 상태 문장 둘, 점검 수 여덟의 두 꼴)은 모두 0건이다. 값 누출 (a)(b)는 07-01 규칙대로 `.planning` 추적 파일 전체와 이 계획 범위(`3a53d07afb3e..HEAD`) 커밋 메시지를 봤다. 로컬 경로·토큰 꼴은 06-01 정규식으로 `3a53d07afb3e`부터 작업 트리까지의 더해진 줄에서 0이다. `PROJECT.md`를 고친 뒤 생성기 사본이 저장소의 `.claude/CLAUDE.md`와 바이트가 같아(project 블록은 Key Decisions·Context를 싣지 않음) 이 커밋에 `.claude/CLAUDE.md`를 넣지 않았다. 값은 이 구간에 없다.

DOCS7_STALE=OK
vals filled=3 emitted=3
leak .planning=0 messages=0
OK localpaths 0
OK regen still same
check-site: 통과 (작업 트리, jekyll 3.10.0)
leak(c) staged=0
DOCS_REST_SHA=09bf80576ee1
OK site-clean 07-13-t3 09bf80576ee1

## 07-14 후보

07-14 Task 1 (tracer). 마지막 푸시 후보는 이미 `main`에 있는 커밋(07-13 계획 끝 문서 커밋까지 포함한 HEAD)이라 후보 무커밋 규칙을 쓰지 않는다. 후보 SHA를 먼저 고정하고 판정했다. 뒤에 쌓이는 기록 커밋은 이 푸시에 들어가지 않는다(Phase 6 06-12와 같음).

- 스크래치 재확인 (가)~(라): `$W/lib.sh` 함수 열넷(보조 `_yvals` 따로), Playwright 1.59.1, `$W/pw/p7-privacy.mjs`·`$W/p7-check.sh`·`$W/pw/p6-deletion.mjs` 있음, `$W/base/TREE`가 `BASE_SHA`의 트리와 같음. 다시 만든 것 없음.
- precondition: 07-13 `DOCS_REST_SHA`(09bf80576ee1)가 HEAD의 조상이다. 작업 트리에 사이트 파일 변경이 없고 스테이징한 것이 없다(오케스트레이터의 `.planning/STATE.md` 미커밋 변경만 있고 후보에 들어가지 않음). `git fetch -q origin main` 뒤 `origin/main` = 07-11 `DD_SHA`. 비교 빌드 `$W/dd/TREE`가 `DD_SHA`의 트리와 같다(라이브에 나간 빌드).

P3_PREV=e95432b9c76b
P3_CAND=7fa681e80df4

- 후보 전체 해시 7fa681e80df489c7001d68697041df6bd43ba570. Task 3은 이 전체 해시를 푸시한다.
- 1·2. 범위: `git diff --name-only P3_PREV P3_CAND` 17파일. 사이트 출력 파일 수는 verify와 같은 경로 제외(`.planning`·`scripts`·`CLAUDE.md`·`.claude`·`README.md`)로 0이다. 범위의 파일은 `scripts/check-site.sh`(07-12 build 커밋, `_config.yml` `exclude` 대상)와 문서뿐이다. 푸시 범위 `git log --oneline P3_PREV..P3_CAND`는 12커밋이다: 07-11 문서 커밋 셋(bfd67c1·3f3d0f9·4fc0312), 07-12 build 커밋 28520f6과 문서 커밋 둘(2749f26·3a53d07), 07-13 문서 커밋 여섯(af11288·890a39b·09bf805·c3e0160·7e2e131·7fa681e).

OK p3 scope files=17 site=0

- 3. 출력 불변: `build p3 P3_CAND`(종료 코드 0, `$W/p3/TREE`가 후보 트리와 같음) 뒤 `diff -r "$W/dd/site" "$W/p3/site"` 종료 코드 0, 빈 출력. 로그 `$W/t-07-14-build.log`.

OK p3 output same as live

- 4. 새 점검: `T=$(mktemp); git show "${C}:scripts/check-site.sh" > "$T"; bash "$T" "$C"` 종료 코드 0(아홉 가지, 9번 처리방침 본문 점검 포함). 로그 `$W/t-07-14-check.log`.

check-site: 통과 (커밋 7fa681e80df4, jekyll 3.10.0)

- 값 누출: `vals filled=3 emitted=3`. (a) 후보 트리의 `.planning`과 작업 트리 `.planning` 둘 다 `git grep -l -F -f` 종료 코드 1·파일 0, (b) 범위 `P3_PREV..P3_CAND` 메시지(`git log` 종료 코드 0) 0건.
- 로컬 경로·토큰 꼴(06-01 `LPX`·`LP`): `git diff P3_PREV P3_CAND`(종료 코드 0)의 더해진 줄 0건, 범위 메시지 0건. 07-13의 같은 점검은 `3a53d07afb3e`부터였으므로 이번에 범위 전체를 다시 봤다.
- 훅 경로(푸시하지 않음): 작업 트리 `scripts/`·`.githooks/`가 후보와 같고 `core.hooksPath`가 `.githooks`다. `printf 'refs/heads/main <후보 전체> refs/heads/main <origin/main 전체>\n' | .githooks/pre-push` 종료 코드 0, 출력 「check-site: 통과 (커밋 7fa681e80df4, jekyll 3.10.0)」. 그 뒤에도 `origin/main` = `P3_PREV`. 로그 `$W/t-07-14-hook.log`.

leak range .planning=0 messages=0
OK localpaths 0
OK hook p3 pass

OK site-clean 07-14-t1 7fa681e80df4

## 07-14 승인

07-14 Task 2 (checkpoint:decision, gate blocking-human). 후보 전체 해시·12자리, 이전 라이브 SHA, 푸시 범위 12커밋(`git log --oneline P3_PREV..P3_CAND`), 범위·출력 불변·check-site·누출·로컬 경로·훅 판정 줄을 오케스트레이터에 돌려줬다. 실행자는 고르거나 권하지 않았다. 이 계획의 후보는 이미 `main`에 있는 커밋이라 후보 무커밋 규칙을 쓰지 않고, 이 승인 기록은 Phase 6 06-12처럼 따로 문서 커밋한다(그 커밋은 이 푸시에 들어가지 않음).

- 답이 나온 과정: 오케스트레이터가 실행자의 Task 2 내용(후보 전체 해시와 12자리, 이전 라이브 SHA, 범위 12커밋, 범위·출력 불변·check-site·누출·로컬 경로·훅 판정 줄)과 오케스트레이터가 직접 다시 돌린 Task 1 verify(종료 코드 0)를 사용자에게 보였다. `git fetch`로 `origin/main` = e95432b9c76b도 다시 확인했다. 오케스트레이터가(실행자가 아니라) 자기 의견이라고 표시한 「push 권고」를 덧붙였다. 이유: 사이트 출력이 서로 다른 세 확인(범위의 사이트 파일 0, `diff -r` 빈 출력, 실제 훅 경로)으로 바이트까지 같아 라이브 위험이 거의 없고, 보류하면 원격의 점검 스크립트(9번)와 문서가 로컬과 계속 다르다. hold가 맞는 조건: 공개 전에 범위의 공개 문서(CLAUDE.md 두 사본, README, PROJECT)를 더 고치고 싶을 때. 확신도: 높음. 사용자는 2026-11-30 11:25 KST 무렵 질문 창에서 「push (권고)」로 표시된 선택지를 골랐다. 곧 오케스트레이터의 권고를 받아들였다. 실행자는 고르거나 권하지 않았다.
- 답: push. 이 승인은 아래 SHA(P3_CAND)의 푸시 한 번에만 쓴다. 다른 SHA나 두 번째 푸시에 쓰지 않는다.
- 이어받는 실행(11:27 KST)에서 다시 확인: HEAD = 2c281d4dd8b5(Task 1 기록 커밋, 부모가 후보), 후보 7fa681e80df4가 HEAD의 조상, `git fetch -q origin main` 뒤 `origin/main` = `P3_PREV`(e95432b9c76b). 작업 트리에는 오케스트레이터의 `.planning/STATE.md` 미커밋 변경만 있다(사이트 파일 아님, 후보에 들어가지 않음).

P3_APPROVED=7fa681e80df4

## 07-14 라이브

07-14 Task 3. 승인받은 후보 전체 해시 하나만 한 번 푸시했다(훅이 돎). HEAD(3147e5c84cfc, Task 1·2 기록 커밋)를 푸시하지 않았으므로 두 기록 커밋은 이 푸시에 들어가지 않았다. 배포 완료 뒤 라이브를 비교 빌드 `$W/dd/`(07-11 라이브 빌드, 다시 만들지 않음, `$W/dd/TREE`가 `DD_SHA` 트리 6fb0f36d6c8d와 같음)와 비교했다. Task 1에서 후보 빌드 `$W/p3/site`가 그 빌드와 `diff -r` 빈 출력이었으므로 이 비교가 곧 후보 빌드와의 비교다.

- precondition: `P3_APPROVED` = `P3_CAND` = 7fa681e80df4. 한 bash 파일 안에서 승인 표식 대조 → `git fetch -q origin main` → `origin/main` 전체 해시 = `P3_PREV` 확인 → 후보가 HEAD의 조상인지 확인 → 푸시를 이어서 했다. 푸시 전 준비 확인: Pages 빌드 API 읽힘(`e95432b…` built), `$W/dd/site`·`$W/p3/site` 있음, Playwright 1.59.1, 작업 트리 `scripts/`·`.githooks/`가 후보와 같고 `core.hooksPath`가 `.githooks`.

OK precondition approved = cand = 7fa681e80df4
OK origin = p3-prev

- 푸시: `git push origin "${FULL}:refs/heads/main"`(전체 해시, 11:28 KST). pre-push 훅이 돌았고 종료 코드 0이다. 범위 `e95432b..7fa681e`(12커밋, 사이트 출력 파일 0). 푸시 뒤 `git ls-remote origin refs/heads/main`이 후보 전체 해시다. 로그 `$W/t-07-14-push.log`.

```
check-site: 통과 (커밋 7fa681e80df4, jekyll 3.10.0)
To github.com:SlimPumpkin/runningpencil.com.git
   e95432b..7fa681e  7fa681e80df489c7001d68697041df6bd43ba570 -> main
```

OK remote = p3-cand

P3_SHA=7fa681e80df4

- 배포: `pages_wait <전체 해시>`(GitHub Pages 최신 빌드). 사이트 출력이 이전 라이브와 바이트까지 같아 바이트 비교로는 새 배포와 옛 배포를 가를 수 없으므로, 이 줄이 배포 근거다. 로그 `$W/t-07-14-pages.log`.

OK 빌드 7fa681e80df4 built 2026-11-30T02:28:53Z

- 라이브 다섯 문서: `live live3 7fa681e80df4 dd`(`?cb=7fa681e80df4`). 로그 `$W/t-07-14-live.log`.

OK HTTP / 200 title=러닝펜슬 - 달리고 걷는 길이 아트가 됩니다 bytes=same
OK HTTP /privacy-policy/ 200 title=개인정보처리방침 - 러닝펜슬 bytes=same
OK HTTP /terms/ 200 title=서비스 이용약관 - 러닝펜슬 bytes=same
OK HTTP /data-deletion/ 200 title=데이터 삭제 안내 - 러닝펜슬 bytes=same
OK HTTP /support/ 200 title=고객 지원 - 러닝펜슬 bytes=same

- 처리방침 화면: `$W/pw`에서 `pnpm exec node p7-privacy.mjs https://runningpencil.com "?cb=7fa681e80df4" --shot "$W/cap/live3"` 종료 코드 0. 캡처 네 장은 `$W/cap/live3/`(실제 값이 보임, 저장소에 넣지 않음). 로그 `$W/t-07-14-pw-privacy.log`. 앵커 68줄.

OK chromium 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 375 anchor contents ok
OK chromium 375 anchor purpose ok
OK chromium 375 anchor items ok
OK chromium 375 anchor providers ok
OK chromium 375 anchor children ok
OK chromium 375 anchor retention ok
OK chromium 375 anchor destruction ok
OK chromium 375 anchor third-party ok
OK chromium 375 anchor processors ok
OK chromium 375 anchor transfer ok
OK chromium 375 anchor location ok
OK chromium 375 anchor security ok
OK chromium 375 anchor auto-collection ok
OK chromium 375 anchor rights ok
OK chromium 375 anchor officer ok
OK chromium 375 anchor remedies ok
OK chromium 375 anchor history ok-end
OK chromium 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK chromium 1280 anchor contents ok
OK chromium 1280 anchor purpose ok
OK chromium 1280 anchor items ok
OK chromium 1280 anchor providers ok
OK chromium 1280 anchor children ok
OK chromium 1280 anchor retention ok
OK chromium 1280 anchor destruction ok
OK chromium 1280 anchor third-party ok
OK chromium 1280 anchor processors ok
OK chromium 1280 anchor transfer ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor security ok
OK chromium 1280 anchor auto-collection ok
OK chromium 1280 anchor rights ok
OK chromium 1280 anchor officer ok
OK chromium 1280 anchor remedies ok
OK chromium 1280 anchor history ok-end
OK webkit 375 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 375 anchor contents ok
OK webkit 375 anchor purpose ok
OK webkit 375 anchor items ok
OK webkit 375 anchor providers ok
OK webkit 375 anchor children ok
OK webkit 375 anchor retention ok
OK webkit 375 anchor destruction ok
OK webkit 375 anchor third-party ok
OK webkit 375 anchor processors ok
OK webkit 375 anchor transfer ok
OK webkit 375 anchor location ok
OK webkit 375 anchor security ok
OK webkit 375 anchor auto-collection ok
OK webkit 375 anchor rights ok
OK webkit 375 anchor officer ok
OK webkit 375 anchor remedies ok
OK webkit 375 anchor history ok-end
OK webkit 1280 privacy title=ok h1=ok robots=0 ids=17 toc=16 figures=5/5 overflow=0
OK webkit 1280 anchor contents ok
OK webkit 1280 anchor purpose ok
OK webkit 1280 anchor items ok
OK webkit 1280 anchor providers ok
OK webkit 1280 anchor children ok
OK webkit 1280 anchor retention ok
OK webkit 1280 anchor destruction ok
OK webkit 1280 anchor third-party ok
OK webkit 1280 anchor processors ok
OK webkit 1280 anchor transfer ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor security ok
OK webkit 1280 anchor auto-collection ok
OK webkit 1280 anchor rights ok
OK webkit 1280 anchor officer ok
OK webkit 1280 anchor remedies ok
OK webkit 1280 anchor history ok-end
PASS privacy

- 삭제 안내 화면: `pnpm exec node p6-deletion.mjs https://runningpencil.com "?cb=7fa681e80df4"` 종료 코드 0. 로그 `$W/t-07-14-pw-deletion.log`. 앵커 32줄.

OK chromium 375 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=na figures=1/1
OK chromium 375 anchor request ok
OK chromium 375 anchor location ok
OK chromium 375 anchor google ok
OK chromium 375 anchor apple ok
OK chromium 375 anchor facebook ok
OK chromium 375 anchor kakao ok
OK chromium 375 anchor naver ok
OK chromium 375 anchor line ok
OK chromium 1280 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=ok figures=1/1
OK chromium 1280 anchor request ok
OK chromium 1280 anchor location ok
OK chromium 1280 anchor google ok
OK chromium 1280 anchor apple ok
OK chromium 1280 anchor facebook ok
OK chromium 1280 anchor kakao ok
OK chromium 1280 anchor naver ok
OK chromium 1280 anchor line ok
OK webkit 375 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=na figures=1/1
OK webkit 375 anchor request ok
OK webkit 375 anchor location ok
OK webkit 375 anchor google ok
OK webkit 375 anchor apple ok
OK webkit 375 anchor facebook ok
OK webkit 375 anchor kakao ok
OK webkit 375 anchor naver ok
OK webkit 375 anchor line ok
OK webkit 1280 deletion title=ok h1=ok robots=0 ids=request,location,google,apple,facebook,kakao,naver,line reqmailto=1 mailto=2 first=ok mailfirst=ok figures=1/1
OK webkit 1280 anchor request ok
OK webkit 1280 anchor location ok
OK webkit 1280 anchor google ok
OK webkit 1280 anchor apple ok
OK webkit 1280 anchor facebook ok
OK webkit 1280 anchor kakao ok
OK webkit 1280 anchor naver ok
OK webkit 1280 anchor line ok
PASS deletion

- 판정: 원격 = 후보, 배포 built, HTTP 다섯 줄·바이트, 두 엔진 × 두 폭 화면, 앵커 100줄(68+32)이 모두 OK라 되돌리지 않았다. 이 푸시 범위에는 사이트 출력을 바꾼 커밋이 없어 `<rollback_procedure>` 1번의 되돌릴 커밋 목록도 비어 있었다.

LIVE_P3=OK

### 성공 기준 재판정

- `p7-check.sh <라이브 사본 $W/live3/privacy-policy/index.html> <git show 7fa681e80df4:privacy-policy/index.html 임시 파일> final`. `DC_COUNTRIES`(14개국)·`DC_CHECKED`(「2026년 11월 30일」)는 07-10이 적은 마지막 표식 값을 환경 변수로 넘겼고, `REMEDY_NUMBERS`·`APP_MENU_ANALYTICS`는 EVIDENCE 값을 그대로 썼다(07-10 판정과 같음). 종료 코드 0. 로그 `$W/t-07-14-ppfinal.log`.

```
OK pp structure ids=17 order=ok h2first=17 numbered=16 toc=16/16
OK pp rules class=0 style=0 extra-elements=0 tbody-th=0 u10=0 robots=0 temp=0 placeholder=0
OK pp figures 5/5
OK pp markers gates=0 date=0 gate-ids= src-gates=0 src-date=0 file-gates=0 file-date=0
OK pp PRIV-01
OK pp PRIV-02
OK pp PRIV-03
OK pp PRIV-04
OK pp PRIV-05
OK pp PRIV-06 mailto=3
OK pp PRIV-07 officer=1
OK pp PRIV-08
OK pp PRIV-09
OK pp PRIV-10
OK pp PRIV-11
OK pp D-30 locofficer=1
OK pp D-34
OK pp D-31
OK pp source values=0 refs=19
PASS pp final
```

- SC6 보강: 07-09 변형은 승인 원고 후보(ced8ce9d1b67)로 빌드했고 그 뒤 처리방침이 네 줄 바뀌었으므로, 같은 가짜 값 파일 여섯(`$W/yml/*.yml`)으로 라이브 SHA를 `variant v3-<이름> <P3_SHA 전체>`로 다시 빌드해 07-09와 같은 식으로 셌다. 여섯 줄이 07-09 기록과 글자까지 같다(`$W/v3-*/TREE`가 라이브 트리와 같음). 실제 값 빌드(`$W/dd/site`)의 같은 식 줄도 07-09와 같다. 변형 출력 여섯 곳에 실제 사업자 값(`vals` 패턴)이 없다(`grep -rlF` 종료 코드 1).

OK variant3 full intro=1 officer=1 locofficer=1 phone=2 mailto=3
OK variant3 nophone intro=1 officer=1 locofficer=1 phone=0 mailto=3
OK variant3 noemail intro=1 officer=1 locofficer=1 phone=2 mailto=0
OK variant3 norep intro=1 officer=0 locofficer=0 phone=0 mailto=1
OK variant3 empty intro=0 officer=0 locofficer=0 phone=0 mailto=0
OK variant3 escape esc=1 raw=0
OK real3 officer=1 locofficer=1 mailto=3 phone=0
vals filled=3 emitted=3

- 기준별 근거: SC1은 `PRIV-01`·`PRIV-02`·rules 줄 `u10=0`(PRIV-01·02), SC2는 `PRIV-03`·`PRIV-04`·`D-31`(PRIV-03·04), SC3은 `PRIV-10`, SC4는 `PRIV-05`~`PRIV-09`(`mailto=3`, `officer=1`), SC5는 `PRIV-11`과 라이브 `#history`의 제정·시행 날짜 「2026년 11월 30일」 = `rp-legal-updated` 줄 날짜, `git show 7fa681e80df4:CLAUDE.md`·`:.claude/CLAUDE.md`에 `/privacy-policy/<시행일>/` 규칙(1건·3건), SC6은 `source values=0 refs=19`와 변형 여섯 줄(07-09 기록 6줄, 라이브 SHA 재빌드 같음). 판정 줄은 스크립트가 근거 줄이 있을 때만 찍었다.

history date=2026년 11월 30일 updated-line=최종 업데이트: 2026년 11월 30일
claude-rule root=1 dotclaude=3
variants 07-09=6 rerun-same=yes
OK SC1 items+retention+destruction u10=0
OK SC2 processors transfer
OK SC3 providers six
OK SC4 rights officer auto-collection children security
OK SC5 history + CLAUDE.md rule
OK SC6 data-refs + variants

PHASE7_SC=OK

- 실기기 iOS Safari·VoiceOver로 처리방침 표(처리 위탁·국외 이전·제공자별 수신 항목)를 읽는 확인은 하지 않았다. Playwright 결과로 대신하지 않고 단계 끝 사람 확인(`/gsd-verify-work 7`)으로 넘긴다.

OK site-clean 07-14-t3 3147e5c84cfc
