#!/usr/bin/env bash
set -euo pipefail
PLUGIN_DIR="${1:-local/myplugin}"
ERRORS=0
echo "============================================"
echo " Moodle Plugin Structure Check"
echo "============================================"
check_file() {
    if [ -f "$PLUGIN_DIR/$1" ]; then
        echo "[ OK ] $1 exists"
    else
        echo "[FAIL] $1 is MISSING"
        ERRORS=$((ERRORS + 1))
    fi
}
check_file "version.php"
check_file "lib.php"
if grep -q "\$plugin->component" "$PLUGIN_DIR/version.php" 2>/dev/null; then
    echo "[ OK ] \$plugin->component found"
else
    echo "[FAIL] \$plugin->component MISSING"
    ERRORS=$((ERRORS + 1))
fi
LANG_FILE="local/myplugin/lang/en/local_myplugin.php"
if [ -f "$LANG_FILE" ]; then
    echo "[ OK ] Language file exists"
else
    echo "[FAIL] Language file MISSING"
    ERRORS=$((ERRORS + 1))
fi
echo "============================================"
if [ "$ERRORS" -gt 0 ]; then
    echo " RESULT: $ERRORS issue(s) found. Deploy blocked."
    exit 1
else
    echo " RESULT: Plugin structure valid."
    exit 0
fi
