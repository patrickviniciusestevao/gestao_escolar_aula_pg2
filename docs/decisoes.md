# Decisões registradas

> Decisões de produto, arquitetura e regra de negócio, em ordem cronológica. Nova decisão = nova linha (não reescrever as antigas;
> se uma decisão substituir outra, dizer qual). Propostas ainda não validadas ficam em [pendencias.md](pendencias.md).

| ID | Data | Decisão | Ref. |
|---|---|---|---|
| D-01 | 2026-11-30 | Divergência entre prompts: vale o Prompt 1 para regras de negócio — **3 perfis** (`admin`, `professor`, `responsavel`) e **sem cadastro público**; o Prompt 2 vale para stack e forma de trabalho | R-001 (validada pelo dono) |
| D-02 | 2026-11-30 | Stack: React + Vite (JS), Tailwind v4 (`@tailwindcss/vite`), React Router 7, TanStack Query 5, supabase-js 2; Node 26 / npm 11 | R-001 |
| D-03 | 2026-11-30 | Harness adotado (adaptado do APP FONO): relatório a cada etapa, roadmap com status, decisões, pendências, backlog; hook que bloqueia commit sem relatório | R-003 |
| D-04 | 2026-11-30 | O agente não executa SQL nem altera o Supabase: gera o SQL comentado e o dono executa | R-003 |
| D-05 | 2026-11-30 | Padrão de nomes do banco do legado, adaptado ao PostgreSQL: minúsculas, plural/singular, PK `id_<singular>`, sem chave composta, constraints `uk_/chk_/fk_/idx_` | R-003 |
| D-06 | 2026-11-30 | Prompts do professor movidos para `specs/`; `estrutura_legado/` fica fora do git (contém logins e documentos de outro projeto) | R-003 |
| D-07 | 2026-11-30 | Git: commits na `main`, um por etapa, `tipo(etapa-N): resumo`; push só com autorização do dono (o push dispara deploy na Vercel) | R-003 — confirmar em P-10 |
| D-08 | 2026-12-02 | Ao final de cada prompt: commit + push na `main` para o repositório renomeado `gestao_escolar_aula_pg2` e atualização do artefato Quadro dos Projetos. Substitui a parte "push só com autorização" da D-07 | R-004 (pedido do dono) |
| D-09 | 2026-12-02 | Matrícula consolidada em `alunos.id_turma` (sem tabela `matriculas`; perde o histórico de troca de turma) | P-02 (aceita pelo dono como sugerido) |
| D-10 | 2026-12-02 | Sem tabela `conversas`: `mensagens` guarda aluno, remetente e destinatário | P-03 (aceita pelo dono como sugerido) |
| D-11 | 2026-12-02 | `professores_turmas` passa a se chamar `ofertas` | P-04 (aceita pelo dono como sugerido) |
| D-12 | 2026-12-02 | Situação dos cadastros como `ativo boolean` (sem lista de status) | P-05 (aceita pelo dono como sugerido) |
| D-13 | 2026-12-02 | Aula completa: "Salvar" só com todos os alunos marcados; frequências gravadas num único `insert`; sem coluna de situação na aula | P-06 (aceita pelo dono como sugerido) |
| D-14 | 2026-12-02 | Conceito e cota calculados no frontend, com as faixas num único arquivo | P-07 (aceita pelo dono como sugerido) |
| D-15 | 2026-12-02 | Professor **edita** as próprias ocorrências e **não exclui** (preserva o histórico) | P-08 (aceita pelo dono como sugerido) |
| D-16 | 2026-12-02 | Contas de professor e responsável pelo plano B: o admin cria no painel do Supabase e completa nome e perfil na aplicação; Edge Function fica para a etapa 18 | P-09 (aceita pelo dono como sugerido) |
| D-17 | 2026-12-02 | Supabase em conta separada da do GitHub/Vercel; projeto já criado. Variáveis `VITE_*` configuradas à mão na Vercel (sem a integração do marketplace) | R-007 (informado pelo dono) |
| D-18 | 2026-12-02 | O professor pode **excluir uma aula** registrada por engano (com confirmação); as frequências dela vão junto | P-11 (aceita pelo dono como sugerido) |
| D-19 | 2026-12-02 | O professor vê só as ocorrências **que ele registrou** (acesso mínimo) | P-12 (aceita pelo dono como sugerido) |
| D-20 | 2026-12-02 | Menu de cada perfil já mostra todas as telas previstas; as que ainda não existem abrem "Em construção — etapa N". Menu e rotas saem de uma lista só (`routes/menus.js`) | R-014 |
| D-21 | 2026-12-02 | O schema dá GRANT explícito às tabelas para `authenticated` (e nada para `anon`), sem depender do acesso automático do Supabase; o RLS continua decidindo as linhas | R-015 |
