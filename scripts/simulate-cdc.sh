#!/usr/bin/env bash
set -euo pipefail

PG_CONTAINER="${PG_CONTAINER:-cdc_postgres}"

docker exec -i "${PG_CONTAINER}" psql -U postgres -d cdc_demo <<'SQL'
INSERT INTO public.orders (customer_name, product_name, quantity, amount, status, updated_at)
VALUES ('Kiran Rao', 'Keyboard', 1, 2500.00, 'CREATED', NOW());

UPDATE public.orders
SET status = 'DELIVERED', updated_at = NOW()
WHERE id = 1;

DELETE FROM public.orders
WHERE id = 3;
SQL

echo "CDC simulation complete: insert + update + delete executed."
