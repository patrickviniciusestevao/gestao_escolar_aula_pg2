-- =====================================================================================================
-- Sistema de Controle de Frequência Escolar — schema do banco (Supabase / PostgreSQL)
-- Etapa 3 do roadmap. Gerado pelo agente; QUEM EXECUTA É O DONO, no SQL Editor do Supabase (etapa 4).
--
-- Como executar: Supabase → SQL Editor → New query → colar este arquivo inteiro → Run.
-- Execute UMA vez, num projeto vazio. Se precisar recomeçar, veja o bloco "RECOMEÇAR" no fim do arquivo.
--
-- Fontes: docs/concepcao.md §3 (tabelas) e docs/permissoes.md (quem pode o quê).
-- Convenções (HARNESS.md): tabelas no plural, colunas no singular, snake_case, PK id_<singular>,
-- constraints uk_ / chk_ / fk_ / idx_. Totais, percentual, conceito e cota NÃO ficam no banco (são calculados no front).
--
-- Ordem do arquivo:
--   1. Tabelas (com chaves e regras de integridade)
--   2. Índices
--   3. Funções auxiliares das políticas (security definer)
--   4. Triggers (perfil automático, proteção do role, conferência de perfis, data de atualização)
--   5. RLS: liga em todas as tabelas e cria as políticas
--   6. Permissões por coluna (GRANT / REVOKE)
--   7. Conferência e "recomeçar" (comentados)
-- =====================================================================================================


-- =====================================================================================================
-- 1. TABELAS
-- `generated always as identity` = o banco numera sozinho (1, 2, 3…); ninguém escolhe o id.
-- `ativo boolean` = situação do cadastro. Preferimos DESATIVAR a excluir, para não perder histórico (D-12).
-- =====================================================================================================

-- profiles: 1 linha por conta de login. A chave é o MESMO uuid de auth.users (relação 1:1).
-- Nome da chave: id_profile (padrão id_<singular>), com valor igual a auth.users.id.
-- Senha e e-mail de login ficam em auth.users (tabela interna do Supabase); aqui guardamos nome, perfil e situação.
create table public.profiles (
  id_profile  uuid        not null,
  nome        text        not null,
  email       text        not null,
  role        text        not null default 'responsavel',
  ativo       boolean     not null default true,
  criado_em   timestamptz not null default now(),
  constraint profiles_pkey           primary key (id_profile),
  constraint fk_profiles_auth_users  foreign key (id_profile) references auth.users (id) on delete cascade,
  constraint uk_profiles_email       unique (email),
  constraint chk_profiles_role       check (role in ('admin', 'professor', 'responsavel')),
  constraint chk_profiles_nome       check (char_length(trim(nome)) between 1 and 120)
);
comment on table public.profiles is 'Contas de acesso (admin, professor, responsavel). 1:1 com auth.users. Aluno não tem conta.';

create table public.turmas (
  id_turma    bigint   generated always as identity,
  nome        text     not null,
  ano_letivo  smallint not null,
  ativo       boolean  not null default true,
  constraint turmas_pkey             primary key (id_turma),
  constraint uk_turmas_nome_ano      unique (nome, ano_letivo),
  constraint chk_turmas_ano_letivo   check (ano_letivo between 2000 and 2100),
  constraint chk_turmas_nome         check (char_length(trim(nome)) between 1 and 60)
);

create table public.disciplinas (
  id_disciplina  bigint  generated always as identity,
  nome           text    not null,
  ativo          boolean not null default true,
  constraint disciplinas_pkey       primary key (id_disciplina),
  constraint uk_disciplinas_nome    unique (nome),
  constraint chk_disciplinas_nome   check (char_length(trim(nome)) between 1 and 80)
);

