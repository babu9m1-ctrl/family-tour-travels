-- Avoid unnecessary SECURITY DEFINER privileges on the public admin-status wrapper.
-- The underlying private.is_site_admin() function performs the protected lookup.
create or replace function public.is_site_admin()
returns boolean
language sql
stable
set search_path to ''
as $function$
  select private.is_site_admin();
$function$;

revoke execute on function public.is_site_admin() from anon;
grant execute on function public.is_site_admin() to authenticated;
