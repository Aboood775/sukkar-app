-- Seed data for the El Abd concept app (unofficial portfolio project).
-- Prices are illustrative EGP prices, not the brand's real menu.
-- image_url values are paths relative to the app's IMAGE_BASE_URL
-- (see lib/core/constants/app_config.dart), so all images can be moved by
-- changing one setting.
--
-- Safe to re-run: it clears the catalog first (orders keep their own copies of
-- prices, but order_items reference products, so this only runs cleanly on a
-- database without orders).

begin;

delete from public.offers;
delete from public.product_options;
delete from public.products;
delete from public.categories;
delete from public.branches;

-- ---------------------------------------------------------------------------
-- Categories
-- ---------------------------------------------------------------------------
insert into public.categories (slug, name_ar, name_en, image_url, sort_order) values
  ('gateaux',   'جاتوه',           'Gateaux',          'categories/gateaux.jpg',   1),
  ('oriental',  'حلويات شرقية',    'Oriental sweets',  'categories/oriental.jpg',  2),
  ('cakes',     'تورت',            'Cakes',            'categories/cakes.jpg',     3),
  ('ice_cream', 'آيس كريم',        'Ice cream',        'categories/ice_cream.jpg', 4),
  ('bakery',    'مخبوزات',         'Bakery',           'categories/bakery.jpg',    5);

-- ---------------------------------------------------------------------------
-- Products
-- ---------------------------------------------------------------------------
insert into public.products
  (category_id, slug, name_ar, name_en, description_ar, description_en, price, image_url, tags)
select c.id, p.slug, p.name_ar, p.name_en, p.description_ar, p.description_en, p.price,
       'products/' || p.slug || '.jpg', p.tags
