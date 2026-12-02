# Concepção — Sistema de Controle de Frequência Escolar

> **Status: validada pelo PO/SM em 02/12/2026** (itens 1 a 3 do Prompt 1). Relatório: [R-002](relatorios/R-002_2026-11-30_concepcao.md).
> As propostas P-02 a P-09 foram aceitas como sugerido (decisões D-09 a D-16 em [decisoes.md](decisoes.md)).
> Itens 4 a 6: [permissoes.md](permissoes.md), [telas-e-rotas.md](telas-e-rotas.md) e [ambiente.md](ambiente.md).

Fluxo: ideia → problema → usuários → perfis → funcionalidades → entidades → relacionamentos.

## 1. Visão

**Problema em uma frase:** a frequência escolar é registrada de forma dispersa, e as famílias só descobrem que o aluno está perto
do limite de faltas quando já é tarde.

**Público:** escola fictícia de ensino básico, com professores, famílias e a secretaria (administrador).

| Perfil | Papel em uma frase |
| --- | --- |
| `admin` | Cadastra pessoas, turmas e vínculos. Não lança frequência nem lê mensagens. |
| `professor` | Registra aulas, presenças, faltas e ocorrências das próprias turmas e conversa com os responsáveis. |
| `responsavel` | Acompanha frequência, cota de faltas e ocorrências dos filhos vinculados e conversa com os professores. |

O **aluno** é só um dado: não tem login, senha nem tela, porque é menor de idade e quem acompanha por ele é o responsável.

**Objetivo:** aplicação web responsiva, com login real, dados no PostgreSQL e **autorização garantida no banco (RLS)**.

**Fora do escopo:** acesso de alunos; cadastro público; chat em tempo real, push, e-mail, WhatsApp e anexos; notas, boletim e pagamentos;
app nativo; relatórios avançados; dados reais.

## 2. Funcionalidades (histórias de usuário)

Origem: **P** = ideia inicial do professor · **A1** mensagens · **A2** conceito · **A3** cota de faltas · **A4** ocorrências (contribuições dos alunos) · **M** = moderação (perfil admin).

### Autenticação e acesso
| # | História | Aula | Origem | Critérios de aceite essenciais |
| --- | --- | --- | --- | --- |
| H01 | Como **qualquer usuário**, quero entrar com e-mail e senha numa única tela, para chegar ao meu painel. | SEG | P/M | Redireciona conforme o `role` real do banco. Mensagem clara para senha errada. Sem tela de cadastro público. |
| H02 | Como **qualquer usuário**, quero sair do sistema, para proteger minha conta. | SEG | M | Sessão encerrada, volta ao login. |
| H03 | Como **usuário desativado**, devo ser impedido de usar o sistema. | SEG | M | `ativo = false` → front mostra "conta desativada" e o RLS não devolve dados. |
| H04 | Como **usuário**, ao abrir a rota de outro perfil, quero ver "acesso negado". | SEG | M | Rota protegida no React **e** leitura negada no banco. |

### Administrador
| # | História | Aula | Origem | Critérios de aceite essenciais |
| --- | --- | --- | --- | --- |
| H05 | Como **admin**, quero cadastrar, editar e desativar **professores**. | SEG | M | Nome, e-mail, situação. E-mail único. Desativa em vez de excluir. |
| H06 | Como **admin**, quero cadastrar, editar e desativar **responsáveis**. | SEG | M | Idem; conta criada no painel do Supabase e completada na aplicação (D-16). |
| H07 | Como **admin**, quero cadastrar, editar e desativar **alunos** numa turma. | SEG | M | Nome, matrícula única, turma, situação. |
| H08 | Como **admin**, quero **vincular responsáveis a alunos**. | SEG | M | N:N, sem vínculo duplicado, vínculo pode ser desativado. |
| H09 | Como **admin**, quero manter **turmas e disciplinas**. | SEG | M | Interface simples; pode começar com dados fictícios via SQL. |
| H10 | Como **admin**, quero criar **ofertas** (turma + disciplina + professor) com aulas previstas e % máximo de faltas. | SEG | M/A3 | Uma oferta por turma+disciplina; padrão 25%; aulas previstas > 0. |
| H11 | Como **admin**, quero ver indicadores de cadastros. | QUA | M | Só contagens, sem dados pedagógicos. |

