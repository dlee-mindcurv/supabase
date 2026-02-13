# Supabase E-Commerce Learning Project

Local Supabase environment with e-commerce mock data for learning and experimentation.

## Local Dev Commands

```bash
supabase start                   # Start all services (excludes analytics/edge-runtime)
supabase stop                    # Stop all services (data persists in Docker volumes)
supabase stop --no-backup        # Stop and discard all data
supabase db reset                # Re-run migrations + seed data from scratch
supabase status                  # Show running services and connection info
```

**Note:** Analytics (logflare/vector) and edge-runtime are disabled in config.toml due to Docker socket incompatibility with Rancher Desktop. If you switch to Docker Desktop, you can re-enable them.

## Connection Info

| Service | URL |
|---------|-----|
| Studio Dashboard | http://127.0.0.1:54323 |
| API (PostgREST) | http://127.0.0.1:54321 |
| REST API | http://127.0.0.1:54321/rest/v1 |
| GraphQL | http://127.0.0.1:54321/graphql/v1 |
| MCP | http://127.0.0.1:54321/mcp |
| Auth (GoTrue) | http://127.0.0.1:54321/auth/v1 |
| Mailpit | http://127.0.0.1:54324 |
| Database | postgresql://postgres:postgres@127.0.0.1:54322/postgres |

## Database Schema

Tables in `public` schema:

- **customers** — extends `auth.users` (id, full_name, email, phone, address fields)
- **categories** — product categories with self-referencing parent_id for hierarchy
- **products** — name, description, price, stock_quantity, category_id, image_url, is_active
- **orders** — customer_id, status (pending/processing/shipped/delivered/cancelled), total
- **order_items** — order_id, product_id, quantity, unit_price
- **reviews** — customer_id, product_id, rating (1-5), comment

All tables have RLS enabled. Customers can only access their own data (orders, reviews, profile). Categories and active products are publicly readable.

## Seed Data

- 5 categories, 15 products, 5 test customers, 10 orders, 26 order items, 10 reviews
- Test user passwords are all `password123`
- Test emails: alice@example.com, bob@example.com, carol@example.com, dave@example.com, eve@example.com

## Migrations

Create new migrations in `supabase/migrations/` with sequential naming:

```bash
# Create a timestamped migration file:
supabase migration new my_migration_name
# Then edit the generated file in supabase/migrations/
```

After editing, apply with `supabase db reset` (re-runs all migrations + seed).

## MCP Servers

Two MCP servers are configured in `.mcp.json`:

- **supabase-local** — connects to the local PostgREST MCP endpoint (no auth required)
- **supabase** — connects to Supabase cloud MCP (requires Supabase account login via OAuth)

## Direct Database Access

```bash
# Run SQL via Docker:
docker exec supabase_db_supabase psql -U postgres -c "SELECT * FROM products LIMIT 5;"

# Or connect with any Postgres client:
# Host: 127.0.0.1, Port: 54322, User: postgres, Password: postgres, DB: postgres
```
