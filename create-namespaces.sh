#!/usr/bin/env bash
set -euo pipefail

N=10000

for i in $(seq -w 1 "$N"); do
  kubectl create namespace test-ns-${i} || true
done