-- alunos: dado escolar, SEM conta de login (menor de idade). A turma fica direto no aluno (D-09: sem tabela matriculas).
create table public.alunos (
  id_aluno   bigint  generated always as identity,
  nome       text    not null,
  matricula  text    not null,
  id_turma   bigint  not null,
  ativo      boolean not null default true,
  constraint alunos_pkey          primary key (id_aluno),
  constraint uk_alunos_matricula  unique (matricula),
  constraint fk_alunos_turmas     foreign key (id_turma) references public.turmas (id_turma),
  constraint chk_alunos_nome      check (char_length(trim(nome)) between 1 and 120)
);

-- responsaveis_alunos: vínculo N:N responsável ↔ aluno. PK própria; o par não se repete (unique).
create table public.responsaveis_alunos (
  id_responsavel_aluno  bigint  generated always as identity,
  id_responsavel        uuid    not null,
  id_aluno              bigint  not null,
  parentesco            text,
  ativo                 boolean not null default true,
  constraint responsaveis_alunos_pkey          primary key (id_responsavel_aluno),
  constraint uk_responsaveis_alunos_par        unique (id_responsavel, id_aluno),
  constraint fk_responsaveis_alunos_profiles   foreign key (id_responsavel) references public.profiles (id_profile),
  constraint fk_responsaveis_alunos_alunos     foreign key (id_aluno) references public.alunos (id_aluno)
);

-- ofertas: turma + disciplina + professor, com aulas previstas e % máximo de faltas (D-11: antiga professores_turmas).
create table public.ofertas (
  id_oferta              bigint       generated always as identity,
  id_turma               bigint       not null,
  id_disciplina          bigint       not null,
  id_professor           uuid         not null,
  aulas_previstas        integer      not null,
  percentual_max_faltas  numeric(5,2) not null default 25,
  ativo                  boolean      not null default true,
  constraint ofertas_pkey                   primary key (id_oferta),
  constraint uk_ofertas_turma_disciplina    unique (id_turma, id_disciplina),
  constraint fk_ofertas_turmas              foreign key (id_turma) references public.turmas (id_turma),
  constraint fk_ofertas_disciplinas         foreign key (id_disciplina) references public.disciplinas (id_disciplina),
  constraint fk_ofertas_profiles            foreign key (id_professor) references public.profiles (id_profile),
  constraint chk_ofertas_aulas_previstas    check (aulas_previstas > 0),
  constraint chk_ofertas_percentual         check (percentual_max_faltas between 0 and 100)
);

-- aulas: cada aula dada numa oferta. A "ordem" permite mais de uma aula no mesmo dia.
-- Sem coluna de situação: a aula só é gravada junto com a chamada completa (D-13).
create table public.aulas (
  id_aula    bigint      generated always as identity,
  id_oferta  bigint      not null,
  data       date        not null,
  ordem      smallint    not null default 1,
  conteudo   text,
  criado_em  timestamptz not null default now(),
  constraint aulas_pkey                primary key (id_aula),
  constraint uk_aulas_oferta_data_ordem unique (id_oferta, data, ordem),
  constraint fk_aulas_ofertas          foreign key (id_oferta) references public.ofertas (id_oferta),
  constraint chk_aulas_ordem           check (ordem between 1 and 10)
);

-- frequencias: presença (true) ou falta (false) de um aluno numa aula. 1 registro por aluno por aula (unique).
-- Se a aula for excluída (D-18), as frequências dela vão junto (on delete cascade).
create table public.frequencias (
  id_frequencia  bigint      generated always as identity,
  id_aula        bigint      not null,
  id_aluno       bigint      not null,
  presente       boolean     not null,
  atualizado_em  timestamptz not null default now(),
  constraint frequencias_pkey         primary key (id_frequencia),
  constraint uk_frequencias_aula_aluno unique (id_aula, id_aluno),
  constraint fk_frequencias_aulas     foreign key (id_aula) references public.aulas (id_aula) on delete cascade,
  constraint fk_frequencias_alunos    foreign key (id_aluno) references public.alunos (id_aluno)
);

