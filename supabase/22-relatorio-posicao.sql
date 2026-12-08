-- CruzInvest: o relatório agendado por e-mail passa a ler a posição atual da carteira do administrador.
-- O app (só a conta de administrador) grava aqui um resumo da carteira CRIPTOGRAFADO com a "chave de leitura do
-- relatório" (informada em Ajustes no app). O banco guarda só texto cifrado. O relatório busca esse texto pela
-- função relatorio_posicao, que exige a mesma chave de acesso do 21-relatorio-copia.sql, e o decifra.
-- Rode uma vez no Supabase: painel do projeto -> SQL Editor -> New query -> colar -> Run. Pode rodar de novo.
-- Precisa do 15-acesso-por-app.sql (função cruzon_eh_admin) e do 21-relatorio-copia.sql (chave de acesso).

create table if not exists public.invest_relatorio (
  user_id uuid primary key references auth.users(id) on delete cascade,
  box text not null,
  atualizado_em timestamptz not null default now()
);
alter table public.invest_relatorio enable row level security;

drop policy if exists "relatorio: dono le"      on public.invest_relatorio;
drop policy if exists "relatorio: admin grava"  on public.invest_relatorio;
drop policy if exists "relatorio: admin altera" on public.invest_relatorio;
drop policy if exists "relatorio: dono apaga"   on public.invest_relatorio;
create policy "relatorio: dono le"      on public.invest_relatorio for select using (auth.uid() = user_id);
create policy "relatorio: admin grava"  on public.invest_relatorio for insert with check (auth.uid() = user_id and public.cruzon_eh_admin());
create policy "relatorio: admin altera" on public.invest_relatorio for update using (auth.uid() = user_id and public.cruzon_eh_admin()) with check (auth.uid() = user_id and public.cruzon_eh_admin());
create policy "relatorio: dono apaga"   on public.invest_relatorio for delete using (auth.uid() = user_id);

-- o app pergunta se a conta é de administrador para mostrar a opção em Ajustes
create or replace function public.relatorio_sou_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select public.cruzon_eh_admin();
$$;
revoke all on function public.relatorio_sou_admin() from public;
grant execute on function public.relatorio_sou_admin() to authenticated;

-- o relatório lê o resumo cifrado mais recente de um administrador, só com a chave de acesso do relatório
create or replace function public.relatorio_posicao(chave text)
returns table(box text, atualizado_em timestamptz) language sql stable security definer set search_path = public as $$
  select r.box, r.atualizado_em
  from public.invest_relatorio r
  join public.perfis p on p.id = r.user_id and p.papel = 'admin'
  join public.config_app c on c.id = 1
  where c.relatorio_chave is not null and length(c.relatorio_chave) >= 24
    and c.relatorio_chave <> 'COLE_A_CHAVE' and c.relatorio_chave = chave
  order by r.atualizado_em desc
  limit 1;
$$;
revoke all on function public.relatorio_posicao(text) from public;
grant execute on function public.relatorio_posicao(text) to anon, authenticated;
