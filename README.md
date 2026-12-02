# Sistema de Controle de Frequência Escolar

Aplicação web didática (disciplina Desenvolvimento Front-end) para professores registrarem a frequência e responsáveis acompanharem presenças, faltas, ocorrências e mensagens.

> Projeto didático: use apenas dados fictícios. Não é um sistema escolar de produção.

## Por onde começar

| Se você vai… | Leia |
|---|---|
| Entender os requisitos | [specs/](specs/) — prompts do professor |
| Saber **como trabalhar** aqui (pessoas e IA) | [HARNESS.md](HARNESS.md) |
| Ver a visão, as histórias e o modelo de dados | [docs/concepcao.md](docs/concepcao.md) |
| Ver a etapa atual / pedir a próxima | [docs/roadmap.md](docs/roadmap.md) — uma etapa = um prompt |
| Ver o histórico do que foi feito | [docs/relatorios/](docs/relatorios/README.md) |
| Ver permissões, telas e rotas | [docs/permissoes.md](docs/permissoes.md) · [docs/telas-e-rotas.md](docs/telas-e-rotas.md) |
| Configurar Supabase, variáveis e Vercel | [docs/ambiente.md](docs/ambiente.md) |
| Decisões e perguntas em aberto | [docs/decisoes.md](docs/decisoes.md) · [docs/pendencias.md](docs/pendencias.md) |
| Segurança antes do deploy | [docs/seguranca.md](docs/seguranca.md) |

## Stack

- React + Vite (JavaScript), Tailwind CSS v4 (`@tailwindcss/vite`)
- React Router (`react-router-dom`) e TanStack Query (`@tanstack/react-query`)
- Supabase (Auth + PostgreSQL + RLS) via `@supabase/supabase-js`
- Git, GitHub e Vercel

## Estrutura

```
APP_ESCOLA/
├── HARNESS.md            # regras e fluxo de trabalho (CLAUDE.md e AGENTS.md apontam para ele)
├── .claude/              # hook que bloqueia commit do agente sem relatório
├── docs/                 # concepção, roadmap, decisões, pendências, backlog, segurança, relatorios/
├── specs/                # prompts do professor (requisitos e especificação técnica)
├── database/schema.sql   # schema do Supabase (gerado após aprovação do modelo)
└── frontend/             # aplicação React
    └── src/
        ├── components/   # componentes reutilizáveis
        ├── pages/        # telas (uma por rota)
        ├── contexts/     # AuthContext
        ├── services/     # únicas funções que falam com o Supabase
        ├── routes/       # RotaPrivada, RotaAdmin
        ├── App.jsx
        └── main.jsx
```

## Como rodar (Windows, terminal do VS Code)

```bash
cd frontend
npm install
copy .env.example .env      # depois edite o .env com a URL e a chave pública do Supabase
npm run dev
```

Acesse o endereço mostrado no terminal (normalmente http://localhost:5173).

## Variáveis de ambiente

| Variável | Onde | Observação |
| --- | --- | --- |
| `VITE_SUPABASE_URL` | `frontend/.env` e painel da Vercel | URL do projeto |
| `VITE_SUPABASE_PUBLISHABLE_KEY` | `frontend/.env` e painel da Vercel | chave **pública** |

A chave `service_role` **nunca** vai para o frontend, para o GitHub nem para variáveis `VITE_*`. Operações privilegiadas (criar contas de professores e responsáveis) ficarão em ambiente servidor (Supabase Edge Function).

## Deploy (Vercel)

- Root Directory: `frontend`, preset Vite.
- Cadastre as variáveis `VITE_` no painel.
- O arquivo `frontend/vercel.json` redireciona todas as rotas para `/index.html` (evita 404 ao dar F5 numa rota interna).
- Depois do deploy, cadastre o domínio da Vercel em **Site URL** e **Redirect URLs** no Auth do Supabase.
