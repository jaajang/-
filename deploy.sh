#!/bin/sh
# 저장소(jaajang/pickle-secretary-room)가 만들어진 뒤 한 번 실행하면
# 푸시 -> GitHub Pages 활성화 -> 공개 URL 확인까지 끝낸다.
set -e
REPO="jaajang/pickle-secretary-room"
URL="https://jaajang.github.io/pickle-secretary-room/"
cd "$(dirname "$0")"

echo "1) push"
git push -u origin main

echo "2) pages"
if gh api "repos/$REPO/pages" >/dev/null 2>&1; then
  echo "   already enabled"
else
  printf '{"source":{"branch":"main","path":"/"}}' | gh api -X POST "repos/$REPO/pages" --input - >/dev/null
  echo "   created"
fi
gh api "repos/$REPO/pages" --jq '{html_url: .html_url, status: .status, branch: .source.branch, path: .source.path, https_certified: .https_certified}'

echo "3) wait for URL ($URL)"
i=0
while [ "$i" -lt 40 ]; do
  code=$(curl -s -o /tmp/pages_body.html -w '%{http_code}' "$URL" || true)
  echo "   try $i -> HTTP $code"
  if [ "$code" = "200" ]; then
    echo "   LIVE: $URL"
    exit 0
  fi
  i=$((i + 1))
  sleep 15
done
echo "   still not 200; check gh api repos/$REPO/pages and the Actions tab"
exit 1
