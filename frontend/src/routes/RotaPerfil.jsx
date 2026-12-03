import { Navigate, Outlet } from 'react-router-dom'
import { useAuth } from '../contexts/useAuth'

// RotaPerfil (H04): fica DENTRO da RotaPrivada, então aqui já existe um perfil ativo.
// Recebe por props o perfil exigido ("admin", "professor" ou "responsavel").
// Se o role vindo do banco for outro → /acesso-negado.
export default function RotaPerfil({ perfil: perfilExigido }) {
  const { perfil } = useAuth()

  if (perfil.role !== perfilExigido) return <Navigate to="/acesso-negado" replace />

  return <Outlet />
}
