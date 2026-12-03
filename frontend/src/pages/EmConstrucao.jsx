// Página reservada para uma tela que ainda não foi feita (props: titulo e etapa do roadmap).
// Serve para a rota e o menu já existirem; a etapa indicada troca este componente pela tela real.
export default function EmConstrucao({ titulo, etapa }) {
  return (
    <section className="rounded-xl bg-white p-6 shadow-sm ring-1 ring-slate-200">
      <h1 className="text-xl font-semibold text-slate-900">{titulo}</h1>
      <p className="mt-2 text-sm text-slate-600">Esta tela está em construção e chega na etapa {etapa} do roadmap.</p>
    </section>
  )
}
