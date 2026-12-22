#!/bin/bash
PY=/tmp/gencode/pd_venv/bin/python
set -x
$PY cl_det.py 7 > cl_det_q7.log 2>&1
$PY cl_det_local.py 4 > cl_det_local_q4.log 2>&1
$PY cl_det_local.py 8 > cl_det_local_q8.log 2>&1
$PY cl_det_local.py 9 > cl_det_local_q9.log 2>&1
$PY count_table.py > count_table.log 2>&1
$PY summary.py > summary.log 2>&1
$PY checks_D.py > checks_D.log 2>&1
echo FINAL2_DONE
