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
