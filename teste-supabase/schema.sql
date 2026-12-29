-- Novo armazenamento, separado das tabelas anteriores do projeto.
create table public.gd_estoques (
  user_id uuid primary key references auth.users(id) on delete cascade,
  revisao integer not null default 0 check (revisao >= 0),
  dados jsonb not null default '{"financeiro":[],"clientes":[],"lixeira":[],"fornecedores":[],"precosHistorico":[],"produtos":[],"movimentos":[],"reposicoes":[]}'::jsonb,
  constraint gd_estoques_dados_validos check (
    jsonb_typeof(dados) = 'object'
    and dados ?& array['financeiro','clientes','lixeira','fornecedores','precosHistorico','produtos','movimentos','reposicoes']
    and (dados - array['financeiro','clientes','lixeira','fornecedores','precosHistorico','produtos','movimentos','reposicoes']) = '{}'::jsonb
    and jsonb_typeof(dados->'financeiro') = 'array'
    and jsonb_typeof(dados->'clientes') = 'array'
    and jsonb_typeof(dados->'lixeira') = 'array'
    and jsonb_typeof(dados->'fornecedores') = 'array'
    and jsonb_typeof(dados->'precosHistorico') = 'array'
    and jsonb_typeof(dados->'produtos') = 'array'
    and jsonb_typeof(dados->'movimentos') = 'array'
    and jsonb_typeof(dados->'reposicoes') = 'array'
  )
);
alter table public.gd_estoques enable row level security;
revoke all on table public.gd_estoques from public, anon, authenticated;
grant select, insert, update on table public.gd_estoques to authenticated;
create policy gd_estoques_ler on public.gd_estoques
  for select to authenticated using ((select auth.uid()) = user_id);
create policy gd_estoques_criar on public.gd_estoques
  for insert to authenticated with check ((select auth.uid()) = user_id and revisao = 0);
create policy gd_estoques_editar on public.gd_estoques
  for update to authenticated using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
-- Impede trocar proprietário ou ignorar a revisão, inclusive por chamadas REST diretas.
create function public.gd_validar_revisao() returns trigger
language plpgsql security invoker set search_path = '' as $$
begin
  if new.user_id is distinct from old.user_id or new.revisao::bigint <> old.revisao::bigint + 1 then
    raise exception 'Revisão inválida ou alteração de proprietário';
  end if;
  return new;
end;
$$;
revoke all on function public.gd_validar_revisao() from public, anon, authenticated;
create trigger gd_validar_revisao before update on public.gd_estoques
  for each row execute function public.gd_validar_revisao();
