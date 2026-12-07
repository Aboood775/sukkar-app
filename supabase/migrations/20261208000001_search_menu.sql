-- Menu search for the AI assistant (and anyone else): forgiving Arabic
-- matching so "كنافه" finds "كنافة" and "تورته" finds "تورتة".

-- Strip harakat/tatweel and unify alef/ta-marbuta/alef-maqsura forms.
create or replace function public.normalize_ar(t text)
returns text
language sql
immutable
parallel safe
set search_path = ''
as $$
  select lower(translate(regexp_replace(coalesce(t, ''), '[ً-ْـ]', '', 'g'), 'أإآٱةى', 'ااااهي'))
$$;

-- Available products matching any word of p_query (Arabic or English name,
-- description or tag), optionally within a category slug and a price cap.
-- Options come back with their full price. Best matches first.
create or replace function public.search_menu(
  p_query     text    default null,
  p_max_price numeric default null,
  p_category  text    default null,
  p_limit     integer default 8
)
returns table (
  id             uuid,
  name_ar        text,
  name_en        text,
  description_ar text,
  price          numeric,
  category_slug  text,
  image_url      text,
  options        jsonb
)
language sql
stable
security invoker
set search_path = ''
as $$
  with q as (
    select public.normalize_ar(p_query) as nq,
           array_remove(regexp_split_to_array(public.normalize_ar(p_query), '\s+'), '') as words
  )
  select p.id, p.name_ar, p.name_en, p.description_ar, p.price, c.slug, p.image_url,
         coalesce((
           select jsonb_agg(jsonb_build_object(
                    'id', o.id, 'name_ar', o.name_ar, 'name_en', o.name_en,
                    'price', p.price + o.price_delta) order by o.sort_order)
           from public.product_options o
           where o.product_id = p.id
         ), '[]'::jsonb)
  from public.products p
  join public.categories c on c.id = p.category_id
  cross join q
  where p.is_available
    and (p_category is null or c.slug = p_category)
    and (p_max_price is null or p.price <= p_max_price)
    and (
      q.nq = ''
      or exists (
        select 1
        from unnest(q.words) as w
        where length(w) >= 2
          and (
            public.normalize_ar(p.name_ar || ' ' || coalesce(p.description_ar, '')) like '%' || w || '%'
            or lower(p.name_en || ' ' || coalesce(p.description_en, '')) like '%' || w || '%'
            or w = any (p.tags)
            or extensions.word_similarity(w, public.normalize_ar(p.name_ar)) > 0.5
          )
      )
    )
  order by
    case when q.nq = '' then 0 else extensions.word_similarity(q.nq, public.normalize_ar(p.name_ar)) end desc,
    p.price
  limit least(greatest(coalesce(p_limit, 8), 1), 20)
$$;

grant execute on function public.normalize_ar(text) to anon, authenticated;
grant execute on function public.search_menu(text, numeric, text, integer) to anon, authenticated;
