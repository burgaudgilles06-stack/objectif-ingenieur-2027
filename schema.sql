-- Proposition pour Supabase, non déployée. Exécuter uniquement dans un projet de test.
create table public.study_sessions (
 user_id uuid not null references auth.users(id) on delete cascade,
 session_id text not null,
 scheduled_date date not null,
 completed boolean not null default false,
 grade numeric check (grade between 0 and 20),
 notes text not null default '',
 revision bigint not null default 1,
 updated_at timestamptz not null default now(),
 primary key(user_id, session_id)
);
alter table public.study_sessions enable row level security;
create policy own_sessions on public.study_sessions for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create table public.attempts (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 exercise_id text not null,
 response jsonb not null,
 grade numeric check (grade between 0 and 20),
 created_at timestamptz not null default now()
);
alter table public.attempts enable row level security;
create policy own_attempts on public.attempts for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
-- Le service de synchronisation devra vérifier les révisions de manière atomique.
