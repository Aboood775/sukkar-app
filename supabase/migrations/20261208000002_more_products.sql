-- More menu items (21). Photos: Unsplash license (free, no attribution needed).
insert into public.products
  (category_id, slug, name_ar, name_en, description_ar, description_en, price, image_url, tags)
select c.id, p.slug, p.name_ar, p.name_en, p.description_ar, p.description_en, p.price, p.image_url, p.tags
from (values
  ('gateaux', 'pistachio-slice', 'جاتوه فستق', 'Pistachio slice', 'كريمة فستق حلبي مع إسفنج طري وفستق مجروش.', 'Pistachio cream, soft sponge and crushed pistachios.', 75, 'https://images.unsplash.com/photo-1778448528845-db6bb69c3298?w=800&q=80&auto=format&fit=crop', array['nuts', 'featured']),
  ('gateaux', 'carrot-cake-slice', 'جاتوه جزر بالكريمة', 'Carrot cake slice', 'كيك جزر بالقرفة مع كريمة الجبنة.', 'Spiced carrot cake with cream cheese frosting.', 60, 'https://images.unsplash.com/photo-1676300186098-9b5ae9916e3c?w=800&q=80&auto=format&fit=crop', array['cream_cheese']),
  ('gateaux', 'blueberry-cheesecake-slice', 'تشيز كيك بلوبيري', 'Blueberry cheesecake', 'تشيز كيك ناعمة بصوص البلوبيري.', 'Smooth cheesecake with blueberry sauce.', 85, 'https://images.unsplash.com/photo-1702925614886-50ad13c88d3f?w=800&q=80&auto=format&fit=crop', array['cream_cheese', 'fruit']),
  ('gateaux', 'chocolate-eclair', 'إكلير شوكولاتة', 'Chocolate éclair', 'عجينة شو محشية كريمة ومغطية شوكولاتة.', 'Choux pastry filled with cream, topped with chocolate.', 40, 'https://images.unsplash.com/photo-1784841399281-40c323e95339?w=800&q=80&auto=format&fit=crop', array['chocolate']),
  ('gateaux', 'macarons-box', 'علبة ماكرون (٦ قطع)', 'Macarons (box of 6)', 'ماكرون فرنساوي بنكهات مشكلة.', 'French macarons in assorted flavours.', 150, 'https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=800&q=80&auto=format&fit=crop', array['valentine']),
  ('gateaux', 'lemon-tart-slice', 'تارت ليمون', 'Lemon tart', 'كريمة ليمون منعشة في عجينة تارت مقرمشة.', 'Zesty lemon curd in a crisp tart shell.', 65, 'https://images.unsplash.com/photo-1768236360495-8c32c6645590?w=800&q=80&auto=format&fit=crop', array['fruit']),
  ('oriental', 'pistachio-konafa', 'كنافة بالفستق', 'Pistachio konafa', 'كنافة مقرمشة محشية فستق حلبي.', 'Crisp konafa filled with pistachios.', 150, 'https://images.unsplash.com/photo-1482930172332-2293d7138235?w=800&q=80&auto=format&fit=crop', array['by_weight', 'nuts', 'ramadan', 'featured']),
  ('oriental', 'roz-bel-laban', 'رز باللبن', 'Rice pudding', 'رز باللبن بالفانيليا والقرفة.', 'Creamy rice pudding with vanilla and cinnamon.', 35, 'https://images.unsplash.com/photo-1515544645059-de313dd20a58?w=800&q=80&auto=format&fit=crop', array['ramadan']),
  ('oriental', 'mahalabia', 'مهلبية بالفستق', 'Mahalabia', 'مهلبية بماء الورد وفستق.', 'Milk pudding with rose water and pistachios.', 35, 'https://images.unsplash.com/photo-1768203635611-c8542d3d1c6f?w=800&q=80&auto=format&fit=crop', array['nuts']),
  ('oriental', 'luqmat-el-qadi', 'لقمة القاضي', 'Luqmat el qadi', 'كور عجين مقرمشة بالشربات.', 'Crisp dough bites soaked in syrup.', 60, 'https://images.unsplash.com/photo-1795005919807-10916f7b1e84?w=800&q=80&auto=format&fit=crop', array['by_weight', 'ramadan']),
  ('cakes', 'oreo-cake', 'تورتة أوريو', 'Oreo cake', 'إسفنج شوكولاتة مع كريمة وقطع أوريو.', 'Chocolate sponge with cream and Oreo pieces.', 720, 'https://images.unsplash.com/photo-1557925923-cd4648e211a0?w=800&q=80&auto=format&fit=crop', array['sized', 'chocolate', 'birthday']),
  ('cakes', 'fruit-tart-cake', 'تارت فواكه كبيرة', 'Fruit tart', 'تارت بكريمة الفانيليا وفواكه موسمية.', 'Vanilla custard tart with seasonal fruit.', 450, 'https://images.unsplash.com/photo-1778448699282-ec9834cb5812?w=800&q=80&auto=format&fit=crop', array['sized', 'fruit']),
  ('cakes', 'chocolate-strawberry-cake', 'تورتة شوكولاتة بالفراولة', 'Chocolate strawberry cake', 'شوكولاتة غنية مع فراولة طازة.', 'Rich chocolate cake with fresh strawberries.', 760, 'https://images.unsplash.com/photo-1626197031507-c17099753214?w=800&q=80&auto=format&fit=crop', array['sized', 'chocolate', 'strawberry', 'valentine']),
  ('cakes', 'rose-birthday-cake', 'تورتة عيد ميلاد بالورد', 'Rose birthday cake', 'تورتة شوكولاتة بورد كريمة ومكتوب عليها اسمك.', 'Chocolate cake with buttercream roses and your message.', 820, 'https://images.unsplash.com/photo-1606983340126-99ab4feaa64a?w=800&q=80&auto=format&fit=crop', array['sized', 'chocolate', 'birthday', 'featured']),
  ('ice_cream', 'coffee-ice-cream', 'آيس كريم موكا', 'Mocha ice cream', 'آيس كريم قهوة بالشوكولاتة.', 'Coffee ice cream with chocolate.', 55, 'https://images.unsplash.com/photo-1529972016098-9407f216972e?w=800&q=80&auto=format&fit=crop', array['scoops', 'coffee']),
  ('ice_cream', 'oreo-milkshake', 'ميلك شيك أوريو', 'Oreo milkshake', 'ميلك شيك فانيليا بقطع أوريو.', 'Vanilla milkshake blended with Oreos.', 85, 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=800&q=80&auto=format&fit=crop', array['chocolate']),
  ('bakery', 'cinnamon-roll', 'سينابون', 'Cinnamon roll', 'رول قرفة طري بالجليز.', 'Soft cinnamon roll with glaze.', 45, 'https://images.unsplash.com/photo-1764281469526-e1c378515e6f?w=800&q=80&auto=format&fit=crop', array['breakfast']),
  ('bakery', 'almond-croissant', 'كرواسون باللوز', 'Almond croissant', 'كرواسون زبدة محشي كريمة لوز.', 'Butter croissant filled with almond cream.', 55, 'https://images.unsplash.com/photo-1759303380903-11154bc5d5bf?w=800&q=80&auto=format&fit=crop', array['breakfast', 'nuts']),
  ('bakery', 'brownies', 'براونيز', 'Brownies', 'براونيز شوكولاتة غامقة طرية من جوه.', 'Fudgy dark chocolate brownies.', 40, 'https://images.unsplash.com/photo-1762922425478-7049c54bfbec?w=800&q=80&auto=format&fit=crop', array['chocolate']),
  ('bakery', 'chocolate-chip-cookies', 'كوكيز شوكولاتة', 'Chocolate chip cookies', 'كوكيز بقطع الشوكولاتة، طازة من الفرن.', 'Chocolate chip cookies, fresh from the oven.', 30, 'https://images.unsplash.com/photo-1782852230919-3471990d385d?w=800&q=80&auto=format&fit=crop', array['chocolate']),
  ('bakery', 'chocolate-waffle', 'وافل بالشوكولاتة', 'Chocolate waffle', 'وافل مقرمش بصوص الشوكولاتة.', 'Crisp waffle with chocolate sauce.', 70, 'https://images.unsplash.com/photo-1721078917681-40f74d16d7b7?w=800&q=80&auto=format&fit=crop', array['chocolate', 'breakfast'])
) as p (category, slug, name_ar, name_en, description_ar, description_en, price, image_url, tags)
join public.categories c on c.slug = p.category
on conflict (slug) do nothing;

-- Same option rules as the seed, for the new items only.
with new as (select id, price, tags from public.products where slug in ('pistachio-slice', 'carrot-cake-slice', 'blueberry-cheesecake-slice', 'chocolate-eclair', 'macarons-box', 'lemon-tart-slice', 'pistachio-konafa', 'roz-bel-laban', 'mahalabia', 'luqmat-el-qadi', 'oreo-cake', 'fruit-tart-cake', 'chocolate-strawberry-cake', 'rose-birthday-cake', 'coffee-ice-cream', 'oreo-milkshake', 'cinnamon-roll', 'almond-croissant', 'brownies', 'chocolate-chip-cookies', 'chocolate-waffle'))
insert into public.product_options (product_id, name_ar, name_en, price_delta, sort_order)
select n.id, o.name_ar, o.name_en, n.price * o.factor, o.sort_order
from new n cross join (values
  ('ربع كيلو', 'Quarter kilo', 0, 1), ('نص كيلو', 'Half kilo', 1, 2), ('كيلو', 'One kilo', 3, 3)
) as o (name_ar, name_en, factor, sort_order)
where 'by_weight' = any (n.tags)
  and not exists (select 1 from public.product_options x where x.product_id = n.id)
union all
select n.id, o.name_ar, o.name_en, round(n.price * o.factor / 5) * 5, o.sort_order
from new n cross join (values
  ('صغيرة (٦ أفراد)', 'Small (6 people)', 0.0, 1), ('وسط (١٠ أفراد)', 'Medium (10 people)', 0.6, 2),
  ('كبيرة (١٦ فرد)', 'Large (16 people)', 1.3, 3)
) as o (name_ar, name_en, factor, sort_order)
where 'sized' = any (n.tags)
  and not exists (select 1 from public.product_options x where x.product_id = n.id)
union all
select n.id, o.name_ar, o.name_en, round(n.price * o.factor / 5) * 5, o.sort_order
from new n cross join (values
  ('كوباية سينجل', 'Single cup', 0.0, 1), ('كوباية دبل', 'Double cup', 0.7, 2)
) as o (name_ar, name_en, factor, sort_order)
where 'scoops' = any (n.tags)
  and not exists (select 1 from public.product_options x where x.product_id = n.id);
