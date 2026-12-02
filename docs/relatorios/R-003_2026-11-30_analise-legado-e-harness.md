# R-003 — Análise do legado e adoção do harness

| Campo | Valor |
|---|---|
| Data | 2026-11-30 |
| Etapa | 1a — Análise do legado e harness |
| Branch / commit | main / pendente (B-01) |
| Status | Concluído — aguardando validação |

## Pedido
"Antes de prosseguir, preciso que sempre crie um relatório a cada etapa. Coloquei na pasta `estrutura_legado` todos os documentos de outro
projeto para você analisar e descartar, utilizar ou adaptar. Repositório: https://github.com/patrickviniciusestevao/gestao_escolar_aula.git"

## Documentação recebida (`estrutura_legado/`, 159 arquivos)
Projeto **APP FONO** (clínica-escola de fonoaudiologia): Node + Express + MySQL, PWA, Google Drive.
- Harness: `HARNESS.md`, `CLAUDE.md` (`@HARNESS.md`), `AGENTS.md`.
- Controle: `docs/roadmap.md`, `decisoes.md`, `pendencias.md`, `backlog.md`, `seguranca.md`, `roteiro-validacao.md`, `SPEC.md`, `GUIA_DO_PROJETO.md`.
- `docs/relatorios/` (R-000 a R-118, com índice e modelo), `docs/modulos/` (M01–M13), `docs/legado/` (PDFs clínicos, notas de reunião),
  `docs/reuniao/` (inclui **PDF com logins de apresentação**).
- A pasta `.claude/` (hook e skills) é citada no HARNESS, mas **não veio** na cópia.

## Resultado da análise

| Item do legado | Decisão | Onde ficou |
|---|---|---|
| `HARNESS.md` + `CLAUDE.md`/`AGENTS.md` como atalhos | **Adaptado** (regras reescritas para React + Supabase) | `HARNESS.md`, `CLAUDE.md`, `AGENTS.md` |
| Relatório por prompt (R-NNN, índice, modelo) | **Adaptado**: modelo ganhou "Conceito da disciplina", "Como testar" e "Commit sugerido" (exigidos pelo Prompt 2) | `docs/relatorios/` |
| Roadmap "uma linha = um prompt", com status e legenda | **Adaptado** para SEG/QUA (etapas 0–21) | `docs/roadmap.md` |
| `decisoes.md`, `pendencias.md`, `backlog.md` | **Adaptados** (D-NN, P-NN, B-NN) | `docs/` |
| `seguranca.md` (checklist pré-deploy) | **Adaptado** para Supabase/RLS/Vercel | `docs/seguranca.md` |
| Regra "banco é do dono" (agente não executa SQL) | **Utilizado** — combina com o Prompt 2 ("explique antes de eu executar") | HARNESS regra 1 |
| Padrão de nomes do banco | **Utilizado**, adaptado ao PostgreSQL (minúsculas) | HARNESS "Convenções" |
| Hook que bloqueia commit sem relatório | **Recriado** (o arquivo não veio na cópia) | `.claude/hooks/exigir-relatorio.js`, `.claude/settings.json` |
| `roteiro-validacao.md` (teste por perfil) | **Adiado**: o formato será usado nos testes de RLS (etapa 19) | roadmap 19 |
| Convenções de backend (Express, Zod, repositories, catálogo de erros) | **Descartado** — o projeto não tem backend próprio | — |
| Migrações `PENDING/APPROVED` | **Simplificado**: `database/schema.sql` + `database/migrations/NNN_*.sql` só se o schema mudar | HARNESS regra 1 |
| Tailwind 3 com `tailwind.config.js`, tema claro/escuro, A+, PWA | **Descartado** — Prompt 2 exige Tailwind v4; visual será definido com Impeccable (etapa 17) | — |
| Módulos M01–M13, Drive, LGPD clínica, formulários, impressões | **Descartado** — outro domínio | — |
| `SPEC.md`, `GUIA_DO_PROJETO.md` | **Descartado** — os prompts em `specs/` e `docs/concepcao.md` cumprem esse papel | — |
| Branch `desenvolvimento` sem push | **Em aberto** — aqui há GitHub + Vercel | P-10 |

## O que foi feito
- `HARNESS.md` (novo); `CLAUDE.md` passou a só importar o HARNESS; `AGENTS.md` (novo).
- `docs/concepcao.md` (proposta da etapa 1), `docs/roadmap.md`, `docs/decisoes.md`, `docs/pendencias.md`, `docs/backlog.md`, `docs/seguranca.md`.
- `docs/relatorios/README.md` + R-001 (etapa 0, retroativo), R-002 (etapa 1), R-003 (este).
- `.claude/settings.json` + `.claude/hooks/exigir-relatorio.js`.
- Prompts do professor movidos da raiz para `specs/`.
- `.gitignore`: `estrutura_legado/` fora do git.
- `git remote add origin https://github.com/patrickviniciusestevao/gestao_escolar_aula.git` (**sem push**).
- `README.md` atualizado com o mapa dos documentos.

## Conceito da disciplina aplicado
- **Versionamento com rastreabilidade:** cada commit tem um relatório que explica o porquê; o histórico do Git conta a história do projeto.
- **Segurança desde o início:** o que não é do projeto (logins de outro sistema) não vai para o repositório público.

## Decisões tomadas
- D-03 a D-07 em `docs/decisoes.md`.

## Como testar
1. Abrir `README.md` e seguir os links (HARNESS, roadmap, relatórios).
2. `git status`: `estrutura_legado/` **não** aparece.
3. Hook: pedir ao agente um commit sem relatório novo — deve ser bloqueado com a mensagem do hook.

## Ação necessária do dono
- [ ] Configurar o Git (B-01): `git config --global user.name "..."` e `git config --global user.email "..."`.
- [ ] Autorizar os commits das etapas 0, 1 e 1a (o agente faz um por etapa).
- [ ] Responder P-10 (fluxo de branch e push) e validar a concepção (P-01 a P-09).

## Verificação realizada
- Hook testado manualmente com entradas simuladas (commit sem relatório → bloqueado; outros comandos → liberados).
- Não foi feito push nem commit.

## Commit sugerido
`docs(etapa-1a): harness adaptado do legado, relatórios, roadmap, decisões e pendências`