from (values
  -- Gateaux (per piece)
  ('gateaux', 'black-forest-slice', 'جاتوه بلاك فورست', 'Black Forest slice',
   'إسفنج شوكولاتة مع كريمة وكرز.', 'Chocolate sponge with cream and cherries.',
   55, array['chocolate', 'cherry', 'featured']),
  ('gateaux', 'chocolate-fudge-slice', 'جاتوه شوكولاتة فادج', 'Chocolate fudge slice',
   'طبقات شوكولاتة غنية مع صوص فادج.', 'Rich chocolate layers with fudge sauce.',
   60, array['chocolate']),
  ('gateaux', 'red-velvet-slice', 'جاتوه ريد فيلفت', 'Red velvet slice',
   'كيك ريد فيلفت مع كريمة الجبنة.', 'Red velvet sponge with cream cheese frosting.',
   65, array['cream_cheese', 'valentine']),
  ('gateaux', 'lotus-slice', 'جاتوه لوتس', 'Lotus slice',
   'كريمة لوتس مع قطع بسكويت اللوتس.', 'Lotus biscuit cream with biscuit crumble.',
   70, array['caramel', 'featured']),
  ('gateaux', 'tiramisu-slice', 'تيراميسو', 'Tiramisu',
   'بسكويت مغموس في القهوة مع كريمة الماسكاربوني.', 'Coffee-soaked biscuits with mascarpone cream.',
   65, array['coffee']),
  ('gateaux', 'mango-mousse-slice', 'موس المانجو', 'Mango mousse slice',
   'موس مانجو خفيف على قاعدة إسفنج.', 'Light mango mousse on a sponge base.',
   60, array['fruit', 'mango']),
  ('gateaux', 'opera-slice', 'جاتوه أوبرا', 'Opera slice',
   'طبقات لوز وقهوة وشوكولاتة.', 'Almond sponge layered with coffee and chocolate.',
   70, array['chocolate', 'coffee']),
  ('gateaux', 'strawberry-cream-slice', 'جاتوه فراولة بالكريمة', 'Strawberry cream slice',
   'إسفنج فانيليا مع كريمة وفراولة طازة.', 'Vanilla sponge with cream and fresh strawberries.',
   55, array['fruit', 'strawberry']),

  -- Oriental sweets (base price = quarter kilo)
  ('oriental', 'basbousa', 'بسبوسة', 'Basbousa',
   'بسبوسة بالسمن البلدي والشربات.', 'Semolina cake with ghee and syrup.',
   90, array['by_weight', 'featured']),
  ('oriental', 'konafa-ashta', 'كنافة بالقشطة', 'Konafa with ashta',
   'كنافة مقرمشة محشية قشطة.', 'Crispy konafa filled with clotted cream.',
   110, array['by_weight', 'ramadan', 'featured']),
  ('oriental', 'baklava', 'بقلاوة', 'Baklava',
   'رقائق جلاش بالمكسرات والشربات.', 'Filo layers with mixed nuts and syrup.',
   150, array['by_weight', 'nuts']),
  ('oriental', 'goulash-nuts', 'جلاش بالمكسرات', 'Goulash with nuts',
   'جلاش محشي مكسرات.', 'Filo pastry filled with nuts.',
   120, array['by_weight', 'nuts']),
  ('oriental', 'harissa', 'هريسة', 'Harissa',
   'هريسة بجوز الهند واللوز.', 'Semolina harissa with coconut and almonds.',
   85, array['by_weight']),
  ('oriental', 'balah-el-sham', 'بلح الشام', 'Balah el sham',
   'بلح الشام مقرمش بالشربات.', 'Crispy fried dough fingers in syrup.',
   80, array['by_weight', 'ramadan']),
  ('oriental', 'qatayef', 'قطايف', 'Qatayef',
   'قطايف محشية مكسرات أو قشطة.', 'Stuffed pancakes with nuts or cream.',
   95, array['by_weight', 'ramadan']),
  ('oriental', 'kahk', 'كحك العيد', 'Eid kahk',
   'كحك بالسمن والعجمية.', 'Butter cookies filled with agameya.',
   140, array['by_weight', 'eid']),

  -- Cakes (base price = small, 6 people)
  ('cakes', 'chocolate-cake', 'تورتة شوكولاتة', 'Chocolate cake',
   'تورتة شوكولاتة بالجاناش.', 'Chocolate cake with ganache.',
   650, array['sized', 'chocolate', 'birthday', 'featured']),
  ('cakes', 'vanilla-fruit-cake', 'تورتة فانيليا بالفواكه', 'Vanilla fruit cake',
   'تورتة فانيليا بالكريمة وفواكه طازة.', 'Vanilla cream cake with fresh fruit.',
   600, array['sized', 'fruit', 'birthday']),
  ('cakes', 'red-velvet-cake', 'تورتة ريد فيلفت', 'Red velvet cake',
   'تورتة ريد فيلفت بكريمة الجبنة.', 'Red velvet cake with cream cheese frosting.',
   750, array['sized', 'cream_cheese', 'valentine', 'birthday']),
  ('cakes', 'lotus-cake', 'تورتة لوتس', 'Lotus cake',
   'تورتة بكريمة وصوص اللوتس.', 'Cake with Lotus cream and sauce.',
   800, array['sized', 'caramel', 'birthday']),
  ('cakes', 'black-forest-cake', 'تورتة بلاك فورست', 'Black Forest cake',
   'تورتة شوكولاتة بالكريمة والكرز.', 'Chocolate cake with cream and cherries.',
   700, array['sized', 'chocolate', 'cherry']),
  ('cakes', 'decorated-birthday-cake', 'تورتة عيد ميلاد مزينة', 'Decorated birthday cake',
   'تورتة مزينة باسم صاحب العيد.', 'Decorated cake with the birthday name.',
   900, array['sized', 'birthday', 'featured']),
  ('cakes', 'strawberry-cheesecake', 'تشيز كيك فراولة', 'Strawberry cheesecake',
   'تشيز كيك مخبوز مع صوص فراولة.', 'Baked cheesecake with strawberry sauce.',
   720, array['sized', 'cream_cheese', 'strawberry']),
  ('cakes', 'caramel-cake', 'تورتة كراميل', 'Caramel cake',
   'تورتة إسفنج بالكراميل المملح.', 'Sponge cake with salted caramel.',
   680, array['sized', 'caramel']),

  -- Ice cream (base price = single cup)
  ('ice_cream', 'mango-ice-cream', 'آيس كريم مانجو', 'Mango ice cream',
   'آيس كريم مانجو طبيعي.', 'Natural mango ice cream.',
   60, array['scoops', 'fruit', 'mango']),
  ('ice_cream', 'chocolate-ice-cream', 'آيس كريم شوكولاتة', 'Chocolate ice cream',
   'آيس كريم شوكولاتة غني.', 'Rich chocolate ice cream.',
   60, array['scoops', 'chocolate']),
  ('ice_cream', 'vanilla-ice-cream', 'آيس كريم فانيليا', 'Vanilla ice cream',
   'آيس كريم فانيليا كلاسيك.', 'Classic vanilla ice cream.',
   55, array['scoops']),
  ('ice_cream', 'strawberry-ice-cream', 'آيس كريم فراولة', 'Strawberry ice cream',
   'آيس كريم فراولة طبيعي.', 'Natural strawberry ice cream.',
   55, array['scoops', 'fruit', 'strawberry']),
  ('ice_cream', 'pistachio-gelato', 'جيلاتي فستق', 'Pistachio gelato',
   'جيلاتي بالفستق الحلبي.', 'Pistachio gelato.',
   75, array['scoops', 'nuts', 'featured']),
  ('ice_cream', 'ashta-mastic-ice-cream', 'آيس كريم قشطة بالمستكة', 'Ashta mastic ice cream',
   'آيس كريم قشطة بالمستكة والفستق.', 'Clotted cream ice cream with mastic and pistachio.',
   70, array['scoops']),
  ('ice_cream', 'caramel-sundae', 'سنداي كراميل', 'Caramel sundae',
   'آيس كريم فانيليا بصوص الكراميل والمكسرات.', 'Vanilla ice cream with caramel sauce and nuts.',
   90, array['caramel']),
  ('ice_cream', 'chocolate-milkshake', 'ميلك شيك شوكولاتة', 'Chocolate milkshake',
   'ميلك شيك شوكولاتة بالآيس كريم.', 'Chocolate milkshake made with ice cream.',
   80, array['chocolate']),

  -- Bakery (piece, or quarter kilo for by_weight)
  ('bakery', 'butter-croissant', 'كرواسون زبدة', 'Butter croissant',
   'كرواسون فرنساوي بالزبدة.', 'Classic French butter croissant.',
   35, array['breakfast']),
  ('bakery', 'chocolate-croissant', 'كرواسون شوكولاتة', 'Chocolate croissant',
   'كرواسون محشي شوكولاتة.', 'Croissant filled with chocolate.',
   45, array['breakfast', 'chocolate']),
  ('bakery', 'petit-four', 'بيتي فور', 'Petit four',
   'بيتي فور مشكل بالشوكولاتة والمربى.', 'Assorted petit four with chocolate and jam.',
   110, array['by_weight', 'eid', 'featured']),
  ('bakery', 'ghorayeba', 'غريبة', 'Ghorayeba',
   'غريبة بالسمن تدوب في البق.', 'Melt-in-your-mouth butter cookies.',
   100, array['by_weight', 'eid']),
  ('bakery', 'sesame-biscuits', 'بسكويت بالسمسم', 'Sesame biscuits',
   'بسكويت مقرمش بالسمسم.', 'Crunchy sesame biscuits.',
   90, array['by_weight', 'eid']),
  ('bakery', 'cheese-pate', 'باتيه بالجبنة', 'Cheese pâté',
   'باتيه هش محشي جبنة.', 'Flaky pastry filled with cheese.',
   30, array['breakfast', 'savory']),
  ('bakery', 'glazed-donut', 'دونات', 'Glazed donut',
   'دونات بالجليز.', 'Classic glazed donut.',
   35, array['breakfast']),
  ('bakery', 'chocolate-muffin', 'مافن شوكولاتة', 'Chocolate muffin',
   'مافن شوكولاتة بقطع الشوكولاتة.', 'Chocolate muffin with chocolate chips.',
   40, array['breakfast', 'chocolate'])
) as p (category_slug, slug, name_ar, name_en, description_ar, description_en, price, tags)
join public.categories c on c.slug = p.category_slug;

