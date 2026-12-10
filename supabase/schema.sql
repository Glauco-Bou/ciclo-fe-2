-- Execute no SQL Editor do seu projeto Supabase.
create table if not exists public.cycle_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  record_date date not null,
  flow text,
  symptoms text,
  mood text,
  notes text,
  created_at timestamptz not null default now(),
  unique(user_id, record_date)
);
alter table public.cycle_records enable row level security;
create policy "Usuária vê somente seus registros"
on public.cycle_records for select using (auth.uid() = user_id);
create policy "Usuária cria somente seus registros"
on public.cycle_records for insert with check (auth.uid() = user_id);
create policy "Usuária atualiza somente seus registros"
on public.cycle_records for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Usuária apaga somente seus registros"
on public.cycle_records for delete using (auth.uid() = user_id);
