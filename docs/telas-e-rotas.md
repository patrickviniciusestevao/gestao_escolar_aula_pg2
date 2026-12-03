# Telas e rotas

> **Status: validada pelo PO/SM em 02/12/2026 (etapa 2); rotas da etapa 7 implementadas (R-014)** (item 5 do Prompt 1). Relatório: [R-006](relatorios/R-006_2026-12-02_permissoes-telas-rotas.md).
> Quem pode ver cada dado está em [permissoes.md](permissoes.md). A rota só organiza a navegação: **quem protege o dado é o RLS**.

## Como as rotas se protegem (React Router)

```
<Routes>
  /login                         pública
  <RotaPrivada>                  exige sessão → senão <Navigate to="/login" replace />
    /                            redireciona para o painel do perfil (admin, professor ou responsavel)
    <RotaPerfil perfil="admin">  role diferente → <Navigate to="/acesso-negado" replace />
      <Layout>  … rotas /admin/*   (Layout = cabeçalho + menu do perfil + <Outlet />)
    <RotaPerfil perfil="professor">   … rotas /professor/*
    <RotaPerfil perfil="responsavel"> … rotas /responsavel/*
  /acesso-negado                 exige login
  *                              404
```

- **Conta desativada:** o `AuthContext` lê o perfil; se `ativo = false`, mostra "Conta desativada" e oferece só "Sair" (H03).
- **Sem área do aluno** e **sem cadastro público**: não existe rota `/cadastro` nem `/aluno`.
- `frontend/vercel.json` já reescreve todas as rotas para `/index.html` (F5 numa rota interna não dá 404).

## Públicas

| Rota | Tela | Histórias | Etapa |
|---|---|---|---|
| `/login` | Entrar (e-mail e senha), mensagem para senha errada e para conta desativada | H01, H03 | 6 |
| `*` | Página não encontrada (404) | — | 7 |

## Exigem login (qualquer perfil)

| Rota | Tela | Histórias | Etapa |
|---|---|---|---|
| `/` | Redireciona para `/admin`, `/professor` ou `/responsavel` conforme o `role` do banco | H01 | 7 |
| `/acesso-negado` | "Você não tem permissão para esta página" + link para o seu painel | H04 | 7 |
| botão **Sair** (no Layout) | Encerra a sessão e volta para `/login` | H02 | 6 |

## Administrador (`/admin`)

| Rota | Tela | Histórias | Etapa |
|---|---|---|---|
| `/admin` | Painel: contagens de alunos, turmas, disciplinas, professores, responsáveis, vínculos e ofertas | H11 | 16 |
| `/admin/turmas` | Turmas: listar, criar, editar, desativar | H09 | 8 |
| `/admin/disciplinas` | Disciplinas: listar, criar, editar, desativar | H09 | 8 |
| `/admin/alunos` | Alunos: listar (filtro por turma e situação), criar, editar, desativar | H07 | 8 |
| `/admin/professores` | Professores: listar, completar nome e perfil da conta criada no Supabase, editar, desativar | H05 | 9 |
| `/admin/responsaveis` | Responsáveis: listar, completar cadastro, editar, desativar | H06 | 9 |
| `/admin/responsaveis/:idResponsavel` | Vínculos do responsável: filhos vinculados, vincular aluno, desativar vínculo | H08 | 9 |
| `/admin/ofertas` | Ofertas: turma + disciplina + professor, aulas previstas, % máximo de faltas; criar, editar, desativar | H10 | 10 |

> Criar e editar usam o **mesmo formulário** (em página ou modal). Desativar sempre pede confirmação.

## Professor (`/professor`)

| Rota | Tela | Histórias | Etapa |
|---|---|---|---|
| `/professor` | Painel: minhas ofertas (turma, disciplina, aulas registradas/previstas) | H12 | 11 |
| `/professor/ofertas/:idOferta` | Alunos da oferta com percentual, conceito e cota de faltas; lista de aulas registradas | H12, H16, H17 | 11 / 13 |
| `/professor/ofertas/:idOferta/chamada` | Registrar aula: data, ordem, conteúdo; marcar presente/ausente; "Todos presentes"; salvar só com todos marcados | H13 | 11 |
| `/professor/aulas/:idAula` | Corrigir a frequência de uma aula (mesmo formulário da chamada) | H14 | 11 |
| `/professor/historico` | Histórico de frequência por aluno, oferta e período | H15 | 12 |
| `/professor/ocorrencias` | Ocorrências que registrei: listar, registrar, editar | H18 | 14 |
| `/professor/mensagens` | Caixa: conversas por aluno e responsável, não lidas em destaque, botão "Atualizar" | H19 | 15 |
| `/professor/mensagens/:idAluno/:idInterlocutor` | Conversa: histórico, enviar, marca recebidas como lidas | H19 | 15 |

## Responsável (`/responsavel`)

| Rota | Tela | Histórias | Etapa |
|---|---|---|---|
| `/responsavel` | Painel: meus filhos (cartão por filho com conceito geral e alertas de cota) | H20 | 12 |
| `/responsavel/alunos/:idAluno` | Acompanhamento do filho: por disciplina, percentual, conceito, cota e histórico de presenças/faltas | H21, H22 | 12 / 13 |
| `/responsavel/alunos/:idAluno/ocorrencias` | Ocorrências do filho em ordem cronológica (somente leitura) | H23 | 14 |
| `/responsavel/mensagens` | Caixa: conversas por filho e professor, não lidas, "Atualizar" | H24 | 15 |
| `/responsavel/mensagens/:idAluno/:idInterlocutor` | Conversa (mesmo componente do professor) | H24 | 15 |

> Um `:idAluno` de outra família na URL não mostra nada: o RLS devolve lista vazia e a tela cai no estado **Vazio** ("Aluno não encontrado").

## Estados de toda tela com dados
**Carregando · Erro (com "Tentar novamente") · Vazio · Sucesso** — ver [HARNESS.md](../HARNESS.md), convenções de frontend.
