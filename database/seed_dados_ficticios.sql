-- =====================================================================================================
-- Dados FICTÍCIOS para as aulas e para os testes de RLS — etapa 5 do roadmap.
-- Gerado pelo agente; QUEM EXECUTA É O DONO, no SQL Editor do Supabase, DEPOIS do schema.sql.
--
-- Nenhum dado real: os alunos da escola são menores de idade (HARNESS, regra 4).
-- Os e-mails usam o domínio reservado example.com (não pertence a ninguém e não recebe e-mail).
--
-- ANTES DE EXECUTAR — criar as 6 contas no painel (o cadastro público está desligado, D-16):
--   Supabase → Authentication → Users → Add user → Create new user
--   (e-mail abaixo, uma senha de teste escolhida por você, marcar "Auto Confirm User").
--   NÃO coloque as senhas no repositório.
--
--   admin@example.com            → vira o 1º admin (promovido por este script)
--   prof.ana@example.com         → professora A (turma 6º Ano A)
--   prof.bruno@example.com       → professor B (turma 7º Ano B)
--   resp.carla@example.com       → responsável A (filhos em turmas diferentes)
--   resp.daniel@example.com      → responsável B (um dos filhos é compartilhado com a Carla)
--   resp.inativo@example.com     → conta desativada (para o teste T14)
--
-- Cada conta criada ganha um profile automático como 'responsavel' (trigger do schema).
-- Este script completa nome e perfil, promove o admin e cria turmas, disciplinas, alunos, ofertas e vínculos.
--
-- Pode rodar mais de uma vez: os inserts usam "on conflict do nothing" (não duplicam).
-- O SQL Editor roda como dono do banco, por isso não passa pelo RLS (é o jeito certo de semear dados).
-- =====================================================================================================


-- 0. Conferência: as 6 contas precisam existir antes ------------------------------------------------
do $$
declare
  faltando text;
begin
  select string_agg(e, ', ') into faltando
  from unnest(array[
    'admin@example.com', 'prof.ana@example.com', 'prof.bruno@example.com',
    'resp.carla@example.com', 'resp.daniel@example.com', 'resp.inativo@example.com'
  ]) as e
  where not exists (select 1 from public.profiles p where p.email = e);

  if faltando is not null then
    raise exception 'Crie primeiro estas contas em Authentication → Users → Add user: %', faltando;
  end if;
end;
$$;


-- 1. Perfis: nome, perfil e situação; promoção do 1º admin ---------------------------------------------
-- No SQL Editor auth.uid() é nulo, então o trigger que impede mudar o próprio role não bloqueia aqui.
update public.profiles as p
set nome = v.nome, role = v.role, ativo = v.ativo
from (values
  ('admin@example.com',        'Secretaria Escolar (teste)', 'admin',       true),
  ('prof.ana@example.com',     'Ana Teste Professora',       'professor',   true),
  ('prof.bruno@example.com',   'Bruno Teste Professor',      'professor',   true),
  ('resp.carla@example.com',   'Carla Teste Responsável',    'responsavel', true),
  ('resp.daniel@example.com',  'Daniel Teste Responsável',   'responsavel', true),
  ('resp.inativo@example.com', 'Conta Inativa Teste',        'responsavel', false)
) as v (email, nome, role, ativo)
where p.email = v.email;


-- 2. Turmas e disciplinas ------------------------------------------------------------------------------
insert into public.turmas (nome, ano_letivo) values
  ('6º Ano A', 2026),
  ('7º Ano B', 2026)
on conflict (nome, ano_letivo) do nothing;

insert into public.disciplinas (nome) values
  ('Matemática'), ('Língua Portuguesa'), ('Ciências'), ('História')
on conflict (nome) do nothing;


