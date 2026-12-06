-- Catalog: categories, products, product options, branches, offers.
-- Public (anon + authenticated) read-only. Writes happen only through the
-- service role (dashboard / admin tooling), so no write policies exist.

create extension if not exists pg_trgm with schema extensions;

-- ---------------------------------------------------------------------------
-- categories
-- ---------------------------------------------------------------------------
create table public.categories (
  id          uuid primary key default gen_random_uuid(),
  slug        text not null unique,
  name_ar     text not null,
  name_en     text not null,
  image_url   text,
  sort_order  integer not null default 0
);

comment on column public.categories.image_url is
  'Path relative to the app''s image base URL (e.g. categories/gateaux.jpg).';

-- ---------------------------------------------------------------------------
-- products
-- ---------------------------------------------------------------------------
create table public.products (
  id              uuid primary key default gen_random_uuid(),
  category_id     uuid not null references public.categories (id) on delete restrict,
  slug            text not null unique,
  name_ar         text not null,
  name_en         text not null,
  description_ar  text,
  description_en  text,
  price           numeric(10, 2) not null check (price >= 0),
  image_url       text,
  is_available    boolean not null default true,
  tags            text[] not null default '{}',
  created_at      timestamptz not null default now()
);

comment on column public.products.price is 'Base price in EGP for the default size/unit.';
comment on column public.products.tags is
  'Free tags used for search and the AI assistant (e.g. featured, chocolate, ramadan).';

create index products_category_id_idx on public.products (category_id);
create index products_tags_idx on public.products using gin (tags);
create index products_name_ar_trgm_idx on public.products using gin (name_ar extensions.gin_trgm_ops);
create index products_name_en_trgm_idx on public.products using gin (name_en extensions.gin_trgm_ops);

-- ---------------------------------------------------------------------------
-- product_options (sizes / weights)
-- ---------------------------------------------------------------------------
create table public.product_options (
  id           uuid primary key default gen_random_uuid(),
  product_id   uuid not null references public.products (id) on delete cascade,
  name_ar      text not null,
  name_en      text not null,
  price_delta  numeric(10, 2) not null default 0,
  sort_order   integer not null default 0
);

comment on column public.product_options.price_delta is
  'Added to products.price. Final unit price must stay >= 0.';

create index product_options_product_id_idx on public.product_options (product_id);

-- ---------------------------------------------------------------------------
-- branches
-- ---------------------------------------------------------------------------
create table public.branches (
  id             uuid primary key default gen_random_uuid(),
  name_ar        text not null,
  name_en        text not null,
  city_ar        text not null,
  city_en        text not null,
  address        text not null,
  lat            double precision not null check (lat between -90 and 90),
  lng            double precision not null check (lng between -180 and 180),
  phone          text,
  opening_hours  text
);

-- ---------------------------------------------------------------------------
-- offers
-- ---------------------------------------------------------------------------
create table public.offers (
  id           uuid primary key default gen_random_uuid(),
  title_ar     text not null,
  title_en     text not null,
  subtitle_ar  text,
  subtitle_en  text,
  image_url    text,
  occasion     text check (occasion in ('ramadan', 'eid', 'birthday', 'valentine', 'general')),
  product_ids  uuid[] not null default '{}',
  starts_at    timestamptz not null,
  ends_at      timestamptz not null,
  check (ends_at > starts_at)
);

create index offers_active_window_idx on public.offers (starts_at, ends_at);

-- ---------------------------------------------------------------------------
-- RLS: public read on the whole catalog
-- ---------------------------------------------------------------------------
alter table public.categories      enable row level security;
alter table public.products        enable row level security;
alter table public.product_options enable row level security;
alter table public.branches        enable row level security;
alter table public.offers          enable row level security;

create policy "Catalog: anyone can read categories"
  on public.categories for select to anon, authenticated using (true);

create policy "Catalog: anyone can read products"
  on public.products for select to anon, authenticated using (true);

create policy "Catalog: anyone can read product options"
  on public.product_options for select to anon, authenticated using (true);

create policy "Catalog: anyone can read branches"
  on public.branches for select to anon, authenticated using (true);

create policy "Catalog: anyone can read offers"
  on public.offers for select to anon, authenticated using (true);

-- Belt and braces: clients never write the catalog.
revoke insert, update, delete, truncate on
  public.categories, public.products, public.product_options, public.branches, public.offers
  from anon, authenticated;
