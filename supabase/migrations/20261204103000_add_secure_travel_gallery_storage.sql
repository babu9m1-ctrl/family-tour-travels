-- Public read access for gallery images; only authenticated site admins may upload,
-- replace, or delete files in this bucket.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('travel-gallery','travel-gallery',true,8388608,array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public=true,file_size_limit=8388608,allowed_mime_types=array['image/jpeg','image/png','image/webp','image/gif'];

drop policy if exists "Public can view travel gallery images" on storage.objects;
create policy "Public can view travel gallery images" on storage.objects
for select to public using (bucket_id='travel-gallery');

drop policy if exists "Admins can upload travel gallery images" on storage.objects;
create policy "Admins can upload travel gallery images" on storage.objects
for insert to authenticated with check (bucket_id='travel-gallery' and (select private.is_site_admin()));

drop policy if exists "Admins can update travel gallery images" on storage.objects;
create policy "Admins can update travel gallery images" on storage.objects
for update to authenticated using (bucket_id='travel-gallery' and (select private.is_site_admin()))
with check (bucket_id='travel-gallery' and (select private.is_site_admin()));

drop policy if exists "Admins can delete travel gallery images" on storage.objects;
create policy "Admins can delete travel gallery images" on storage.objects
for delete to authenticated using (bucket_id='travel-gallery' and (select private.is_site_admin()));
