# Ciclo & Fé — PWA para iPhone

Este pacote é uma primeira versão web instalável (PWA), adaptada para celular. Não exige Node.js nem compilação de APK. O GitHub Pages hospeda os arquivos estáticos.

## Publicar pelo GitHub no navegador
1. No repositório `ciclo-fe-2` (ou o nome que você criou), use **Add file → Upload files**.
2. Descompacte este ZIP no computador e envie o conteúdo da pasta `ciclo_fe_pwa` para a raiz do repositório. Envie `index.html`, `manifest.json`, `sw.js` e as pastas `icons` e `supabase` completas. Não envie somente o HTML.
3. Confirme com **Commit changes**.
4. Em **Settings → Pages**, escolha Deploy from a branch, `main` (ou `principal`, conforme aparecer) e `/ (root)`. Salve.
5. Aguarde a publicação e abra o endereço do GitHub Pages.

## Ativar sincronização com Supabase
A tela já tem cadastro, login e recuperação de senha, mas a nuvem só funciona após configurar:
1. Crie um projeto no Supabase.
2. No SQL Editor, execute `supabase/schema.sql`.
3. Em `index.html`, procure `const config={url:"COLE_A_URL_DO_SUPABASE",key:"COLE_A_CHAVE_ANON_PUBLICA"};` e substitua pelos dados do projeto Supabase: Project URL e anon/public key.
4. Salve e envie novamente `index.html` ao GitHub.
5. Ative confirmação de e-mail e configure recuperação de senha no Supabase Auth.

**Nunca use a chave `service_role` no site.** A chave anon/public pode ficar no cliente somente com RLS corretamente ativado. A tabela deste pacote aplica políticas para cada conta acessar apenas seus próprios registros.

## Instalar no iPhone
1. Abra o link publicado no Safari do iPhone.
2. Toque em Compartilhar.
3. Escolha **Adicionar à Tela de Início** e confirme.

## O que já está nesta versão
- Interface responsiva em azul e rosa
- Calendário mensal com dias de fluxo marcados
- Registro por data: fluxo, sintomas, humor e observações
- Histórico e exportação dos registros
- Estrutura de cadastro/login/recuperação e sincronização Supabase
- Manifest e service worker para experiência PWA

## Limites importantes
- Antes da configuração do Supabase, os registros ficam apenas no navegador/aparelho (localStorage), não sincronizam entre dispositivos.
- Não há notificações push ou previsão médica avançada nesta primeira versão.
- A previsão do ciclo é estimativa, não diagnóstico nem método contraceptivo.
- Teste login, sincronização, recuperação e instalação antes de inserir dados sensíveis reais.
\n\nVersão ampliada: inclui navegação por abas/âncoras, Diário, observação de fertilidade (registro educativo), Momento de Fé, resumo e perfil. Login funciona como perfil local no navegador, com hash de senha, apenas para organização do protótipo. Não é autenticação segura de produção, recuperação por e-mail nem sincronização entre aparelhos. Supabase permanece opcional e requer configuração técnica.\n