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
