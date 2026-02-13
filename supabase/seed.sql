-- ==========================================================================
-- Seed Data for E-Commerce Schema
-- ==========================================================================

-- --------------------------------------------------------------------------
-- 1. Test users in auth.users (5 customers)
-- --------------------------------------------------------------------------
-- Using fixed UUIDs so we can reference them in public.customers and orders.

insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password,
  email_confirmed_at, created_at, updated_at, confirmation_token, raw_app_meta_data, raw_user_meta_data
) values
  ('00000000-0000-0000-0000-000000000000', 'a1b2c3d4-e5f6-7890-abcd-ef1234567801', 'authenticated', 'authenticated',
   'alice@example.com', crypt('password123', gen_salt('bf')),
   now(), now(), now(), '', '{"provider":"email","providers":["email"]}', '{"full_name":"Alice Johnson"}'),
  ('00000000-0000-0000-0000-000000000000', 'a1b2c3d4-e5f6-7890-abcd-ef1234567802', 'authenticated', 'authenticated',
   'bob@example.com', crypt('password123', gen_salt('bf')),
   now(), now(), now(), '', '{"provider":"email","providers":["email"]}', '{"full_name":"Bob Smith"}'),
  ('00000000-0000-0000-0000-000000000000', 'a1b2c3d4-e5f6-7890-abcd-ef1234567803', 'authenticated', 'authenticated',
   'carol@example.com', crypt('password123', gen_salt('bf')),
   now(), now(), now(), '', '{"provider":"email","providers":["email"]}', '{"full_name":"Carol Williams"}'),
  ('00000000-0000-0000-0000-000000000000', 'a1b2c3d4-e5f6-7890-abcd-ef1234567804', 'authenticated', 'authenticated',
   'dave@example.com', crypt('password123', gen_salt('bf')),
   now(), now(), now(), '', '{"provider":"email","providers":["email"]}', '{"full_name":"Dave Brown"}'),
  ('00000000-0000-0000-0000-000000000000', 'a1b2c3d4-e5f6-7890-abcd-ef1234567805', 'authenticated', 'authenticated',
   'eve@example.com', crypt('password123', gen_salt('bf')),
   now(), now(), now(), '', '{"provider":"email","providers":["email"]}', '{"full_name":"Eve Davis"}');

-- --------------------------------------------------------------------------
-- 2. Customers (linked to auth.users above)
-- --------------------------------------------------------------------------
insert into public.customers (id, full_name, email, phone, address_line1, city, state, postal_code, country) values
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567801', 'Alice Johnson', 'alice@example.com', '555-0101', '123 Maple St', 'Portland', 'OR', '97201', 'US'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567802', 'Bob Smith', 'bob@example.com', '555-0102', '456 Oak Ave', 'Seattle', 'WA', '98101', 'US'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567803', 'Carol Williams', 'carol@example.com', '555-0103', '789 Pine Rd', 'San Francisco', 'CA', '94102', 'US'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567804', 'Dave Brown', 'dave@example.com', '555-0104', '321 Elm Blvd', 'Austin', 'TX', '73301', 'US'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567805', 'Eve Davis', 'eve@example.com', '555-0105', '654 Birch Ln', 'Denver', 'CO', '80201', 'US');

-- --------------------------------------------------------------------------
-- 3. Categories (5 top-level)
-- --------------------------------------------------------------------------
insert into public.categories (name, description) values
  ('Electronics', 'Gadgets, devices, and electronic accessories'),
  ('Clothing', 'Apparel and fashion accessories'),
  ('Books', 'Physical and digital books across all genres'),
  ('Home & Kitchen', 'Furniture, appliances, and home decor'),
  ('Sports', 'Sporting goods and outdoor equipment');

