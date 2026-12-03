# HARNESS — como trabalhar neste repositório

> **Harness** = o conjunto de regras, convenções e automações que guiam quem desenvolve aqui: o agente de IA **e** as pessoas.
> Este arquivo define **como** trabalhar. O **quê** construir está em [specs/](specs/) (prompts do professor) e em [docs/](docs/).
> O histórico do que já foi feito está em [docs/relatorios/](docs/relatorios/README.md).
>
> O Claude Code só carrega sozinho um arquivo chamado `CLAUDE.md`; por isso o [CLAUDE.md](CLAUDE.md) apenas importa este arquivo.
> O [AGENTS.md](AGENTS.md) faz o mesmo para outras ferramentas (Cursor, Codex…). **Edite sempre este arquivo**, nunca os atalhos.
>
> Adaptado do harness do projeto APP FONO (ver [R-003](docs/relatorios/R-003_2026-11-30_analise-legado-e-harness.md)).

## Projeto em uma linha
**Sistema de Controle de Frequência Escolar**: professores registram frequência e ocorrências; responsáveis acompanham presenças,
faltas, conceito, cota de faltas e trocam mensagens com os professores. Projeto didático da disciplina Desenvolvimento Front-end (Sistemas de Informação).

**Papéis:** o **professor da disciplina (dono)** valida cada etapa e decide as regras de negócio. O agente propõe e pergunta; nunca decide regra sozinho.

## Fontes da verdade
| Assunto | Arquivo |
|---|---|
| Requisitos, perfis, regras de negócio, escopo | [specs/PROMPT_1_Concepcao_Frequencia_Escolar.md](specs/PROMPT_1_Concepcao_Frequencia_Escolar.md) |
| Stack, estrutura, regras técnicas, forma de trabalho | [specs/PROMPT_2_Especificacao_Tecnica_React_Supabase.md](specs/PROMPT_2_Especificacao_Tecnica_React_Supabase.md) |
| Visão, histórias e modelo de dados | [docs/concepcao.md](docs/concepcao.md) |
| Permissões (matriz + RLS) e testes negativos | [docs/permissoes.md](docs/permissoes.md) |
| Telas e rotas por perfil | [docs/telas-e-rotas.md](docs/telas-e-rotas.md) |
| Supabase, variáveis, GitHub e Vercel | [docs/ambiente.md](docs/ambiente.md) |
| Etapas e status | [docs/roadmap.md](docs/roadmap.md) |
| Decisões tomadas | [docs/decisoes.md](docs/decisoes.md) |
| Perguntas em aberto para o dono | [docs/pendencias.md](docs/pendencias.md) |
| Problemas e melhorias conhecidos | [docs/backlog.md](docs/backlog.md) |
| Checklist de segurança e deploy | [docs/seguranca.md](docs/seguranca.md) |

**Quando os dois prompts divergirem:** o Prompt 1 vale para regras de negócio (3 perfis `admin`, `professor`, `responsavel`;
**sem cadastro público**) e o Prompt 2 vale para a stack e a forma de trabalho (decisão D-01).

**Regra contra duplicação:** cada informação mora em **um** lugar; os outros documentos apenas apontam.

## Regras inegociáveis
1. **Banco é do dono.** O agente NÃO executa SQL, não altera o Supabase nem dados. Ele gera `database/schema.sql` (e depois
   `database/migrations/NNN_descricao.sql`, se o schema mudar), **comentado e explicado**, e o dono executa no SQL Editor.
2. **Uma etapa por vez.** Cada linha de [docs/roadmap.md](docs/roadmap.md) é um prompt. Ao concluir, parar e esperar o "OK" do dono.
3. **Relatório a cada etapa.** Todo prompt que altera o projeto gera um relatório em `docs/relatorios/R-NNN_AAAA-MM-DD_titulo.md`
   (modelo em [docs/relatorios/README.md](docs/relatorios/README.md)) e atualiza o índice. Atualizar também o documento do assunto:
   status em `roadmap.md`, decisão em `decisoes.md`, pergunta em `pendencias.md`, problema em `backlog.md`.
   O hook `.claude/hooks/exigir-relatorio.js` bloqueia `git commit` do agente sem relatório novo ou alterado.
4. **Segurança:** nunca versionar `.env`, nunca usar `service_role` no frontend nem em variáveis `VITE_*`. Quem protege o dado é o **RLS**,
   não a rota do React. **Somente dados fictícios** (alunos são menores de idade).
