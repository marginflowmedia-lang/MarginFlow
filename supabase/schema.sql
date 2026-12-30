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
  select exists (select 1 from public.profiles where id = (select auth.uid()) and role = 'admin');
$$;

alter table public.profiles enable row level security;
alter table public.resources enable row level security;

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

create index if not exists resources_public_category_idx on public.resources(category) where is_active = true;
create index if not exists resources_featured_idx on public.resources(featured desc);

-- After creating your first admin user through Supabase Authentication,
-- replace the email below with that exact email and run this once:
-- update public.profiles p set role = 'admin'
-- from auth.users u where p.id = u.id and lower(u.email) = lower('YOUR_ADMIN_EMAIL');
