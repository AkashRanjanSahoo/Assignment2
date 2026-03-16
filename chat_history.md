# Chat History - Assignment2 CDC Pipeline

Date range: 16 Mar 2026 to 17 Mar 2026
Project: Real-time CDC pipeline using PostgreSQL, Debezium/Kafka Connect, Elasticsearch, and Kibana

## 1. Initial Requirement
- User requested senior-level business discovery questions for a real-time CDC solution.
- Assistant provided structured business and technical questionnaire covering goals, scope, SLAs, governance, operations, and delivery.

## 2. Implementation Request
User provided problem statement:
- Source DB setup (MySQL/PostgreSQL) with orders table and sample data.
- Kafka Connect source connector (Debezium) and sink connector (Elasticsearch).
- Near real-time flow.
- Kibana dashboard for total orders and recent changes.

Assistant actions:
- Created end-to-end project files in Assignment2:
  - docker-compose.yml
  - sql/init.sql
  - sql/simulate_cdc.sql
  - connectors/postgres-source.json
  - connectors/elasticsearch-sink.json
  - scripts/register-connectors.sh
  - scripts/reset-connectors.sh
  - scripts/simulate-cdc.sh
  - README.md

## 3. Technology Compliance Check
User asked to verify stack alignment with required technologies:
- PostgreSQL/MySQL
- Kafka + Kafka Connect
- Elasticsearch
- Kibana
- Python optional

Result:
- Confirmed compliance with all mandatory technologies.
- Python noted as optional and not required for acceptance.

## 4. Runtime Bring-up and Debugging
User asked to start the pipeline.

Observed issues and fixes:
- Host port conflicts on 5432 and 5433 due existing local projects.
  - Removed PostgreSQL host port mapping (container-only access for internal pipeline).
- Elasticsearch instability (exit 137) under local resource pressure.
  - Reduced ES memory and disabled ML.
- Kafka Connect plugin install mismatch and restart issues.
  - Updated connector/plugin setup.
  - Moved Connect image to a compatible version.
  - Made plugin installation idempotent to avoid restart loops.
- Cross-project collisions risk from static container names.
  - Removed fixed container_name usage and used compose-managed names.
- Moved host-exposed ports to safer defaults:
  - Kafka: 19092
  - Kafka Connect: 18083
  - Elasticsearch: 19200
  - Kibana: 15601

## 5. Validation Performed
- docker compose config validation passed.
- Services confirmed running via docker compose ps.
- Connector registration succeeded.
- Connector statuses verified RUNNING for source and sink.
- Elasticsearch cluster health verified green.
- Initial sink document count verified.

## 6. End-to-End Dataflow Demonstration
Before change:
- Source orders table showed initial rows.
- Sink index orders_cdc had corresponding records.

Change simulation:
- Executed insert/update/delete operations.
- Verified source changes in PostgreSQL.
- Verified sink updates in Elasticsearch.
- Confirmed delete handling through __deleted=true marker.

Important note recorded:
- Elasticsearch count may exceed active source rows because delete records are retained as rewrite events.

## 7. Kibana Guidance Provided
Assistant provided step-by-step instructions to:
- Create data view for orders_cdc.
- Build dashboard widgets:
  - Total Active Orders metric
  - Recent Changes table
  - Optional status distribution chart
- Use KQL filters for active/deleted records.
- Enable auto-refresh.

## 8. Additional User Requests Handled
- Commands provided to inspect PostgreSQL data.
- Commands provided to inspect Elasticsearch data.
- Optional Kafdrop method shared (then skipped by user).
- Video demo script prepared for full pipeline presentation.
- simulate_cdc.sql updated multiple times with additional insert entries.

## 9. Final State at Last Update
- Pipeline is operational with conflict-safe host ports.
- CDC source and sink connectors are running.
- Source and sink dataflow validation completed.
- simulate_cdc.sql contains expanded test data events.

## 10. Key Commands Used Frequently
- Start stack:
  - docker compose up -d
- Register connectors:
  - ./scripts/register-connectors.sh
- Check connector status:
  - curl -s "http://localhost:18083/connectors/postgres-orders-source/status"
  - curl -s "http://localhost:18083/connectors/orders-elasticsearch-sink/status"
- Check source data:
  - docker compose exec -T postgres psql -U postgres -d cdc_demo -c "SELECT * FROM public.orders ORDER BY id;"
- Check sink data:
  - curl -s "http://localhost:19200/orders_cdc/_search?pretty&size=100"

---
This file summarizes the full working session and major decisions/fixes applied through the conversation.