### Professor
| # | História | Aula | Origem | Critérios de aceite essenciais |
| --- | --- | --- | --- | --- |
| H12 | Como **professor**, quero ver só **minhas ofertas e alunos**. | SEG | P | Outro professor não vê as minhas turmas (teste negativo). |
| H13 | Como **professor**, quero **registrar uma aula** (data e ordem) e marcar cada aluno presente/ausente. | SEG | P | Não marcado ≠ falta. Botão "todos presentes". Só salva com todos marcados. Mais de uma aula por dia (ordem). |
| H14 | Como **professor**, quero **corrigir** a frequência de uma aula minha. | SEG | P | 1 registro por aluno por aula; indicadores atualizam. |
| H15 | Como **professor**, quero consultar o **histórico** por aluno, oferta e período. | SEG | P | Filtro de datas; só minhas ofertas. |
| H16 | Como **professor**, quero ver **percentual e conceito** de cada aluno. | QUA | A2 | Faixas da tabela 3.4; texto + cor; "Sem registros". |
| H17 | Como **professor**, quero ver a **cota de faltas** de cada aluno. | QUA | A3 | Previstas, presenças, faltas, limite, restantes, excedentes, alerta. |
| H18 | Como **professor**, quero **registrar ocorrências**. | QUA | A4 | Só alunos das minhas ofertas; data, tipo, título, descrição; oferta opcional. |
| H19 | Como **professor**, quero **trocar mensagens** com os responsáveis dos meus alunos. | QUA | A1 | Contexto pelo aluno; não lidas; botão "Atualizar". |

### Responsável
| # | História | Aula | Origem | Critérios de aceite essenciais |
| --- | --- | --- | --- | --- |
| H20 | Como **responsável**, quero ver **só os meus filhos vinculados**. | SEG | P | Outro responsável não vê meus filhos (teste negativo). |
| H21 | Como **responsável**, quero ver o **histórico de presenças e faltas** por disciplina. | SEG | P | Lista por data, somente leitura. |
| H22 | Como **responsável**, quero ver **percentual, conceito e cota** com alertas. | QUA | A2/A3 | Mesmo cálculo do professor; não diz "reprovado". |
| H23 | Como **responsável**, quero ver as **ocorrências** dos meus filhos. | QUA | A4 | Ordem cronológica; somente leitura. |
| H24 | Como **responsável**, quero **trocar mensagens** com os professores dos meus filhos. | QUA | A1 | Só professores de ofertas da turma do filho; marca como lida ao abrir. |

**Dependências:** H01 e `profiles` antes de tudo → H07–H10 antes de H12/H13 → H13 antes de H16/H17/H22 → H08 e H10 antes de H19/H24.

**Risco de tempo:** a segunda-feira está pesada. O maior risco é criar contas pela Edge Function (H05/H06) — plano B em P-09.

## 3. Modelo de dados

### Simplificações (12 → 10 tabelas)
| Referência | Decisão | Preserva | Perde |
| --- | --- | --- | --- |
| `matriculas` | Vira `alunos.id_turma` (1:N) | vínculo aluno–turma | histórico de troca de turma |
| `conversas` | Removida; `mensagens` guarda remetente, destinatário e aluno | contexto, isolamento, lida/não lida | — |
| `professores_turmas` | Renomeada para `ofertas` | os mesmos dados | — |

### Entidades
IDs `bigint generated always as identity` (exceto `profiles`). "Situação" = `ativo boolean default true`.

