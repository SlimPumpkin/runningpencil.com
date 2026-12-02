---
created: 2026-12-02T14:00
title: Phase 3·5·6·7 코드 리뷰의 점검 보강 (scripts/check-site.sh)
area: tooling
files:
  - scripts/check-site.sh
  - .planning/phases/03-tailwind-cdn-removal/03-REVIEW-DISPOSITION.md
  - .planning/phases/05-business-info-support-contact/05-REVIEW-DISPOSITION.md
  - .planning/phases/06-data-deletion-rewrite/06-REVIEW-DISPOSITION.md
  - .planning/phases/07-privacy-policy-rewrite/07-REVIEW-DISPOSITION.md
---

## Problem

Phase 3·5·6·7 코드 리뷰에 open 항목이 남아 있다(2026-12-02 기준 03은 7건, 05는 5건, 06은 3건, 07은 6건). 그 가운데 아래 9건은 `scripts/check-site.sh`만 고치면 닫힌다. 약관·처리방침·삭제 안내 파일과 사이트 출력은 바뀌지 않는다. 자세한 재현과 수정 제안은 각 단계의 `NN-REVIEW.md`에 있다.

| 항목 | 내용 | 메모 |
|---|---|---|
| 03 WR-02 | 5번이 `@tailwindcss/browser` 스크립트와 `<style type="text/tailwindcss">`를 잡지 못함 | 패턴만 더함 |
| 03 IN-04 | 4·5번 grep 오류(종료 코드 2 이상)가 「일치 없음」과 구분되지 않아 통과로 처리됨 | 다른 항목처럼 rc를 나눔 |
| 05 WR-01 | 7번의 `mailto:` 확인이 공유 푸터에 걸려, 지원 페이지 본문의 연락처가 빠져도 통과 | 본문 블록에서만 봄 |
| 05 IN-04 | `_data/company.yml`의 「자리표시 금지」(예: 「추후 기재」)를 점검하지 않음 | 「공백만 금지」는 12번이 이미 막음 |
| 06 WR-01 | 8번 본문 추출이 끝 줄을 못 찾으면 푸터까지 읽어 거짓 통과(fail-open) | 10·11번이 쓰는 `extract_doc_body`(fail-closed)로 바꿈 |
| 06 WR-02 | 8번 mailto 검사가 `#request`가 아니라 본문 아무 곳의 mailto로 통과 | 조항 하나만 뽑아 봄 |
| 07 WR-01 | 9번도 06 WR-01과 같은 fail-open | `extract_doc_body` |
| 07 WR-02 | 9번이 보호책임자 연락처(`#officer`)가 아니라 본문 아무 곳의 mailto·문구로 통과 | 조항 하나만 뽑아 봄 |
| 07 WR-05 | `trade_name`이 비면 「회사」 정의가 사라지는데 9번이 막지 않음 | 10·11번처럼 「(이하 "회사")」를 확인 |

**이번에 하지 않는 것:** 파일이나 출력이 바뀌어 다음 개정, 시각 변경, 08.1에서 보는 항목이다.
- 03 IN-01·02·03·05·06: `legal.css`가 바뀌어 모든 법적 페이지 출력이 바뀜
- 05 IN-01·02·03: 푸터·지원 페이지 글
- 06 WR-04, 07 WR-04: 값이 빌 때의 본문 문장(승인한 파일)
- 07 IN-02·03: 처리방침 파일(08.1)

## Solution

`/gsd-quick`으로 한다. quick 261202-eku(Phase 8 리뷰 11건)와 같은 방식이다.

