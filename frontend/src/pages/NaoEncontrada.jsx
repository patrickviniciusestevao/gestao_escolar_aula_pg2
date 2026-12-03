import { Link } from 'react-router-dom'

// 404: rota "*" (pega qualquer endereço que não bate com nenhuma outra rota). É pública.
// O link vai para "/": quem está logado cai no próprio painel; quem não está, no login.
export default function NaoEncontrada() {
  return (
    <main className="grid min-h-screen place-items-center bg-slate-50 p-4">
      <div className="w-full max-w-sm rounded-xl bg-white p-6 text-center shadow-sm ring-1 ring-slate-200">
        <p className="font-mono text-sm text-slate-500">Erro 404</p>
        <h1 className="mt-1 text-xl font-semibold text-slate-900">Página não encontrada</h1>
        <p className="mt-2 text-sm text-slate-600">O endereço digitado não existe neste sistema.</p>
        <Link
          to="/"
          className="mt-6 inline-block rounded-md bg-slate-900 px-4 py-2 font-medium text-white hover:bg-slate-700 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-900"
        >
          Voltar ao início
        </Link>
      </div>
    </main>
  )
}
