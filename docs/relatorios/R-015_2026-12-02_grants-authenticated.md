# R-015 — Correção: GRANT das tabelas para usuários logados (migration 001)

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 3a — correção da etapa 3 (ver docs/roadmap.md) |
| Branch / commit | main / ver `git log` |
| Status | Concluído — aguardando o dono executar a migration |

## Pedido
Ao testar a etapa 7 no site publicado, o admin entrou e viu: "Não foi possível carregar o seu perfil. permission denied for table profiles".

## Causa
- "permission denied" é erro de **GRANT**, não de RLS (o RLS, quando bloqueia, devolve lista vazia).
- O `schema.sql` (etapa 3) supunha que o Supabase já dá acesso às tabelas para o papel `authenticated` e só fechava colunas.
  Neste projeto esse acesso automático não existe (projetos novos podem vir com a exposição automática de tabelas desligada).
- Por isso o login no Supabase Auth funciona, mas a leitura de `profiles` é recusada. Atinge **todas** as tabelas, não só `profiles`.

## O que foi feito
- `database/migrations/001_grants_authenticated.sql` (novo, comentado): GRANT de select/insert/update/delete nas 10 tabelas para
  `authenticated`, uso das sequências, as mesmas travas por coluna da seção 6 do schema e nenhum acesso para `anon`.
- `database/schema.sql`, seção 6: passa a incluir esses GRANTs, para uma instalação do zero já sair certa.
- D-21 em `docs/decisoes.md`; convenção do banco no `HARNESS.md` (toda tabela nova recebe GRANT explícito).
- Roadmap: linha 3a.

## Conceito da disciplina aplicado
- **Segurança em duas camadas no PostgreSQL:** GRANT decide se o papel pode usar a tabela/coluna; RLS decide quais linhas.
  Liberar o GRANT para quem está logado não expõe dados, porque o RLS continua filtrando por perfil.
- **Mensagens de erro como pista:** "permission denied" (GRANT) × resultado vazio (RLS).

## Decisões tomadas
- D-21 (acima).

## Como testar
1. Dono executa a migration 001 no SQL Editor (passo a passo abaixo).
2. Recarregar https://gestao-escolar-aula-pg2.vercel.app (ou clicar em "Tentar novamente") → o admin entra no painel `/admin`.
3. Seguir o roteiro da etapa 7 (R-014).

## Ação necessária do dono
- [ ] Supabase → **SQL Editor** → **New query** → colar todo o `database/migrations/001_grants_authenticated.sql` → **Run**.
- [ ] (Opcional) Rodar a consulta de conferência do fim do arquivo: 10 tabelas com privilégios para `authenticated`, nenhuma para `anon`.
- [ ] Testar a etapa 7.

## Pendências / próximos passos
- Validar a etapa 7 depois do teste.

## Verificação realizada
- Revisão do SQL contra o `schema.sql` (nomes das tabelas e travas por coluna). O agente **não** executa SQL (regra 1).
- Sem mudança de código no front; sem build.

## Commit
`fix(etapa-3a): GRANT das tabelas para authenticated (migration 001)`
