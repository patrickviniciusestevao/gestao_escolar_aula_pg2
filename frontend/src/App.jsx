// Componente raiz. Por enquanto é só uma página de verificação da instalação.
// Na etapa de rotas, aqui ficarão as <Routes> com Layout, RotaPrivada, RotaAdmin e a página 404.
export default function App() {
  return (
    <main className="min-h-screen grid place-items-center bg-slate-50 p-6">
      <div className="max-w-md text-center">
        <h1 className="text-2xl font-semibold text-slate-900">Frequência Escolar</h1>
        <p className="mt-2 text-slate-600">
          Fundação do projeto instalada: React + Vite, Tailwind, React Router, TanStack Query e Supabase.
        </p>
      </div>
    </main>
  )
}
