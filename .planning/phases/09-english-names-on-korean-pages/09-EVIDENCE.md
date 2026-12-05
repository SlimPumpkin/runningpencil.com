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
