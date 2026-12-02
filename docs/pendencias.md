# Pendências com o dono

> Perguntas que só o dono (professor da disciplina) pode responder. **Fonte única**: os outros documentos apenas apontam para cá.
> Ao receber a resposta: marcar `[x]`, anotar data e resposta, registrar a decisão em [decisoes.md](decisoes.md).
> A coluna **Bloqueia** diz a partir de qual etapa do [roadmap](roadmap.md) a resposta é necessária.

## Abertas

| # | Pergunta / proposta | Recomendação do agente | Bloqueia |
|---|---|---|---|
| P-11 | O professor pode **excluir uma aula** registrada por engano (as frequências dela somem junto)? Ver [permissoes.md](permissoes.md) | Sim, com confirmação; o resto do histórico fica | 3 |
| P-12 | O professor vê só as ocorrências **que ele registrou** ou todas as do aluno (inclusive de outros professores)? | Só as que ele registrou (acesso mínimo) | 3 |

## Resolvidas

| # | Pergunta | Resposta | Data |
|---|---|---|---|
| P-00 | Perfis: `admin`/`usuario` (Prompt 2) ou `admin`/`professor`/`responsavel` (Prompt 1)? | Prompt 1: três perfis, sem cadastro público (D-01) | 2026-11-30 |
| P-01 | Validar a concepção (visão, histórias, modelo de dados) | Validada pelo PO/SM no Quadro dos Projetos (etapa 1). As propostas P-02 a P-09 continuam abertas | 2026-12-02 |
| P-02 | Consolidar `matriculas` em `alunos.id_turma` (perde o histórico de troca de turma)? | Sim, como sugerido (D-09) | 2026-12-02 |
| P-03 | Remover `conversas`: mensagens agrupadas por aluno + participantes? | Sim, como sugerido (D-10) | 2026-12-02 |
| P-04 | Chamar `professores_turmas` de `ofertas`? | Sim, como sugerido (D-11) | 2026-12-02 |
| P-05 | Situação como `ativo boolean` em vez de lista de status? | Sim, como sugerido (D-12) | 2026-12-02 |
| P-06 | Aula completa: "Salvar" só com todos marcados e frequências num único `insert` (sem coluna de situação na aula)? | Sim, como sugerido (D-13) | 2026-12-02 |
| P-07 | Conceito e cota calculados no frontend, com as faixas num único arquivo? | Sim, como sugerido (D-14) | 2026-12-02 |
| P-08 | O professor pode **editar e excluir as próprias ocorrências**? (O Prompt 1 não define.) | Como sugerido: editar sim, excluir não (D-15) | 2026-12-02 |
| P-09 | Criação de contas de professor/responsável: Edge Function já na segunda, ou plano B (admin cria a conta no painel do Supabase e a aplicação completa nome e perfil; Edge Function na quarta)? | Como sugerido: plano B na segunda (D-16) | 2026-12-02 |
| P-13 | Validar a matriz de permissões, as telas e as rotas (etapa 2) | Validada pelo dono (R-007) | 2026-12-02 |
| P-10 | Git: commits na `main` e quando fazer push? | Commit + push na `main` ao final de **cada prompt** (D-08) | 2026-12-02 |
