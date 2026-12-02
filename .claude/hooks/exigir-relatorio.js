// Hook do harness (HARNESS.md, regra 3): antes de qualquer `git commit` feito pelo agente,
// exige um relatório docs/relatorios/R-NNN_*.md novo ou alterado (no stage ou no diretório).
// Sem relatório, o commit é bloqueado (código de saída 2 = o Claude Code cancela a ação e mostra a mensagem).
// Pessoas que fazem commit pelo terminal não passam por este hook.

const { execSync } = require('node:child_process')

let entrada = ''
process.stdin.on('data', (parte) => (entrada += parte))
process.stdin.on('end', () => {
  let comando = ''
  try {
    comando = JSON.parse(entrada)?.tool_input?.command ?? ''
  } catch {
    process.exit(0) // entrada inesperada: não bloqueia
  }

  // Só interessa "git commit" (com ou sem opções antes, ex.: git -C pasta commit).
  if (!/\bgit\b(\s+-\S+(\s+\S+)?)*\s+commit\b/.test(comando)) process.exit(0)

  let alterados = ''
  try {
    alterados = execSync('git status --porcelain --untracked-files=all -- docs/relatorios', {
      cwd: process.env.CLAUDE_PROJECT_DIR || process.cwd(),
      encoding: 'utf8',
    })
  } catch {
    process.exit(0) // fora de um repositório git: não bloqueia
  }

  const temRelatorio = alterados
    .split('\n')
    .some((linha) => /docs\/relatorios\/R-\d{3}_[^/]+\.md$/.test(linha.trim()))

  if (!temRelatorio) {
    console.error(
      'Commit bloqueado pelo harness: crie ou atualize um relatório em docs/relatorios/R-NNN_AAAA-MM-DD_titulo.md ' +
        '(modelo em docs/relatorios/README.md) e atualize o índice antes de commitar.',
    )
    process.exit(2)
  }
  process.exit(0)
})
