# Backlog técnico

> Problemas, lacunas e melhorias conhecidos (B-NN), com o lugar e a etapa que resolve. Números nunca são reutilizados.

| ID | Problema | Onde | Etapa / status |
|---|---|---|---|
| B-01 | Git sem nome/e-mail configurados nesta máquina: nenhum commit foi feito ainda (tudo está no stage) | máquina do dono | ✅ resolvido em 2026-12-02 (identidade local do repositório; 1º commit 86e278c) |
| B-02 | `frontend/src/services/supabase.js` lança erro se o `.env` não existir; hoje não quebra porque ainda não é importado | `services/supabase.js` | ✅ resolvido na etapa 6: sem as variáveis, o app mostra a tela "Configuração do Supabase ausente" (R-010) |
| B-03 | Correção de frequência: usar `update` (só a coluna `presente` é liberada). Um `upsert` do supabase-js tenta atualizar `id_aula`/`id_aluno` e o banco recusa | `services/` da chamada | ⏳ 11 |
| B-04 | `frontend/.env` com `VITE_SUPABASE_URL` vazia e uma linha `SUPABASE_SERVICE_ROLE_KEY=` (vazia, mas não deve existir no front) | `frontend/.env` (máquina do dono) | ⏳ dono corrige (R-010) |
| B-05 | Variáveis `VITE_*` ainda não cadastradas na Vercel: o site publicado mostra "Configuração do Supabase ausente" | Vercel → Settings → Environment Variables | ✅ resolvido em 02/12/2026: o dono cadastrou as 2 variáveis (Production) e o deploy seguinte já as leu (R-013) |
| B-06 | Build avisa que o JavaScript passou de 500 kB (supabase-js + React Query + Router). Não quebra nada; dá para dividir com `React.lazy` por perfil | `frontend/src/App.jsx` | ⏳ candidato à etapa 21 |
