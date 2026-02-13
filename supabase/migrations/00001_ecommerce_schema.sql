-- E-Commerce Schema Migration
-- Creates tables: customers, categories, products, orders, order_items, reviews

-- ============================================================================
-- Helper: updated_at trigger function
-- ============================================================================
create or replace function public.handle_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ============================================================================
-- Order status enum
-- ============================================================================
create type public.order_status as enum (
  'pending',
  'processing',
  'shipped',
  'delivered',
  'cancelled'
);

-- ============================================================================
-- Customers (extends auth.users)
-- ============================================================================
create table public.customers (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  email text not null,
  phone text,
  address_line1 text,
  address_line2 text,
  city text,
  state text,
  postal_code text,
  country text default 'US',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger customers_updated_at
  before update on public.customers
  for each row execute function public.handle_updated_at();

-- ============================================================================
-- Categories (self-referencing for hierarchy)
-- ============================================================================
create table public.categories (
  id bigint generated always as identity primary key,
  name text not null unique,
  description text,
  parent_id bigint references public.categories(id) on delete set null,
  created_at timestamptz not null default now()
);

create index idx_categories_parent_id on public.categories(parent_id);

-- ============================================================================
-- Products
-- ============================================================================
create table public.products (
  id bigint generated always as identity primary key,
  name text not null,
  description text,
  price numeric(10,2) not null check (price >= 0),
  stock_quantity integer not null default 0 check (stock_quantity >= 0),
  category_id bigint references public.categories(id) on delete set null,
  image_url text,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index idx_products_category_id on public.products(category_id);
create index idx_products_is_active on public.products(is_active);

create trigger products_updated_at
  before update on public.products
  for each row execute function public.handle_updated_at();

-- ============================================================================
-- Orders
-- ============================================================================
create table public.orders (
  id bigint generated always as identity primary key,
  customer_id uuid not null references public.customers(id) on delete cascade,
  status public.order_status not null default 'pending',
  total numeric(10,2) not null default 0 check (total >= 0),
  shipping_address text,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index idx_orders_customer_id on public.orders(customer_id);
create index idx_orders_status on public.orders(status);

create trigger orders_updated_at
  before update on public.orders
  for each row execute function public.handle_updated_at();

-- ============================================================================
-- Order Items
-- ============================================================================
create table public.order_items (
  id bigint generated always as identity primary key,
  order_id bigint not null references public.orders(id) on delete cascade,
  product_id bigint not null references public.products(id) on delete restrict,
  quantity integer not null check (quantity > 0),
  unit_price numeric(10,2) not null check (unit_price >= 0),
  created_at timestamptz not null default now()
);

create index idx_order_items_order_id on public.order_items(order_id);
create index idx_order_items_product_id on public.order_items(product_id);

-- ============================================================================
-- Reviews
-- ============================================================================
create table public.reviews (
  id bigint generated always as identity primary key,
  customer_id uuid not null references public.customers(id) on delete cascade,
  product_id bigint not null references public.products(id) on delete cascade,
  rating integer not null check (rating >= 1 and rating <= 5),
  comment text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(customer_id, product_id)
);

create index idx_reviews_customer_id on public.reviews(customer_id);
create index idx_reviews_product_id on public.reviews(product_id);

create trigger reviews_updated_at
  before update on public.reviews
  for each row execute function public.handle_updated_at();

-- ============================================================================
-- Row Level Security
-- ============================================================================

-- Customers: users can only read/update their own profile
alter table public.customers enable row level security;

create policy "Customers can view their own profile"
  on public.customers for select
  using (auth.uid() = id);

create policy "Customers can update their own profile"
  on public.customers for update
  using (auth.uid() = id);

-- Categories: publicly readable
alter table public.categories enable row level security;

create policy "Categories are publicly readable"
  on public.categories for select
  using (true);

-- Products: publicly readable
alter table public.products enable row level security;

create policy "Active products are publicly readable"
  on public.products for select
  using (is_active = true);

-- Orders: customers can only see their own orders
alter table public.orders enable row level security;

create policy "Customers can view their own orders"
  on public.orders for select
  using (auth.uid() = customer_id);

create policy "Customers can create their own orders"
  on public.orders for insert
  with check (auth.uid() = customer_id);

-- Order Items: customers can see items for their own orders
alter table public.order_items enable row level security;

create policy "Customers can view their own order items"
  on public.order_items for select
  using (
    exists (
      select 1 from public.orders
      where orders.id = order_items.order_id
        and orders.customer_id = auth.uid()
    )
  );

create policy "Customers can create items for their own orders"
  on public.order_items for insert
  with check (
    exists (
      select 1 from public.orders
      where orders.id = order_items.order_id
        and orders.customer_id = auth.uid()
    )
  );

-- Reviews: publicly readable, customers can manage their own
alter table public.reviews enable row level security;

create policy "Reviews are publicly readable"
  on public.reviews for select
  using (true);

create policy "Customers can create their own reviews"
  on public.reviews for insert
  with check (auth.uid() = customer_id);

create policy "Customers can update their own reviews"
  on public.reviews for update
  using (auth.uid() = customer_id);

create policy "Customers can delete their own reviews"
  on public.reviews for delete
  using (auth.uid() = customer_id);