-- ocorrencias: registros pedagógicos do professor sobre um aluno; a oferta é opcional.
create table public.ocorrencias (
  id_ocorrencia  bigint      generated always as identity,
  id_aluno       bigint      not null,
  id_professor   uuid        not null,
  id_oferta      bigint,
  data           date        not null default current_date,
  tipo           text        not null,
  titulo         text        not null,
  descricao      text        not null,
  criado_em      timestamptz not null default now(),
  constraint ocorrencias_pkey          primary key (id_ocorrencia),
  constraint fk_ocorrencias_alunos     foreign key (id_aluno) references public.alunos (id_aluno),
  constraint fk_ocorrencias_profiles   foreign key (id_professor) references public.profiles (id_profile),
  constraint fk_ocorrencias_ofertas    foreign key (id_oferta) references public.ofertas (id_oferta),
  constraint chk_ocorrencias_tipo      check (tipo in ('advertencia', 'observacao', 'comunicado', 'elogio')),
  constraint chk_ocorrencias_titulo    check (char_length(trim(titulo)) between 1 and 120),
  constraint chk_ocorrencias_descricao check (char_length(trim(descricao)) between 1 and 2000)
);

-- mensagens: conversa professor ↔ responsável, sempre no contexto de um aluno (D-10: sem tabela conversas).
-- lida_em nulo = ainda não lida.
create table public.mensagens (
  id_mensagem      bigint      generated always as identity,
  id_aluno         bigint      not null,
  id_remetente     uuid        not null,
  id_destinatario  uuid        not null,
  conteudo         text        not null,
  enviada_em       timestamptz not null default now(),
  lida_em          timestamptz,
  constraint mensagens_pkey                primary key (id_mensagem),
  constraint fk_mensagens_alunos           foreign key (id_aluno) references public.alunos (id_aluno),
  constraint fk_mensagens_remetente        foreign key (id_remetente) references public.profiles (id_profile),
  constraint fk_mensagens_destinatario     foreign key (id_destinatario) references public.profiles (id_profile),
  constraint chk_mensagens_conteudo        check (char_length(trim(conteudo)) between 1 and 2000),
  constraint chk_mensagens_participantes   check (id_remetente <> id_destinatario)
);


-- =====================================================================================================
-- 2. ÍNDICES
-- Os "unique" acima já criam índices. Aqui entram as chaves estrangeiras mais consultadas pelas políticas e telas.
-- =====================================================================================================
create index idx_alunos_id_turma                   on public.alunos (id_turma);
create index idx_responsaveis_alunos_id_aluno      on public.responsaveis_alunos (id_aluno);
create index idx_ofertas_id_professor              on public.ofertas (id_professor);
create index idx_ofertas_id_disciplina             on public.ofertas (id_disciplina);
create index idx_frequencias_id_aluno              on public.frequencias (id_aluno);
create index idx_ocorrencias_id_aluno              on public.ocorrencias (id_aluno);
create index idx_ocorrencias_id_professor          on public.ocorrencias (id_professor);
create index idx_mensagens_id_aluno                on public.mensagens (id_aluno);
create index idx_mensagens_id_remetente            on public.mensagens (id_remetente);
create index idx_mensagens_id_destinatario         on public.mensagens (id_destinatario);


-- =====================================================================================================
-- 3. FUNÇÕES AUXILIARES DAS POLÍTICAS
-- `security definer`: a função roda com o dono do banco, então consegue olhar ofertas e vínculos mesmo
--   quando quem chamou não pode ler essas tabelas inteiras (e evita política chamando política em loop).
-- `set search_path = ''`: obriga a escrever public.tabela, impedindo que alguém "troque" a tabela por outra.
-- `stable`: não altera nada; o banco pode reaproveitar o resultado dentro da mesma consulta.
-- Toda função confere o perfil ATIVO de quem chama (regra G3: conta desativada não vê nada).
-- =====================================================================================================

