# Segurança — checklist

> Itens que precisam estar resolvidos antes do deploy (etapa 20). Marcar `[x]` quando conferido.

## Segredos e repositório
- [x] `.env` fora do git (`.gitignore`); só `.env.example` versionado.
- [x] `estrutura_legado/` fora do git (contém logins e documentos de outro projeto).
- [x] Antes do primeiro push: conferir `git status` e `git ls-files` (nada de `.env`, `node_modules`, `dist`).
- [ ] Frontend usa **só** `VITE_SUPABASE_URL` e `VITE_SUPABASE_PUBLISHABLE_KEY`. A `service_role` nunca aparece no frontend, no GitHub ou em variáveis `VITE_*`.
- [ ] Chaves coladas em conversas com IA: gerar novas antes de publicar. (02/12/2026: a chave **publishable** foi colada no chat — ela é pública por natureza e protegida pelo RLS; trocar só se quiser. A `service_role` nunca foi colada.)

## Supabase
- [x] **RLS ligado em todas as tabelas** (schema executado em 02/12/2026 — conferir de novo na etapa 19) (conferir no painel: nenhuma tabela "unrestricted").
- [ ] Usuário não altera o próprio `role` nem o próprio `ativo` (política + trigger).
- [ ] Conta desativada (`ativo = false`) não lê nem grava nada.
- [ ] Mensagens visíveis só para remetente e destinatário; o admin não lê mensagens.
- [x] Cadastro público desativado em Auth (informado pelo dono em 02/12/2026) ("Allow new users to sign up" desligado); confirmação de e-mail desativada nas aulas.
- [ ] Criação de contas só pelo admin, em ambiente servidor (Edge Function com a `service_role` como secret) ou pelo painel.
- [ ] Rodar os **Security Advisors** do Supabase antes do deploy.
- [ ] Testes negativos de RLS (etapa 19): professor A × professor B, responsável A × responsável B, responsável × rota de admin.

## Deploy
- [ ] Vercel: Root Directory `frontend`, variáveis `VITE_` no painel, `vercel.json` com rewrite para `/index.html`.
- [ ] Domínio da Vercel em **Site URL** e **Redirect URLs** no Auth do Supabase.

## Dados
- [ ] **Somente dados fictícios** (alunos são menores de idade): nada de nomes, matrículas ou e-mails reais em seed, prints ou conversas com IA.
