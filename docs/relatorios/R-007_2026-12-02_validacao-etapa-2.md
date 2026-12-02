# R-007 — Validação da etapa 2 e Supabase criado em conta separada

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 2 — fechamento (ver docs/roadmap.md) |
| Branch / commit | main / ver `git log` |
| Status | Concluído |

## Pedido
"Validado. O Supabase é outra conta diferente da Vercel, ou seja, diferente do GitHub, mas está criado."

## O que foi feito
- Etapa 2 marcada como `✅ validada pelo PO/SM em 02/12/2026`; P-13 resolvida. — `docs/roadmap.md`, `docs/pendencias.md`
- Projeto do Supabase já criado: registrado na etapa 4 e em `docs/ambiente.md`.
- D-17: o Supabase fica numa conta separada da do GitHub/Vercel, então as variáveis `VITE_*` vão para a Vercel **à mão**
  (sem a integração automática do marketplace). — `docs/decisoes.md`, `docs/ambiente.md`
- Etapa 3 continua bloqueada, agora só por **P-11** e **P-12**, que a validação não respondeu explicitamente.

## Conceito da disciplina aplicado
- **Variáveis de ambiente:** o front só conhece a URL e a chave pública do Supabase; como as contas são diferentes, quem leva esses
  valores para a Vercel é a pessoa, pelo painel (Settings → Environment Variables).

## Decisões tomadas
- D-17 (acima).

## Como testar
1. `docs/roadmap.md`: etapa 2 com ✅; etapa 3 com 🔒 P-11, P-12.
2. Quadro dos Projetos: etapa 2 em Concluído.

## Ação necessária do dono
- [ ] Responder P-11 (professor exclui aula registrada por engano?) e P-12 (professor vê só as ocorrências que registrou?).
- [ ] Ainda **não** executar nada no Supabase: o `schema.sql` sai na etapa 3.

## Pendências / próximos passos
- Etapa 3: `database/schema.sql` comentado.

## Verificação realizada
- Somente documentação; sem build.

## Commit
`docs(etapa-2): etapa 2 validada; Supabase criado em conta separada (D-17)`
