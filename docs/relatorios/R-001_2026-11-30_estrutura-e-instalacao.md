# R-001 — Estrutura do projeto e instalação

| Campo | Valor |
|---|---|
| Data | 2026-11-30 |
| Etapa | 0 — Estrutura e instalação |
| Branch / commit | main / pendente (Git sem identidade, B-01) |
| Status | Validado pelo dono (2026-11-30) — relatório escrito depois, na adoção do harness (R-003) |

## Pedido
"Vamos iniciar o projeto, começando por estruturar todo o projeto e a instalação passo a passo, seguindo as especificações dos arquivos da pasta."

## O que foi feito
- Pastas `docs/`, `specs/`, `database/` e `frontend/src/{components,pages,contexts,services,routes}`.
- `npm create vite@latest frontend -- --template react` (create-vite 9.4, Vite 8, React 19).
- `npm install react-router-dom @tanstack/react-query @supabase/supabase-js` e `npm install -D tailwindcss @tailwindcss/vite`.
- Template do Vite limpo (removidos `App.css`, `assets/`, `icons.svg`, README e `.gitignore` internos); `index.html` em `pt-BR`.
- `frontend/vite.config.js` — plugins `react()` e `tailwindcss()`.
- `frontend/src/index.css` — `@import "tailwindcss"`.
- `frontend/src/main.jsx` — `QueryClient` com `retry: 1`, `QueryClientProvider` e `BrowserRouter`.
- `frontend/src/App.jsx` — página provisória de verificação.
- `frontend/src/services/supabase.js` — cliente único, só com a chave pública, com erro claro se o `.env` faltar.
- `frontend/.env.example`, `frontend/vercel.json` (rewrite para `/index.html`).
- `.gitignore` (`node_modules`, `dist`, `.env`), `README.md`, `CLAUDE.md`; `git init -b main`.

## Conceito da disciplina aplicado
- **Providers no topo da árvore** (`QueryClientProvider`, `BrowserRouter`): todo componente filho pode usar `useQuery` e rotas — mesma ideia do Context.
- **Separação de responsabilidades:** só `services/` fala com o Supabase.
- **Segurança:** só a chave pública no frontend; quem protege o dado é o RLS.

## Decisões tomadas
- D-01: vale o Prompt 1 para perfis (3 perfis, sem cadastro público) — confirmada pelo dono.
- D-02: versões da stack.

## Como testar
1. `cd frontend` e `npm run dev`.
2. Abrir http://localhost:5173: aparece o cartão "Frequência Escolar" com estilo do Tailwind.

## Ação necessária do dono
- [x] Validar a etapa.
- [ ] Configurar nome e e-mail do Git e fazer o commit (B-01).

## Verificação realizada
- `npm run build` ok (CSS 7 kB, JS 282 kB antes do gzip). `git add --dry-run` confirmou que `node_modules`, `dist` e `.env` ficam de fora.
- Não abri no navegador; o teste visual fica com o dono.

## Commit sugerido
`chore(etapa-0): estrutura inicial do projeto (Vite + React, Tailwind v4, Router, React Query, Supabase)`