-- --------------------------------------------------------------------------
-- 4. Products (15 across categories)
-- --------------------------------------------------------------------------
insert into public.products (name, description, price, stock_quantity, category_id, image_url) values
  -- Electronics (category 1)
  ('Wireless Bluetooth Headphones', 'Over-ear noise-cancelling headphones with 30hr battery life', 79.99, 150, 1, 'https://placehold.co/400x400?text=Headphones'),
  ('USB-C Fast Charger', 'GaN 65W charger with 3 ports', 34.99, 300, 1, 'https://placehold.co/400x400?text=Charger'),
  ('Mechanical Keyboard', 'RGB backlit mechanical keyboard with Cherry MX switches', 129.99, 75, 1, 'https://placehold.co/400x400?text=Keyboard'),

  -- Clothing (category 2)
  ('Classic Fit Cotton T-Shirt', '100% organic cotton crew neck t-shirt', 24.99, 500, 2, 'https://placehold.co/400x400?text=T-Shirt'),
  ('Slim Fit Denim Jeans', 'Stretch denim jeans with tapered leg', 59.99, 200, 2, 'https://placehold.co/400x400?text=Jeans'),
  ('Wool Blend Beanie', 'Warm knitted beanie for cold weather', 18.99, 350, 2, 'https://placehold.co/400x400?text=Beanie'),

  -- Books (category 3)
  ('The Pragmatic Programmer', 'Classic software engineering book by Hunt & Thomas', 42.99, 100, 3, 'https://placehold.co/400x400?text=PragProg'),
  ('Designing Data-Intensive Applications', 'Comprehensive guide to distributed systems by Martin Kleppmann', 47.99, 80, 3, 'https://placehold.co/400x400?text=DDIA'),
  ('Clean Code', 'A handbook of agile software craftsmanship by Robert C. Martin', 37.99, 120, 3, 'https://placehold.co/400x400?text=CleanCode'),

  -- Home & Kitchen (category 4)
  ('Stainless Steel Water Bottle', 'Double-wall insulated 32oz bottle', 27.99, 400, 4, 'https://placehold.co/400x400?text=Bottle'),
  ('Cast Iron Skillet 12-inch', 'Pre-seasoned cast iron pan for stovetop and oven', 44.99, 90, 4, 'https://placehold.co/400x400?text=Skillet'),
  ('LED Desk Lamp', 'Adjustable brightness desk lamp with USB charging port', 39.99, 160, 4, 'https://placehold.co/400x400?text=Lamp'),

  -- Sports (category 5)
  ('Yoga Mat 6mm', 'Non-slip exercise mat with carrying strap', 29.99, 250, 5, 'https://placehold.co/400x400?text=YogaMat'),
  ('Resistance Bands Set', 'Set of 5 bands with varying resistance levels', 19.99, 300, 5, 'https://placehold.co/400x400?text=Bands'),
  ('Running Shoes', 'Lightweight mesh running shoes with cushioned sole', 89.99, 130, 5, 'https://placehold.co/400x400?text=Shoes');

-- --------------------------------------------------------------------------
-- 5. Orders (10 orders across customers)
-- --------------------------------------------------------------------------
insert into public.orders (customer_id, status, total, shipping_address, notes) values
  -- Alice: 3 orders
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567801', 'delivered', 114.98, '123 Maple St, Portland, OR 97201', null),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567801', 'shipped', 42.99, '123 Maple St, Portland, OR 97201', 'Leave at door'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567801', 'pending', 89.99, '123 Maple St, Portland, OR 97201', null),

  -- Bob: 2 orders
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567802', 'delivered', 164.98, '456 Oak Ave, Seattle, WA 98101', null),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567802', 'processing', 47.99, '456 Oak Ave, Seattle, WA 98101', 'Gift wrap please'),

  -- Carol: 2 orders
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567803', 'shipped', 84.98, '789 Pine Rd, San Francisco, CA 94102', null),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567803', 'cancelled', 129.99, '789 Pine Rd, San Francisco, CA 94102', 'Changed my mind'),

  -- Dave: 2 orders
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567804', 'delivered', 74.97, '321 Elm Blvd, Austin, TX 73301', null),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567804', 'pending', 59.99, '321 Elm Blvd, Austin, TX 73301', null),

  -- Eve: 1 order
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567805', 'processing', 119.98, '654 Birch Ln, Denver, CO 80201', 'Rush delivery');

