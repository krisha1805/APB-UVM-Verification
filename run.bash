#!/bin/bash
cd "$(dirname "$0")" || exit 1

echo "========== COMPILING APB UVM REGRESSION =========="

vcs \
    -full64 \
    -sverilog \
    -ntb_opts uvm-1.2 \
    -timescale=1ns/1ps \
    +vcs+flush+all \
    +warn=all \
    -cm line+branch+cond+assert \
   design.sv \
	testbench.sv \
    apb_assertions.sv \
    -o simv

if [ ! -f ./simv ]; then
    echo "ERROR: simv was not created. VCS compile/link failed."
    exit 1
fi

echo "========== RUNNING APB REGRESSION =========="

./simv \
    +vcs+lic+wait \
    +UVM_TESTNAME=apb_regression_test \
    -cm line+branch+cond+assert \
    -cm_dir simv.vdb

echo "========== COVERAGE DATABASE CHECK =========="

find . -type d -name "*.vdb" -print

echo "========== GENERATING COVERAGE REPORT =========="

urg \
    -dir simv.vdb \
    -format both \
    -report urgReport

echo "========== COVERAGE SUMMARY =========="

find urgReport -name "*.txt" -exec cat {} \;

echo "========== REGRESSION COMPLETE =========="