# runningpencil.com

러닝펜슬 티저 사이트. GitHub Pages 정적 호스팅. 배포할 때 GitHub Pages 내장 Jekyll(3.10.0)이 `_layouts`·`_includes`로 페이지를 조립한다.

```bash
bundle config set --local path vendor/bundle   # 처음 한 번: gem을 저장소 안에 둔다
bundle install                                 # gem 설치 (Jekyll 3.10.0)
bundle exec jekyll serve --livereload          # 미리보기 → http://localhost:4000
git config core.hooksPath .githooks            # 클론마다 한 번: pre-push 점검 훅 켜기
scripts/check-site.sh                          # 푸시 전 점검 열다섯 가지 (빌드·내부 파일·제목·Liquid 잔여·Tailwind 없음·랜딩·삭제 안내·처리방침·위치약관·이용약관 기능 이름·지원 페이지 연락처·삭제 안내 본문(요청 경로·검색 제외 없음)·처리방침 본문(보호책임자·연락처·「회사」 소개 문단·검색 제외 없음)·위치약관(사업자 정보·책임자·권리 조항 이메일·「회사」 소개 문단·검색 제외 없음)·이용약관 본문(「회사」 소개 문단·위치약관 링크·지원 이메일·검색 제외 없음)·사실값 글자·자리표시·고정 앵커 62개·보관본 검색 제외·헤더 RunningPencil·푸터 영문 법인명)
scripts/check-live.sh [커밋]                     # 배포 뒤 라이브 확인 (URL 대장의 라이브 행 200·리디렉션 없음, 제목, 올리지 않는 파일 404)
```
