import { useAuth } from '../contexts/useAuth'
import { MENUS, NOME_DO_PERFIL } from '../routes/menus'

// Página inicial de cada perfil (/admin, /professor, /responsavel), dentro do Layout.
// PROVISÓRIA: o painel de verdade de cada perfil chega na etapa indicada no menu (item "Início").
export default function Inicio() {
  const { perfil } = useAuth()
  const etapaDoPainel = MENUS[perfil.role]?.[0]?.etapa

  return (
    <section className="rounded-xl bg-white p-6 shadow-sm ring-1 ring-slate-200">
      <h1 className="text-xl font-semibold text-slate-900">Olá, {perfil.nome}</h1>
      <dl className="mt-4 space-y-1 text-sm text-slate-700">
        <div><dt className="inline font-medium">E-mail: </dt><dd className="inline">{perfil.email}</dd></div>
        <div><dt className="inline font-medium">Perfil: </dt><dd className="inline">{NOME_DO_PERFIL[perfil.role]}</dd></div>
      </dl>
      <p className="mt-4 text-sm text-slate-600">
        Use o menu acima para navegar. O painel do {NOME_DO_PERFIL[perfil.role].toLowerCase()} chega na etapa {etapaDoPainel} do roadmap.
      </p>
    </section>
  )
}
