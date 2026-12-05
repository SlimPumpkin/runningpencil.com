# Phase 9: 영문 이름 표기 (English Names on Korean Pages) - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-12-05
**Phase:** 09-english-names-on-korean-pages
**Areas discussed:** 콘솔에 넣을 이름, 홈페이지 RunningPencil 자리, 처리방침·삭제 안내의 이름, 영문 법인명 표시 자리

선택지에 「(권고)」가 붙은 것은 Claude가 자기 의견이라고 밝혀 권한 것입니다. 사실값(영문 법인명·개발자 이름·상호)은 이 기록에 적지 않았습니다.

---

## 콘솔에 넣을 이름

Google 동의 화면 앱 이름은 ROADMAP 성공 기준 1과 이름 표 D-20에서 이미 `RunningPencil`로 정해 있어 묻지 않았습니다. Phase 6 UAT 기록(`06-08-SUMMARY.md`)에서 Play 개발자 이름과 Apple 법인명이 `store_developer_name` 값과 같다는 것을 먼저 보였습니다.

### Google Play 등록정보의 기본 언어와 앱 이름

| Option | Description | Selected |
|--------|-------------|----------|
| 한국어 기본·러닝펜슬 (권고) | 아직 만들지 않음, 기본 언어 한국어·제목 「러닝펜슬」. 처리방침 본문의 「러닝펜슬 앱」으로 이미 충족 | ✓ |
| 영어 기본·RunningPencil | 처리방침에 RunningPencil이나 개발자 이름을 더해야 함 | |
| 이미 만들었음 | 브라우저로 기본 언어와 제목을 읽어 확인 | |

**User's choice:** 한국어 기본·러닝펜슬 (권고, 확신 중간)

### 영문 법인명이 Apple 법인명·Play 개발자 이름과 같은가

| Option | Description | Selected |
|--------|-------------|----------|
| 같음 | 같은 글자. 키를 어떻게 둘지 이어서 정함 | ✓ |
| 다름 | 따로 있음, 값은 커밋 직전 대화로 | |
| 아직 정하지 않음 | 키만 만들고 값이 없으면 그리지 않음 | |
| 브라우저로 확인 | Apple Developer 멤버십 화면을 읽어 확인 | |

**User's choice:** 같음

### 영문 법인명을 _data/company.yml에 어떻게 둘까

| Option | Description | Selected |
|--------|-------------|----------|
| 새 키에 같은 값 (권고) | 영문 법인명 키를 더하고 같은 값. `store_developer_name`은 삭제 안내가 그대로 씀 | ✓ |
| 기존 키 하나로 | `store_developer_name` 하나를 영문 법인명으로도 씀. Play 개발자 이름을 바꾸면 함께 바뀜 | |

**User's choice:** 새 키에 같은 값 (권고, 확신 중간)

---

## 홈페이지 RunningPencil 자리

### 홈페이지에서 RunningPencil을 어디에 보일까

| Option | Description | Selected |
|--------|-------------|----------|
| 히어로 설명 문장 (권고) | 「러닝펜슬(RunningPencil)은 …」로 시작. 홈페이지 첫 화면, 글만 바뀜 | |
| 헤더 워드마크 | 「러닝펜슬」 옆에 작은 영문. 모든 페이지 상단, 공통 CSS를 고치는 시각 변경 | ✓ |
| 푸터 문장만 | 운영 안내 문장에 괄호로. 모든 페이지 하단, 글만 바뀜 | |

**User's choice:** 헤더 워드마크
**Notes:** Claude 권고(히어로 설명 문장, 확신 중간 아래)와 다른 것을 골랐습니다. 권고의 뒤집힐 조건으로 「모든 페이지 상단에 브랜드로 보이길 원하면 헤더」를 함께 보였습니다.

### 워드마크 모양

