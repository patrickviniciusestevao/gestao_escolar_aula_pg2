import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { BrowserRouter } from 'react-router-dom'
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'
import './index.css'
import App from './App.jsx'
import { AuthProvider } from './contexts/AuthContext.jsx'
import { configuracaoAusente } from './services/supabase'
import ConfiguracaoAusente from './pages/ConfiguracaoAusente.jsx'

// TanStack Query: guarda em cache os dados vindos do Supabase.
// retry: 1 -> se uma consulta falhar, tenta só mais uma vez antes de mostrar o erro.
const queryClient = new QueryClient({
  defaultOptions: {
    queries: { retry: 1 },
  },
})

// Ordem dos "provedores" (Providers), de fora para dentro:
// 1. QueryClientProvider: disponibiliza useQuery/useMutation para toda a aplicação.
// 2. AuthProvider: sessão e perfil (usa useQuery, por isso fica dentro do QueryClientProvider).
// 3. BrowserRouter: habilita as rotas do React Router.
// Sem as variáveis do Supabase, mostramos só a tela de configuração (em vez de uma tela em branco).
createRoot(document.getElementById('root')).render(
  <StrictMode>
    {configuracaoAusente ? (
      <ConfiguracaoAusente />
    ) : (
      <QueryClientProvider client={queryClient}>
        <AuthProvider>
          <BrowserRouter>
            <App />
          </BrowserRouter>
        </AuthProvider>
      </QueryClientProvider>
    )}
  </StrictMode>,
)