5. **Verificação mínima:** `npm run build` no frontend a cada etapa de código. Sem suítes de teste longas sem pedido.
6. **Git:** um commit por prompt, na branch `main`, mensagem `tipo(etapa-N): resumo` (tipos: `feat`, `fix`, `docs`, `chore`, `style`).
   **Ao final de cada prompt: commit + push** para `origin` (https://github.com/patrickviniciusestevao/gestao_escolar_aula_pg2),
   autorizado pelo dono em 2026-12-02 (D-08). Atenção: o push dispara deploy na Vercel; por isso só se faz push com o build passando.
7. **`estrutura_legado/` fica fora do git** (documentos e logins de outro projeto). Só serve de referência local.
8. **Quadro dos Projetos:** ao final de cada prompt, depois do push, atualizar o artefato
   [Quadro dos Projetos](https://claude.ai/artifact/5es115RGyshhbwhdMdsRLn) com `node .claude/scripts/atualizar-quadro.js` (ver o próprio script).

## Fluxo de uma etapa
1. Ler o pedido, a linha da etapa no roadmap e os documentos de referência.
2. Dúvida que muda o resultado (regra de negócio, permissão, onde guardar o dado) → perguntar ao dono antes; registrar em `pendencias.md`.
3. Mudança de banco → gerar o SQL comentado e explicar; o dono executa.
4. Implementar o mais simples possível (código que o aluno consiga explicar); rodar a verificação mínima.
5. Escrever o relatório e atualizar os documentos do assunto.
6. Commit + push (regra 6) e atualização do Quadro dos Projetos (regra 8).
7. Responder ao dono com: **o que foi feito, conceito da disciplina aplicado, como testar e o commit enviado**. Parar e esperar o "OK".

Etapa que cresceu demais: entregar o que está pronto e funcionando, registrar o resto como `Nb` no roadmap e parar.

## Como falar com o dono
- Português do Brasil, linguagem simples, explicando o porquê. Os alunos usam Windows, com o terminal do VS Code.
- Quando houver opções, recomendar uma e dizer por quê.
- Ao terminar, dizer em checklist o que o dono precisa fazer (testar, executar SQL, validar).

## Estrutura do repositório
```
HARNESS.md   este arquivo · CLAUDE.md e AGENTS.md = atalhos · README.md = porta de entrada
specs/       prompts do professor (requisitos e especificação técnica) — não editar sem pedido
docs/        concepcao, roadmap, decisoes, pendencias, backlog, seguranca, design (futuro), relatorios/
database/    schema.sql (gerado pelo agente, executado pelo dono) e migrations/ (se necessário)
frontend/    React + Vite (JavaScript) + Tailwind v4
.claude/     settings.json (hook) e hooks/exigir-relatorio.js
estrutura_legado/  referência local de outro projeto (fora do git)
```

## Convenções

**Banco (PostgreSQL / Supabase)**
- Tabelas no **plural**, atributos no **singular**, tudo em minúsculas com `_` (snake_case).
- PK simples `id_<tabela no singular>` (`alunos.id_aluno`); sem chaves compostas: tabela associativa tem PK própria e a unicidade do par fica num `unique`.
- FK com o nome da PK referenciada; papéis diferentes ganham o nome do papel (`id_professor`, `id_responsavel`, `id_remetente`).
- Exceção: `profiles.id_profile` = `auth.users.id` (uuid).
- Nomes de constraint: `uk_<tabela>_<coluna>`, `chk_<tabela>_<regra>`, `fk_<tabela>_<referência>`, `idx_<tabela>_<coluna>`.
- **RLS ligado em todas as tabelas** e **GRANT explícito** para `authenticated` em toda tabela nova (não depender do acesso automático do Supabase; ver R-015); funções auxiliares (`is_admin()` etc.) com `security definer` e `set search_path`.
- Totais, percentuais e conceitos **não são armazenados**: são calculados.
- Preferir **desativar** (`ativo = false`) a excluir quando houver histórico.

**Frontend**
- React + Vite em **JavaScript** (sem TypeScript); Tailwind v4 via `@tailwindcss/vite`; sem Redux, axios, biblioteca de componentes prontos ou backend próprio.
- Pastas: `components/`, `pages/`, `contexts/`, `services/`, `routes/`.
- **Componente não chama o Supabase direto:** usa funções de `services/` que retornam os dados ou lançam o erro (`if (error) throw error`).
- Dados remotos com TanStack Query (`useQuery` para ler, `useMutation` para gravar, `invalidateQueries` depois de gravar; `retry: 1`).
- `AuthContext` com sessão, perfil, entrar e sair (`onAuthStateChange` com cleanup). `RotaPrivada` e rotas por perfil com `<Navigate replace />`.
- Toda tela com dados tem os 4 estados: **Carregando, Erro (com "Tentar novamente"), Vazio e Sucesso**.
- Formulários controlados; o mesmo formulário cria e edita; excluir/desativar sempre pede confirmação.
- Responsivo (celular e desktop), acessível (contraste, foco visível, `label` em todo campo); cor nunca é o único indicador.
- Comentários didáticos em português, ligando ao conteúdo das aulas (props, state, Context, Router, useQuery).
