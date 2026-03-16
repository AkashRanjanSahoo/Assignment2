# Real-Time CDC Pipeline (PostgreSQL -> Debezium -> Kafka Connect -> Elasticsearch -> Kibana)

This project sets up a complete end-to-end CDC pipeline that captures row-level changes from PostgreSQL and indexes them in Elasticsearch for real-time visualization in Kibana.

## Architecture

1. PostgreSQL stores transactional data in `public.orders`.
2. Debezium PostgreSQL Source Connector captures inserts/updates/deletes.
3. Kafka Connect routes transformed CDC events to topic `orders_cdc`.
4. Elasticsearch Sink Connector writes events into Elasticsearch index `orders_cdc`.
5. Kibana dashboard visualizes total orders and recent changes.

## Prerequisites

- Docker Desktop (running)
- `docker compose`
- `curl`

## Project Structure

- `docker-compose.yml`: all infrastructure services
- `sql/init.sql`: table creation + seed data
- `sql/simulate_cdc.sql`: SQL commands to generate CDC events
- `connectors/postgres-source.json`: Debezium source config
- `connectors/elasticsearch-sink.json`: Elasticsearch sink config
- `scripts/register-connectors.sh`: register source and sink connectors
- `scripts/reset-connectors.sh`: remove connectors
- `scripts/simulate-cdc.sh`: run insert/update/delete quickly

## 1) Start The Stack

```bash
docker compose up -d
```

Check containers:

```bash
docker compose ps
```

## 2) Make Scripts Executable

```bash
chmod +x scripts/*.sh
```

## 3) Register Connectors

```bash
./scripts/register-connectors.sh
```

Check connector status:

```bash
curl -s http://localhost:18083/connectors/postgres-orders-source/status | jq .
curl -s http://localhost:18083/connectors/orders-elasticsearch-sink/status | jq .
```

If a connector already exists, run:

```bash
./scripts/reset-connectors.sh
./scripts/register-connectors.sh
```

## 4) Validate Initial Data In Elasticsearch

```bash
curl -s "http://localhost:19200/orders_cdc/_search?pretty"
```

You should see seeded rows from `sql/init.sql`.

## 5) Simulate CDC Changes

Option A: run a prepared script:

```bash
./scripts/simulate-cdc.sh
```

Option B: execute SQL file manually:

```bash
docker exec -i cdc_postgres psql -U postgres -d cdc_demo < sql/simulate_cdc.sql
```

Re-check Elasticsearch:

```bash
curl -s "http://localhost:19200/orders_cdc/_search?pretty"
```

## 6) Build Kibana Dashboard

1. Open Kibana: http://localhost:15601
2. Create Data View:
- Name: `orders_cdc`
- Index pattern: `orders_cdc`
- Timestamp field: `updated_at`
3. Create visualization "Total Orders" (Metric):
- Aggregation: `Count`
- Filter (optional): `__deleted:false` to show only active rows.
4. Create visualization "Recent Changes" (Table or Lens):
- Columns: `id`, `customer_name`, `product_name`, `status`, `updated_at`, `__deleted`
- Sort by `updated_at` descending.
5. Add both visualizations to a dashboard named `CDC Orders Dashboard`.
6. Set auto-refresh to every 5 seconds.

Now any new insert/update/delete in PostgreSQL should reflect in Kibana near real-time.

## Notes

- Delete events are rewritten by Debezium SMT with `__deleted=true`.
- Sink writes with upsert behavior keyed by `orders.id`.
- If connector plugin installation fails due network restrictions, pre-bake a custom Kafka Connect image with required plugins.
- Default host ports are intentionally non-standard to avoid collisions with other local projects:
	- Kafka: `19092`
	- Kafka Connect: `18083`
	- Elasticsearch: `19200`
	- Kibana: `15601`

## Stop The Stack

```bash
docker compose down
```
