---
phase: quick-261202-eku
plan: 01
subsystem: 푸시 전 점검(scripts/check-site.sh)과 작업 규칙 문서
tags: [check-site, review-followup, phase-8, ground-rules]
status: complete
requires: [Phase 8 완료(335eabb), 08-REVIEW.md]
provides: [점검 열네 가지(12 사실값 글자, 13 고정 앵커 62개, 14 보관본 검색 제외), 경로 고정 URL 다섯 개 규칙]
affects: [scripts/check-site.sh, README.md, CLAUDE.md, .claude/CLAUDE.md, .planning/ROADMAP.md, .planning/baseline/URLS.md, .planning/codebase/STACK.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/STRUCTURE.md, .planning/codebase/TESTING.md]
tech-stack:
  added: []
  patterns: [원본 값(YAML)을 ruby 표준 라이브러리로 읽어 로캘과 무관하게 판정, 본문 블록 추출 함수 extract_doc_body 공유]
key-files:
  created: []
  modified: [scripts/check-site.sh, README.md, CLAUDE.md, .claude/CLAUDE.md, .planning/ROADMAP.md, .planning/baseline/URLS.md, .planning/codebase/STACK.md, .planning/codebase/CONVENTIONS.md, .planning/codebase/ARCHITECTURE.md, .planning/codebase/STRUCTURE.md, .planning/codebase/TESTING.md]
decisions:
  - "점검 12번은 출력 대신 _data/company.yml 원본 값을 UTF-8로 읽어, 비어 있지 않은데 [[:alnum:]]이 없는 키 이름만 찍는다"
  - "점검 13번은 문서가 없으면 건너뛴다(3번이 이미 셈). 그래서 문서 하나가 빠진 빌드는 1건으로만 실패한다"
  - "7·10번의 링크→페이지 조건은 3번과 겹치므로 지웠다(08 WR-05, 05 WR-03)"
  - "경로 고정 URL은 /privacy-policy/·/terms/·/data-deletion/·/location-terms/·/support/ 다섯 개다(사용자 결정 2026-12-02)"
metrics:
  duration: 약 13분(기준 빌드 기록 시각부터 마지막 하네스까지, 빌드 약 100번 포함)
  completed: 2026-12-02
actuals:
  tokens: 14600    # 335eabb..HEAD diff 58,300자(UTF-8 wc -m) / 4
  tasks: 3
  commits: 3
plan_head_before: 335eabb99ea61d3fe8be5b2089eb65d922ff7673
plan_head_after: 28ff95215a9b2f55875a63e4a0bdb85c52b78b8d
commits: 3
---

# Quick 261202-eku: Phase 8 코드 리뷰 후속(점검·작업 규칙) Summary

푸시 전 점검을 열네 가지로 넓혀(원본 사실값 글자, 고정 앵커 62개, 보관본 검색 제외, 위치약관·이용약관 필수 줄 추가) 08-REVIEW의 Warning·Info를 닫았고, 경로 고정 규칙을 URL 다섯 개로 넓혔다. 세 커밋 모두 사이트 출력은 작업 전 빌드와 바이트까지 같다.

## 커밋

| 작업 | SHA (12자) | 제목 |
|---|---|---|
| A | `2b98f6521303` | build(quick-261202-eku): 푸시 전 점검에 사실값 글자·고정 앵커·보관본 검색 제외를 더하고 위치약관·이용약관 점검을 넓힘 |
| B | `1d0c2ad2d397` | build(quick-261202-eku): 점검 3번과 겹치는 7·10번의 링크→페이지 조건 삭제 |
| C | `28ff95215a9b` | docs(quick-261202-eku): 경로 고정 URL을 다섯 개로 넓히고 Liquid 주석·기준 시점 설명을 바로잡음 |

푸시하지 않았다. `.planning/STATE.md`는 세 커밋 어디에도 들어가지 않았고, 훅이 바꾸지도 않았다.

## 리뷰 항목별 처리 (REVIEW-DISPOSITION용)

