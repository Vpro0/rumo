# Rumo Beta 1.0 · passo a passo

Você vai fazer três coisas: criar o banco no Supabase, ligar o app a ele e publicar no GitHub Pages.
Tudo é grátis. Leva cerca de 30 minutos na primeira vez. Os nomes dos botões podem mudar um pouco com o tempo, então procure pelo sentido.

## O que tem na pasta
- `index.html`: o app inteiro (telas, regras do semáforo, login e feedback).
- `supabase.sql`: cria as tabelas e as regras de segurança.
- `manifest.webmanifest`, `sw.js`, `icon-192.png`, `icon-512.png`: fazem o site poder ser instalado no celular como app.

## 1. Criar o projeto no Supabase
1. Entre em supabase.com e crie uma conta (pode ser com sua conta do GitHub).
2. Clique em **New project**. Dê o nome `rumo`, escolha uma senha forte para o banco (guarde num lugar seguro) e a região mais próxima (por exemplo, São Paulo).
3. Espere uns minutos até o projeto ficar pronto.

## 2. Criar as tabelas
1. No menu da esquerda, abra o **SQL Editor** e crie uma consulta nova.
2. Abra o arquivo `supabase.sql`, copie tudo, cole ali e clique em **Run**.
3. Deve aparecer "Success". Em **Table Editor** você verá as tabelas `tasks`, `settings` e `feedback`.

O que esse arquivo faz de importante: liga o **RLS** (Row Level Security). É ele que garante que cada pessoa só vê e altera os próprios dados. Sem o RLS, qualquer usuário poderia ler as tarefas dos outros. Nunca desligue.

## 3. Ligar o app ao Supabase
1. Em **Project Settings**, procure **API** (ou "API Keys").
2. Copie a **Project URL** (algo como `https://abcdef.supabase.co`).
3. Copie a chave **anon** ou **publishable**. Essa chave pode ficar no código, porque quem protege os dados é o RLS.
4. **Nunca** use a chave `service_role` ou `secret` no app. Ela dá acesso a tudo.
5. Abra `index.html` num editor de texto, procure as linhas `SUPA_URL` e `SUPA_KEY` (perto do começo do script) e troque os textos `COLE_AQUI...` pelos valores copiados, mantendo as aspas.

## 4. Configurar o login
No Supabase, vá em **Authentication**.
1. Em **Providers**, deixe **Email** ligado.
2. Em **Sign In / Providers** (ou **Settings**), decida sobre **Confirm email**.
   - Ligado: a pessoa precisa clicar num link no e-mail antes de entrar. É mais seguro, mas o envio gratuito de e-mails tem limite baixo e pode atrasar.
   - Desligado: a pessoa entra logo depois de cadastrar. É mais prático para um beta pequeno.
3. Em **URL Configuration**, preencha **Site URL** com o endereço do seu site (passo 5). Sem isso, os links de confirmar e-mail e recuperar senha apontam para o lugar errado. Faça isso depois de saber o endereço.

## 5. Publicar no GitHub Pages
1. No GitHub, clique em **New repository**. Nome `rumo`, marque **Public** e crie.
2. Clique em **uploading an existing file** e envie **todos os arquivos da pasta** (já com o `index.html` editado no passo 3). Clique em **Commit changes**.
3. Vá em **Settings > Pages**. Em **Source**, escolha **Deploy from a branch**, branch `main`, pasta `/ (root)` e salve.
4. Espere 1 ou 2 minutos. O endereço será `https://SEU-USUARIO.github.io/rumo/`.
5. Volte ao Supabase (passo 4.3) e coloque esse endereço em **Site URL**. Em **Redirect URLs**, adicione o mesmo endereço.

O repositório público mostra o código a todos. Isso é normal e seguro aqui, porque não há senhas dentro dele, só a chave pública.

## 6. Testar no celular
1. Abra o endereço no Chrome do Android.
2. Crie uma conta, entre, crie uma tarefa e feche o navegador. Abra de novo e veja se a tarefa continuou lá.
3. No menu do Chrome, toque em **Instalar app** (ou **Adicionar à tela inicial**).
4. Mande o endereço para os testadores.

## 7. Ler os feedbacks
No Supabase, abra **Table Editor > feedback**. Cada linha tem o tipo (ideia, problema, elogio), a mensagem, o e-mail de quem enviou e a versão do app.

## 8. Lançar versões novas (Beta 1.1, 1.2...)
1. Na linha `var APP_VERSION = 'Beta 1.0';` do `index.html`, mude o número.
2. No `sw.js`, mude também o texto `rumo-beta-1.0`.
3. No GitHub, abra o arquivo, clique no lápis (editar) ou envie o arquivo de novo e faça o **Commit**.
4. Em 1 ou 2 minutos o site atualiza. Os dados das pessoas ficam no Supabase e não são afetados por atualizações do código.

Guarde uma lista de mudanças de cada versão (um arquivo `NOVIDADES.md` no repositório serve).

## Cuidados do beta
- **Backup.** No plano grátis do Supabase, confira as regras de backup e de pausa por inatividade antes de chamar muita gente. Para um beta de verdade, vale exportar os dados de vez em quando (Table Editor > Export).
- **Privacidade.** Você vai guardar e-mails e tarefas de outras pessoas. Avise isso aos testadores e não leia as tarefas delas, só os feedbacks. Mais para frente, o app precisará de uma política de privacidade e de um botão para a pessoa excluir a conta.
- **Avisos.** Nesta versão os avisos só aparecem com o app aberto. Avisos com o celular bloqueado ficam para a próxima etapa (notificações push ou APK).
- **Se algo não funcionar:** abra o Chrome no computador, aperte F12 e veja a aba Console. A mensagem de erro costuma dizer o que faltou. Me mande o texto e eu ajudo.
