-- Profiles, orders and order items.
-- Clients never insert orders directly: they call public.place_order(), which
-- prices every line from the catalog so totals cannot be tampered with.
-- Order status changes are made by staff via the service role only.

-- ---------------------------------------------------------------------------
-- profiles
-- ---------------------------------------------------------------------------
create table public.profiles (
  id               uuid primary key references auth.users (id) on delete cascade,
  full_name        text,
  phone            text,
  default_address  text,
  updated_at       timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "Profiles: users read their own profile"
  on public.profiles for select to authenticated
  using ((select auth.uid()) = id);

create policy "Profiles: users update their own profile"
  on public.profiles for update to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

revoke insert, delete, truncate on public.profiles from anon, authenticated;

-- Create a profile row automatically for every new auth user.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, full_name, phone)
  values (
    new.id,
    new.raw_user_meta_data ->> 'full_name',
    new.raw_user_meta_data ->> 'phone'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

revoke execute on function public.handle_new_user() from public, anon, authenticated;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- orders
-- ---------------------------------------------------------------------------
create table public.orders (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references auth.users (id) on delete cascade,
  branch_id   uuid not null references public.branches (id) on delete restrict,
  type        text not null check (type in ('delivery', 'pickup')),
  status      text not null default 'pending'
              check (status in ('pending', 'preparing', 'on_the_way', 'ready', 'delivered', 'cancelled')),
  total       numeric(10, 2) not null check (total >= 0),
  address     text,
  notes       text,
  created_at  timestamptz not null default now(),
  check (type = 'pickup' or nullif(btrim(address), '') is not null)
);

create index orders_user_id_created_at_idx on public.orders (user_id, created_at desc);
create index orders_branch_id_idx on public.orders (branch_id);

-- ---------------------------------------------------------------------------
-- order_items
-- ---------------------------------------------------------------------------
create table public.order_items (
  id          uuid primary key default gen_random_uuid(),
  order_id    uuid not null references public.orders (id) on delete cascade,
  product_id  uuid not null references public.products (id) on delete restrict,
  option_id   uuid references public.product_options (id) on delete restrict,
  qty         integer not null check (qty between 1 and 50),
  unit_price  numeric(10, 2) not null check (unit_price >= 0)
);

create index order_items_order_id_idx on public.order_items (order_id);
create index order_items_product_id_idx on public.order_items (product_id);
create index order_items_option_id_idx on public.order_items (option_id);

-- ---------------------------------------------------------------------------
-- RLS: users read only their own orders and items; no direct writes.
-- ---------------------------------------------------------------------------
alter table public.orders      enable row level security;
alter table public.order_items enable row level security;

create policy "Orders: users read their own orders"
  on public.orders for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Order items: users read items of their own orders"
  on public.order_items for select to authenticated
  using (
    exists (
      select 1 from public.orders o
      where o.id = order_items.order_id
        and o.user_id = (select auth.uid())
    )
  );

revoke insert, update, delete, truncate on public.orders, public.order_items from anon, authenticated;

-- Realtime: the app listens for status changes on the user's own orders
-- (Realtime respects the select policy above).
alter publication supabase_realtime add table public.orders;

-- ---------------------------------------------------------------------------
-- place_order: the only way a client creates an order.
--   p_items: [{ "product_id": uuid, "option_id": uuid|null, "qty": int }, ...]
-- Returns the new order id.
-- ---------------------------------------------------------------------------
create or replace function public.place_order(
  p_branch_id  uuid,
  p_type       text,
  p_address    text,
  p_items      jsonb,
  p_notes      text default null
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user_id   uuid := auth.uid();
  v_order_id  uuid;
  v_total     numeric(10, 2);
  v_lines         integer;
  v_bad_qty       integer;
  v_priced        integer;
  v_clean         jsonb;
  v_priced_items  jsonb;
begin
  if v_user_id is null then
    raise exception 'not_authenticated' using errcode = '42501';
  end if;

  if p_type not in ('delivery', 'pickup') then
    raise exception 'invalid_order_type' using errcode = '22023';
  end if;

  if p_type = 'delivery' and nullif(btrim(p_address), '') is null then
    raise exception 'address_required' using errcode = '22023';
  end if;

  if not exists (select 1 from public.branches where id = p_branch_id) then
    raise exception 'invalid_branch' using errcode = '22023';
  end if;

  if jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) = 0 then
    raise exception 'empty_cart' using errcode = '22023';
  end if;

  if jsonb_array_length(p_items) > 50 then
    raise exception 'too_many_items' using errcode = '22023';
  end if;

  -- Price every requested line from the catalog.
  begin
    with lines as (
      select
        (item ->> 'product_id')::uuid           as product_id,
        nullif(item ->> 'option_id', '')::uuid  as option_id,
        (item ->> 'qty')::integer               as qty
      from jsonb_array_elements(p_items) as item
    )
    select
      count(*),
      count(*) filter (where qty is null or qty < 1 or qty > 50),
      jsonb_agg(jsonb_build_object(
        'product_id', product_id, 'option_id', option_id, 'qty', qty))
    into v_lines, v_bad_qty, v_clean
    from lines;
  exception when invalid_text_representation or numeric_value_out_of_range then
    raise exception 'invalid_item' using errcode = '22023';
  end;

  if v_bad_qty > 0 then
    raise exception 'invalid_quantity' using errcode = '22023';
  end if;

  select
    count(*),
    sum(x.unit_price * x.qty),
    jsonb_agg(to_jsonb(x))
  into v_priced, v_total, v_priced_items
  from (
    select
      l.product_id,
      l.option_id,
      l.qty,
      (p.price + coalesce(o.price_delta, 0))::numeric(10, 2) as unit_price
    from jsonb_to_recordset(v_clean) as l (product_id uuid, option_id uuid, qty integer)
    join public.products p
      on p.id = l.product_id and p.is_available
    left join public.product_options o
      on o.id = l.option_id and o.product_id = l.product_id
    where l.option_id is null or o.id is not null
  ) as x;

  if v_priced <> v_lines then
    raise exception 'unavailable_item' using errcode = '22023';
  end if;

  insert into public.orders (user_id, branch_id, type, total, address, notes)
  values (
    v_user_id,
    p_branch_id,
    p_type,
    v_total,
    case when p_type = 'delivery' then btrim(p_address) end,
    nullif(btrim(p_notes), '')
  )
  returning id into v_order_id;

  insert into public.order_items (order_id, product_id, option_id, qty, unit_price)
  select v_order_id, i.product_id, i.option_id, i.qty, i.unit_price
  from jsonb_to_recordset(v_priced_items)
    as i (product_id uuid, option_id uuid, qty integer, unit_price numeric(10, 2));

  return v_order_id;
end;
$$;

revoke execute on function public.place_order(uuid, text, text, jsonb, text) from public, anon;
grant execute on function public.place_order(uuid, text, text, jsonb, text) to authenticated;
