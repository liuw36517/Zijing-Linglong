-- 紫荆玲珑小说：Supabase 云端书目（仅元数据，不保存或分发小说正文）
-- 在 Supabase SQL Editor 以项目所有者身份执行。公开 anon key 不是管理员权限。
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.catalog (
  id uuid primary key default gen_random_uuid(),
  title text not null check (length(title) between 1 and 240),
  author text not null default '作者未详' check (length(author) <= 240),
  region text not null default 'CN' check (region in ('CN','JP','KR','EU')),
  genre text not null default '其他' check (length(genre) <= 80),
  description text not null default '' check (length(description) <= 4000),
  cover_url text not null default '' check (length(cover_url) <= 2048),
  rights_confirmed boolean not null default false check (rights_confirmed = true),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create or replace function public.is_catalog_admin()
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.admin_users where user_id = (select auth.uid()))
$$;
revoke all on function public.is_catalog_admin() from public;
grant execute on function public.is_catalog_admin() to authenticated;

alter table public.admin_users enable row level security;
alter table public.catalog enable row level security;
revoke all on public.admin_users from anon, authenticated;
revoke all on public.catalog from anon, authenticated;
grant select on public.catalog to anon, authenticated;
grant insert, update, delete on public.catalog to authenticated;

drop policy if exists "public can read catalog metadata" on public.catalog;
create policy "public can read catalog metadata" on public.catalog for select to anon, authenticated using (true);
drop policy if exists "admins manage catalog metadata" on public.catalog;
create policy "admins manage catalog metadata" on public.catalog for all to authenticated
  using (public.is_catalog_admin()) with check (public.is_catalog_admin());

-- 添加管理员：先让目标用户通过 Supabase Auth 注册/登录，再由项目所有者执行：
-- insert into public.admin_users (user_id) values ('填入 Auth 用户 UUID');
-- 管理员只有书目元数据 CRUD 权限；该 schema 不建立全文存储或下载表。
