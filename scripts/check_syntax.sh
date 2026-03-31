#!/usr/bin/env bash
set -euo pipefail
PLUGIN_DIR="${1:-local/myplugin}"
ERRORS=0
echo "============================================"
echo " PHP Syntax Check — $PLUGIN_DIR"
echo "============================================"
while IFS= read -r -d '' file; do
    if ! php -l "$file" > /dev/null 2>&1; then
        echo "[FAIL] $file"
        php -l "$file"
        ERRORS=$((ERRORS + 1))
    else
        echo "[ OK ] $file"
    fi
done < <(find "$PLUGIN_DIR" -name "*.php" -print0)
echo "============================================"
if [ "$ERRORS" -gt 0 ]; then
    echo " RESULT: $ERRORS file(s) have syntax errors. Deploy blocked."
    exit 1
else
    echo " RESULT: All PHP files passed."
    exit 0
fi
