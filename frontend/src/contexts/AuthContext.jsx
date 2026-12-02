import { useEffect, useState } from 'react'
import { useQuery, useQueryClient } from '@tanstack/react-query'
import { AuthContext } from './useAuth'
import * as auth from '../services/auth'

// AuthProvider: guarda a SESSÃO (quem entrou) e o PERFIL (nome, role, ativo) e oferece entrar/sair.
// Fica em volta de toda a aplicação (main.jsx), então qualquer tela pode chamar useAuth().
export function AuthProvider({ children }) {
  const queryClient = useQueryClient()

  // state: a sessão começa como "undefined" = ainda não sabemos se há alguém logado.
  const [sessao, setSessao] = useState(undefined)

  // useEffect com cleanup: lê a sessão salva e passa a ouvir mudanças (entrar, sair, renovar token).
  // O "return" desliga o ouvinte quando o componente sai da tela — sem isso, ele ficaria duplicado.
  useEffect(() => {
    auth.buscarSessao().then(setSessao).catch(() => setSessao(null))
    const pararDeOuvir = auth.ouvirMudancasDeSessao((novaSessao) => setSessao(novaSessao))
    return pararDeOuvir
  }, [])

  const idUsuario = sessao?.user?.id

  // useQuery: busca o perfil no banco só quando existe alguém logado (enabled).
  // A chave ['perfil', id] identifica o dado no cache do TanStack Query.
  const consultaPerfil = useQuery({
    queryKey: ['perfil', idUsuario],
    queryFn: () => auth.buscarPerfil(idUsuario),
    enabled: Boolean(idUsuario),
  })

  async function sair() {
    await auth.sair()
    queryClient.clear() // apaga do cache os dados da pessoa que saiu
  }

  const valor = {
    sessao,
    perfil: consultaPerfil.data ?? null,
    // Carregando enquanto não sabemos a sessão, ou há sessão e o perfil ainda não chegou.
    carregando: sessao === undefined || (Boolean(idUsuario) && consultaPerfil.isPending),
    erroPerfil: consultaPerfil.error,
    tentarPerfilDeNovo: consultaPerfil.refetch,
    entrar: auth.entrar,
    sair,
  }

  return <AuthContext.Provider value={valor}>{children}</AuthContext.Provider>
}
