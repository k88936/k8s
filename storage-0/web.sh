#!/usr/bin/env bash
set -euo pipefail

echo "http://localhost:9001/rustfs/console/"
kubectl -n storage-0 port-forward --address 0.0.0.0 svc/tenant-0-console 9001:9001
