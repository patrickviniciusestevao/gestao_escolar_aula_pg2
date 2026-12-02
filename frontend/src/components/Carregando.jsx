// Estado "Carregando" reaproveitável. role="status" faz o leitor de tela anunciar o texto.
export default function Carregando({ texto = 'Carregando…' }) {
  return (
    <div role="status" className="flex items-center justify-center gap-3 p-8 text-slate-600">
      <span
        aria-hidden="true"
        className="size-5 animate-spin rounded-full border-2 border-slate-300 border-t-slate-700"
      />
      {texto}
    </div>
  )
}
