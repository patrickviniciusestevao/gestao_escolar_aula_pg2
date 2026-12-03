import { Navigate, Outlet, useLocation } from 'react-router-dom'
import { useAuth } from '../contexts/useAuth'
import Carregando from '../components/Carregando'
import MensagemErro from '../components/MensagemErro'
import ContaDesativada from '../pages/ContaDesativada'

// RotaPrivada (H04): só deixa passar quem está logado, com perfil carregado e conta ativa.
// Ela não tem tela própria: quando está tudo certo, desenha a rota filha no <Outlet />.
// Lembrete: isto só organiza a navegação. Quem protege o DADO é o RLS no banco.
export default function RotaPrivada() {
  const { sessao, perfil, carregando, erroPerfil, tentarPerfilDeNovo, sair } = useAuth()
  const location = useLocation()

  if (carregando) return <Carregando texto="Verificando sua sessão…" />

  // Sem sessão → login. "replace" troca a entrada do histórico: o botão Voltar não cai num loop.
  // Guardamos em "state" a página pedida, para voltar a ela depois de entrar.
  if (!sessao) return <Navigate to="/login" replace state={{ de: location.pathname }} />

  if (erroPerfil) {
    return (
      <main className="mx-auto max-w-md p-6">
        <MensagemErro titulo="Não foi possível carregar o seu perfil." detalhe={erroPerfil.message} aoTentarDeNovo={tentarPerfilDeNovo} />
        <button type="button" onClick={sair} className="mt-4 text-sm text-slate-700 underline">Sair</button>
      </main>
    )
  }

  // H03: conta desativada não entra em nenhuma rota; só pode sair.
  if (!perfil.ativo) return <ContaDesativada />

  return <Outlet />
}
