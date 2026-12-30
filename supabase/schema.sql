-- MarginFlow Supabase schema
-- Run this entire file in Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'viewer' check (role in ('viewer','admin')),
  created_at timestamptz not null default now()
);

create table if not exists public.resources (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 120),
  url text not null check (url ~* '^https?://'),
  category text not null check (category in ('Affiliate Software & Tools','Digital Products','Online Services','Courses & Learning')),
  description text not null default '',
  featured boolean not null default false,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = ''
as $$
begin
  insert into public.profiles (id, role) values (new.id, 'viewer')
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

create or replace function public.is_marginflow_admin()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid()) and role = 'admin'
  );
$$;

create or replace function public.set_resource_updated_at()
returns trigger language plpgsql set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists set_resources_updated_at on public.resources;
create trigger set_resources_updated_at before update on public.resources
for each row execute procedure public.set_resource_updated_at();

alter table public.profiles enable row level security;
alter table public.resources enable row level security;

-- Explicit grants are required in addition to RLS policies.
grant usage on schema public to anon, authenticated;
grant select on public.resources to anon, authenticated;
grant select, update on public.profiles to authenticated;
grant insert, update, delete on public.resources to authenticated;
grant execute on function public.is_marginflow_admin() to anon, authenticated;

drop policy if exists "Users can read own profile" on public.profiles;
create policy "Users can read own profile" on public.profiles
for select to authenticated using (id = (select auth.uid()) or public.is_marginflow_admin());

drop policy if exists "Admins can manage profiles" on public.profiles;
create policy "Admins can manage profiles" on public.profiles
for update to authenticated using (public.is_marginflow_admin()) with check (public.is_marginflow_admin());

drop policy if exists "Public can read active resources" on public.resources;
create policy "Public can read active resources" on public.resources
for select to anon, authenticated using (is_active = true or public.is_marginflow_admin());

drop policy if exists "Admins can insert resources" on public.resources;
create policy "Admins can insert resources" on public.resources
for insert to authenticated with check (public.is_marginflow_admin());

drop policy if exists "Admins can update resources" on public.resources;
create policy "Admins can update resources" on public.resources
for update to authenticated using (public.is_marginflow_admin()) with check (public.is_marginflow_admin());

drop policy if exists "Admins can delete resources" on public.resources;
create policy "Admins can delete resources" on public.resources
for delete to authenticated using (public.is_marginflow_admin());

-- Keep starter URLs unique so this seed is safe to run more than once.
create unique index if not exists resources_url_unique_idx on public.resources(url);
insert into public.resources (title, url, category, description, featured, is_active)
values
  ('PartnerStack', 'https://partnerstack.com/', 'Affiliate Software & Tools', 'Partner ecosystem and affiliate program management platform.', true, true),
  ('impact.com', 'https://impact.com/', 'Affiliate Software & Tools', 'Partnership management platform for brands and creators.', false, true),
  ('Rewardful', 'https://www.rewardful.com/', 'Affiliate Software & Tools', 'Affiliate and referral tracking for subscription businesses.', false, true),
  ('Gumroad', 'https://gumroad.com/', 'Digital Products', 'Sell digital downloads, memberships, and creator products.', true, true),
  ('Lemon Squeezy', 'https://www.lemonsqueezy.com/', 'Digital Products', 'Platform for selling digital products and software.', false, true),
  ('Canva', 'https://www.canva.com/', 'Online Services', 'Online design and content creation service.', false, true),
  ('ClickUp', 'https://clickup.com/', 'Online Services', 'Project management and team productivity workspace.', true, true),
  ('Coursera', 'https://www.coursera.org/', 'Courses & Learning', 'Online courses and professional learning programs.', false, true),
  ('Udemy', 'https://www.udemy.com/', 'Courses & Learning', 'Marketplace for online courses and skill development.', false, true)
on conflict (url) do nothing;

create index if not exists resources_public_category_idx on public.resources(category) where is_active = true;
create index if not exists resources_featured_idx on public.resources(featured desc);

-- After creating your first admin user through Supabase Authentication,
-- replace the email below with that exact email and run this once:
-- update public.profiles p set role = 'admin'
-- from auth.users u where p.id = u.id and lower(u.email) = lower('YOUR_ADMIN_EMAIL');