-- 3. Alunos (nomes claramente fictícios) ---------------------------------------------------------------
insert into public.alunos (nome, matricula, id_turma, ativo)
select v.nome, v.matricula, t.id_turma, v.ativo
from (values
  ('Aluno Fictício Alfa',    'TESTE-2026-001', '6º Ano A', true),
  ('Aluna Fictícia Beta',    'TESTE-2026-002', '6º Ano A', true),
  ('Aluno Fictício Gama',    'TESTE-2026-003', '6º Ano A', true),
  ('Aluna Fictícia Delta',   'TESTE-2026-004', '6º Ano A', true),
  ('Aluno Fictício Épsilon', 'TESTE-2026-005', '7º Ano B', true),
  ('Aluna Fictícia Zeta',    'TESTE-2026-006', '7º Ano B', true),
  ('Aluno Fictício Eta',     'TESTE-2026-007', '7º Ano B', true),
  ('Aluna Fictícia Teta',    'TESTE-2026-008', '7º Ano B', false)  -- aluno desativado: some das listas
) as v (nome, matricula, turma, ativo)
join public.turmas t on t.nome = v.turma and t.ano_letivo = 2026
on conflict (matricula) do nothing;


-- 4. Ofertas: professora A só no 6º A; professor B só no 7º B (base dos testes T01–T04) ------------------
-- História usa 20% de faltas para mostrar que o percentual é configurável por oferta.
insert into public.ofertas (id_turma, id_disciplina, id_professor, aulas_previstas, percentual_max_faltas)
select t.id_turma, d.id_disciplina, p.id_profile, v.aulas_previstas, v.percentual
from (values
  ('6º Ano A', 'Matemática',        'prof.ana@example.com',   80, 25.00),
  ('6º Ano A', 'Língua Portuguesa', 'prof.ana@example.com',   80, 25.00),
  ('7º Ano B', 'Ciências',          'prof.bruno@example.com', 60, 25.00),
  ('7º Ano B', 'História',          'prof.bruno@example.com', 40, 20.00)
) as v (turma, disciplina, email, aulas_previstas, percentual)
join public.turmas t      on t.nome = v.turma and t.ano_letivo = 2026
join public.disciplinas d on d.nome = v.disciplina
join public.profiles p    on p.email = v.email
on conflict (id_turma, id_disciplina) do nothing;


-- 5. Vínculos responsável ↔ aluno ----------------------------------------------------------------------
--   Carla  → Alfa (6º A) e Épsilon (7º B): um responsável com filhos em turmas diferentes.
--   Daniel → Alfa (6º A) e Beta (6º A):    o Alfa tem DOIS responsáveis.
--   Inativo → Gama: mesmo vinculado, a conta desativada não vê nada (T14).
insert into public.responsaveis_alunos (id_responsavel, id_aluno, parentesco)
select p.id_profile, a.id_aluno, v.parentesco
from (values
  ('resp.carla@example.com',   'TESTE-2026-001', 'Mãe'),
  ('resp.carla@example.com',   'TESTE-2026-005', 'Mãe'),
  ('resp.daniel@example.com',  'TESTE-2026-001', 'Pai'),
  ('resp.daniel@example.com',  'TESTE-2026-002', 'Pai'),
  ('resp.inativo@example.com', 'TESTE-2026-003', 'Tio')
) as v (email, matricula, parentesco)
join public.profiles p on p.email = v.email
join public.alunos a   on a.matricula = v.matricula
on conflict (id_responsavel, id_aluno) do nothing;


-- 6. Conferência (deve mostrar 6 perfis, 2 turmas, 4 disciplinas, 8 alunos, 4 ofertas e 5 vínculos) -------
select 'profiles' as tabela, count(*) as linhas from public.profiles
union all select 'turmas',              count(*) from public.turmas
union all select 'disciplinas',         count(*) from public.disciplinas
union all select 'alunos',              count(*) from public.alunos
union all select 'ofertas',             count(*) from public.ofertas
union all select 'responsaveis_alunos', count(*) from public.responsaveis_alunos;
