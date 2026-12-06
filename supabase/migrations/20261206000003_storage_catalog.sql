-- Public bucket for catalog images (categories/, products/, offers/).
-- Public buckets serve files by URL without a select policy; uploads are done
-- with the service role only, so no insert/update policies are created.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('catalog', 'catalog', true, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do nothing;
