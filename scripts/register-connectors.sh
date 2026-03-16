#!/usr/bin/env bash
set -euo pipefail

CONNECT_URL="${CONNECT_URL:-http://localhost:18083}"

until curl -sS "${CONNECT_URL}/connectors" >/dev/null; do
  echo "Waiting for Kafka Connect at ${CONNECT_URL}..."
  sleep 5
done

echo "Registering Debezium PostgreSQL source connector..."
curl -sS -X POST "${CONNECT_URL}/connectors" \
  -H "Content-Type: application/json" \
  --data @connectors/postgres-source.json | cat

echo
echo "Registering Elasticsearch sink connector..."
curl -sS -X POST "${CONNECT_URL}/connectors" \
  -H "Content-Type: application/json" \
  --data @connectors/elasticsearch-sink.json | cat

echo
echo "Current connectors:"
curl -sS "${CONNECT_URL}/connectors" | cat
