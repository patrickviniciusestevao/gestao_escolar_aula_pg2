# Pendências com o dono

> Perguntas que só o dono (professor da disciplina) pode responder. **Fonte única**: os outros documentos apenas apontam para cá.
> Ao receber a resposta: marcar `[x]`, anotar data e resposta, registrar a decisão em [decisoes.md](decisoes.md).
> A coluna **Bloqueia** diz a partir de qual etapa do [roadmap](roadmap.md) a resposta é necessária.

## Abertas

| # | Pergunta / proposta | Recomendação do agente | Bloqueia |
|---|---|---|---|
| P-02 | Consolidar `matriculas` em `alunos.id_turma` (perde o histórico de troca de turma)? | Sim, mais simples para 2 aulas | 3 |
| P-03 | Remover `conversas`: mensagens agrupadas por aluno + participantes? | Sim | 3 |
| P-04 | Chamar `professores_turmas` de `ofertas`? | Sim, nome mais claro | 3 |
| P-05 | Situação como `ativo boolean` em vez de lista de status? | Sim | 3 |
| P-06 | Aula completa: "Salvar" só com todos marcados e frequências num único `insert` (sem coluna de situação na aula)? | Sim | 3 |
| P-07 | Conceito e cota calculados no frontend, com as faixas num único arquivo? | Sim | 13 |
| P-08 | O professor pode **editar e excluir as próprias ocorrências**? (O Prompt 1 não define.) | Editar sim; excluir não (preserva histórico) | 14 |
| P-09 | Criação de contas de professor/responsável: Edge Function já na segunda, ou plano B (admin cria a conta no painel do Supabase e a aplicação completa nome e perfil; Edge Function na quarta)? | Plano B na segunda | 9 |

## Resolvidas

| # | Pergunta | Resposta | Data |
|---|---|---|---|
| P-00 | Perfis: `admin`/`usuario` (Prompt 2) ou `admin`/`professor`/`responsavel` (Prompt 1)? | Prompt 1: três perfis, sem cadastro público (D-01) | 2026-11-30 |
| P-01 | Validar a concepção (visão, histórias, modelo de dados) | Validada pelo PO/SM no Quadro dos Projetos (etapa 1). As propostas P-02 a P-09 continuam abertas | 2026-12-02 |
| P-10 | Git: commits na `main` e quando fazer push? | Commit + push na `main` ao final de **cada prompt** (D-08) | 2026-12-02 |
