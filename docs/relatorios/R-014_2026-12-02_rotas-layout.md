# R-014 — Rotas: RotaPrivada, rota por perfil, Layout com Outlet, acesso negado e 404

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 7 (ver docs/roadmap.md) |
| Branch / commit | main / ver `git log` |
| Status | Concluído — aguardando validação |

## Pedido
"Prossiga" depois do fechamento da etapa 6 → executar a etapa 7 (H04).

## O que foi feito
- Mapa de rotas com `<Routes>` aninhadas, seguindo `docs/telas-e-rotas.md`. — `frontend/src/App.jsx`
- `RotaPrivada`: sem sessão → `/login` (guarda a página pedida); erro no perfil → "Tentar novamente"; conta desativada → tela
  "Conta desativada"; senão desenha a rota filha no `<Outlet />`. — `frontend/src/routes/RotaPrivada.jsx`
- `RotaPerfil perfil="…"`: role diferente → `/acesso-negado`. — `frontend/src/routes/RotaPerfil.jsx`
- `/` manda cada pessoa para `/admin`, `/professor` ou `/responsavel` conforme o `role` do banco.
- `Layout`: cabeçalho (nome e perfil), botão **Sair**, menu do perfil com `NavLink` e `<Outlet />`. — `frontend/src/components/Layout.jsx`
- Menu e rotas saem de uma lista só; telas futuras abrem "Em construção — etapa N" (D-20). — `frontend/src/routes/menus.js`, `pages/EmConstrucao.jsx`
- Páginas novas: `Inicio` (provisória, no lugar do antigo `PainelProvisorio`), `AcessoNegado`, `NaoEncontrada` (404). — `frontend/src/pages/`
- Login: quem já está logado é levado para a página que pediu ou para o seu painel. — `frontend/src/pages/Login.jsx`
- Removidos `pages/PainelProvisorio.jsx` e `routes/.gitkeep`.

## Conceito da disciplina aplicado
- **React Router:** rotas aninhadas; rota "guardiã" sem tela que só decide e chama `<Outlet />`; `<Navigate replace />`
  (não suja o histórico do botão Voltar); `NavLink` com `aria-current` automático; rota `*` para 404; `useLocation().state`.
- **Props:** `RotaPerfil perfil="admin"`, `EmConstrucao titulo etapa`.
- **Context:** todas as rotas leem sessão e perfil com `useAuth()`, sem passar props de cima para baixo.
- **Segurança:** a rota só organiza a navegação. Se alguém burlar o React, o RLS continua sem devolver dados de outro perfil.

## Decisões tomadas
- D-20 — menu completo com "Em construção" e uma lista única para menu e rotas (`docs/decisoes.md`).

## Como testar
Local: `cd frontend` → `npm run dev` → abrir http://localhost:5173. Ou no site publicado, depois do deploy.
1. Sem estar logado, abrir `/admin/turmas` → vai para o login. Entrar como **admin** → volta direto para Turmas ("Em construção — etapa 8").
2. Como admin: o menu mostra Início, Turmas, Disciplinas, Alunos, Professores, Responsáveis e Ofertas; a página atual fica destacada.
3. Ainda como admin, digitar `/professor` na barra de endereço → **Acesso negado** → "Ir para o meu painel" volta para `/admin`.
4. Sair, entrar como **responsável** → cai em `/responsavel` com menu Início e Mensagens. Abrir `/admin` → Acesso negado.
5. Abrir `/qualquer-coisa` → **Página não encontrada** → "Voltar ao início".
6. Apertar F5 em `/admin/alunos` → a página recarrega normalmente (sem 404 da Vercel).
7. Logado, abrir `/login` → é levado para o seu painel.

## Ação necessária do dono
- [ ] Testar os passos acima com contas de **admin**, **professor** e **responsável**.
- [ ] Validar a etapa 7 (ou mandar observações).

## Pendências / próximos passos
- Etapa 8: admin — alunos, turmas e disciplinas.
- B-06: aviso de JavaScript acima de 500 kB (candidato à etapa 21).

## Verificação realizada
- `npm run lint` sem avisos e `npm run build` concluído (só o aviso de tamanho, B-06).
- **Não** testado no navegador com login real (as senhas das contas ficam com o dono).

## Commit
`feat(etapa-7): rotas por perfil, Layout com Outlet, acesso negado e 404`
