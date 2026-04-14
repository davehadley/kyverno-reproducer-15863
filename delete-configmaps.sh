#!/usr/bin/env bash
set -euo pipefail

N=10000

for i in $(seq -w 1 "$N"); do
  echo kubectl delete -n test-ns-${i} configmap example-configmap || true
done