CREATE TABLE IF NOT EXISTS public.orders (
    id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INTEGER NOT NULL,
    amount NUMERIC(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

INSERT INTO public.orders (customer_name, product_name, quantity, amount, status, updated_at)
VALUES
    ('Amit Sharma', 'Laptop', 1, 70000.00, 'CREATED', NOW()),
    ('Neha Verma', 'Headphones', 2, 6000.00, 'CREATED', NOW()),
    ('Rahul Singh', 'Phone', 1, 45000.00, 'CREATED', NOW());