-- --------------------------------------------------------------------------
-- 6. Order Items (25 items across the 10 orders)
-- --------------------------------------------------------------------------
insert into public.order_items (order_id, product_id, quantity, unit_price) values
  -- Order 1 (Alice, delivered, total 114.98)
  (1, 1, 1, 79.99),   -- Headphones
  (1, 2, 1, 34.99),   -- USB-C Charger

  -- Order 2 (Alice, shipped, total 42.99)
  (2, 7, 1, 42.99),   -- Pragmatic Programmer

  -- Order 3 (Alice, pending, total 89.99)
  (3, 15, 1, 89.99),  -- Running Shoes

  -- Order 4 (Bob, delivered, total 164.98)
  (4, 3, 1, 129.99),  -- Mechanical Keyboard
  (4, 2, 1, 34.99),   -- USB-C Charger

  -- Order 5 (Bob, processing, total 47.99)
  (5, 8, 1, 47.99),   -- DDIA book

  -- Order 6 (Carol, shipped, total 84.98)
  (6, 4, 2, 24.99),   -- 2x T-Shirts
  (6, 6, 1, 18.99),   -- Beanie
  (6, 14, 1, 19.99),  -- Resistance Bands -- note: adjusted to fit

  -- Order 7 (Carol, cancelled, total 129.99)
  (7, 3, 1, 129.99),  -- Mechanical Keyboard

  -- Order 8 (Dave, delivered, total 74.97)
  (8, 4, 1, 24.99),   -- T-Shirt
  (8, 13, 1, 29.99),  -- Yoga Mat
  (8, 14, 1, 19.99),  -- Resistance Bands

  -- Order 9 (Dave, pending, total 59.99)
  (9, 5, 1, 59.99),   -- Denim Jeans

  -- Order 10 (Eve, processing, total 119.98)
  (10, 1, 1, 79.99),  -- Headphones
  (10, 12, 1, 39.99); -- LED Desk Lamp

-- A few more items to reach ~25
insert into public.order_items (order_id, product_id, quantity, unit_price) values
  (1, 6, 1, 18.99),   -- Alice order 1: also got a Beanie
  (4, 10, 2, 27.99),  -- Bob order 4: 2x Water Bottles
  (6, 9, 1, 37.99),   -- Carol order 6: Clean Code
  (8, 11, 1, 44.99),  -- Dave order 8: Cast Iron Skillet
  (10, 6, 2, 18.99),  -- Eve order 10: 2x Beanies
  (10, 14, 1, 19.99), -- Eve order 10: Resistance Bands
  (2, 9, 1, 37.99),   -- Alice order 2: Clean Code
  (5, 10, 1, 27.99),  -- Bob order 5: Water Bottle
  (9, 6, 1, 18.99);   -- Dave order 9: Beanie

-- --------------------------------------------------------------------------
-- 7. Reviews (10 reviews with varied ratings)
-- --------------------------------------------------------------------------
insert into public.reviews (customer_id, product_id, rating, comment) values
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567801', 1, 5, 'Amazing sound quality and the noise cancellation is top-notch. Battery easily lasts 2 days.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567801', 2, 4, 'Charges my laptop and phone simultaneously. Compact design is great for travel.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567802', 3, 5, 'Best keyboard I have ever used. The Cherry MX switches feel incredible.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567802', 8, 5, 'Essential reading for anyone working with distributed systems. Dense but rewarding.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567803', 4, 3, 'Decent quality for the price but runs a bit small. Order one size up.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567803', 6, 4, 'Warm and comfortable. Good for Pacific Northwest winters.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567804', 13, 5, 'Great grip and thick enough for hardwood floors. The carrying strap is a nice bonus.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567804', 14, 4, 'Good range of resistance levels. The lightest band is perfect for warm-ups.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567805', 1, 4, 'Very comfortable for long listening sessions. Wish the ear cups were a touch bigger.'),
  ('a1b2c3d4-e5f6-7890-abcd-ef1234567805', 12, 2, 'The lamp flickers occasionally on the lowest brightness setting. Otherwise fine.');
