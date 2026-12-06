# Tavinha Lib ♡

Primeira versão funcional de uma biblioteca pessoal online, com visual romântico.

## O que já funciona

- Cadastro e login por e-mail e senha.
- Cada conta enxerga somente seus próprios livros.
- Adicionar, editar e excluir livros.
- Status: Quero ler, Estou lendo e Concluído.
- Página atual, total de páginas e barra de progresso.
- Busca por título/autor, gênero, capa por URL e anotações.
- Layout responsivo para celular e computador.

## 1. Criar o banco online (Supabase)

1. Acesse https://supabase.com/ e crie uma conta/projeto.
2. No projeto, abra **SQL Editor** > **New query**.
3. Copie todo o conteúdo de `supabase-schema.sql`, cole e clique em **Run**.
4. Vá em **Project Settings** > **API** (ou **Data API**, conforme a interface).
5. Copie a **Project URL** e a chave pública **anon / publishable**. Nunca use a `service_role` no navegador.

## 2. Configurar o site

1. Faça uma cópia de `supabase-config.example.js` e renomeie a cópia para `supabase-config.js`.
2. Abra `supabase-config.js` e substitua os valores de exemplo:
   - `url`: Project URL do Supabase.
   - `anonKey`: chave pública anon/publishable.
3. Salve. O arquivo `supabase-config.js` já está no `.gitignore` para evitar publicar suas configurações por acidente.

A chave anon/publishable pode ficar no frontend quando as políticas RLS do SQL estiverem ativas. **Nunca coloque a chave `service_role` no site.**

## 3. Testar e publicar online

Para testar localmente, use um servidor estático (por exemplo, a extensão Live Server do VS Code). Não é necessário instalar backend próprio.

Para publicar:
1. Crie um repositório privado no GitHub e envie os arquivos do projeto, incluindo `index.html` e `supabase-config.js` (ou configure o arquivo como variável/segredo no processo de deploy).
2. Publique a pasta em um serviço de hospedagem estática, como Netlify, Vercel ou GitHub Pages.
3. No Supabase, abra **Authentication** > **URL Configuration** e defina a URL publicada como **Site URL**. Adicione também a URL publicada em **Redirect URLs**.
4. Em **Authentication** > **Providers** > **Email**, escolha se deseja exigir confirmação de e-mail. Para uma biblioteca privada, é recomendável manter a confirmação ativada.

## Observações

- Esta versão guarda os dados dos livros no Supabase, associados ao usuário autenticado.
- As imagens de capa são cadastradas por link público (URL). Upload de arquivos de capa pode ser adicionado numa próxima versão.
- A primeira conta pode ser criada diretamente pela tela **Criar conta**.
- Se o Supabase exigir confirmação de e-mail, a pessoa precisa confirmar antes de entrar.
- O site depende de conexão com a internet, do Supabase e das fontes/CDN externas usadas no carregamento.

## Estrutura

- `index.html` — aplicação completa.
- `supabase-schema.sql` — tabela e regras de segurança (RLS).
- `supabase-config.example.js` — modelo de configuração.
- `.gitignore` — evita enviar a configuração real por engano.
