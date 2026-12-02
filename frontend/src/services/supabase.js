import { createClient } from '@supabase/supabase-js'

// Cliente único do Supabase, compartilhado por todos os arquivos de services/.
// Regra do projeto: componentes NÃO importam este arquivo diretamente;
// eles chamam funções de services/, que retornam dados ou lançam o erro.

// Variáveis lidas do arquivo .env (só variáveis com prefixo VITE_ chegam ao navegador).
// Use apenas a chave PÚBLICA (publishable). Nunca coloque a service_role no frontend:
// quem protege os dados é o RLS no banco, não o React.
const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseKey = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY

// Se faltar alguma variável (ex.: .env incompleto ou Vercel sem as variáveis), o app mostra
// uma tela explicando o problema em vez de quebrar com a tela em branco (B-02).
export const configuracaoAusente = !supabaseUrl || !supabaseKey

export const supabase = configuracaoAusente ? null : createClient(supabaseUrl, supabaseKey)