-- ---------------------------------------------------------------------------
-- Options
-- ---------------------------------------------------------------------------
-- Sold by weight: quarter / half / one kilo.
insert into public.product_options (product_id, name_ar, name_en, price_delta, sort_order)
select p.id, o.name_ar, o.name_en, p.price * o.factor, o.sort_order
from public.products p
cross join (values
  ('ربع كيلو', 'Quarter kilo', 0, 1),
  ('نص كيلو',  'Half kilo',    1, 2),
  ('كيلو',     'One kilo',     3, 3)
) as o (name_ar, name_en, factor, sort_order)
where 'by_weight' = any (p.tags);

-- Cakes: small / medium / large (rounded to the nearest 5 EGP).
insert into public.product_options (product_id, name_ar, name_en, price_delta, sort_order)
select p.id, o.name_ar, o.name_en, round(p.price * o.factor / 5) * 5, o.sort_order
from public.products p
cross join (values
  ('صغيرة (٦ أفراد)',  'Small (6 people)',  0.0, 1),
  ('وسط (١٠ أفراد)',   'Medium (10 people)', 0.6, 2),
  ('كبيرة (١٦ فرد)',   'Large (16 people)',  1.3, 3)
) as o (name_ar, name_en, factor, sort_order)
where 'sized' = any (p.tags);