| 항목 | 고친 커밋 | 이유 (한 줄) |
|---|---|---|
| 08 WR-01 | `2b98f6521303` | 점검 12번이 `_data/company.yml` 원본 값에 글자·숫자가 없으면 두 로캘 모두 막고(키 이름만 출력), 10·11번의 「공백뿐인 값도 막는다」 주석을 로캘 의존 사실대로 고침 |
| 08 WR-02 | `2b98f6521303` | 점검 13번이 다섯 문서의 고정 앵커 62개를 출력의 `<section id>`로 확인함 |
| 08 WR-04 | `28ff95215a9b` | ROADMAP Ground Rules·두 CLAUDE.md·URL 대장·Pages 표·Entry Points·점검 주석에 경로 고정 URL 다섯 개(`/location-terms/`·`/support/` 추가, 사용자 결정 2026-12-02)를 적음 |
| 08 WR-05 | `1d0c2ad2d397` | 10번의 「위치약관 페이지 없이 링크」 조건을 지워, 위치약관이 빠진 빌드가 3번 하나로만(1건) 실패함 |
| 08 IN-01 | `2b98f6521303` | 10번이 책임자 이메일 줄·권리 조항 지원 이메일 문단·「(이하 "회사")」 소개 문단을, 11번이 이용약관 소개 문단을 확인함 |
| 08 IN-03 | `2b98f6521303` | 11번의 위치약관 링크 확인을 `/location-terms/(#앵커)?` 정규식으로 바꿔 앵커가 붙은 링크도 받음 |
| 08 IN-04 | `28ff95215a9b` | Liquid 주석 규칙에 「주석 자리에 빈 줄이 하나 남고, 그 때문에 원본을 고치지 않는다」를 빌드로 확인해 적음 |
| 08 IN-05 | `28ff95215a9b` | 「법적 페이지 4종」 두 문장(CLAUDE.md·STACK.md)의 기준 시점을 2026-12로 고침 |
| 08 IN-06 | `2b98f6521303` | 점검 14번이 처리방침·이용약관·위치약관 보관본마다 검색 제외(noindex)를 확인함 |
| 05 WR-03 | `1d0c2ad2d397` | 7번의 「지원 페이지 없이 /support/ 링크」 조건을 지워, 지원 페이지가 빠진 빌드가 3번 하나로만(1건) 실패함 |
| 06 WR-03 | `2b98f6521303` | 점검 13번이 삭제 안내의 고정 앵커 8개를 확인함 |
| 07 WR-03 | `2b98f6521303` | 점검 13번이 처리방침의 고정 앵커 17개를 확인함 |
| 07 IN-01 | `28ff95215a9b` | 08 IN-04와 같은 원인. 규칙 설명을 빌드 사실(빈 줄 하나 남음)대로 고침 |

범위 밖(오케스트레이터가 deferred로 기록): 08 WR-03, 08 IN-02.

## 증명 방법

모든 점검 스크립트 실행은 macOS `/bin/bash` 3.2(GNU bash 3.2.57)에서 했다. 변이 시험은 모두 스크래치 사본(`$S/copy-a-*`, `$S/copy-b-*`)에서 했고 저장소 안에서는 하지 않았다. 변이마다 실행 전 `cmp`가 달라야 하고 복구 뒤 같아야 했으며(어긋나면 NG), 사실값 변이는 YAML escape(`"　"` 등) 가짜 값만 썼다. 하네스는 `OK|NG <이름> <로캘> <건수>`만 찍었다.

### 지금 트리 통과 (커밋마다)

- 작업 A·B 커밋 전: `scripts/check-site.sh`, `LC_ALL=C /bin/bash scripts/check-site.sh`, `LC_ALL=en_US.UTF-8 /bin/bash scripts/check-site.sh` 모두 통과.
- 작업 C 커밋 전: `scripts/check-site.sh`, `LC_ALL=C /bin/bash scripts/check-site.sh` 통과.
- 커밋 모드(pre-push 훅과 같은 호출): 최종 HEAD `28ff95215a9b`에서 `LC_ALL=en_US.UTF-8 /bin/bash scripts/check-site.sh HEAD`와 `LC_ALL=C /bin/bash scripts/check-site.sh HEAD` 모두 통과(12번이 archive한 원본의 `_data/company.yml`을 읽는 경로).

### 하네스 A (`$S/harness-a.sh`, 42번 빌드, 수정한 스크립트로)

