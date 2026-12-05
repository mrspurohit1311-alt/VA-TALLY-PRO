-- VA TALLY PRO v2 cloud storage
-- Run this in Supabase SQL Editor. Never put a service_role key in the browser app.
create table if not exists public.va_company_data (
  owner_id uuid not null references auth.users(id) on delete cascade,
  company_key text not null,
  company_name text not null,
  payload jsonb not null default '{"parties":[],"vouchers":[],"items":[]}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (owner_id, company_key)
);

alter table public.va_company_data enable row level security;

drop policy if exists "Users can read own VA company data" on public.va_company_data;
create policy "Users can read own VA company data"
on public.va_company_data for select
to authenticated using (auth.uid() = owner_id);

drop policy if exists "Users can insert own VA company data" on public.va_company_data;
create policy "Users can insert own VA company data"
on public.va_company_data for insert
to authenticated with check (auth.uid() = owner_id);

drop policy if exists "Users can update own VA company data" on public.va_company_data;
create policy "Users can update own VA company data"
on public.va_company_data for update
to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

grant select, insert, update on public.va_company_data to authenticated;