| Option | Description | Selected |
|--------|-------------|----------|
| 두 줄 (권고) | 「러닝펜슬」 아래 작은 「RunningPencil」. 좌우 폭이 늘지 않음 | ✓ |
| 한 줄 | 「러닝펜슬」 오른쪽에 작은 「RunningPencil」. 넓은 화면에서 메뉴와 간격이 줆 | |

**User's choice:** 두 줄 (권고, 확신 중간)

### 푸터 로고 묶음에도 붙일까

| Option | Description | Selected |
|--------|-------------|----------|
| 푸터도 같게 (권고) | 같은 모양. 같은 시각 변경 커밋 안에서 끝남 | ✓ |
| 헤더만 | 푸터 로고는 「러닝펜슬」만 | |

**User's choice:** 푸터도 같게 (권고, 확신 중간)

### 화면에 안 보이는 메타

| Option | Description | Selected |
|--------|-------------|----------|
| 모두 그대로 (권고) | `<title>`·og 태그·매니페스트를 고치지 않음 | ✓ |
| og:site_name만 더함 | 랜딩에 og:site_name을 더함 | |

**User's choice:** 모두 그대로 (권고, 확신 중간)

---

## 처리방침·삭제 안내의 이름

### 처리방침과 삭제 안내 본문에 영문 이름을 더할까

| Option | Description | Selected |
|--------|-------------|----------|
| 둘 다 본문 그대로 (권고) | 두 파일을 고치지 않음. 개정·보관본·비교 표 없음 | ✓ |
| 삭제 안내만 더함 | 소개 문단을 「러닝펜슬(RunningPencil, 개발자 …)」처럼. 점검 문구도 고침 | |
| 둘 다 더함 | 처리방침 다섯 번째 개정(보관본·비교 표) | |

**User's choice:** 둘 다 본문 그대로 (권고, 확신 중간~높음)
**Notes:** 뒤집힐 조건: Play 등록정보를 영어 기본으로 바꾸면 처리방침 본문에 이름을 더해야 합니다.

### 이용약관·위치약관·지원 페이지 본문

| Option | Description | Selected |
|--------|-------------|----------|
| 본문 그대로 (권고) | 다섯 고정 URL 문서의 본문과 `<title>`을 모두 그대로 | ✓ |
| 지원 페이지는 더함 | FAQ 「러닝펜슬은 누가 운영하나요?」 답에 영문 법인명 | |

**User's choice:** 본문 그대로 (권고, 확신 높음)

---

## 영문 법인명 표시 자리

| Option | Description | Selected |
|--------|-------------|----------|
| 상호 뒤 괄호 (권고) | 사업자 줄 「상호 ○○(영문 이름) · 대표자 …」. 이름표 없음, 조사 없음 | ✓ |
| 저작권 줄 | 「© 2026 ○○(영문 이름). All rights reserved.」 | |
| 운영 안내 문장 | 「러닝펜슬은 ○○(영문 이름)이 운영하는 서비스입니다.」 괄호 뒤 조사 | |

**User's choice:** 상호 뒤 괄호 (권고, 확신 중간)

---

## Claude's Discretion

- 새 키 이름, 워드마크의 크기·굵기·색·줄 간격(사용자가 커밋 전 화면으로 확인)
- 상호 값 없이 영문 법인명만 있을 때의 푸터 꼴
- 헤더 링크 `aria-label`이 영문 이름을 가리는 문제
- `scripts/check-site.sh` 점검 추가 여부
- 커밋·푸시 순서
- `CLAUDE.md`·원본 맵·이름 표·결정 목록 갱신

## Deferred Ideas

- Phase 10 체크리스트: Play 등록정보 기본 언어·제목 확인, 동의 화면 이름과 헤더 대조, 출시 뒤 스토어 공개 페이지의 개발자·판매자 이름 대조
- 영문판(백로그 999.2)과 삭제 안내 「일부만 지우기」 한 줄(08.1-REVIEW IN-07)
- 할 일 「스토어 정식 공개 전에 정식 법률 검토 받기」: 이 단계에 넣지 않음(낱말만 겹침)
