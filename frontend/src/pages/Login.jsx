import { useState } from 'react'
import { useMutation } from '@tanstack/react-query'
import { Navigate, useLocation } from 'react-router-dom'
import { useAuth } from '../contexts/useAuth'
import Carregando from '../components/Carregando'
import { mensagemDeErroDeLogin } from '../services/auth'

// Tela de login (H01). Única porta de entrada: não existe cadastro público.
// Formulário CONTROLADO: o valor de cada campo vive no state e o input só mostra o state.
export default function Login() {
  const { sessao, carregando, entrar } = useAuth()
  const location = useLocation()
  const [email, setEmail] = useState('')
  const [senha, setSenha] = useState('')

  // useMutation: usado para AÇÕES (gravar, entrar). Dá isPending e error prontos.
  // Depois de entrar, o AuthContext percebe a nova sessão sozinho (onAuthStateChange).
  const login = useMutation({ mutationFn: () => entrar(email.trim(), senha) })

  // Quem já está logado não fica no login: volta para a página que tinha pedido
  // (guardada pela RotaPrivada em location.state) ou para "/", que leva ao painel do perfil.
  if (carregando) return <Carregando texto="Verificando sua sessão…" />
  if (sessao) return <Navigate to={location.state?.de ?? '/'} replace />

  function enviar(evento) {
    evento.preventDefault() // impede o navegador de recarregar a página
    login.mutate()
  }

  return (
    <main className="grid min-h-screen place-items-center bg-slate-50 p-4">
      <form onSubmit={enviar} className="w-full max-w-sm rounded-xl bg-white p-6 shadow-sm ring-1 ring-slate-200">
        <h1 className="text-xl font-semibold text-slate-900">Frequência Escolar</h1>
        <p className="mt-1 text-sm text-slate-600">Entre com o e-mail e a senha fornecidos pela secretaria.</p>

        <label htmlFor="email" className="mt-6 block text-sm font-medium text-slate-800">E-mail</label>
        <input
          id="email"
          type="email"
          autoComplete="email"
          required
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          className="mt-1 w-full rounded-md border border-slate-300 px-3 py-2 focus-visible:outline-2 focus-visible:outline-slate-700"
        />

        <label htmlFor="senha" className="mt-4 block text-sm font-medium text-slate-800">Senha</label>
        <input
          id="senha"
          type="password"
          autoComplete="current-password"
          required
          value={senha}
          onChange={(e) => setSenha(e.target.value)}
          className="mt-1 w-full rounded-md border border-slate-300 px-3 py-2 focus-visible:outline-2 focus-visible:outline-slate-700"
        />

        {login.isError && (
          <p role="alert" className="mt-4 rounded-md bg-red-50 px-3 py-2 text-sm text-red-800">
            {mensagemDeErroDeLogin(login.error)}
          </p>
        )}

        <button
          type="submit"
          disabled={login.isPending}
          className="mt-6 w-full rounded-md bg-slate-900 px-4 py-2 font-medium text-white hover:bg-slate-700 disabled:opacity-60 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-900"
        >
          {login.isPending ? 'Entrando…' : 'Entrar'}
        </button>
      </form>
    </main>
  )
}