**`profiles`** — `id_profile uuid` PK e FK → `auth.users.id` (on delete cascade) · `nome text` not null · `email text` not null unique ·
`role text` check in (`admin`,`professor`,`responsavel`) · `ativo boolean` · `criado_em timestamptz default now()`

> **Por que `id_profile`?** Segue `id_nome_entidade` (singular de *profiles*) e tem **o mesmo valor** de `auth.users.id` (1:1).
> Nas políticas RLS, `auth.uid()` é comparado direto com `id_profile`, `id_professor` ou `id_responsavel`.

**`turmas`** — `id_turma` PK · `nome text` · `ano_letivo smallint` check 2000–2100 · `ativo` · unique (`nome`, `ano_letivo`)

**`disciplinas`** — `id_disciplina` PK · `nome text` unique · `ativo`

**`alunos`** — `id_aluno` PK · `nome text` · `matricula text` unique · `id_turma` FK → turmas · `ativo`

**`responsaveis_alunos`** — `id_responsavel_aluno` PK · `id_responsavel uuid` FK → profiles (role responsavel, por trigger) · `id_aluno` FK → alunos ·
`parentesco text` opcional · `ativo` · unique (`id_responsavel`, `id_aluno`)

**`ofertas`** — `id_oferta` PK · `id_turma` FK · `id_disciplina` FK · `id_professor uuid` FK → profiles (role professor, por trigger) ·
`aulas_previstas integer` check > 0 · `percentual_max_faltas numeric(5,2)` default 25 check 0–100 · `ativo` · unique (`id_turma`, `id_disciplina`)

**`aulas`** — `id_aula` PK · `id_oferta` FK · `data date` · `ordem smallint` default 1 check 1–10 · `conteudo text` opcional · `criado_em` ·
unique (`id_oferta`, `data`, `ordem`)

**`frequencias`** — `id_frequencia` PK · `id_aula` FK (on delete cascade) · `id_aluno` FK · `presente boolean not null` · `atualizado_em` ·
unique (`id_aula`, `id_aluno`)

**`ocorrencias`** — `id_ocorrencia` PK · `id_aluno` FK · `id_professor uuid` FK (autor) · `id_oferta` FK opcional · `data date default current_date` ·
`tipo text` check in (`advertencia`,`observacao`,`comunicado`,`elogio`) · `titulo text` · `descricao text` · `criado_em`

**`mensagens`** — `id_mensagem` PK · `id_aluno` FK (contexto) · `id_remetente uuid` FK · `id_destinatario uuid` FK ·
`conteudo text` check 1–2000 caracteres · `enviada_em timestamptz default now()` · `lida_em timestamptz` (null = não lida) ·
check (`id_remetente <> id_destinatario`)

**Não armazenado:** senhas (Supabase Auth); totais, percentual, conceito e cota (calculados a partir de `frequencias` e `ofertas`).

### Relacionamentos
- **1:1** `auth.users` ↔ `profiles`
- **1:N** turmas → alunos · turmas → ofertas · disciplinas → ofertas · professor → ofertas · ofertas → aulas · aulas → frequencias ·
  alunos → frequencias · alunos → ocorrencias · alunos → mensagens
- **N:N** responsável ↔ aluno (`responsaveis_alunos`) · professor ↔ turma ↔ disciplina (`ofertas`) · aluno ↔ aula (`frequencias`)

