# Phase 4 Deferred Items

## Deferred Items

- 04-12: `.planning/codebase/ARCHITECTURE.md`의 `index.html:NNN` 행 번호(Component 표, Layers, Data Flow)가 04-11 「실제 앱 화면」 구간 추가(36줄) 전 값이다
  status: resolved
  **What:** 다음 원본 맵 갱신이나 `/gsd-map-codebase`에서 지금 `index.html` 행 번호로 맞춘다. ARCHITECTURE는 생성기 원본이라 고친 뒤 `.claude/CLAUDE.md`를 다시 만든다.
- 04-12: `.planning/codebase/CONVENTIONS.md`의 「`index.html` 끝(약 428행)의 인라인 스크립트」가 지금은 464행부터다
  status: resolved
  **What:** 이 줄은 `.claude/CLAUDE.md` 생성 구간에도 있다. 원본 맵을 고치고 생성기 사본 시험 뒤 다시 만든다.
- 04-12: `.planning/codebase/CONCERNS.md`의 랜딩 크기·줄 수(「원본 72KB, 586줄」)가 04-11 뒤 값과 다르다
  status: resolved
  **What:** 지금 `index.html` 크기와 줄 수로 맞춘다. 같은 절의 「외부 이미지 대신 인라인 SVG 사용」은 파일 크기의 원인을 적은 문장이라 그대로 둬도 된다.
  **Done:** quick 261202-im9에서 CONCERNS의 랜딩 크기·줄 수를 지금 값으로 고쳤다 (2026-12-02).
- 04-12: `.planning/codebase/TESTING.md`의 「검증 대상」 그림과 수동 점검 목록에 `images/app/`과 「실제 앱 화면」 구간 확인(WebP 404 없음, 좁은 화면 가로 띠와 키보드 밀기)이 없다
  status: resolved
  **What:** 검증 대상 그림에 `images/app/`을, 수동 점검 목록에 구간 확인 항목을 더한다.
  **Done:** quick 261202-im9에서 「검증 대상」 그림에 `images/app/`을, 수동 점검 목록에 10번 「실제 앱 화면」을 더했다 (2026-12-02).
