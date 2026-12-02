import { createContext, useContext } from 'react'

// O Context é a "caixa" que guarda os dados de login e os entrega a qualquer componente,
// sem precisar passar props de pai para filho em todos os níveis.
export const AuthContext = createContext(null)

// Hook para ler o contexto: const { perfil, sair } = useAuth()
export function useAuth() {
  const valor = useContext(AuthContext)
  if (!valor) throw new Error('useAuth precisa estar dentro de <AuthProvider>.')
  return valor
}
