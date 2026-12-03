# Roadmap — etapas

> **Cada linha é um prompt.** Uma etapa por vez, com o "OK" do dono entre elas ([HARNESS](../HARNESS.md), regra 2).
> Ao concluir ou validar uma etapa, atualizar o status aqui. Histórico: [relatorios/](relatorios/README.md).

Legenda: ✅ Validada · ☑️ Concluída — aguardando validação · ⏳ Planejada · 🔒 Bloqueada por pendência
Camada: **Front** · **Banco** (SQL gerado pelo agente, executado pelo dono) · **Docs** · **Dono** (ação sem prompt)

## Como pedir uma etapa
```text
Execute a etapa 5 do roadmap.
```
Ajuste sem avançar: `Corrija na etapa 5: <o que está errado>` (gera um relatório novo).

## Segunda-feira [SEG] — banco, auth, rotas, layout e fluxo básico

| # | Etapa | Camada | Ref. | Status | Relatório |
|---|---|---|---|---|---|
| 0 | Estrutura de pastas, instalação (Vite, Tailwind v4, Router, React Query, supabase-js), Git | Front + Docs | Prompt 2 | ✅ | [R-001](relatorios/R-001_2026-11-30_estrutura-e-instalacao.md) |
| 1 | Concepção: visão, histórias [SEG]/[QUA], modelo de dados | Docs | Prompt 1, itens 1–3 | ✅ validada pelo PO/SM em 02/12/2026 | [R-002](relatorios/R-002_2026-11-30_concepcao.md) |
| 1a | Análise do legado e harness (relatórios, roadmap, decisões, hook) | Docs | — | ✅ validada pelo PO/SM em 02/12/2026 | [R-003](relatorios/R-003_2026-11-30_analise-legado-e-harness.md) |
| 2 | Permissões (entidade × ação × perfil + RLS), telas e rotas, documentação | Docs | Prompt 1, itens 4–6 | ✅ validada pelo PO/SM em 02/12/2026 | [R-006](relatorios/R-006_2026-12-02_permissoes-telas-rotas.md) |
| 3 | `database/schema.sql` comentado: tabelas, constraints, triggers, `is_admin()`, RLS | Banco | concepção §3 | ✅ executado pelo dono em 02/12/2026 | [R-008](relatorios/R-008_2026-12-02_schema-sql.md) |
| 3a | Correção: GRANT das tabelas para `authenticated` (`database/migrations/001_grants_authenticated.sql`); sem ele o login dá "permission denied for table profiles" | Banco | — | ☑️ aguardando o dono executar a migration 001 | [R-015](relatorios/R-015_2026-12-02_grants-authenticated.md) |
| 4 | Dono executa o schema no Supabase; desativa confirmação de e-mail e cadastro público (projeto já criado em 02/12/2026) | Dono | — | ✅ feito pelo dono em 02/12/2026 | [R-009](relatorios/R-009_2026-12-02_dados-ficticios.md) |
| 5 | Dados fictícios (turmas, disciplinas, alunos), contas de teste e promoção do 1º admin | Banco | — | ✅ executado pelo dono em 02/12/2026 | [R-009](relatorios/R-009_2026-12-02_dados-ficticios.md) |
| 6 | `.env`, `services/auth`, `AuthContext`, tela de login, sair, conta desativada | Front | H01–H03 | ✅ concluída — validada pelo PO/SM em 02/12/2026 | [R-010](relatorios/R-010_2026-12-02_login-authcontext.md), [R-012](relatorios/R-012_2026-12-02_validacao-etapa-6.md) |
| 7 | Rotas: `RotaPrivada`, rota por perfil, Layout com `Outlet`, acesso negado e 404 | Front | H04 | ☑️ | [R-014](relatorios/R-014_2026-12-02_rotas-layout.md) |
| 8 | Admin: alunos, turmas e disciplinas (listar, criar, editar, desativar) | Front | H07, H09 | ⏳ | — |
| 9 | Admin: professores e responsáveis + vínculos responsável–aluno | Front | H05, H06, H08 | 🔒 P-09 | — |
| 10 | Admin: ofertas (turma + disciplina + professor + cota) | Front | H10 | ⏳ | — |
| 11 | Professor: minhas ofertas, registrar aula e chamada, correção | Front | H12–H14 | ⏳ | — |
| 12 | Professor e responsável: histórico de frequência; responsável: meus filhos | Front | H15, H20, H21 | ⏳ | — |

## Quarta-feira [QUA] — conceito, cota, ocorrências, mensagens, qualidade e publicação

| # | Etapa | Camada | Ref. | Status | Relatório |
|---|---|---|---|---|---|
| 13 | Cálculo central de conceito e cota + exibição (professor e responsável) | Front | H16, H17, H22 | ⏳ | — |
| 14 | Ocorrências: registrar (professor) e consultar (responsável) | Front | H18, H23 | ⏳ | — |
| 15 | Mensagens: caixa, conversa por aluno, enviar, lidas/não lidas, "Atualizar" | Front | H19, H24 | ⏳ | — |
| 16 | Painel do admin com indicadores | Front | H11 | ⏳ | — |
| 17 | Impeccable: instalar, direção visual em `docs/design.md`, revisar telas | Front + Docs | Prompt 2 | ⏳ | — |
| 18 | Edge Function para criar contas (se não entrou na etapa 9) | Banco/Servidor | P-09 | ⏳ | — |
| 19 | Testes de RLS: roteiro negativo entre perfis e dentro do mesmo perfil | Docs + Dono | Prompt 1, item 4 | ⏳ | — |
| 20 | GitHub (push) e Vercel (Root `frontend`, variáveis, `vercel.json`); URLs no Auth do Supabase | Dono + Docs | Prompt 2 | ⏳ | — |
| 21 | Auditoria final de qualidade (responsivo, acessível, polimento) | Front | Prompt 2 | ⏳ | — |

> Se o tempo não bastar, as etapas 16, 18 e 21 são as primeiras candidatas a ficar para depois. Nenhuma das 4 contribuições dos alunos (A1–A4) é cortada.
