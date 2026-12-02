# R-005 — Validação das etapas 1 e 1a pelo PO/SM e primeiro push

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 1 e 1a — fechamento (ver docs/roadmap.md) |
| Branch / commit | main / ver `git log` (1º commit do projeto: 86e278c) |
| Status | Concluído |

## Pedido
1. Identidade do git para os commits: `patrickviniciusestevao` e os e-mails `patrick.oliveira@univale.br` / `patrick-vinicius@hotmail.com`.
2. Retorno da validação do PO/SM pelo Quadro dos Projetos (02/12/2026 às 19:29): etapas **1** (Concepção) e **1a** (Análise do legado e
   harness) validadas, com o pedido de fechá-las no roadmap sem alterar código.

## O que foi feito
- Identidade do git configurada **só neste repositório**: `user.name = patrickviniciusestevao`,
  `user.email = patrick.oliveira@univale.br`. O git aceita um único e-mail; o primeiro da lista foi usado. — B-01 resolvido
- Primeiro commit do projeto (`86e278c`), reunindo o que estava no stage desde as etapas 0, 1 e 1a e o R-004.
- Etapas 1 e 1a: status `✅ validada pelo PO/SM em 02/12/2026` (coluna Concluído no quadro). — `docs/roadmap.md`
- P-01 (validar a concepção) resolvida; com isso a **etapa 2 deixou de estar bloqueada**. As propostas P-02 a P-09 continuam abertas,
  porque a validação não disse nada sobre elas. — `docs/pendencias.md`
- Coluna "Commit" do índice preenchida para R-001 a R-004. — `docs/relatorios/README.md`
- Push para `origin/main` e Quadro dos Projetos atualizado (regras 6 e 8 do harness).

## Conceito da disciplina aplicado
- **Git:** `git config` local (vale só para a pasta), primeiro commit e primeiro push, que liga o GitHub ao deploy da Vercel.

## Decisões tomadas
- Nenhuma decisão nova. A validação fecha a P-01.

## Como testar
1. Abrir https://github.com/patrickviniciusestevao/gestao_escolar_aula_pg2: devem aparecer os commits deste prompt na `main`.
2. Abrir o Quadro dos Projetos → Gestão Escolar (GP2): etapas 0, 1 e 1a em **Concluído**; a etapa 2 em A fazer, sem cadeado e marcada como **próxima**.
3. Nas marcações de validação das etapas 1 e 1a, a situação deve aparecer como "Executado pelo projeto".

## Ação necessária do dono
- [ ] Responder às propostas P-02 a P-09 em [pendencias.md](../pendencias.md) antes da etapa 3 (schema).
- [ ] Se quiser que os commits apareçam com o e-mail do Hotmail, trocar com `git config user.email "patrick-vinicius@hotmail.com"`.
- [ ] Na Vercel: se o projeto já estiver ligado ao repositório, o push dispara um deploy. Ele ainda não tem as variáveis do Supabase
      (etapa 20); a tela inicial funciona sem elas.

## Pendências / próximos passos
- Próxima etapa: **2 — Permissões, telas e rotas**.

## Verificação realizada
- `npm run build` no frontend: ok (antes do primeiro push).
- Nenhum código alterado neste prompt.

## Commit
`docs(etapa-1): etapas 1 e 1a validadas pelo PO/SM; P-01 e B-01 resolvidas`