-- Ice cream cups: single / double.
insert into public.product_options (product_id, name_ar, name_en, price_delta, sort_order)
select p.id, o.name_ar, o.name_en, round(p.price * o.factor / 5) * 5, o.sort_order
from public.products p
cross join (values
  ('كوباية سينجل', 'Single cup', 0.0, 1),
  ('كوباية دبل',   'Double cup', 0.7, 2)
) as o (name_ar, name_en, factor, sort_order)
where 'scoops' = any (p.tags);

-- ---------------------------------------------------------------------------
-- Branches (Cairo + Zagazig). Locations are neighbourhood-level and the phone
-- numbers are placeholders.
-- ---------------------------------------------------------------------------
insert into public.branches
  (name_ar, name_en, city_ar, city_en, address, lat, lng, phone, opening_hours) values
  ('فرع وسط البلد', 'Downtown', 'القاهرة', 'Cairo',
   'شارع طلعت حرب، وسط البلد', 30.0478, 31.2389, '+20 100 000 0001', '09:00-01:00'),
  ('فرع مصر الجديدة', 'Heliopolis', 'القاهرة', 'Cairo',
   'شارع الأهرام، روكسي، مصر الجديدة', 30.0911, 31.3225, '+20 100 000 0002', '09:00-01:00'),
  ('فرع مدينة نصر', 'Nasr City', 'القاهرة', 'Cairo',
   'شارع عباس العقاد، مدينة نصر', 30.0566, 31.3470, '+20 100 000 0003', '09:00-02:00'),
  ('فرع المعادي', 'Maadi', 'القاهرة', 'Cairo',
   'شارع ٩، المعادي', 29.9602, 31.2569, '+20 100 000 0004', '09:00-00:00'),
  ('فرع الشيخ زايد', 'Sheikh Zayed', 'الجيزة', 'Giza',
   'المحور المركزي، الشيخ زايد', 30.0446, 30.9765, '+20 100 000 0005', '10:00-01:00'),
  ('فرع الزقازيق', 'Zagazig', 'الزقازيق', 'Zagazig',
   'شارع الجلاء، الزقازيق', 30.5877, 31.5020, '+20 100 000 0006', '09:00-00:00');

-- ---------------------------------------------------------------------------
-- Offers
-- ---------------------------------------------------------------------------
insert into public.offers
  (title_ar, title_en, subtitle_ar, subtitle_en, image_url, occasion, product_ids, starts_at, ends_at)
select
  o.title_ar, o.title_en, o.subtitle_ar, o.subtitle_en, o.image_url, o.occasion,
  array(select id from public.products where slug = any (o.slugs)),
  o.starts_at, o.ends_at
from (values
  ('دفّي شتاك', 'Warm up your winter',
   'أحلى حلويات شرقية للسهرة', 'Oriental sweets for cosy nights',
   'offers/winter.jpg', 'general',
   array['konafa-ashta', 'basbousa', 'baklava', 'harissa'],
   timestamptz '2026-12-01 00:00+02', timestamptz '2027-01-31 23:59+02'),
  ('عيد ميلاد سعيد', 'Happy birthday',
   'تورتة العيد ميلاد بتتزين بالاسم', 'Birthday cakes decorated with the name',
   'offers/birthday.jpg', 'birthday',
   array['decorated-birthday-cake', 'chocolate-cake', 'lotus-cake', 'red-velvet-cake'],
   timestamptz '2026-11-01 00:00+02', timestamptz '2027-12-31 23:59+02'),
  ('رمضان كريم', 'Ramadan Kareem',
   'كنافة وقطايف وبلح الشام', 'Konafa, qatayef and balah el sham',
   'offers/ramadan.jpg', 'ramadan',
   array['konafa-ashta', 'qatayef', 'balah-el-sham', 'basbousa'],
   timestamptz '2027-02-01 00:00+02', timestamptz '2027-03-15 23:59+02')
) as o (title_ar, title_en, subtitle_ar, subtitle_en, image_url, occasion, slugs, starts_at, ends_at);

