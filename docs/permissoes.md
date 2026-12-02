# Permissões — quem pode fazer o quê, e como o banco garante

> **Status: validada pelo dono em 02/12/2026; implementada em [`database/schema.sql`](../database/schema.sql) (etapa 3)** (item 4 do Prompt 1). Relatório: [R-006](relatorios/R-006_2026-12-02_permissoes-telas-rotas.md).
> Base: modelo de dados de [concepcao.md](concepcao.md) §3 e as decisões D-09 a D-16 em [decisoes.md](decisoes.md).

## A ideia em uma frase
**Quem protege o dado é o banco.** O React esconde menus e bloqueia rotas, mas qualquer pessoa com a chave pública pode chamar a API do
Supabase direto. Por isso cada tabela tem **RLS** (Row Level Security): o PostgreSQL só devolve, grava ou altera as linhas que a política permite.

## 1. Regras gerais (valem para todas as tabelas)

| # | Regra | Como o banco garante |
|---|---|---|
| G1 | RLS ligado em **todas** as 10 tabelas; sem política = nada liberado | `alter table … enable row level security` |
| G2 | Só usuário logado acessa; visitante (`anon`) não lê nada | políticas só para o papel `authenticated` |
| G3 | Conta desativada (`ativo = false`) não lê nem grava dado nenhum, só o próprio perfil (para a tela mostrar "conta desativada") | toda função auxiliar começa conferindo `ativo` de quem chama |
| G4 | Ninguém escolhe ou altera o próprio `role` nem o próprio `ativo`, nem o admin (evita se trancar fora do sistema) | trigger `before update` em `profiles` |
| G5 | Ninguém cria `profiles` pela API: o perfil nasce do trigger em `auth.users` | sem política de `insert` em `profiles` |
| G6 | **Sem exclusão física** de cadastros: desativa (`ativo = false`) | sem política de `delete` (única exceção: aula registrada por engano, D-18) |
| G7 | O admin **não** lê nem grava aulas, frequências, ocorrências e mensagens (acesso mínimo, Prompt 1 §2) | essas tabelas não têm política para o admin |
| G8 | Totais, percentual, conceito e cota não ficam no banco: são calculados no front a partir das linhas que o RLS já liberou (D-14) | — |

## 2. Funções auxiliares (`security definer`, `set search_path = ''`)

As políticas ficam curtas porque chamam estas funções. `security definer` faz a função rodar com o dono do banco, então ela consegue
consultar `ofertas` e `responsaveis_alunos` mesmo quando quem chamou não pode ler essas tabelas inteiras (e evita política chamando política em loop).

| Função | Devolve `true` quando… |
|---|---|
| `meu_role()` | (devolve texto) o `role` de `auth.uid()`, **só se** o perfil estiver ativo; senão `null` |
| `is_admin()` | `meu_role() = 'admin'` |
| `e_professor_da_oferta(id_oferta)` | a oferta está ativa e `id_professor = auth.uid()` (professor ativo) |
| `e_professor_da_aula(id_aula)` | a aula é de uma oferta minha |
| `e_professor_do_aluno(id_aluno)` | existe oferta ativa minha na turma do aluno (aluno ativo) |
| `e_responsavel_do_aluno(id_aluno)` | existe vínculo ativo em `responsaveis_alunos` meu com esse aluno (responsável ativo) |
| `e_responsavel_na_turma(id_turma)` | tenho filho (vínculo ativo) nessa turma |
| `e_responsavel_da_oferta(id_oferta)` | a oferta ativa é da turma de um filho meu |
| `pode_lancar_frequencia(id_aula, id_aluno)` | a aula é minha **e** o aluno ativo é da turma da oferta |
| `pode_conversar(id_outro, id_aluno)` | um é professor do aluno e o outro é responsável ativo pelo aluno, nos dois sentidos |
| `e_interlocutor(id_profile)` | posso conversar com essa pessoa sobre algum aluno (para ler o nome dela) |

## 3. Matriz entidade × ação × perfil

Legenda: ✅ pode · ❌ não pode · 🔗 só com vínculo ativo (descrito na coluna "Regra no banco").

