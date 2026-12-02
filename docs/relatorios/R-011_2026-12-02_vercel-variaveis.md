# R-011 — Passo a passo das variáveis na Vercel e domínio de produção

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 6 — ajuste de ambiente (sem código) |
| Branch / commit | main / ver `git log` |
| Status | Concluído — aguardando o dono configurar a Vercel |

## Pedido
URL do Supabase informada ("feito") e dúvida sobre o que fazer na Vercel (print da tela Settings → Environments).

## O que foi feito
- Conferido o `frontend/.env` **sem exibir valores**: a chave publishable está certa, mas a `VITE_SUPABASE_URL` continua vazia no
  disco (provavelmente a edição não foi salva) e a linha `SUPABASE_SERVICE_ROLE_KEY=` ainda existe (B-04 continua aberto).
- Registrados em `docs/ambiente.md` o domínio de produção (`gestao-escolar-aula-pg2.vercel.app`), a URL do projeto Supabase (pública,
  sem `/rest/v1/`) e o passo a passo das variáveis na Vercel, com o Redeploy.

## Conceito da disciplina aplicado
- **Variáveis `VITE_*` entram no build:** o Vite substitui `import.meta.env.VITE_...` pelo valor na hora do `npm run build`;
  por isso, depois de cadastrar a variável na Vercel, é preciso um deploy novo.

## Decisões tomadas
- Nenhuma.

## Como testar
1. Depois do Redeploy, abrir https://gestao-escolar-aula-pg2.vercel.app → deve aparecer a tela de login (e não "Configuração do Supabase ausente").
2. Entrar com uma conta de teste.

## Ação necessária do dono
- [ ] Salvar o `frontend/.env` com a URL correta e sem a linha da service_role (B-04).
- [ ] Cadastrar as duas variáveis na Vercel e fazer Redeploy (B-05).

## Verificação realizada
- Somente documentação; sem build.

## Commit
`docs(etapa-6): passo a passo das variáveis na Vercel e domínio de produção`
