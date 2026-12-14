-- Wordly 단어장 동기화용 표 (Supabase SQL Editor에서 한 번만 실행)
-- 사용자마다 한 줄씩, 본인 것만 읽고 쓸 수 있어요. 기존 표(profiles, books 등)는 건드리지 않아요.
create table if not exists public.vocab_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.vocab_data enable row level security;

drop policy if exists "vocab select own" on public.vocab_data;
drop policy if exists "vocab insert own" on public.vocab_data;
drop policy if exists "vocab update own" on public.vocab_data;
drop policy if exists "vocab delete own" on public.vocab_data;

create policy "vocab select own" on public.vocab_data for select using (auth.uid() = user_id);
create policy "vocab insert own" on public.vocab_data for insert with check (auth.uid() = user_id);
create policy "vocab update own" on public.vocab_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "vocab delete own" on public.vocab_data for delete using (auth.uid() = user_id);
