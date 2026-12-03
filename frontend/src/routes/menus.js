// Menu de cada perfil (usado pelo Layout e pelas rotas do App).
// Cada item vira um link no menu e uma <Route>. As telas ainda não feitas mostram "Em construção"
// com a etapa do roadmap em que chegam; a etapa troca o elemento da rota pela tela real.
// Fonte: docs/telas-e-rotas.md.

export const NOME_DO_PERFIL = { admin: 'Administrador', professor: 'Professor', responsavel: 'Responsável' }

// Painel inicial de cada perfil: para onde "/" manda a pessoa depois de entrar.
export const PAINEL_DO_PERFIL = { admin: '/admin', professor: '/professor', responsavel: '/responsavel' }

export const MENUS = {
  admin: [
    { caminho: '/admin', rotulo: 'Início', etapa: 16 },
    { caminho: '/admin/turmas', rotulo: 'Turmas', etapa: 8 },
    { caminho: '/admin/disciplinas', rotulo: 'Disciplinas', etapa: 8 },
    { caminho: '/admin/alunos', rotulo: 'Alunos', etapa: 8 },
    { caminho: '/admin/professores', rotulo: 'Professores', etapa: 9 },
    { caminho: '/admin/responsaveis', rotulo: 'Responsáveis', etapa: 9 },
    { caminho: '/admin/ofertas', rotulo: 'Ofertas', etapa: 10 },
  ],
  professor: [
    { caminho: '/professor', rotulo: 'Início', etapa: 11 },
    { caminho: '/professor/historico', rotulo: 'Histórico', etapa: 12 },
    { caminho: '/professor/ocorrencias', rotulo: 'Ocorrências', etapa: 14 },
    { caminho: '/professor/mensagens', rotulo: 'Mensagens', etapa: 15 },
  ],
  responsavel: [
    { caminho: '/responsavel', rotulo: 'Início', etapa: 12 },
    { caminho: '/responsavel/mensagens', rotulo: 'Mensagens', etapa: 15 },
  ],
}