| Tabela | Ação | admin | professor | responsável | Regra no banco (RLS / trigger) |
|---|---|---|---|---|---|
| **profiles** | ler | ✅ todos | 🔗 o próprio + responsáveis dos seus alunos | 🔗 o próprio + professores dos seus filhos | `id_profile = auth.uid() or is_admin() or` `e_interlocutor(id_profile)` |
| | criar | ❌ (pela API) | ❌ | ❌ | só o trigger de `auth.users` (G5); conta criada no painel do Supabase (D-16) |
| | editar | ✅ nome, role, ativo (o e-mail é o login: muda no painel do Supabase) | ❌ | ❌ | `update` só com `is_admin()` e só nas colunas `nome`, `role`, `ativo`; trigger impede mexer no próprio `role`/`ativo` (G4) |
| | excluir | ❌ | ❌ | ❌ | desativar (G6) |
| **turmas** · **disciplinas** | ler | ✅ | ✅ | ✅ | qualquer usuário ativo (`meu_role() is not null`): é catálogo, sem dado pessoal |
| | criar / editar | ✅ | ❌ | ❌ | `is_admin()` |
| | excluir | ❌ | ❌ | ❌ | desativar |
| **alunos** | ler | ✅ | 🔗 alunos das turmas das suas ofertas | 🔗 só os filhos vinculados | `is_admin() or e_professor_do_aluno(id_aluno) or e_responsavel_do_aluno(id_aluno)` |
| | criar / editar | ✅ | ❌ | ❌ | `is_admin()` |
| | excluir | ❌ | ❌ | ❌ | desativar |
| **responsaveis_alunos** | ler | ✅ | 🔗 vínculos dos seus alunos (saber com quem falar) | 🔗 os próprios vínculos | `is_admin() or id_responsavel = auth.uid() or e_professor_do_aluno(id_aluno)` |
| | criar / editar | ✅ | ❌ | ❌ | `is_admin()`; trigger confere que `id_responsavel` tem `role = 'responsavel'`; `unique` impede vínculo duplicado |
| | excluir | ❌ | ❌ | ❌ | desativar o vínculo |
| **ofertas** | ler | ✅ | 🔗 as próprias | 🔗 as da turma dos filhos (disciplina, professor, cota) | `is_admin() or id_professor = auth.uid() or` existe filho na turma da oferta |
| | criar / editar | ✅ | ❌ | ❌ | `is_admin()`; trigger confere `role = 'professor'`; `check` em aulas previstas e % |
| | excluir | ❌ | ❌ | ❌ | desativar |
| **aulas** | ler | ❌ | 🔗 das suas ofertas | 🔗 das ofertas da turma dos filhos | `e_professor_da_oferta(id_oferta) or` responsável de algum aluno da turma |
| | criar / editar | ❌ | 🔗 nas suas ofertas | ❌ | `with check (e_professor_da_oferta(id_oferta))` |
| | excluir | ❌ | 🔗 aula registrada por engano (apaga as frequências junto) | ❌ | D-18 — `e_professor_da_oferta(id_oferta)` |
| **frequencias** | ler | ❌ | 🔗 das suas aulas | 🔗 só dos filhos | `e_professor_da_oferta(oferta da aula) or e_responsavel_do_aluno(id_aluno)` |
| | criar / corrigir | ❌ | 🔗 aula sua **e** aluno da turma da oferta | ❌ | `with check` com as duas condições; `unique (id_aula, id_aluno)` impede duplicar |
| | excluir | ❌ | ❌ | ❌ | só some junto com a aula (`on delete cascade`) |
| **ocorrencias** | ler | ❌ | 🔗 as que ele registrou (D-19) | 🔗 as dos filhos | `id_professor = auth.uid() or e_responsavel_do_aluno(id_aluno)` |
| | criar | ❌ | 🔗 aluno seu; oferta (se informada) sua | ❌ | `with check (id_professor = auth.uid() and e_professor_do_aluno(id_aluno) and (id_oferta is null or e_professor_da_oferta(id_oferta)))` |
| | editar | ❌ | 🔗 as próprias (D-15) | ❌ | mesma regra no `using` e no `with check` (não troca o autor) |
| | excluir | ❌ | ❌ (D-15) | ❌ | sem política de `delete`: preserva o histórico |
| **mensagens** | ler | ❌ | 🔗 enviadas ou recebidas por ele | 🔗 enviadas ou recebidas por ele | `id_remetente = auth.uid() or id_destinatario = auth.uid()` |
| | enviar | ❌ | 🔗 para responsável de aluno seu | 🔗 para professor de filho seu | `with check (id_remetente = auth.uid() and lida_em is null and pode_conversar(id_destinatario, id_aluno))` |
| | marcar como lida | ❌ | 🔗 só as recebidas | 🔗 só as recebidas | `update` só com `id_destinatario = auth.uid()` **e** permissão só na coluna `lida_em` (`grant update (lida_em)`) |
| | editar / excluir | ❌ | ❌ | ❌ | ninguém altera conteúdo, remetente ou destinatário; sem `delete` |

