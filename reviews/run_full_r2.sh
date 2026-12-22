#!/bin/bash
cd "$(dirname "$0")"
D=../../tools/dispatch.py
( python3 $D --model gpt-6.3-astra --effort high --prompt prompt_full_r2.txt --out REVIEW_ASTRA63_R2.md --max-tokens 32000 > log_r2_astra63.txt 2>&1; echo "astra r2 rc=$?" >> status_r2.txt ) &
( python3 $D --model claude-opus-5-5 --effort low --prompt prompt_full_r2.txt --out REVIEW_OPUS55_R2.md --max-tokens 32000 > log_r2_opus55.txt 2>&1; echo "opus r2 rc=$?" >> status_r2.txt ) &
( python3 $D --model claude-fable-5-2 --effort medium --prompt prompt_full_r2.txt --out REVIEW_FABLE52_R2.md --max-tokens 128000 > log_r2_fable52.txt 2>&1; echo "fable r2 rc=$?" >> status_r2.txt ) &
( python3 run_argon_full_r1.py r2 > log_r2_argon.txt 2>&1; echo "argon r2 rc=$?" >> status_r2.txt ) &
wait
