import { NavLink, Outlet } from 'react-router-dom'
import { useAuth } from '../contexts/useAuth'
import { MENUS, NOME_DO_PERFIL, PAINEL_DO_PERFIL } from '../routes/menus'

// Layout das áreas logadas: cabeçalho + menu do perfil + <Outlet />.
// O <Outlet /> é o "buraco" onde o React Router desenha a página da rota filha;
// o cabeçalho e o menu continuam na tela quando a pessoa troca de página.
export default function Layout() {
  const { perfil, sair } = useAuth()
  const menu = MENUS[perfil.role] ?? []

  return (
    <div className="min-h-screen bg-slate-50">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto flex max-w-5xl flex-wrap items-center justify-between gap-3 px-4 py-3">
          <div>
            <p className="font-semibold text-slate-900">Frequência Escolar</p>
            <p className="text-sm text-slate-600">
              {perfil.nome} · {NOME_DO_PERFIL[perfil.role]}
            </p>
          </div>
          <button
            type="button"
            onClick={sair}
            className="rounded-md border border-slate-300 px-3 py-1.5 text-sm font-medium text-slate-800 hover:bg-slate-100 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-900"
          >
            Sair
          </button>
        </div>

        {/* NavLink sabe se é a página atual: aplica o estilo "ativo" e o aria-current="page" sozinho. */}
        <nav aria-label="Menu principal" className="mx-auto max-w-5xl px-4">
          <ul className="flex flex-wrap gap-1 pb-2">
            {menu.map((item) => (
              <li key={item.caminho}>
                <NavLink
                  to={item.caminho}
                  end={item.caminho === PAINEL_DO_PERFIL[perfil.role]}
                  className={({ isActive }) =>
                    `block rounded-md px-3 py-1.5 text-sm focus-visible:outline-2 focus-visible:outline-slate-900 ${
                      isActive ? 'bg-slate-900 font-medium text-white' : 'text-slate-700 hover:bg-slate-100'
                    }`
                  }
                >
                  {item.rotulo}
                </NavLink>
              </li>
            ))}
          </ul>
        </nav>
      </header>

      <main className="mx-auto max-w-5xl px-4 py-6">
        <Outlet />
      </main>
    </div>
  )
}
