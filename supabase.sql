-- Rumo Beta 1.0 · esquema do banco de dados
-- Cole este arquivo inteiro no SQL Editor do Supabase e clique em Run.

-- 1) Tarefas: uma linha por tarefa, o conteúdo fica no campo "data".
create table if not exists public.tasks (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id         text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

-- 2) Configurações de cada pessoa (dias do amarelo e do vermelho, contagem de ações).
create table if not exists public.settings (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

-- 3) Feedbacks enviados pela aba Feedback.
create table if not exists public.feedback (
  id          bigint generated always as identity primary key,
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  email       text,
  kind        text not null check (kind in ('ideia', 'problema', 'elogio')),
  message     text not null check (char_length(message) between 3 and 2000),
  app_version text,
  created_at  timestamptz not null default now()
);

-- Segurança: cada pessoa só enxerga e altera os próprios dados.
alter table public.tasks    enable row level security;
alter table public.settings enable row level security;
alter table public.feedback enable row level security;

drop policy if exists "tasks: so o dono" on public.tasks;
create policy "tasks: so o dono" on public.tasks
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "settings: so o dono" on public.settings;
create policy "settings: so o dono" on public.settings
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

-- Feedback: cada pessoa envia e lê os seus. Você lê todos no painel do Supabase (Table Editor > feedback).
drop policy if exists "feedback: enviar" on public.feedback;
create policy "feedback: enviar" on public.feedback
  for insert to authenticated
  with check (user_id = (select auth.uid()));

drop policy if exists "feedback: ler os seus" on public.feedback;
create policy "feedback: ler os seus" on public.feedback
  for select to authenticated
  using (user_id = (select auth.uid()));
