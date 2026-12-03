# Ambiente — Supabase, variáveis, GitHub e Vercel

> Item 6 do Prompt 1. **Nenhuma credencial real neste arquivo.** O que falta conferir antes do deploy está em [seguranca.md](seguranca.md).

## Estrutura do repositório
Descrita no [README](../README.md#estrutura) e no [HARNESS](../HARNESS.md#estrutura-do-repositório) (`docs/`, `specs/`, `frontend/`, `database/`).

## Supabase
> O Supabase está numa **conta diferente** da do GitHub e da Vercel (D-17). Por isso não se usa a integração automática
> Vercel ↔ Supabase: a URL e a chave pública são copiadas à mão do Supabase (Project Settings → API Keys / Data API)
> para o `frontend/.env` e para as variáveis da Vercel.

| O quê | Onde | Etapa |
|---|---|---|
| Criar o projeto | painel do Supabase | ✅ criado pelo dono em 2026-12-02 |
| Executar `database/schema.sql` | SQL Editor (o dono executa) | ✅ 4 |
| Desligar **Allow new users to sign up** (sem cadastro público) | Authentication → Sign In / Providers | ✅ 4 |
| Desligar **Confirm email** (limite de e-mails por hora trava a turma) | Authentication → Sign In / Providers → Email | ✅ 4 |
| Criar contas de teste e promover o 1º admin via SQL | Authentication → Users → Add user (marcar *Auto Confirm*) + `database/seed_dados_ficticios.sql` | 5 |
| Cadastrar o domínio da Vercel em **Site URL** e **Redirect URLs** | Authentication → URL Configuration | 20 |

## Contas de teste (etapa 5)
Todas fictícias, no domínio reservado `example.com`. **As senhas ficam só com o dono** (nunca no repositório).

| E-mail | Perfil | Para que serve |
|---|---|---|
| `admin@example.com` | admin | 1º admin, promovido pelo seed |
| `prof.ana@example.com` | professor A | Matemática e Língua Portuguesa no 6º Ano A |
| `prof.bruno@example.com` | professor B | Ciências e História no 7º Ano B |
| `resp.carla@example.com` | responsável A | filhos Alfa (6º A) e Épsilon (7º B) |
| `resp.daniel@example.com` | responsável B | filhos Alfa (compartilhado com a Carla) e Beta (6º A) |
| `resp.inativo@example.com` | responsável desativado | vinculado ao Gama, mas não vê nada (T14) |

## Variáveis
| Variável | Onde fica | Pública? |
|---|---|---|
| `VITE_SUPABASE_URL` | `frontend/.env` (local) e Vercel → Settings → Environment Variables | sim — vai para o navegador |
| `VITE_SUPABASE_PUBLISHABLE_KEY` | idem | sim — só funciona junto com o RLS |
| `SUPABASE_SERVICE_ROLE_KEY` | **somente** em *secrets* de Edge Function (etapa 18), se ela existir | **não** — nunca no front, no GitHub ou com prefixo `VITE_` |

Modelo sem valores: [`frontend/.env.example`](../frontend/.env.example). O `.env` está no `.gitignore`.

## GitHub
Repositório: https://github.com/patrickviniciusestevao/gestao_escolar_aula_pg2 (branch `main`). Commit + push ao fim de cada prompt (D-08).

## Vercel
Projeto **já ligado** ao repositório (confirmado pelo dono em 2026-12-02): cada push na `main` gera um deploy.
Endereço de produção: **https://gestao-escolar-aula-pg2.vercel.app**. Projeto do Supabase: `https://tdttdfkmtwhcgrkqythd.supabase.co`
(a URL do projeto é pública; **sem** `/rest/v1/` no final — o supabase-js acrescenta esse caminho sozinho).
- Root Directory = `frontend`, preset Vite.
- Variáveis `VITE_*`: Settings → **Environment Variables** → Add → marcar Production e Preview → salvar → **Redeploy**
  (o Vite grava as variáveis no build; sem um deploy novo, o site continua sem elas). Sem elas o site mostra "Configuração do Supabase ausente" (B-05).
  ✅ Cadastradas pelo dono em 02/12/2026 (Production), conferidas no site publicado (R-013). Preview ainda sem elas: só faz falta se surgir deploy de outra branch.
- `frontend/vercel.json` reescreve todas as rotas para `/index.html`.
