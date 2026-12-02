# R-009 — Schema executado; dados fictícios e contas de teste

| Campo | Valor |
|---|---|
| Data | 2026-12-02 |
| Etapa | 4 (fechamento) e 5 — Dados fictícios, contas de teste e 1º admin |
| Branch / commit | main / ver `git log` |
| Status | Concluído — aguardando execução e validação pelo dono |

## Pedido
"Feito... prossiga." (o dono executou o `schema.sql` e ajustou o Auth — etapa 4 — e pediu a próxima etapa)

## O que foi feito
- Etapas 3 e 4 marcadas como concluídas pelo dono; itens do checklist de segurança marcados (RLS ligado, cadastro público desligado).
  — `docs/roadmap.md`, `docs/seguranca.md`, `docs/ambiente.md`
- **`database/seed_dados_ficticios.sql`** (gerado, **não executado**):
  - confere se as 6 contas de teste já existem e, se faltar alguma, para com uma mensagem dizendo quais;
  - completa nome e perfil das contas e **promove o 1º admin**;
  - cria 2 turmas, 4 disciplinas, 8 alunos (1 desativado), 4 ofertas e 5 vínculos, pensados para os testes negativos:
    a professora Ana só dá aula no 6º A e o professor Bruno só no 7º B; a Carla tem filhos nas duas turmas; o Alfa tem dois
    responsáveis; a conta inativa está vinculada, mas não deve ver nada;
  - pode rodar mais de uma vez sem duplicar (`on conflict do nothing`) e termina com uma contagem.
- Tabela das contas de teste (sem senhas) em `docs/ambiente.md`.

## Conceito da disciplina aplicado
- **Dados de teste planejados para o RLS:** cada conta existe para provar uma regra (mesmo perfil × perfis diferentes).
- **Sem dados reais de menores:** nomes claramente fictícios e e-mails no domínio reservado `example.com`.

## Decisões tomadas
- Nenhuma nova. As contas são criadas no painel do Supabase (D-16) e completadas por SQL nesta etapa.

## Como testar (pelo dono)
1. Supabase → Authentication → Users → **Add user → Create new user**, para cada um dos 6 e-mails
   (`admin`, `prof.ana`, `prof.bruno`, `resp.carla`, `resp.daniel`, `resp.inativo` `@example.com`), com uma senha de teste e
   **Auto Confirm User** marcado.
2. SQL Editor → colar `database/seed_dados_ficticios.sql` → Run.
3. O resultado final deve mostrar: profiles 6 · turmas 2 · disciplinas 4 · alunos 8 · ofertas 4 · responsaveis_alunos 5.
4. Table Editor → `profiles`: `admin@example.com` com role `admin`; `resp.inativo` com `ativo = false`.

## Ação necessária do dono
- [ ] Criar as 6 contas e executar o seed (passos acima); guardar as senhas fora do repositório.
- [ ] Validar a etapa 5.

## Pendências / próximos passos
- Etapa 6: `.env`, `services/auth`, `AuthContext`, tela de login, sair e conta desativada (precisa da URL e da chave pública do Supabase no `frontend/.env`).

## Verificação realizada
- Sintaxe conferida com o parser do PostgreSQL (`libpg-query`): 8 comandos sem erro.
- **Não** executado em banco nenhum (regra 1 do harness).

## Commit
`feat(etapa-5): seed com dados fictícios, contas de teste e 1º admin`
