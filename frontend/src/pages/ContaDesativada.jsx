import { useAuth } from '../contexts/useAuth'

// H03: a conta existe, mas está desativada (profiles.ativo = false).
// Mesmo que alguém pule esta tela, o RLS não devolve nenhum dado para conta desativada.
export default function ContaDesativada() {
  const { perfil, sair } = useAuth()
  return (
    <main className="grid min-h-screen place-items-center bg-slate-50 p-4">
      <div className="w-full max-w-sm rounded-xl bg-white p-6 text-center shadow-sm ring-1 ring-slate-200">
        <h1 className="text-xl font-semibold text-slate-900">Conta desativada</h1>
        <p className="mt-2 text-sm text-slate-600">
          A conta {perfil?.email} está desativada. Procure a secretaria da escola.
        </p>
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
