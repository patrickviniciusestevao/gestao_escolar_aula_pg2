# Backlog técnico

> Problemas, lacunas e melhorias conhecidos (B-NN), com o lugar e a etapa que resolve. Números nunca são reutilizados.

| ID | Problema | Onde | Etapa / status |
|---|---|---|---|
| B-01 | Git sem nome/e-mail configurados nesta máquina: nenhum commit foi feito ainda (tudo está no stage) | máquina do dono | ✅ resolvido em 2026-12-02 (identidade local do repositório; 1º commit 86e278c) |
| B-02 | `frontend/src/services/supabase.js` lança erro se o `.env` não existir; hoje não quebra porque ainda não é importado | `services/supabase.js` | ⏳ 6 (criar `.env`) |
| B-03 | Correção de frequência: usar `update` (só a coluna `presente` é liberada). Um `upsert` do supabase-js tenta atualizar `id_aula`/`id_aluno` e o banco recusa | `services/` da chamada | ⏳ 11 |
