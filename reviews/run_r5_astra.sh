#!/bin/bash
cd "$(dirname "$0")"
python3 ../../tools/dispatch.py --model gpt-6.3-astra --effort high --prompt prompt_full_r5.txt --out REVIEW_ASTRA63_R5.md --max-tokens 32000 > log_r5_astra63.txt 2>&1
echo "astra r5 rc=$?" > status_r5.txt
