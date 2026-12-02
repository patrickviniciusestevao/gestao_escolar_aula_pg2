# R-004 — Repositório renomeado, push a cada prompt e Quadro dos Projetos

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | — (ajuste do harness, fora do roadmap) |
| Branch / commit | main / pendente (B-01) |
| Status | Concluído — aguardando validação |

## Pedido
1. "O repositório foi renomeado para: https://github.com/patrickviniciusestevao/gestao_escolar_aula_pg2.git"
2. "No final de cada prompt atualize o GitHub com commit e push e atualize o quadro de projetos que é um artefato no Claude Code."

## O que foi feito
- Remote `origin` apontado para `https://github.com/patrickviniciusestevao/gestao_escolar_aula_pg2.git` (configuração local do git;
  o repositório remoto ainda está vazio).
- Regra 6 do harness reescrita: **commit + push ao final de cada prompt**, só com o build passando (o push dispara deploy na Vercel).
  Nova regra 8: atualizar o **Quadro dos Projetos** depois do push. O fluxo da etapa ganhou o passo 6. — `HARNESS.md`
- Script que transforma o `docs/roadmap.md` deste projeto no formato do quadro e o coloca dentro do `dados.json` do artefato,
  sem mexer nos outros projetos. — `.claude/scripts/atualizar-quadro.js`
- Projeto **Gestão Escolar (GP2)** incluído no [Quadro dos Projetos](https://claude.ai/artifact/5es115RGyshhbwhdMdsRLn).
- P-10 resolvida, D-08 registrada, B-01 atualizado — `docs/pendencias.md`, `docs/decisoes.md`, `docs/backlog.md`.

## Conceito da disciplina aplicado
- **Git e GitHub:** remote, commit e push; o push na `main` é o gatilho do deploy contínuo na Vercel.
- **Rastreabilidade:** o quadro lê o mesmo roadmap que o time usa, então status e relatórios ficam num lugar só.

## Decisões tomadas
- D-08: commit + push a cada prompt e atualização do quadro (substitui a parte "push só com autorização" da D-07).

## Como testar
1. `git remote -v` → deve mostrar `gestao_escolar_aula_pg2`.
2. Abrir o Quadro dos Projetos e clicar no cartão **Gestão Escolar (GP2)**: as etapas 0 a 21 aparecem nas colunas
   (0 em Concluído; 1 e 1a em Aguardando validação; 2 a 21 em A fazer, com a 2 e a 9 marcadas como bloqueadas).

## Ação necessária do dono
- [ ] Configurar o git desta máquina (B-01), no terminal do VS Code, dentro da pasta do projeto:
      `git config user.name "Seu Nome"` e `git config user.email "seu-email-do-github"`. Depois disso, o próximo prompt faz
      o primeiro commit (com tudo o que está no stage desde a etapa 0) e o primeiro push.
- [ ] Na Vercel, conferir se o projeto aponta para o repositório renomeado.

## Pendências / próximos passos
- Commit e push deste prompt ficaram para depois de B-01.
- O quadro também é atualizado por um gerador que roda em outra máquina e lê outra pasta de projetos. Se ele republicar o
  `dados.json` sem este projeto, o cartão some até o próximo prompt daqui.

## Verificação realizada
- Script do quadro rodado sobre o `dados.json` atual do artefato: 23 etapas lidas, os outros 14 projetos mantidos.
- Sem `npm run build`: nenhum código do frontend mudou.
- Não testado: o push (bloqueado por B-01).

## Commit sugerido
`chore(harness): push a cada prompt e projeto no Quadro dos Projetos`
