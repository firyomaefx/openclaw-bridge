#!/bin/bash
PASS=0
FAIL=0
check() { if command -v "$1" &>/dev/null; then echo "  PASS - $1"; ((PASS++)); else echo "  FAIL - $1"; ((FAIL++)); fi }
echo "OpenClaw Bridge Verification"
echo "============================"
check openclaw
check opencode
check gh
check node
check nginx
check chromium-browser
check git
check curl
echo "============================"
echo "Results: $PASS passed | $FAIL failed"
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