1. **시작할 때 무엇을 고칠지 사용자에게 묻는다.** 위 9건을 묶어 권고와 함께 보이고, 권고는 내 의견이라고 밝힌다. 하지 않기로 한 항목은 사용자가 정하면 `deferred`로 적고 사유를 남긴다.
2. 계획자에게는 정한 결정만 넘기고, 조건부 갈래를 만들지 않는다. 261202-eku의 계획자는 28분이 걸렸으니, 프롬프트에 대상과 재현을 짧게 준다.
3. 새 점검마다 증명한다. 저장소 밖 스크래치 사본에서 리뷰의 재현 변형이 실패하고 지금 트리는 통과해야 한다. `/bin/bash` 3.2에서 `LC_ALL=en_US.UTF-8`과 `LC_ALL=C` 두 로캘로 돌린다. 출력 사이트는 작업 전 빌드와 `diff -r`로 같아야 한다. 261202-eku의 SUMMARY에 하네스 꼴이 있다.
4. 점검 개수와 설명을 바꾸면 설명하는 문서를 같은 커밋에서 모두 고친다. 대상은 README, 루트 `CLAUDE.md` Deploy 절, `.planning/codebase`의 STACK·CONVENTIONS·ARCHITECTURE·STRUCTURE·TESTING, 스크립트 머리 주석이다. 그 뒤 `.claude/CLAUDE.md`를 `generate-claude-md`로 다시 만든다.
5. 커밋은 점검 추가와 점검 변경을 리팩터와 섞지 않는다(작업 규칙). 마무리 문서 커밋에서 03·05·06·07 DISPOSITION(frontmatter, 표의 출처 칸 「SHA — 사유 (quick …)」, `open:` 수)과 STATE의 단계별 리뷰 줄을 고친다.
6. 메시지와 문서에 `_data` 값을 쓰지 않는다. 푸시는 하지 않는다. 점검 스크립트를 바꾸면 해당 단계의 검증이 `stale`로 나올 수 있다.

순서: 원본 맵 정리(`2026-12-02-codebase-map-stale-text.md`)를 먼저 하고 이 일을 한다.

## 진행

- **2026-12-02, 끝남 (quick 261202-jr6):** 사용자가 네 질문 모두 권고대로 골랐다. 9건 모두 고치고, 5번은 「tailwind」 글자 전체를 대소문자 무관으로 막고, 조항은 줄 단위로 좁히고(처리방침 `#location`의 이메일 줄은 리뷰 제안에 없던 추가), 자리표시는 낱말 목록(추후·기재·예시·TBD·TODO·placeholder·lorem·example)으로 12번에 합쳤다. 점검 수는 열네 가지 그대로다.
  - 커밋은 셋이다. `04a5b2c` 리팩터(본문·조항 추출 함수 구획, 동작 변화 없음), `410f2a8` 점검 변경(03 IN-04, 05 WR-01, 06 WR-01·WR-02, 07 WR-01·WR-02), `aee69f0` 점검 추가(03 WR-02, 07 WR-05, 05 IN-04). 설명 문서는 각 커밋에서 함께 고쳤다. 푸시는 하지 않았다.
  - 하네스 98줄(두 로캘, `/bin/bash` 3.2)이 모두 OK이고, 출력은 `2958c28`과 같다. 오케스트레이터가 따로 돌린 변형 둘(지원 페이지 `#contact`의 mailto 제거, 주소 값 자리표시)도 이전 스크립트는 통과, 새 스크립트는 1건 실패였다.
  - 증명하지 못한 갈래(7·8·9번의 awk·grep 종료 코드 2 이상, 7·8번 조항의 시작·끝 없음, 12번 ruby 실패)는 SUMMARY에 적었다. 실행자가 통과 쪽만 본 처리방침 `#location`의 「위치정보관리책임자: 」 줄은 오케스트레이터가 줄을 지운 변형으로 실패 쪽도 돌렸다(이전 스크립트도 실패하므로 RED/GREEN 증거는 아님).
  - 이번에 하지 않은 항목(03 IN-01·02·03·05·06, 05 IN-01·02·03, 06 WR-04, 07 WR-04·IN-02·IN-03)은 `open`으로 남겼다.
