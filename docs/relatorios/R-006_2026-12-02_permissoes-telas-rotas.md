# R-006 — Permissões (matriz + RLS), telas e rotas, ambiente

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 2 — Permissões, telas e rotas, documentação (Prompt 1, itens 4 a 6) |
| Branch / commit | main / ver `git log` |
| Status | Concluído — aguardando validação (P-13) |

## Pedido
"P-02 a P-09 sim, conforme sugerido. Vercel está ligada. Execute a etapa 2 do roadmap."

## O que foi feito
- **P-02 a P-09 aceitas** como sugerido → decisões D-09 a D-16; concepção marcada como validada e apontando para os documentos novos.
  — `docs/decisoes.md`, `docs/pendencias.md`, `docs/concepcao.md`
- **Item 4 — Permissões:** regras gerais (G1–G8), funções auxiliares `security definer`, matriz entidade × ação × perfil das 10 tabelas com a
  regra de RLS de cada célula, criação segura de contas (plano B) e roteiro de **16 testes negativos** (mesmo perfil e entre perfis).
  — `docs/permissoes.md`
- **Item 5 — Telas e rotas:** estrutura das rotas no React Router (`RotaPrivada`, `RotaPerfil`, `Layout` com `Outlet`), rotas públicas,
  com login e exclusivas de cada perfil, com as histórias e a etapa de cada tela. Sem área do aluno e sem cadastro público. — `docs/telas-e-rotas.md`
- **Item 6 — Estrutura e ambiente:** as pastas já existiam (etapa 0); documentei Supabase, variáveis públicas × segredos do servidor,
  GitHub e Vercel, sem credenciais. — `docs/ambiente.md`
- Links novos no HARNESS (fontes da verdade) e no README.
- Etapa 3 fica bloqueada por **P-13** (validar esta etapa); novas perguntas **P-11** e **P-12**.

## Conceito da disciplina aplicado
- **Rota protegida × dado protegido:** `RotaPrivada`/`RotaPerfil` com `<Navigate replace />` só organizam a navegação; o RLS é quem decide
  quais linhas cada usuário recebe. Os testes negativos provam isso chamando o Supabase direto pelo console.
- **Acesso mínimo:** cada perfil só alcança o que precisa (o admin não lê mensagens nem frequências).

## Decisões tomadas
- D-09 a D-16 (respostas do dono às P-02 a P-09).
- Propostas novas, ainda **sem decisão**:
  - turmas e disciplinas legíveis por qualquer usuário ativo (catálogo, sem dado pessoal);
  - nenhum usuário, nem o admin, altera o próprio `role`/`ativo`;
  - mensagens: só a coluna `lida_em` pode ser alterada, e só por quem recebeu (`grant update (lida_em)`);
  - P-11 (professor exclui aula registrada por engano) e P-12 (professor vê só as ocorrências que registrou).

## Como testar
1. Abrir `docs/permissoes.md` e conferir, para cada perfil, se a matriz bate com o Prompt 1 §2 e §3 (ex.: o admin não lê mensagens; o responsável não edita nada).
2. Abrir `docs/telas-e-rotas.md` e conferir se existe tela para cada uma das histórias H01–H24 (a coluna "Histórias" ajuda).
3. Conferir os testes negativos T01–T16: eles serão executados na etapa 19.

## Ação necessária do dono
- [ ] Validar a etapa 2 (P-13) — pode ser pelo Quadro dos Projetos.
- [ ] Responder P-11 e P-12 em [pendencias.md](../pendencias.md).

## Pendências / próximos passos
- Etapa 3: gerar `database/schema.sql` comentado a partir desta matriz.

## Verificação realizada
- Conferido que cada história H01–H24 aparece em pelo menos uma rota e que cada tabela do modelo tem linha na matriz.
- Sem `npm run build`: nenhum código mudou.

## Commit
`docs(etapa-2): permissões com RLS, telas e rotas, ambiente; P-02 a P-09 aceitas`
