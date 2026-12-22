#!/bin/bash
PY=/tmp/gencode/pd_venv/bin/python
set -x
$PY cl_groups.py 9 41,13 10.3 > cl_groups_q9.log 2>&1
$PY cl_groups.py 7 19,5 10.5 > cl_groups_q7.log 2>&1
$PY snf_check.py 2 3 5 7 > snf_check.log 2>&1
echo CHAIN_A_DONE
