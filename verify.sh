#!/bin/bash
set -e
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS | tail -2
python3 namecheck.py
python3 scripts/check_paper_format.py PAPER.md --final --lean-tree lean --pdf paper.pdf | tail -3
echo VERIFY-OK