-- Perfil de quem está logado, só se a conta estiver ativa (senão devolve null).
create function public.meu_role()
returns text
language sql stable security definer set search_path = ''
as $$
  select p.role from public.profiles p
  where p.id_profile = auth.uid() and p.ativo;
$$;

create function public.is_admin()
returns boolean
language sql stable security definer set search_path = ''
as $$
  select coalesce(public.meu_role() = 'admin', false);
$$;

-- Sou o professor desta oferta (ativa)?
create function public.e_professor_da_oferta(p_id_oferta bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.meu_role() = 'professor' and exists (
    select 1 from public.ofertas o
    where o.id_oferta = p_id_oferta and o.ativo and o.id_professor = auth.uid()
  );
$$;

-- Sou o professor da oferta desta aula?
create function public.e_professor_da_aula(p_id_aula bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.aulas au
    where au.id_aula = p_id_aula and public.e_professor_da_oferta(au.id_oferta)
  );
$$;

-- Dou aula (oferta ativa) na turma deste aluno (ativo)?
create function public.e_professor_do_aluno(p_id_aluno bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.meu_role() = 'professor' and exists (
    select 1
    from public.alunos a
    join public.ofertas o on o.id_turma = a.id_turma
    where a.id_aluno = p_id_aluno and a.ativo and o.ativo and o.id_professor = auth.uid()
  );
$$;

-- Tenho vínculo ativo com este aluno (ativo)?
create function public.e_responsavel_do_aluno(p_id_aluno bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.meu_role() = 'responsavel' and exists (
    select 1
    from public.responsaveis_alunos ra
    join public.alunos a on a.id_aluno = ra.id_aluno
    where ra.id_aluno = p_id_aluno and ra.ativo and a.ativo and ra.id_responsavel = auth.uid()
  );
$$;

-- Tenho algum filho (vínculo ativo) nesta turma? Usado para o responsável ver as ofertas da turma.
create function public.e_responsavel_na_turma(p_id_turma bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.meu_role() = 'responsavel' and exists (
    select 1
    from public.responsaveis_alunos ra
    join public.alunos a on a.id_aluno = ra.id_aluno
    where a.id_turma = p_id_turma and ra.ativo and a.ativo and ra.id_responsavel = auth.uid()
  );
$$;

-- A oferta (ativa) é da turma de algum filho meu? Usado para o responsável ver as aulas.
create function public.e_responsavel_da_oferta(p_id_oferta bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.ofertas o
    where o.id_oferta = p_id_oferta and o.ativo and public.e_responsavel_na_turma(o.id_turma)
  );
$$;

-- Posso lançar a frequência deste aluno nesta aula? (aula minha E aluno ativo da turma da oferta)
create function public.pode_lancar_frequencia(p_id_aula bigint, p_id_aluno bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select public.meu_role() = 'professor' and exists (
    select 1
    from public.aulas au
    join public.ofertas o on o.id_oferta = au.id_oferta
    join public.alunos a  on a.id_turma = o.id_turma
    where au.id_aula = p_id_aula and a.id_aluno = p_id_aluno
      and a.ativo and o.ativo and o.id_professor = auth.uid()
  );
$$;

-- Posso conversar com p_id_outro sobre este aluno?
-- Professor → responsável ativo do aluno; responsável → professor ativo de uma oferta ativa da turma do aluno.
create function public.pode_conversar(p_id_outro uuid, p_id_aluno bigint)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select
    (public.e_professor_do_aluno(p_id_aluno) and exists (
       select 1
       from public.responsaveis_alunos ra
       join public.profiles p on p.id_profile = ra.id_responsavel
       where ra.id_aluno = p_id_aluno and ra.id_responsavel = p_id_outro and ra.ativo
         and p.ativo and p.role = 'responsavel'))
    or
    (public.e_responsavel_do_aluno(p_id_aluno) and exists (
       select 1
       from public.alunos a
       join public.ofertas o  on o.id_turma = a.id_turma
       join public.profiles p on p.id_profile = o.id_professor
       where a.id_aluno = p_id_aluno and o.id_professor = p_id_outro and o.ativo
         and p.ativo and p.role = 'professor'));
$$;

-- p_id_profile é alguém com quem eu posso conversar sobre algum aluno? (para ler o NOME do interlocutor em profiles)
create function public.e_interlocutor(p_id_profile uuid)
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1
    from public.responsaveis_alunos ra
    join public.alunos a  on a.id_aluno = ra.id_aluno
    join public.ofertas o on o.id_turma = a.id_turma
    where ra.ativo and a.ativo and o.ativo
      and (
        (public.meu_role() = 'professor'   and o.id_professor = auth.uid() and ra.id_responsavel = p_id_profile)
        or
        (public.meu_role() = 'responsavel' and ra.id_responsavel = auth.uid() and o.id_professor = p_id_profile)
      )
  );
$$;

-- Só usuários logados podem chamar estas funções (as políticas rodam como o usuário logado).
revoke execute on function
  public.meu_role(), public.is_admin(), public.e_professor_da_oferta(bigint), public.e_professor_da_aula(bigint),
  public.e_professor_do_aluno(bigint), public.e_responsavel_do_aluno(bigint), public.e_responsavel_na_turma(bigint),
  public.e_responsavel_da_oferta(bigint), public.pode_lancar_frequencia(bigint, bigint), public.pode_conversar(uuid, bigint),
  public.e_interlocutor(uuid)
from public, anon;
grant execute on function
  public.meu_role(), public.is_admin(), public.e_professor_da_oferta(bigint), public.e_professor_da_aula(bigint),
  public.e_professor_do_aluno(bigint), public.e_responsavel_do_aluno(bigint), public.e_responsavel_na_turma(bigint),
  public.e_responsavel_da_oferta(bigint), public.pode_lancar_frequencia(bigint, bigint), public.pode_conversar(uuid, bigint),
  public.e_interlocutor(uuid)
to authenticated;


-- =====================================================================================================
-- 4. TRIGGERS
-- Trigger = função que o banco executa sozinho antes/depois de um insert ou update.
-- =====================================================================================================

-- 4.1 Perfil automático: toda conta criada em auth.users ganha uma linha em profiles.
-- O role vem de raw_app_meta_data, que SÓ o servidor preenche (painel do Supabase / Edge Function);
-- o usuário não consegue escolher. Sem role válido → nasce 'responsavel', que sem vínculos não vê nada.
-- Com o plano B (D-16), o admin depois completa nome e perfil na aplicação.
create function public.criar_profile_novo_usuario()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  insert into public.profiles (id_profile, nome, email, role)
  values (
    new.id,
    coalesce(nullif(trim(new.raw_user_meta_data ->> 'nome'), ''), split_part(new.email, '@', 1)),
    new.email,
    case
      when new.raw_app_meta_data ->> 'role' in ('admin', 'professor', 'responsavel')
        then new.raw_app_meta_data ->> 'role'
      else 'responsavel'
    end
  );
  return new;
end;
$$;

create trigger trg_auth_users_criar_profile
  after insert on auth.users
  for each row execute function public.criar_profile_novo_usuario();

-- 4.2 Ninguém (nem o admin) altera o PRÓPRIO role ou o PRÓPRIO ativo (regra G4).
-- No SQL Editor, auth.uid() é nulo: por isso o dono consegue promover o 1º admin por SQL (etapa 5).
create function public.proteger_profile()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if new.id_profile is distinct from old.id_profile then
    raise exception 'Não é permitido trocar o id do perfil.';
  end if;
  if old.id_profile = auth.uid()
     and (new.role is distinct from old.role or new.ativo is distinct from old.ativo) then
    raise exception 'Você não pode alterar o seu próprio perfil de acesso nem a sua situação.';
  end if;
  return new;
end;
$$;

create trigger trg_profiles_proteger
  before update on public.profiles
  for each row execute function public.proteger_profile();

-- 4.3 Vínculo responsável–aluno só com conta de perfil 'responsavel'.
create function public.conferir_role_responsavel()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if not exists (select 1 from public.profiles where id_profile = new.id_responsavel and role = 'responsavel') then
    raise exception 'A conta escolhida não tem o perfil responsável.';
  end if;
  return new;
end;
$$;

create trigger trg_responsaveis_alunos_conferir_role
  before insert or update of id_responsavel on public.responsaveis_alunos
  for each row execute function public.conferir_role_responsavel();

-- 4.4 Oferta só com conta de perfil 'professor'.
create function public.conferir_role_professor()
returns trigger
language plpgsql security definer set search_path = ''
as $$
begin
  if not exists (select 1 from public.profiles where id_profile = new.id_professor and role = 'professor') then
    raise exception 'A conta escolhida não tem o perfil professor.';
  end if;
  return new;
end;
$$;

create trigger trg_ofertas_conferir_role
  before insert or update of id_professor on public.ofertas
  for each row execute function public.conferir_role_professor();

-- 4.5 Data da última correção da frequência.
create function public.marcar_atualizado_em()
returns trigger
language plpgsql set search_path = ''
as $$
begin
  new.atualizado_em := now();
  return new;
end;
$$;

create trigger trg_frequencias_atualizado_em
  before update on public.frequencias
  for each row execute function public.marcar_atualizado_em();

-- Funções de trigger não precisam ser chamadas pela API.
revoke execute on function
  public.criar_profile_novo_usuario(), public.proteger_profile(), public.conferir_role_responsavel(),
  public.conferir_role_professor(), public.marcar_atualizado_em()
from public, anon, authenticated;


-- =====================================================================================================
-- 5. RLS (Row Level Security)
-- Com RLS ligado e SEM política, ninguém lê nem grava nada. Cada política abaixo LIBERA um caso.
-- `using`      = quais linhas existentes a pessoa enxerga / pode alterar ou excluir.
-- `with check` = como a linha precisa ficar depois do insert/update.
-- Todas são `to authenticated`: visitante sem login (anon) não recebe nenhuma linha (G2).
-- Não há políticas de DELETE, exceto em aulas (D-18): o resto se desativa (G6).
-- O admin não tem políticas em aulas, frequencias, ocorrencias e mensagens (G7).
-- =====================================================================================================
alter table public.profiles            enable row level security;
alter table public.turmas              enable row level security;
alter table public.disciplinas         enable row level security;
alter table public.alunos              enable row level security;
alter table public.responsaveis_alunos enable row level security;
alter table public.ofertas             enable row level security;
alter table public.aulas               enable row level security;
alter table public.frequencias         enable row level security;
alter table public.ocorrencias         enable row level security;
alter table public.mensagens           enable row level security;

-- profiles ---------------------------------------------------------------------------------------------
-- Ler: o próprio perfil (mesmo desativado, para a tela mostrar "conta desativada"), o admin lê todos,
-- e professor/responsável leem o nome de quem podem chamar na conversa.
create policy profiles_select on public.profiles
  for select to authenticated
  using (id_profile = auth.uid() or public.is_admin() or public.e_interlocutor(id_profile));

-- Editar: só o admin (e o trigger 4.2 impede mexer no próprio role/ativo). Sem insert (vem do trigger 4.1) e sem delete.
create policy profiles_update_admin on public.profiles
  for update to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- turmas e disciplinas -----------------------------------------------------------------------------------
-- Catálogo sem dado pessoal: qualquer usuário ativo lê; só o admin grava.
create policy turmas_select on public.turmas
  for select to authenticated using (public.meu_role() is not null);
create policy turmas_insert_admin on public.turmas
  for insert to authenticated with check (public.is_admin());
create policy turmas_update_admin on public.turmas
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

create policy disciplinas_select on public.disciplinas
  for select to authenticated using (public.meu_role() is not null);
create policy disciplinas_insert_admin on public.disciplinas
  for insert to authenticated with check (public.is_admin());
create policy disciplinas_update_admin on public.disciplinas
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

-- alunos -------------------------------------------------------------------------------------------------
create policy alunos_select on public.alunos
  for select to authenticated
  using (public.is_admin() or public.e_professor_do_aluno(id_aluno) or public.e_responsavel_do_aluno(id_aluno));
create policy alunos_insert_admin on public.alunos
  for insert to authenticated with check (public.is_admin());
create policy alunos_update_admin on public.alunos
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

-- responsaveis_alunos ------------------------------------------------------------------------------------
-- O professor lê os vínculos dos seus alunos para saber com quem pode conversar.
create policy responsaveis_alunos_select on public.responsaveis_alunos
  for select to authenticated
  using (
    public.is_admin()
    or (id_responsavel = auth.uid() and public.meu_role() = 'responsavel')
    or public.e_professor_do_aluno(id_aluno)
  );
create policy responsaveis_alunos_insert_admin on public.responsaveis_alunos
  for insert to authenticated with check (public.is_admin());
create policy responsaveis_alunos_update_admin on public.responsaveis_alunos
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

-- ofertas ------------------------------------------------------------------------------------------------
create policy ofertas_select on public.ofertas
  for select to authenticated
  using (
    public.is_admin()
    or (id_professor = auth.uid() and public.meu_role() = 'professor')
    or public.e_responsavel_na_turma(id_turma)
  );
create policy ofertas_insert_admin on public.ofertas
  for insert to authenticated with check (public.is_admin());
create policy ofertas_update_admin on public.ofertas
  for update to authenticated using (public.is_admin()) with check (public.is_admin());

-- aulas --------------------------------------------------------------------------------------------------
create policy aulas_select on public.aulas
  for select to authenticated
  using (public.e_professor_da_oferta(id_oferta) or public.e_responsavel_da_oferta(id_oferta));
create policy aulas_insert_professor on public.aulas
  for insert to authenticated with check (public.e_professor_da_oferta(id_oferta));
create policy aulas_update_professor on public.aulas
  for update to authenticated
  using (public.e_professor_da_oferta(id_oferta))
  with check (public.e_professor_da_oferta(id_oferta));
-- D-18: o professor pode excluir uma aula registrada por engano (as frequências vão junto, pelo cascade).
create policy aulas_delete_professor on public.aulas
  for delete to authenticated using (public.e_professor_da_oferta(id_oferta));

-- frequencias --------------------------------------------------------------------------------------------
create policy frequencias_select on public.frequencias
  for select to authenticated
  using (public.e_professor_da_aula(id_aula) or public.e_responsavel_do_aluno(id_aluno));
create policy frequencias_insert_professor on public.frequencias
  for insert to authenticated with check (public.pode_lancar_frequencia(id_aula, id_aluno));
create policy frequencias_update_professor on public.frequencias
  for update to authenticated
  using (public.pode_lancar_frequencia(id_aula, id_aluno))
  with check (public.pode_lancar_frequencia(id_aula, id_aluno));

-- ocorrencias --------------------------------------------------------------------------------------------
-- D-19: o professor lê só as ocorrências que ELE registrou. O responsável lê as dos filhos.
create policy ocorrencias_select on public.ocorrencias
  for select to authenticated
  using (
    (id_professor = auth.uid() and public.meu_role() = 'professor')
    or public.e_responsavel_do_aluno(id_aluno)
  );
create policy ocorrencias_insert_professor on public.ocorrencias
  for insert to authenticated
  with check (
    id_professor = auth.uid()
    and public.e_professor_do_aluno(id_aluno)
    and (id_oferta is null or public.e_professor_da_oferta(id_oferta))
  );
-- D-15: edita as próprias; não exclui (sem política de delete).
create policy ocorrencias_update_professor on public.ocorrencias
  for update to authenticated
  using (id_professor = auth.uid() and public.meu_role() = 'professor')
  with check (
    id_professor = auth.uid()
    and public.e_professor_do_aluno(id_aluno)
    and (id_oferta is null or public.e_professor_da_oferta(id_oferta))
  );

-- mensagens ----------------------------------------------------------------------------------------------
-- Só remetente e destinatário leem (o admin não participa).
create policy mensagens_select on public.mensagens
  for select to authenticated
  using (
    public.meu_role() in ('professor', 'responsavel')
    and (id_remetente = auth.uid() or id_destinatario = auth.uid())
  );
-- Enviar: sempre em meu nome, ainda não lida, e para alguém ligado ao mesmo aluno.
create policy mensagens_insert on public.mensagens
  for insert to authenticated
  with check (
    id_remetente = auth.uid()
    and lida_em is null
    and public.pode_conversar(id_destinatario, id_aluno)
  );
-- Marcar como lida: só quem recebeu. A seção 6 libera apenas a coluna lida_em.
create policy mensagens_update_destinatario on public.mensagens
  for update to authenticated
  using (id_destinatario = auth.uid() and public.meu_role() is not null)
  with check (id_destinatario = auth.uid());


-- =====================================================================================================
-- 6. PERMISSÕES POR COLUNA
-- O RLS escolhe as LINHAS; o GRANT escolhe as TABELAS e COLUNAS. Sem GRANT o banco responde
-- "permission denied" antes de olhar o RLS. Não dependemos do acesso automático do Supabase (que pode
-- vir desligado em projetos novos): liberamos as tabelas para "authenticated" e fechamos as colunas.
-- (Correção da etapa 3a — migration 001 / R-015.)
-- =====================================================================================================

-- Pessoa logada pode usar as tabelas; o RLS decide em quais linhas.
grant select, insert, update, delete on
  public.profiles, public.turmas, public.disciplinas, public.alunos, public.responsaveis_alunos,
  public.ofertas, public.aulas, public.frequencias, public.ocorrencias, public.mensagens
to authenticated;
grant usage, select on all sequences in schema public to authenticated;

-- Visitante sem login não tem acesso a nenhuma tabela da aplicação (reforça G2).
revoke all on all tables in schema public from anon;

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


-- =====================================================================================================
-- 7. CONFERÊNCIA (rode depois, se quiser) e RECOMEÇAR
-- =====================================================================================================

-- Todas as tabelas devem aparecer com rls_ligado = true:
-- select tablename, rowsecurity as rls_ligado from pg_tables where schemaname = 'public' order by tablename;

-- Quantidade de políticas por tabela:
-- select tablename, count(*) from pg_policies where schemaname = 'public' group by tablename order by tablename;

-- RECOMEÇAR (apaga TUDO o que este arquivo criou, inclusive os dados). Só use num projeto de teste:
-- drop trigger if exists trg_auth_users_criar_profile on auth.users;
-- drop table if exists public.mensagens, public.ocorrencias, public.frequencias, public.aulas, public.ofertas,
--   public.responsaveis_alunos, public.alunos, public.disciplinas, public.turmas, public.profiles cascade;
-- drop function if exists public.meu_role(), public.is_admin(), public.e_professor_da_oferta(bigint),
--   public.e_professor_da_aula(bigint), public.e_professor_do_aluno(bigint), public.e_responsavel_do_aluno(bigint),
--   public.e_responsavel_na_turma(bigint), public.e_responsavel_da_oferta(bigint),
--   public.pode_lancar_frequencia(bigint, bigint), public.pode_conversar(uuid, bigint), public.e_interlocutor(uuid),
--   public.criar_profile_novo_usuario(), public.proteger_profile(), public.conferir_role_responsavel(),
--   public.conferir_role_professor(), public.marcar_atualizado_em();
