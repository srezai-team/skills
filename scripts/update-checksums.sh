#!/usr/bin/env bash
# Пересчитывает SHA256SUMS после правки навыков.
# Запуск из корня репозитория: ./scripts/update-checksums.sh
set -euo pipefail
cd "$(dirname "$0")/.."
find skills -type f -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS
echo "SHA256SUMS: $(wc -l < SHA256SUMS | tr -d ' ') файлов"
if command -v sha256sum >/dev/null; then sha256sum -c SHA256SUMS --quiet && echo "проверка: OK"; fi
