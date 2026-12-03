# R-013 — Variáveis do Supabase na Vercel conferidas no site publicado

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 6 — ajuste de ambiente (ver docs/roadmap.md) |
| Branch / commit | main / ver `git log` |
| Status | Concluído |

## Pedido
O site publicado mostrava "Configuração do Supabase ausente": as variáveis `VITE_*` não estavam na Vercel (B-05).
O dono pediu para seguir e liberou o conector da Vercel para o time do projeto.

## O que foi feito
- Conferido pelo conector da Vercel (só leitura): o dono já tinha cadastrado `VITE_SUPABASE_URL` e
  `VITE_SUPABASE_PUBLISHABLE_KEY` em **Production**. Nenhuma variável foi criada ou alterada pelo agente.
- O deploy de produção mais recente foi gerado **depois** das duas variáveis e está *Ready*.
- O arquivo JavaScript publicado em https://gestao-escolar-aula-pg2.vercel.app contém a URL do projeto Supabase e uma chave
  `sb_publishable_…`, ou seja, o build leu as variáveis. A tela de aviso deixa de aparecer.
- B-05 resolvido. — `docs/backlog.md`; situação registrada em `docs/ambiente.md`.

## Conceito da disciplina aplicado
- **Variáveis de ambiente no Vite:** só variáveis com prefixo `VITE_` vão para o navegador, e são gravadas **no momento do build**.
  Por isso, cadastrar a variável não basta: é preciso um deploy novo. E por isso também só a chave **pública** pode ir ali;
  quem protege os dados é o RLS.

## Decisões tomadas
- Nenhuma. Preview ficou sem as variáveis: o projeto trabalha só na `main` (D-08); se surgir deploy de outra branch, marcar Preview.

## Como testar
1. Abrir https://gestao-escolar-aula-pg2.vercel.app → aparece a tela de login (não o aviso amarelo).
2. Entrar com uma conta de teste ativa (R-009) → entra. Clicar em **Sair** → volta ao login.
3. Se ainda aparecer o aviso: Ctrl+F5 (o navegador pode ter guardado a versão antiga).

## Ação necessária do dono
- [ ] Testar o login no site publicado (passos acima).
- [ ] Etapa 20: cadastrar o domínio da Vercel em **Site URL** e **Redirect URLs** no Supabase (não impede o login com senha).

## Pendências / próximos passos
- Etapa 7, quando o dono pedir.

## Verificação realizada
- Leitura das variáveis e dos deploys pelo conector da Vercel; download do bundle publicado e busca da URL e do prefixo da chave.
- **Não** testado: login real no site publicado (exige a senha das contas, que fica só com o dono).

## Commit
`docs(etapa-6): variáveis do Supabase na Vercel conferidas (B-05)`
