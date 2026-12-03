import { Navigate, Route, Routes } from 'react-router-dom'
import { useAuth } from './contexts/useAuth'
import RotaPrivada from './routes/RotaPrivada'
import RotaPerfil from './routes/RotaPerfil'
import { MENUS, PAINEL_DO_PERFIL } from './routes/menus'
import Layout from './components/Layout'
import Login from './pages/Login'
import Inicio from './pages/Inicio'
import EmConstrucao from './pages/EmConstrucao'
import AcessoNegado from './pages/AcessoNegado'
import NaoEncontrada from './pages/NaoEncontrada'

// "/" não tem tela: manda cada pessoa para o painel do seu perfil (role vindo do banco).
function IrParaMeuPainel() {
  const { perfil } = useAuth()
  return <Navigate to={PAINEL_DO_PERFIL[perfil.role] ?? '/acesso-negado'} replace />
}

// Rotas de um perfil: "Início" (index) + uma rota para cada item do menu.
// Ex.: '/admin/turmas' vira path="turmas" dentro de <Route path="/admin">.
function rotasDoPerfil(perfil) {
  const [inicio, ...outras] = MENUS[perfil]
  return (
    <Route path={inicio.caminho} element={<RotaPerfil perfil={perfil} />}>
      <Route element={<Layout />}>
        <Route index element={<Inicio />} />
        {outras.map((item) => (
          <Route
            key={item.caminho}
            path={item.caminho.replace(`${inicio.caminho}/`, '')}
            element={<EmConstrucao titulo={item.rotulo} etapa={item.etapa} />}
          />
        ))}
      </Route>
    </Route>
  )
}

// Mapa de rotas do sistema (etapa 7). Rotas aninhadas: a de fora "guarda" as de dentro.
//   /login            pública
//   RotaPrivada       exige sessão, perfil carregado e conta ativa
//     /               → painel do perfil
//     /admin/*        RotaPerfil admin       → Layout → páginas
//     /professor/*    RotaPerfil professor   → Layout → páginas
//     /responsavel/*  RotaPerfil responsavel → Layout → páginas
//     /acesso-negado
//   *                 404
export default function App() {
  return (
    <Routes>
      <Route path="/login" element={<Login />} />

      <Route element={<RotaPrivada />}>
        <Route path="/" element={<IrParaMeuPainel />} />
        {rotasDoPerfil('admin')}
        {rotasDoPerfil('professor')}
        {rotasDoPerfil('responsavel')}
        <Route path="/acesso-negado" element={<AcessoNegado />} />
      </Route>

      <Route path="*" element={<NaoEncontrada />} />
    </Routes>
  )
}