처음 실행은 작업 A 커밋(`2b98f6521303`) 직전의 작업 트리로 했다(아래 결과). 작업 B가 7·10번 블록을 고쳤으므로, 작업 C 커밋 뒤 최종 트리(`28ff95215a9b`)로 하네스 A를 다시 돌렸고 42줄 모두 OK, `DONE fails=0`이었다.

```
OK base en_US.UTF-8 0
OK base C 0
OK wr01-address-sp en_US.UTF-8 2
OK wr01-address-sp C 2
OK wr01-address-3000 en_US.UTF-8 2
OK wr01-address-3000 C 1
OK wr01-address-00a0 en_US.UTF-8 2
OK wr01-address-00a0 C 1
OK wr01-address-200b en_US.UTF-8 1
OK wr01-address-200b C 1
OK wr01-support_email-sp en_US.UTF-8 5
OK wr01-support_email-sp C 5
OK wr01-support_email-3000 en_US.UTF-8 5
OK wr01-support_email-3000 C 1
OK wr01-support_email-00a0 en_US.UTF-8 5
OK wr01-support_email-00a0 C 1
OK wr01-support_email-200b en_US.UTF-8 1
OK wr01-support_email-200b C 1
OK wr02-lt-rights en_US.UTF-8 2
OK wr02-lt-rights C 2
OK wr02-tm-mapdata en_US.UTF-8 1
OK wr02-tm-mapdata C 1
OK wr02-pp-officer en_US.UTF-8 1
OK wr02-pp-officer C 1
OK wr02-dd-facebook en_US.UTF-8 1
OK wr02-dd-facebook C 1
OK wr02-sup-faq en_US.UTF-8 1
OK wr02-sup-faq C 1
OK in01-lt-manager-email en_US.UTF-8 1
OK in01-lt-manager-email C 1
OK in01-lt-rights-email en_US.UTF-8 1
OK in01-lt-rights-email C 1
OK in01-lt-company en_US.UTF-8 1
OK in01-lt-company C 1
OK in01-tm-company en_US.UTF-8 1
OK in01-tm-company C 1
OK in03-anchor-pass en_US.UTF-8 0
OK in03-anchor-pass C 0
OK in03-typo en_US.UTF-8 1
OK in03-typo C 1
OK in06-archive en_US.UTF-8 1
OK in06-archive C 1
DONE fails=0
```

- WR-01: 기대 문자열 「글자가 없는 사실값이 있습니다」와 같은 줄의 키 이름을 모든 경우에서 확인했다. 기존 10·11번이 놓치는 경우(U+200B 두 로캘, C 로캘의 U+3000·U+00A0)는 정확히 1건(12번만)이다. 나머지는 기존 점검도 함께 걸려 건수가 더 크다(`address`는 10번 주소 줄, `support_email`은 10번 이메일 세 줄과 11번 mailto). 이 결과는 08-REVIEW의 로캘 표와 같다.
- WR-02: `rights`→`user-rights`는 13번과 10번 권리 조항(조항을 못 찾음)으로 2건, 나머지 넷은 13번 1건이다.
- IN-01·IN-03의 「회사」 점검과 앵커 정규식은 08-REVIEW가 시험하지 않았던 것을 여기서 처음 양쪽(통과·실패)으로 증명했다.

### 하네스 B (`$S/harness-b.sh`, 폴더를 `mv`로 뺐다가 되돌림)

수정 전(작업 A 커밋 `2b98f6521303`의 스크립트, RED):

```
OK base en_US.UTF-8 0
OK base C 0
NG no-location-terms en_US.UTF-8 2
NG no-location-terms C 2
NG no-support en_US.UTF-8 2
NG no-support C 2
DONE fails=4
```

두 번째 건은 각각 「위치약관 페이지 없이 /location-terms/ 링크가 있습니다」와 「지원 페이지 없이 /support/ 링크가 있습니다」였다. 3번의 「문서가 없습니다」와 중복 조건이 함께 세는 증거다. 13번은 문서가 없으면 건너뛰므로 앵커 실패는 쌓이지 않았다.

수정 뒤(GREEN):

```
OK base en_US.UTF-8 0
OK base C 0
OK no-location-terms en_US.UTF-8 1
OK no-location-terms C 1
OK no-support en_US.UTF-8 1
OK no-support C 1
DONE fails=0
```

### 출력 동일과 값 유출

