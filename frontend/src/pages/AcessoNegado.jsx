import { Link } from 'react-router-dom'
import { useAuth } from '../contexts/useAuth'
import { PAINEL_DO_PERFIL } from '../routes/menus'

// H04: a pessoa está logada, mas tentou abrir a área de outro perfil (ex.: responsável em /admin).
// Fica dentro da RotaPrivada, então aqui sempre existe um perfil ativo.
export default function AcessoNegado() {
  const { perfil } = useAuth()
  return (
    <main className="grid min-h-screen place-items-center bg-slate-50 p-4">
      <div className="w-full max-w-sm rounded-xl bg-white p-6 text-center shadow-sm ring-1 ring-slate-200">
        <h1 className="text-xl font-semibold text-slate-900">Acesso negado</h1>
        <p className="mt-2 text-sm text-slate-600">Você não tem permissão para esta página.</p>
        <Link
          to={PAINEL_DO_PERFIL[perfil.role]}
          replace
          className="mt-6 inline-block rounded-md bg-slate-900 px-4 py-2 font-medium text-white hover:bg-slate-700 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-900"
        >
          Ir para o meu painel
        </Link>
      </div>
    </main>
  )
}
