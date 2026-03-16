#!/usr/bin/env bash
set -euo pipefail

CONNECT_URL="${CONNECT_URL:-http://localhost:18083}"

for connector in orders-elasticsearch-sink postgres-orders-source; do
  echo "Deleting connector: ${connector}"
  curl -sS -X DELETE "${CONNECT_URL}/connectors/${connector}" || true
  echo
  sleep 1
done