- 기준 빌드: 작업 전 HEAD `335eabb`를 git archive로 풀어 production `--safe` 빌드(`$S/base/site`).
- 세 커밋 각각 뒤에 같은 방법으로 빌드해 `diff -r` → 세 번 모두 SITE-IDENTICAL.
- 작업 C 커밋은 `_data`·`_includes`·`_layouts`·`_config.yml`·페이지 파일을 바꾸지 않음(NO-SITE-SOURCE-CHANGE).
- 값 유출 검사(커밋의 diff와 메시지에서 다섯 키 값과 로컬 경로를 찾음, 키 이름만 출력): 세 커밋 모두 종료 코드 0, 출력 없음.
- 두 CLAUDE.md 방침 구간: 세 커밋 모두 POLICY-SAME.

### 문서 grep 확인

- 작업 A 뒤: 문서 여덟 개에 「열한 가지|열하나」 0줄, 「열네 가지|열넷」 12줄. 스크립트의 「열네 가지」 1, 「고정 앵커가 없습니다」 1, 「글자가 없는 사실값이 있습니다」 1, `check_lt_row (manager|rights) .*mailto` 2, 「공백뿐인 값도 막는다」 0.
- 작업 B 뒤: 스크립트의 `sup_links` 0, `lt_links` 0, 「페이지 없는 링크|그리로 가는 링크|링크가 있으면」 0. 문서 여덟 개의 「페이지 없는 링크|링크가 있으면」 0(전 8).
- 작업 C 뒤: 「세 URL」 0, 「다섯 URL」 4, 「법적 URL 3」 0, 「다섯 URL은 Ground Rule로」 1, URL 대장 1, Pages 표 2, ARCHITECTURE 「리디렉션」 2, 「빈 줄이 생기지 않」 0, 「그 자리에 빈 줄이 하나 남」 3, 「2026-11 기준」 CLAUDE.md 2·.claude/CLAUDE.md 3·STACK.md 0·CONVENTIONS.md 3. 모두 계획의 기대값과 같다.
- 작업 C 5번의 다른 문서 훑기(`세 URL|기존 URL 3|URL 3개`): 고친 뒤 더 나오는 줄이 없다(「기존 URL 4개」는 점검 3번 제목 목록 설명이라 다른 종류).
- IN-04 사실 확인: 작업 B 커밋 빌드에서 처리방침 `#officer`와 위치약관 `#operator` 모두 `h2` 다음 줄이 빈 줄이다(값 줄은 보이지 않고 확인).

### 재생성 diff 요약

- 작업 시작 전 HEAD에서 `generate-claude-md`는 아무것도 바꾸지 않았다.
- 작업 A: `.claude/CLAUDE.md` 4줄(stack의 check-site 줄, conventions의 Linting 줄, architecture의 System Overview 줄과 「푸시 전 점검」 표 행).
- 작업 B: 같은 구간의 3줄(stack, conventions, architecture 표 행).
- 작업 C: 방침 구간 1줄(손으로 고침)과 생성 구간 4줄(stack Frameworks, conventions Liquid 주석 규칙, architecture Entry Points 두 줄).

## Deviations from Plan

None - plan executed exactly as written.

실행 중 메모:
- 작업 A의 첫 스크립트 수정 명령이 실수로 앞에 붙은 `cat > /dev/null` 때문에 멈춰서 그 `cat` 프로세스만 끝냈다. 그 뒤 수정이 정상으로 적용되었고 결과에는 영향이 없다.
- 문서 개수를 세는 명령 하나가 실수로 저장소 밖 임시 파일 `/tmp/x`(커밋된 문서 여덟 개를 이어 붙인 사본. 다섯 키 값은 없고, 상호·스토어 개발자 이름만 있는데 이 둘은 원래 공개 문서에 있는 값이다)를 남겼다. 스크래치 밖이지만 안전 훅 방침에 따라 지우지 않고 두었다. 커밋에는 들어가지 않았다.

## Known Stubs

없음.

## Threat Flags

없음. 새 점검은 빌드 출력과 `_data/company.yml`만 읽고 키 이름만 출력한다.

## Self-Check: PASSED

- 커밋 `2b98f6521303`, `1d0c2ad2d397`, `28ff95215a9b`가 HEAD의 조상이다.
- 고친 파일 열한 개가 모두 있다.
