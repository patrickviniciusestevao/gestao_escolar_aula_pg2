# Relatórios de desenvolvimento

Um relatório por prompt que altera o projeto. Garante rastreabilidade: o que foi pedido, o que foi feito,
o conceito da disciplina aplicado, como testar, o que ficou pendente e o que precisa de ação do dono.

## Convenção de nome
`R-NNN_AAAA-MM-DD_titulo-curto.md`: numeração sequencial, nunca reutilizada.

## Índice

| ID | Data | Etapa | Título | Commit |
|---|---|---|---|---|
| [R-001](R-001_2026-11-30_estrutura-e-instalacao.md) | 2026-11-30 | 0 | Estrutura do projeto e instalação | 86e278c |
| [R-002](R-002_2026-11-30_concepcao.md) | 2026-11-30 | 1 | Concepção: visão, histórias e modelo de dados | 86e278c |
| [R-003](R-003_2026-11-30_analise-legado-e-harness.md) | 2026-11-30 | 1a | Análise do legado e adoção do harness | 86e278c |
| [R-004](R-004_2026-12-02_push-e-quadro.md) | 2026-12-02 | — | Repositório renomeado, push a cada prompt e Quadro dos Projetos | 86e278c |
| [R-005](R-005_2026-12-02_validacao-etapas-1-e-1a.md) | 2026-12-02 | 1, 1a | Validação das etapas 1 e 1a pelo PO/SM e primeiro push | 151dd05 |
| [R-006](R-006_2026-12-02_permissoes-telas-rotas.md) | 2026-12-02 | 2 | Permissões (matriz + RLS), telas e rotas, ambiente | 75bd11e |
| [R-007](R-007_2026-12-02_validacao-etapa-2.md) | 2026-12-02 | 2 | Validação da etapa 2 e Supabase criado em conta separada | 093594f |
| [R-008](R-008_2026-12-02_schema-sql.md) | 2026-12-02 | 3 | `database/schema.sql` comentado (tabelas, funções, triggers, RLS) | a9f4323 |
| [R-009](R-009_2026-12-02_dados-ficticios.md) | 2026-12-02 | 4, 5 | Schema executado pelo dono; dados fictícios e contas de teste | 628cebe |
| [R-010](R-010_2026-12-02_login-authcontext.md) | 2026-12-02 | 6 | Login, AuthContext, sair e conta desativada | 79db0dd |
| [R-011](R-011_2026-12-02_vercel-variaveis.md) | 2026-12-02 | 6 | Passo a passo das variáveis na Vercel e domínio de produção | ver git log |
| [R-012](R-012_2026-12-02_validacao-etapa-6.md) | 2026-12-02 | 6 | Validação da etapa 6 pelo PO/SM | ver git log |
| [R-013](R-013_2026-12-02_variaveis-vercel-conferidas.md) | 2026-12-02 | 6 | Variáveis do Supabase na Vercel conferidas no site publicado | ver git log |
| [R-014](R-014_2026-12-02_rotas-layout.md) | 2026-12-02 | 7 | Rotas: RotaPrivada, rota por perfil, Layout com Outlet, acesso negado e 404 | ver git log |
| [R-015](R-015_2026-12-02_grants-authenticated.md) | 2026-12-02 | 3a | Correção: GRANT das tabelas para usuários logados (migration 001) | ver git log |

## Modelo

```markdown
# R-NNN — <Título>

| Campo | Valor |
|---|---|
| Data | AAAA-MM-DD |
| Etapa | <n> — <nome> (ver docs/roadmap.md) |
| Branch / commit | main / <hash ou "pendente"> |
| Status | Concluído — aguardando validação |

## Pedido
<resumo do que o dono pediu neste prompt>

## O que foi feito
- <mudança> — `caminho/arquivo`

## Conceito da disciplina aplicado
- <props, state, Context, Router, useQuery, RLS… e onde aparece>

## Decisões tomadas
- <decisão e motivo> (registrar em docs/decisoes.md)

## Como testar
1. <passo a passo para o dono/aluno>

## Ação necessária do dono
- [ ] <ex.: executar o SQL / validar a etapa / responder P-NN>

## Pendências / próximos passos
- <o que fica para a próxima etapa>

## Verificação realizada
- <checagem feita (build, etc.)> e o que **não** foi testado

## Commit sugerido
`tipo(etapa-N): resumo`
```
