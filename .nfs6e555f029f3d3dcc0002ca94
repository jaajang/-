#!/bin/sh
# 비서실 페이지 갱신 배포 스크립트
# 사용법: downloads/bongcheol_secretary_room.html 을 고친 뒤 이 파일을 실행한다.
#   1) index.html 로 복사 -> main 브랜치 커밋/푸시 -> gh-pages 브랜치로 반영/푸시
#   2) 실제 주소가 HTTP 200 인지 확인
set -e
REPO="jaajang/-"
URL="https://jaajang.github.io/-/"
GIT="git -c user.name=jaajang -c user.email=jaajang@users.noreply.github.com"
cd "$(dirname "$0")"

cp ../../downloads/bongcheol_secretary_room.html index.html

git checkout main
$GIT add -A
$GIT commit -m "비서실 페이지 갱신 $(date +%F)" || echo "main: 변경 없음"
git push origin main

git checkout gh-pages
git checkout main -- index.html .nojekyll
$GIT add -A
$GIT commit -m "배포 $(date +%F)" || echo "gh-pages: 변경 없음"
git push origin gh-pages
git checkout main

echo -n "$URL -> HTTP "
code=$(curl -s -o /dev/null -w '%{http_code}' "$URL")
echo "$code"
[ "$code" = "200" ]