```mermaid
erDiagram
    AUTH_USERS ||--|| PROFILES : "1:1 (mesmo uuid)"
    PROFILES ||--o{ RESPONSAVEIS_ALUNOS : "responsável"
    ALUNOS ||--o{ RESPONSAVEIS_ALUNOS : "acompanhado por"
    TURMAS ||--o{ ALUNOS : "contém"
    TURMAS ||--o{ OFERTAS : "tem"
    DISCIPLINAS ||--o{ OFERTAS : "ofertada em"
    PROFILES ||--o{ OFERTAS : "leciona (professor)"
    OFERTAS ||--o{ AULAS : "registra"
    AULAS ||--o{ FREQUENCIAS : "possui"
    ALUNOS ||--o{ FREQUENCIAS : "recebe"
    ALUNOS ||--o{ OCORRENCIAS : "sobre"
    PROFILES ||--o{ OCORRENCIAS : "autor (professor)"
    OFERTAS |o--o{ OCORRENCIAS : "contexto opcional"
    ALUNOS ||--o{ MENSAGENS : "contexto"
    PROFILES ||--o{ MENSAGENS : "remetente / destinatário"

    PROFILES {
        uuid id_profile PK "= auth.users.id"
        text nome
        text email UK
        text role "admin | professor | responsavel"
        boolean ativo
    }
    TURMAS {
        bigint id_turma PK
        text nome
        smallint ano_letivo
        boolean ativo
    }
    DISCIPLINAS {
        bigint id_disciplina PK
        text nome UK
        boolean ativo
    }
    ALUNOS {
        bigint id_aluno PK
        text nome
        text matricula UK
        bigint id_turma FK
        boolean ativo
    }
    RESPONSAVEIS_ALUNOS {
        bigint id_responsavel_aluno PK
        uuid id_responsavel FK
        bigint id_aluno FK
        text parentesco
        boolean ativo
    }
    OFERTAS {
        bigint id_oferta PK
        bigint id_turma FK
        bigint id_disciplina FK
        uuid id_professor FK
        integer aulas_previstas
        numeric percentual_max_faltas
        boolean ativo
    }
    AULAS {
        bigint id_aula PK
        bigint id_oferta FK
        date data
        smallint ordem
        text conteudo
    }
    FREQUENCIAS {
        bigint id_frequencia PK
        bigint id_aula FK
        bigint id_aluno FK
        boolean presente
    }
    OCORRENCIAS {
        bigint id_ocorrencia PK
        bigint id_aluno FK
        uuid id_professor FK
        bigint id_oferta FK "opcional"
        date data
        text tipo
        text titulo
        text descricao
    }
    MENSAGENS {
        bigint id_mensagem PK
        bigint id_aluno FK
        uuid id_remetente FK
        uuid id_destinatario FK
        text conteudo
        timestamptz enviada_em
        timestamptz lida_em
    }
```

### `profiles` × `auth.users`
- `auth.users` (interno do Supabase) guarda e-mail e senha; o front não lê nem altera.
- `profiles` guarda nome, perfil e situação, com **a mesma chave** (1:1).
- Um **trigger** cria o `profile` quando a conta é criada. O `role` vem de `raw_app_meta_data`, que **só o servidor** (Edge Function / painel)
  consegue preencher; sem ele, nasce `responsavel` — que, sem vínculos, não vê nada. O **primeiro admin** é promovido via SQL.

### Por que o aluno não tem conta
Menor de idade, fora do escopo de acesso. Fica em `alunos`, sem `auth.users`; os responsáveis vinculados veem por ele.
`mensagens.id_aluno` é só o **contexto** da conversa.

### Como os vínculos sustentam o RLS (detalhe em [permissoes.md](permissoes.md))
| Quem | Pode ver um aluno quando… |
| --- | --- |
| professor | existe `oferta` ativa com `id_professor = auth.uid()` e `id_turma = aluno.id_turma` |
| responsável | existe `responsaveis_alunos` ativo com `id_responsavel = auth.uid()` e aquele `id_aluno` |
| mensagem | remetente = `auth.uid()`, e um participante é professor do aluno e o outro é responsável por ele |

Funções `security definer`: ver [permissoes.md](permissoes.md) §2.

### Conferência do exemplo didático
80 previstas, 60 registradas, 48 presenças, 12 faltas → **80% (Regular)**; limite = piso(80 × 25 / 100) = **20**; restantes = **8**;
cota consumida 12/20 = 60% → alerta **normal**.
