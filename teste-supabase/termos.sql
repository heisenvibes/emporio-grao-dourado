-- Registros de ciência do aviso de privacidade e aceite dos termos, por versão.
-- A data é determinada pelo servidor; não é possível alterá-la pelo cliente.
create table public.gd_aceites_privacidade (
  user_id uuid not null references auth.users(id) on delete cascade,
  versao text not null check (versao in ('2026-12-29-v2')),
  aceito_em timestamptz not null default now(),
  primary key (user_id, versao)
);
alter table public.gd_aceites_privacidade enable row level security;
revoke all on public.gd_aceites_privacidade from public, anon, authenticated;
grant select on public.gd_aceites_privacidade to authenticated;
grant insert (user_id, versao) on public.gd_aceites_privacidade to authenticated;
create policy gd_aceites_ler on public.gd_aceites_privacidade for select to authenticated
  using ((select auth.uid()) = user_id);
create policy gd_aceites_registrar on public.gd_aceites_privacidade for insert to authenticated
  with check ((select auth.uid()) = user_id);
