-- =====================================================================================================
-- MIGRATION 001 — Permissões (GRANT) das tabelas para usuários logados
-- Projeto: Sistema de Controle de Frequência Escolar · Relatório: docs/relatorios/R-015
--
-- POR QUE ESTE ARQUIVO EXISTE
-- Depois do login, o site mostrou "permission denied for table profiles".
-- O schema.sql supunha que o Supabase já dá acesso às tabelas novas para o papel "authenticated"
-- (qualquer pessoa logada) e só fechava colunas. Neste projeto esse acesso automático não existe,
-- então o banco recusa a consulta ANTES de olhar o RLS.
--
-- DUAS CAMADAS (as duas são necessárias):
--   GRANT = o papel pode usar a TABELA e quais COLUNAS (sem GRANT → "permission denied").
--   RLS   = quais LINHAS cada pessoa vê ou altera (sem política que permita → lista vazia / bloqueio).
-- Liberar o GRANT para "authenticated" NÃO abre os dados: o RLS, ligado em todas as tabelas,
-- continua decidindo linha a linha conforme o perfil (admin, professor, responsavel).
--
-- COMO EXECUTAR (dono): Supabase → SQL Editor → New query → colar TUDO → Run.
-- Pode rodar mais de uma vez sem problema (GRANT/REVOKE repetidos não quebram nada).
-- =====================================================================================================

-- 1) Pessoa logada pode ler, inserir, alterar e excluir nas tabelas da aplicação.
--    O RLS de cada tabela é quem diz SE e EM QUAIS linhas isso é permitido.
grant select, insert, update, delete on
  public.profiles,
  public.turmas,
  public.disciplinas,
  public.alunos,
  public.responsaveis_alunos,
  public.ofertas,
  public.aulas,
  public.frequencias,
  public.ocorrencias,
  public.mensagens
to authenticated;

-- 2) Ids "generated always as identity" usam uma sequência por trás; liberar o uso evita erro no INSERT.
grant usage, select on all sequences in schema public to authenticated;

-- 3) Refaz as travas por COLUNA do schema.sql (seção 6). O "grant update" acima liberou a tabela
--    inteira; aqui voltamos a permitir só as colunas que podem mudar.

-- profiles: o admin altera nome, perfil e situação. O e-mail é o login: muda no painel do Supabase.
revoke update on public.profiles from authenticated;
grant  update (nome, role, ativo) on public.profiles to authenticated;

-- aulas: corrige data, ordem e conteúdo, sem trocar de oferta.
revoke update on public.aulas from authenticated;
grant  update (data, ordem, conteudo) on public.aulas to authenticated;

-- frequencias: na correção só muda presente/ausente (aula e aluno ficam).
revoke update on public.frequencias from authenticated;
grant  update (presente) on public.frequencias to authenticated;

-- ocorrencias: não troca aluno nem autor.
revoke update on public.ocorrencias from authenticated;
grant  update (id_oferta, data, tipo, titulo, descricao) on public.ocorrencias to authenticated;

-- mensagens: ninguém altera conteúdo, remetente ou destinatário; só marca como lida.
revoke update on public.mensagens from authenticated;
grant  update (lida_em) on public.mensagens to authenticated;

-- 4) Visitante sem login continua sem acesso a nenhuma tabela (reforça G2).
revoke all on all tables in schema public from anon;


-- =====================================================================================================
-- CONFERÊNCIA (opcional): deve listar as 10 tabelas com SELECT para authenticated e nenhuma para anon.
-- =====================================================================================================
-- select table_name, grantee, string_agg(privilege_type, ', ' order by privilege_type) as privilegios
-- from information_schema.role_table_grants
-- where table_schema = 'public' and grantee in ('authenticated', 'anon')
-- group by table_name, grantee
-- order by table_name, grantee;