-- ---------------------------------------------------------------------------
-- Real photos (Unsplash, free licence: https://unsplash.com/license).
-- Same map as supabase/catalog_images.json. Absolute URLs override the
-- relative storage paths above; remove this block to use your own bucket.
-- ---------------------------------------------------------------------------
with m as (select '{"products":{"black-forest-slice":"1768260732302-12822bd6427b","chocolate-fudge-slice":"1775388243590-569a3b50435c","red-velvet-slice":"1602630209855-dceac223adfe","lotus-slice":"1571115177098-24ec42ed204d","tiramisu-slice":"1700448293876-07dca826c161","mango-mousse-slice":"1589361471339-16b852481424","opera-slice":"1517427294546-5aa121f68e8a","strawberry-cream-slice":"1602663491496-73f07481dbea","basbousa":"1772469625117-412cb49042e6","konafa-ashta":"1778448563279-e7b39093933c","baklava":"1620292760785-94e105bdaa8f","goulash-nuts":"1783199352933-1cbbc176eb0c","harissa":"1594981449006-3bb015dd305a","balah-el-sham":"1651493829690-ccad11ee95fa","qatayef":"1761828122856-8703baac8e86","kahk":"1610897800282-538480405ef0","chocolate-cake":"1605807646983-377bc5a76493","vanilla-fruit-cake":"1694067609280-5837ebf9e64f","red-velvet-cake":"1621303837174-89787a7d4729","lotus-cake":"1626263468007-a9e0cf83f1ac","black-forest-cake":"1606890737304-57a1ca8a5b62","decorated-birthday-cake":"1606983340126-99ab4feaa64a","strawberry-cheesecake":"1533134242443-d4fd215305ad","caramel-cake":"1588195538326-c5b1e9f80a1b","mango-ice-cream":"1622090860720-c4a77e146284","chocolate-ice-cream":"1629385744299-74b9cf013f52","vanilla-ice-cream":"1782861162217-a69b974cacb6","strawberry-ice-cream":"1783803522392-cc9503471c7d","pistachio-gelato":"1534706936160-d5ee67737249","ashta-mastic-ice-cream":"1686948927872-af1042ff16dc","caramel-sundae":"1579954115563-e72bf1381629","chocolate-milkshake":"1646318754907-dc7c0d236a97","butter-croissant":"1691480162735-9b91238080f6","chocolate-croissant":"1613929231151-d7571591259e","petit-four":"1670438274968-e16998b6cd64","ghorayeba":"1601154564839-2f4d77afec58","sesame-biscuits":"1588070141852-b6bed371e15f","cheese-pate":"1612366747681-e4ca6992b1e9","glazed-donut":"1783276506988-1586270004ba","chocolate-muffin":"1595450269117-a4c68af150d2"},"categories":{"gateaux":"1602630209855-dceac223adfe","oriental":"1676014959543-81df1079b423","cakes":"1605807646983-377bc5a76493","ice_cream":"1629385742818-32909d7b45a2","bakery":"1763207291761-e27bb059d851"},"offers":{"general":"1735567430418-5eb0c3069abf","birthday":"1545696563-af8f6ec2295a","ramadan":"1658413380634-e127bbaeeb7b"}}'::jsonb as j),
p as (update public.products pr set image_url = 'https://images.unsplash.com/photo-' || (m.j->'products'->>pr.slug) || '?w=800&q=80&auto=format&fit=crop' from m where m.j->'products' ? pr.slug returning 1),
c as (update public.categories ca set image_url = 'https://images.unsplash.com/photo-' || (m.j->'categories'->>ca.slug) || '?w=600&q=80&auto=format&fit=crop' from m where m.j->'categories' ? ca.slug returning 1),
o as (update public.offers o set image_url = 'https://images.unsplash.com/photo-' || (m.j->'offers'->>o.occasion) || '?w=1200&q=80&auto=format&fit=crop' from m where m.j->'offers' ? o.occasion returning 1)
select (select count(*) from p) as products, (select count(*) from c) as categories, (select count(*) from o) as offers;

commit;
