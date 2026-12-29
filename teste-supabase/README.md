# Grão Dourado — teste Supabase/PostgreSQL

Versão isolada, publicada em `/teste-supabase/index.html`. A versão Firebase na raiz permanece intacta. Não é uma migração automática das contas ou do conteúdo.

## Como testar e migrar
1. Abra a versão antiga e entre na sua conta.
2. Em Gerenciar dados, baixe um backup JSON e mantenha-o em local protegido.
3. Abra a versão de teste e entre com sua conta Supabase ou cadastre uma conta de teste. As senhas do Firebase não são transferidas.
4. Restaure o backup JSON na nova conta (isso substitui os dados dessa conta na versão de teste).
5. Confira produtos, NCM, movimentações, reposições e demais registros. Abra a mesma conta em outro dispositivo e recarregue a página para verificar a sincronização. A versão de teste não atualiza outros dispositivos em tempo real.
6. Somente após confirmar a migração e as configurações abaixo, decidir sobre a troca da versão principal. Não apague o Firebase sem definir a retenção e verificar os backups.

## Configuração
- Projeto Supabase existente: PostgreSQL + Supabase Auth, região Ohio.
- `config.js` contém apenas a URL e a chave publicável, nunca uma chave administrativa.
- `schema.sql` é a migração aplicada à nova tabela `public.gd_estoques`; não executar novamente em um banco onde ela já existe.
- O estoque de cada conta é armazenado em uma linha JSONB compatível com os backups antigos. RLS restringe leitura/escrita ao proprietário, e a revisão impede sobrescrita acidental por duas sessões. Nenhuma outra tabela foi alterada.
- No painel Supabase > Authentication > URL Configuration, configurar a Site URL e Redirect URLs para a página publicada:
  - https://heisenvibes.github.io/emporio-grao-dourado/teste-supabase/index.html
  - https://heisenvibes.github.io/emporio-grao-dourado/teste-supabase/index.html?recuperacao=1
  Verificar confirmação por e-mail, envio de recuperação e eventuais limites do SMTP antes de uso real.
- Login Google não está ativado nesta versão. A sessão é armazenada em sessionStorage, por aba, e encerrada ao fechar a aba. Preferências de aparência podem ficar localmente.
- O aviso de privacidade foi atualizado para identificar o novo provedor e região de armazenamento. Solicitações de exclusão de conta e demais direitos dependem do atendimento do responsável.
- Servir por HTTP/HTTPS (GitHub Pages ou Live Server); não abrir diretamente por file://.

## Testes
- Verificação de sintaxe JavaScript e testes simulados de login, exportação, NCM, edição, remoção, conflito de revisão, logout e recuperação.
- Teste SQL em transação revertida: operações próprias, conflito de revisão, isolamento entre dois usuários fictícios e bloqueio de acesso anônimo.
- Pendente: teste real no navegador com duas contas, recuperação por e-mail e importação de backup escolhido pelo usuário.


## Privacidade — versão 2026-12-29-v2
- Na primeira visita, o diálogo apresenta os dados tratados e permite rejeitar armazenamento opcional de preferências. A autorização para lembrar preferências é separada do aceite dos termos, desativada por padrão e revogável em Conta e lixeira ou na tela de acesso.
- O cadastro só é enviado após a confirmação dos termos; contas novas e existentes confirmam a versão atual após autenticação, se não houver registro. Quando e-mail precisa ser confirmado, a primeira entrada pode solicitar a confirmação novamente.
- `termos.sql` cria a tabela de registros por conta com data do servidor e RLS. A exportação de dados inclui os registros de aceite; eles não podem ser alterados pelo navegador. O fluxo de aceitação é aplicado pela interface; a autorização de acesso ao estoque continua sendo controlada por RLS, não pelo aceite.
- A preferência opcional é local, não sincronizada entre dispositivos; não há rastreadores de publicidade/analytics nesta versão.
- A implementação não é certificação de conformidade legal: confirmar controlador, bases legais, retenção, transferências internacionais e atendimento dos direitos antes do uso comercial.