## 4. Pontos de atenção pedidos pelo Prompt 1

- **Vínculo ativo:** todas as funções exigem `ativo = true` em quem chama, na oferta, no aluno e no vínculo. Desativou o vínculo
  responsável–aluno → o responsável deixa de ver aquele filho na hora, sem apagar nada.
- **Perfil não muda sozinho:** `profiles` não tem `insert` pela API; o `update` é só do admin; o trigger G4 bloqueia alterar o próprio `role` e `ativo`.
- **Mensagens isoladas:** só remetente e destinatário leem; o admin não lê; a única coluna que alguém pode alterar é `lida_em`, e só quem recebeu.
- **Criação segura de contas (D-16, plano B):** o admin cria a conta no painel do Supabase (Authentication → Add user), onde a `service_role`
  fica no servidor. O trigger cria o perfil como `responsavel` sem vínculos (não vê nada). Em seguida o admin, **na aplicação**, completa nome e
  define o perfil. Na etapa 18 isso pode virar uma Edge Function (a `service_role` como *secret* dela, nunca no front).

## 5. Testes negativos (roteiro da etapa 19)

Contas de teste da etapa 5: `admin`, professores **A** e **B** (turmas diferentes), responsáveis **A** e **B** (filhos diferentes) e um usuário desativado.
Cada teste é feito pela aplicação **e** pelo console do navegador chamando o `supabase` direto (para provar que não é o React que bloqueia).

| # | Quem | Tenta | Resultado esperado |
|---|---|---|---|
| T01 | professor A | ler alunos da turma do professor B | lista vazia |
| T02 | professor A | registrar aula numa oferta do professor B | erro de RLS |
| T03 | professor A | lançar frequência de aluno que não é da turma da oferta | erro de RLS |
| T04 | professor A | ler ou editar ocorrência registrada pelo professor B | vazio / 0 linhas alteradas |
| T05 | responsável A | ler alunos, frequências e ocorrências do filho do responsável B | listas vazias |
| T06 | responsável A | mandar mensagem a professor que não dá aula ao filho dele | erro de RLS |
| T07 | responsável A | ler mensagens trocadas entre o professor A e o responsável B | lista vazia |
| T08 | destinatário | alterar o `conteudo` de uma mensagem recebida | erro de permissão (coluna) |
| T09 | remetente | marcar como lida a própria mensagem enviada | 0 linhas alteradas |
| T10 | professor / responsável | alterar o próprio `role` para `admin` | 0 linhas alteradas |
| T11 | admin | alterar o próprio `role` ou se desativar | bloqueado pelo trigger |
| T12 | admin | ler mensagens, frequências e ocorrências | listas vazias |
| T13 | responsável | registrar ocorrência ou frequência | erro de RLS |
| T14 | usuário desativado | ler qualquer tabela além do próprio perfil | listas vazias |
| T15 | visitante sem login | ler qualquer tabela | lista vazia |
| T16 | professor / responsável | abrir `/admin` pela barra de endereço | tela "acesso negado" (rota) **e** T01–T15 mostram que o dado também está protegido |
