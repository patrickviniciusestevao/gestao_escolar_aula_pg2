# R-012 — Validação da etapa 6 (login, AuthContext, sair, conta desativada)

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 6 — fechamento (ver docs/roadmap.md) |
| Branch / commit | main / ver `git log` |
| Status | Concluído |

## Pedido
Retorno da validação do PO/SM pelo Quadro dos Projetos (02/12/2026, 21:07): etapa 6 validada. Exemplo prático conferido:
"Uma pessoa abre o sistema, digita e-mail e senha na tela de login e entra. Ela pode clicar em sair. Se a conta estiver
desativada, o sistema avisa e não deixa entrar." Pedido explícito: não alterar código.

## O que foi feito
- Etapa 6 marcada como `✅ concluída — validada pelo PO/SM em 02/12/2026` e ligada a este relatório. — `docs/roadmap.md`
- Índice de relatórios atualizado. — `docs/relatorios/README.md`
- Quadro dos Projetos: etapa 6 levada para Concluído e a marcação do PO registrada como executada.
- Nenhum código alterado.

## Conceito da disciplina aplicado
- **Context API:** o `AuthContext` guarda sessão e perfil e entrega `entrar` e `sair` a qualquer tela, sem passar props em cadeia.
- **Formulário controlado + service:** a tela de login não chama o Supabase direto; usa `services/auth`.

## Decisões tomadas
- Nenhuma.

## Como testar
1. Abrir o sistema (local com `npm run dev` em `frontend/` ou o domínio da Vercel).
2. Entrar com uma conta de teste ativa (ver R-009) → o sistema entra.
3. Clicar em **Sair** → volta para a tela de login.
4. Entrar com uma conta desativada (`ativo = false`) → o sistema avisa que a conta está desativada e não deixa entrar.

## Ação necessária do dono
- [ ] Conferir a etapa 6 em Concluído no Quadro dos Projetos.
- [ ] Quando quiser, pedir a etapa 7 (rotas por perfil, Layout, acesso negado e 404).

## Pendências / próximos passos
- Etapa 7.

## Verificação realizada
- Somente documentação; sem build (nenhum código mudou).

## Commit
`docs(etapa-6): etapa 6 validada pelo PO/SM`
