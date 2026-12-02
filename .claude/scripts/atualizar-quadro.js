// Atualiza este projeto no "Quadro dos Projetos" (artefato do Claude Code — HARNESS.md, regra 8).
//
// O quadro lê um arquivo dados.json com a lista de projetos e as etapas de cada roadmap.
// Este script lê o docs/roadmap.md DESTE projeto, monta o bloco do projeto no mesmo formato
// e o coloca (ou substitui) dentro de um dados.json já baixado do quadro. Os outros projetos ficam intactos.
//
// Uso (o agente faz isso ao final de cada prompt):
//   1. baixar o dados.json atual do artefato (Artifact → read, path "dados.json");
//   2. node .claude/scripts/atualizar-quadro.js <caminho/do/dados.json>
//   3. republicar só o dados.json no artefato (Artifact → publish com files {"dados.json": ...}).

const fs = require('node:fs')
const path = require('node:path')
const { execSync } = require('node:child_process')

const RAIZ = path.resolve(__dirname, '..', '..')
const FONTE = 'docs/roadmap.md'
const REPO = { url: 'https://github.com/patrickviniciusestevao/gestao_escolar_aula_pg2', branch: 'main' }
const PROJETO = { chave: 'gestao-escolar-gp2', grupo: 'Univale', nome: 'Gestão Escolar (GP2)', pasta: 'APP_ESCOLA_GP2' }

const arquivo = process.argv[2]
if (!arquivo) {
  console.error('Informe o caminho do dados.json baixado do quadro.')
  process.exit(1)
}

const git = (cmd) => {
  try {
    return execSync(`git ${cmd}`, { cwd: RAIZ, encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] })
  } catch {
    return ''
  }
}

// Data/hora no fuso de Brasília no formato "AAAA-MM-DD HH:MM" (o quadro espera esse formato).
const brasilia = (data) => {
  const p = Object.fromEntries(
    new Intl.DateTimeFormat('pt-BR', {
      timeZone: 'America/Sao_Paulo', year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit', hour12: false,
    }).formatToParts(data).map((x) => [x.type, x.value]),
  )
  return `${p.year}-${p.month}-${p.day} ${p.hour}:${p.minute}`
}

// Quando cada linha do roadmap mudou pela última vez (git blame). Linha não commitada = sem data.
const dataDaLinha = new Map()
let atual = null
for (const l of git(`blame --line-porcelain -- ${FONTE}`).split('\n')) {
  const cab = l.match(/^([0-9a-f]{40}) \d+ (\d+)/)
  if (cab) { atual = { naoCommitada: /^0+$/.test(cab[1]), linha: Number(cab[2]) }; continue }
  const t = l.match(/^committer-time (\d+)/)
  if (t && atual) dataDaLinha.set(atual.linha, atual.naoCommitada ? null : brasilia(new Date(Number(t[1]) * 1000)))
  if (l.startsWith('\t') && atual && !dataDaLinha.has(atual.linha)) dataDaLinha.set(atual.linha, null)
}

// Legenda do roadmap → coluna do quadro.
const colunaDe = (status) => {
  if (status.includes('✅')) return 'feito'
  if (status.includes('☑')) return 'validar'
  if (status.includes('🚧')) return 'andamento'
  return 'afazer' // ⏳ e 🔒
}

const linhas = fs.readFileSync(path.join(RAIZ, FONTE), 'utf8').split(/\r?\n/)
const etapas = []
let secao = ''
linhas.forEach((texto, i) => {
  if (texto.startsWith('## ')) secao = texto.slice(3).trim()
  // Linha de etapa: | # | Etapa | Camada | Ref. | Status | Relatório |
  const c = texto.split('|').slice(1, -1).map((x) => x.trim())
  if (c.length !== 6 || !/^\d+[a-z]?$/.test(c[0])) return
  const n = i + 1
  const relatorios = [...c[5].matchAll(/\[(R-\d{3})\]\(([^)]+)\)/g)].map(([, id, rel]) => ({
    id, link: `${REPO.url}/blob/${REPO.branch}/docs/${rel}`,
  }))
  etapas.push({
    linha: n,
    id: `Etapa ${c[0]}`,
    titulo: c[1].replace(/`/g, ''),
    status: `${c[4]} · ${c[2]}${c[3] && c[3] !== '—' ? ' · ' + c[3] : ''}`,
    coluna: colunaDe(c[4]),
    proxima: false,
    bloqueada: c[4].includes('🔒'),
    relatorio: relatorios.map((r) => r.id).join(', '),
    secao,
    fonte: FONTE,
    atualizadoEm: dataDaLinha.get(n) || '',
    naoCommitada: !dataDaLinha.get(n),
    link: `${REPO.url}/blob/${REPO.branch}/${FONTE}#L${n}`,
    relatorios,
  })
})
const proxima = etapas.find((e) => e.coluna === 'afazer' && !e.bloqueada)
if (proxima) proxima.proxima = true

const totais = {}
for (const e of etapas) totais[e.coluna] = (totais[e.coluna] || 0) + 1

const [hash, data, ...msg] = git('log -1 --format=%H%n%cI%n%s').trim().split('\n')
const projeto = {
  ...PROJETO,
  fontes: [FONTE],
  repositorio: REPO,
  ultimoCommit: hash ? { data, mensagem: msg.join(' ') } : null,
  totais,
  etapas,
}

const dados = JSON.parse(fs.readFileSync(arquivo, 'utf8'))
const pos = dados.projetos.findIndex((p) => p.chave === PROJETO.chave)
if (pos >= 0) dados.projetos[pos] = projeto
else dados.projetos.push(projeto)
dados.geradoEm = brasilia(new Date())
fs.writeFileSync(arquivo, JSON.stringify(dados))
console.log(`Quadro: ${PROJETO.nome} com ${etapas.length} etapas (${JSON.stringify(totais)}) gravado em ${arquivo}`)
