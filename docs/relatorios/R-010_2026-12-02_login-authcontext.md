# R-010 — Login, AuthContext, sair e conta desativada

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 5 (fechamento) e 6 — `.env`, `services/auth`, `AuthContext`, login, sair, conta desativada |
| Branch / commit | main / ver `git log` |
| Status | Concluído — aguardando validação |

## Pedido
"Feito: usuários criados, SQL executado e publishable adicionada ao .env. Prossiga."

## O que foi feito
- Etapa 5 marcada como executada pelo dono.
- **`services/supabase.js`**: em vez de quebrar, exporta `configuracaoAusente`; sem as variáveis, o app mostra a tela
  "Configuração do Supabase ausente" (resolve B-02 e protege o site publicado na Vercel).
- **`services/auth.js`**: `entrar`, `sair`, `buscarSessao`, `ouvirMudancasDeSessao` (devolve a função de cleanup), `buscarPerfil` e
  a tradução das mensagens de erro do login.
- **`contexts/useAuth.js`** (Context + hook `useAuth`) e **`contexts/AuthContext.jsx`** (`AuthProvider`): sessão em `useState`,
  `onAuthStateChange` num `useEffect` com cleanup, perfil buscado com `useQuery` só quando há sessão, `sair` limpa o cache.
- **Telas:** `Login` (formulário controlado + `useMutation`, sem cadastro público), `ContaDesativada` (H03),
  `PainelProvisorio` (mostra nome e perfil; a etapa 7 troca pelas rotas) e `ConfiguracaoAusente`.
- **Componentes:** `Carregando` e `MensagemErro` (com "Tentar novamente"), reaproveitados nas próximas telas.
- `App.jsx` decide o que mostrar: carregando → erro do perfil → login → conta desativada → painel.
- Backlog: B-02 resolvido; B-04 (`.env` incompleto) e B-05 (variáveis na Vercel) abertos para o dono.

## Conceito da disciplina aplicado
- **Context:** `AuthProvider` envolve o app e qualquer tela lê `useAuth()` sem passar props por vários níveis.
- **useEffect com cleanup:** o ouvinte do Supabase é desligado quando o componente sai da tela.
- **useQuery × useMutation:** `useQuery` para ler o perfil (com cache e `enabled`); `useMutation` para a ação de entrar.
- **Formulário controlado:** o valor dos campos vive no state.
- **RLS:** a tela de conta desativada é só aviso; quem impede o acesso aos dados é o banco (regra G3).

## Decisões tomadas
- Nenhuma nova.

## Como testar
1. Corrigir o `frontend/.env` (B-04): preencher `VITE_SUPABASE_URL` (Supabase → Project Settings → Data API → Project URL) e
   **apagar** a linha `SUPABASE_SERVICE_ROLE_KEY=`.
2. No terminal do VS Code: `cd frontend` e `npm run dev`, depois abrir o endereço mostrado (normalmente http://localhost:5173).
3. Senha errada → "E-mail ou senha incorretos."
4. `prof.ana@example.com` → "Olá, Ana Teste Professora · Perfil: Professor". Repetir com o admin e a Carla.
5. `resp.inativo@example.com` → tela "Conta desativada", só com o botão Sair.
6. **Sair** → volta para o login. Atualizar a página (F5) logado → continua logado (sessão salva).
7. Sem o `.env` → tela "Configuração do Supabase ausente".

## Ação necessária do dono
- [ ] Corrigir o `frontend/.env` (B-04) e testar os passos acima.
- [ ] Cadastrar `VITE_SUPABASE_URL` e `VITE_SUPABASE_PUBLISHABLE_KEY` na Vercel (B-05) e fazer **Redeploy**.
- [ ] Validar a etapa 6.

## Pendências / próximos passos
- Etapa 7: rotas (`RotaPrivada`, rota por perfil, `Layout` com `Outlet`, acesso negado e 404).

## Verificação realizada
- `npm run build`: ok. `npm run lint` (oxlint): sem avisos.
- Build extra com variáveis fictícias para garantir que o código de login também compila (com a URL vazia, o Vite descarta esse código).
- **Não testado** o login real: a `VITE_SUPABASE_URL` está vazia nesta máquina.

## Commit
`feat(etapa-6): login, AuthContext, sair e conta desativada`
