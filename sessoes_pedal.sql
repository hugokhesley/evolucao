-- Tabela de sessões da ergométrica (rodar no SQL Editor do Supabase do evolução)
create table if not exists public.sessoes_pedal (
  id                uuid primary key default gen_random_uuid(),
  user_id           uuid not null default auth.uid() references auth.users(id) on delete cascade,
  inicio            timestamptz not null,
  fim               timestamptz not null,
  duracao_ativa_seg integer not null,
  rpm_medio         numeric(5,1),
  rpm_max           integer,
  voltas            integer,
  tempo_zona_seg    integer,
  meta_min          integer,
  origem            text default 'ergometrica',
  amostras          jsonb,
  created_at        timestamptz default now()
);

create index if not exists sessoes_pedal_user_inicio on public.sessoes_pedal (user_id, inicio desc);

alter table public.sessoes_pedal enable row level security;

create policy "ler minhas sessoes"    on public.sessoes_pedal for select using (auth.uid() = user_id);
create policy "criar minhas sessoes"  on public.sessoes_pedal for insert with check (auth.uid() = user_id);
create policy "apagar minhas sessoes" on public.sessoes_pedal for delete using (auth.uid() = user_id);
