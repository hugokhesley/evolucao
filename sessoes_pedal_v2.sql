-- Atualização v2: atividade, distância e velocidade estimadas (rodar uma vez no SQL Editor do Supabase)
alter table public.sessoes_pedal
  add column if not exists atividade     text,
  add column if not exists distancia_km  numeric(7,3),
  add column if not exists vel_media_kmh numeric(5,1),
  add column if not exists carga_media   numeric(3,1);
