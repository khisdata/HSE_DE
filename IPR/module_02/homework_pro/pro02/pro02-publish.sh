#!/usr/bin/env bash
# publish.sh — упаковка и публикация артефакта с проверкой результата
# Использование: ./publish.sh <версия>
set -euo pipefail

VERSION="${1:?Использование: ./publish.sh <версия>}"
PASSWORD="${ART_PASSWORD:?Задайте переменную ART_PASSWORD}"
REPO="myapp-local"
ART_URL="http://localhost:8081/artifactory"
ART_NAME="myapp-$VERSION.tar.gz"
DEST_PATH="myapp/$VERSION/$ART_NAME"

if [[ "$(cat myapp/VERSION 2>/dev/null)" != "$VERSION" ]]; then
  echo "Ошибка: запрошена версия $VERSION, а в myapp/VERSION — $(cat myapp/VERSION 2>/dev/null)" >&2
  exit 1
fi

tar -czf "$ART_NAME" -C myapp .

CODE=$(curl -s -u "admin:$PASSWORD" -o /dev/null -w "%{http_code}" \
  -T "$ART_NAME" \
  "$ART_URL/$REPO/$DEST_PATH")

if [[ "$CODE" != "201" ]]; then
  echo "Ошибка публикации: HTTP $CODE" >&2
  exit 1
fi

curl -s -u "admin:$PASSWORD" -o "$ART_NAME.downloaded" \
  "$ART_URL/$REPO/$DEST_PATH"

UP_SUM=$(shasum -a 256 "$ART_NAME" | cut -d' ' -f1)
DOWN_SUM=$(shasum -a 256 "$ART_NAME.downloaded" | cut -d' ' -f1)

echo "Опубликовано $VERSION: HTTP $CODE"
echo "SHA-256 upload=$UP_SUM download=$DOWN_SUM"
echo ""
echo "EXIT_CODE=0"
