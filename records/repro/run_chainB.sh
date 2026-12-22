#!/bin/bash
PY=/tmp/gencode/pd_venv/bin/python
set -x
$PY cl_groups.py 5 2 10.3 > cl_groups_q5_inv.log 2>&1
$PY cl_groups.py 5 5,3 > cl_groups_q5_b.log 2>&1
$PY cl_groups.py 5 31,13 > cl_groups_q5_c.log 2>&1
$PY cl_groups.py 4 17,7,5 > cl_groups_q4_a.log 2>&1
$PY cl_groups.py 4 3,2 > cl_groups_q4_b.log 2>&1
$PY cl_frob4.py > cl_frob4.log 2>&1
$PY q3_all.py > q3_all.log 2>&1
$PY cl_groups.py 8 73,13 10.3 > cl_groups_q8.log 2>&1
$PY cl_cheap.py 11 61 > cl_cheap_q11_r61.log 2>&1
$PY q9_order41.py > q9_order41.log 2>&1
for q in 3 4 5 7 8 9 11 13 16 17 19; do $PY cl_singer.py $q > cl_singer_q$q.log 2>&1; $PY singer_cpsat.py $q all > singer_cpsat_q$q.log 2>&1; done
for q in 5 8 9 11 13 17; do $PY singer_torus.py $q >> singer_torus.log 2>&1; done
$PY ba26d_check.py > ba26d_check.log 2>&1
$PY poly_check.py > poly_check.log 2>&1
$PY bd_check.py > bd_check.log 2>&1
$PY count_table.py > count_table.log 2>&1
echo CHAIN_B_DONE
