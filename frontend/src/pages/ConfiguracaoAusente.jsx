// Aparece quando faltam VITE_SUPABASE_URL ou VITE_SUPABASE_PUBLISHABLE_KEY
// (no frontend/.env, ou nas variáveis da Vercel). Ver docs/ambiente.md.
export default function ConfiguracaoAusente() {
  return (
    <main className="grid min-h-screen place-items-center bg-slate-50 p-4">
      <div role="alert" className="w-full max-w-md rounded-xl bg-white p-6 shadow-sm ring-1 ring-amber-300">
        <h1 className="text-xl font-semibold text-slate-900">Configuração do Supabase ausente</h1>
        <p className="mt-2 text-sm text-slate-700">
          Preencha <code>VITE_SUPABASE_URL</code> e <code>VITE_SUPABASE_PUBLISHABLE_KEY</code> no arquivo{' '}
          <code>frontend/.env</code> (desenvolvimento) ou em Settings → Environment Variables na Vercel (site publicado).
          Depois reinicie o <code>npm run dev</code> ou faça um novo deploy.
        </p>
      </div>
    </main>
  )
}
