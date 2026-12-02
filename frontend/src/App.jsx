import { useAuth } from './contexts/useAuth'
import Carregando from './components/Carregando'
import MensagemErro from './components/MensagemErro'
import Login from './pages/Login'
import ContaDesativada from './pages/ContaDesativada'
import PainelProvisorio from './pages/PainelProvisorio'

// Componente raiz (etapa 6). Decide o que mostrar a partir do AuthContext:
//   carregando → erro ao ler o perfil → sem sessão (login) → conta desativada → painel.
// Na etapa 7 isto vira <Routes> com RotaPrivada, rota por perfil, Layout e 404.
export default function App() {
  const { sessao, perfil, carregando, erroPerfil, tentarPerfilDeNovo, sair } = useAuth()

  if (carregando) return <Carregando texto="Verificando sua sessão…" />

  if (!sessao) return <Login />

  if (erroPerfil) {
    return (
      <main className="mx-auto max-w-md p-6">
        <MensagemErro titulo="Não foi possível carregar o seu perfil." detalhe={erroPerfil.message} aoTentarDeNovo={tentarPerfilDeNovo} />
        <button type="button" onClick={sair} className="mt-4 text-sm text-slate-700 underline">Sair</button>
      </main>
    )
  }

  if (!perfil.ativo) return <ContaDesativada />

  return <PainelProvisorio />
}
