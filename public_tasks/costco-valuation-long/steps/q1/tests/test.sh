#!/usr/bin/env bash
# Grade question 1: assemble the package, run or load the judge, score. Results go to /logs/verifier/.
set -uo pipefail
mkdir -p /logs/verifier
exec python3 /tests/grading_runtime/verifier_main.py --question 1
