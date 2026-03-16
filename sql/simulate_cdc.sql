-- Insert event
INSERT INTO public.orders (customer_name, product_name, quantity, amount, status, updated_at)
VALUES ('Priya Nair', 'Smart Watch', 1, 9999.00, 'CREATED', NOW());

-- Insert event 2
INSERT INTO public.orders (customer_name, product_name, quantity, amount, status, updated_at)
VALUES ('Arjun Mehta', 'Bluetooth Speaker', 1, 3499.00, 'CREATED', NOW());

-- Insert event 3
INSERT INTO public.orders (customer_name, product_name, quantity, amount, status, updated_at)
VALUES ('Sneha Iyer', 'Tablet', 1, 28999.00, 'CREATED', NOW());

-- Insert event 4
INSERT INTO public.orders (customer_name, product_name, quantity, amount, status, updated_at)
VALUES ('Vikram Patel', 'Gaming Mouse', 2, 3998.00, 'CREATED', NOW());

-- Insert event 5
INSERT INTO public.orders (customer_name, product_name, quantity, amount, status, updated_at)
VALUES ('Riya Das', 'External SSD', 1, 7499.00, 'CREATED', NOW());

-- Update event
UPDATE public.orders
SET status = 'SHIPPED', updated_at = NOW()
WHERE id = 1;

-- Delete event
DELETE FROM public.orders
WHERE id = 2;
