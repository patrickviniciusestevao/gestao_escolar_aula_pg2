// Estado "Erro" reaproveitável, com o botão "Tentar novamente" (props: titulo, detalhe, aoTentarDeNovo).
export default function MensagemErro({ titulo = 'Algo deu errado.', detalhe, aoTentarDeNovo }) {
  return (
    <div role="alert" className="rounded-lg border border-red-200 bg-red-50 p-4 text-red-900">
      <p className="font-medium">{titulo}</p>
      {detalhe && <p className="mt-1 text-sm">{detalhe}</p>}
      {aoTentarDeNovo && (
        <button
          type="button"
          onClick={aoTentarDeNovo}
          className="mt-3 rounded-md bg-red-700 px-3 py-1.5 text-sm font-medium text-white hover:bg-red-800 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-red-700"
        >
          Tentar novamente
        </button>
      )}
    </div>
  )
}
