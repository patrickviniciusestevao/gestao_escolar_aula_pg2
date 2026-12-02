import { useAuth } from '../contexts/useAuth'

// Tela PROVISÓRIA da etapa 6: prova que o login e o perfil funcionam.
// Na etapa 7 ela é trocada pelas rotas de cada perfil (/admin, /professor, /responsavel).
const NOME_DO_PERFIL = { admin: 'Administrador', professor: 'Professor', responsavel: 'Responsável' }

export default function PainelProvisorio() {
  const { perfil, sair } = useAuth()
  return (
    <main className="grid min-h-screen place-items-center bg-slate-50 p-4">
      <div className="w-full max-w-sm rounded-xl bg-white p-6 shadow-sm ring-1 ring-slate-200">
        <h1 className="text-xl font-semibold text-slate-900">Olá, {perfil.nome}</h1>
        <dl className="mt-4 space-y-1 text-sm text-slate-700">
          <div><dt className="inline font-medium">E-mail: </dt><dd className="inline">{perfil.email}</dd></div>
          <div><dt className="inline font-medium">Perfil: </dt><dd className="inline">{NOME_DO_PERFIL[perfil.role]}</dd></div>
        </dl>
        <p className="mt-4 text-sm text-slate-500">Os painéis de cada perfil chegam na próxima etapa.</p>
        <button
          type="button"
          onClick={sair}
          className="mt-6 rounded-md bg-slate-900 px-4 py-2 font-medium text-white hover:bg-slate-700 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-900"
        >
          Sair
        </button>
      </div>
    </main>
  )
}
