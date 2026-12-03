-- Today's Workout: tables, security rules and image storage.
-- Paste all of this into Supabase > SQL Editor > New query, then click Run.

-- 1) Settings for each account: exercise lists, video links, last values
create table if not exists public.workout_state (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- 2) One row per training day
create table if not exists public.workout_days (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  day text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

-- Each account can only see and change its own rows
alter table public.workout_state enable row level security;
alter table public.workout_days  enable row level security;

drop policy if exists "own state" on public.workout_state;
create policy "own state" on public.workout_state for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "own days" on public.workout_days;
create policy "own days" on public.workout_days for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant select, insert, update, delete on public.workout_state, public.workout_days to authenticated;

-- Keep updated_at current on every save
create or replace function public.touch_updated_at() returns trigger
language plpgsql as $$ begin new.updated_at = now(); return new; end $$;

drop trigger if exists workout_state_touch on public.workout_state;
create trigger workout_state_touch before insert or update on public.workout_state
  for each row execute function public.touch_updated_at();

drop trigger if exists workout_days_touch on public.workout_days;
create trigger workout_days_touch before insert or update on public.workout_days
  for each row execute function public.touch_updated_at();

-- 3) Exercise images: a private folder per account
insert into storage.buckets (id, name, public)
values ('exercise-media', 'exercise-media', false)
on conflict (id) do nothing;

drop policy if exists "own media read" on storage.objects;
create policy "own media read" on storage.objects for select to authenticated
  using (bucket_id = 'exercise-media' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "own media insert" on storage.objects;
create policy "own media insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'exercise-media' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "own media update" on storage.objects;
create policy "own media update" on storage.objects for update to authenticated
  using (bucket_id = 'exercise-media' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "own media delete" on storage.objects;
create policy "own media delete" on storage.objects for delete to authenticated
  using (bucket_id = 'exercise-media' and (storage.foldername(name))[1] = auth.uid()::text);
