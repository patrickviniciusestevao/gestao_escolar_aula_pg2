import { supabase } from './supabase'

// Funções de autenticação. Padrão do projeto: cada função devolve os dados
// ou LANÇA o erro (if (error) throw error). Quem chama decide como mostrar o erro.

// Entrar com e-mail e senha (Supabase Auth). Não existe cadastro público neste sistema.
export async function entrar(email, senha) {
  const { data, error } = await supabase.auth.signInWithPassword({ email, password: senha })
  if (error) throw error
  return data.session
}

export async function sair() {
  const { error } = await supabase.auth.signOut()
  if (error) throw error
}

// Sessão guardada no navegador (se a pessoa já tinha entrado antes).
export async function buscarSessao() {
  const { data, error } = await supabase.auth.getSession()
  if (error) throw error
  return data.session
}

// Avisa quando a sessão muda (entrou, saiu, token renovado).
// Devolve uma função para cancelar o aviso — usada no cleanup do useEffect.
export function ouvirMudancasDeSessao(callback) {
  const { data } = supabase.auth.onAuthStateChange((_evento, sessao) => callback(sessao))
  return () => data.subscription.unsubscribe()
}

// Perfil da pessoa logada (nome, role, ativo). O RLS sempre deixa ler o próprio perfil,
// mesmo desativado — é assim que a tela consegue mostrar "conta desativada".
export async function buscarPerfil(idProfile) {
  const { data, error } = await supabase
    .from('profiles')
    .select('id_profile, nome, email, role, ativo')
    .eq('id_profile', idProfile)
    .maybeSingle()
  if (error) throw error
  if (!data) throw new Error('Perfil não encontrado para esta conta. Fale com a secretaria.')
  return data
}

// Traduz as mensagens do Supabase Auth para português simples.
export function mensagemDeErroDeLogin(erro) {
  if (erro?.message === 'Invalid login credentials') return 'E-mail ou senha incorretos.'
  if (erro?.message?.includes('Email not confirmed')) return 'Este e-mail ainda não foi confirmado.'
  if (erro?.message?.includes('Failed to fetch')) return 'Sem conexão com o servidor. Verifique a internet.'
  return 'Não foi possível entrar agora. Tente de novo em instantes.'
}
