#!/bin/sh
set -e
cd "$(dirname "$0")"
[ -x .venv/bin/python ] || uv venv
# finished chapters
./tests/test_compiler ./main.py --chapter 2
# chapter in progress, up to the last stage that works
./tests/test_compiler ./main.py --chapter 3 --latest-only --stage tacky
