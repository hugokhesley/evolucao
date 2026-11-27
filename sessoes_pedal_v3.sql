-- Atualização do painel de pedal (rodar uma vez no SQL Editor do Supabase).
-- Inclui as colunas da v2 e da v3; pode rodar mesmo que já tenha rodado a v2.
alter table public.sessoes_pedal
  add column if not exists atividade     text,
  add column if not exists distancia_km  numeric(7,3),
  add column if not exists vel_media_kmh numeric(5,1),
  add column if not exists carga_media   numeric(3,1),
  add column if not exists pontos        integer,
  add column if not exists rota          text,
  add column if not exists esforco       smallint,
  add column if not exists bpm_medio     smallint,
  add column if not exists bpm_max       smallint;
