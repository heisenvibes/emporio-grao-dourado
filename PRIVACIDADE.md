# Privacidade e LGPD — checklist operacional

Aplicação: Grão Dourado. Esta atualização implementa controles técnicos e um aviso inicial, mas não representa certificação jurídica de conformidade.

## Antes de usar dados reais ou comercializar
- [x] Divulgar o contato de privacidade autorizado: `arthurdasilvaferreirapaes@gmail.com`.
- [ ] Confirmar e divulgar a identidade formal do controlador. Definir se é necessário nomear encarregado; mesmo quando dispensado, manter canal de atendimento.
- [ ] Documentar finalidades e bases legais reais de cada tratamento, inclusive para clientes e fornecedores, e orientar usuários a não registrar dados desnecessários.
- [ ] Conferir no Firebase a região do Cloud Firestore, os termos de tratamento de dados e as garantias cabíveis de transferência internacional (Authentication é processado nos EUA). Verificar também os termos de GitHub Pages para uso comercial.
- [ ] Publicar as regras do arquivo `firestore.rules` no console Firebase > Firestore Database > Rules. O GitHub Pages não publica regras do Firebase. Fazer primeiro testes com contas fictícias e preservar regras anteriores para reversão.
- [ ] Testar: conta A consegue cadastrar/consultar/alterar/remover seu estoque; conta B não consegue consultar ou gravar dados de A; usuário sem autenticação não consegue consultar/gravar; nenhuma consulta de outros caminhos é liberada.
- [ ] Verificar permissões administrativas no Firebase e GitHub; ativar MFA nos administradores; revisar acessos e restringir chaves/API de acordo com a documentação, sem publicar segredos de administração.
- [ ] Definir prazo de retenção por categoria (conta, cadastro, históricos, registros técnicos, backups). Documentar bases legais de retenção e rotina de eliminação.
- [ ] Definir processo de atendimento a solicitações, validar identidade proporcionalmente, manter registro das solicitações e observar os prazos legais.
- [ ] Definir procedimento para exclusão de conta: validar o pedido, verificar retenções legais, proteger cópias, excluir a informação elegível do Firestore e a conta no Firebase Authentication, revogar sessões quando cabível e confirmar ao titular. Realizar por administrador autorizado; esta versão não automatiza a exclusão de conta.
- [ ] Preparar resposta a incidente de segurança, registro, avaliação de risco e comunicações aplicáveis conforme orientações da ANPD.
- [ ] Rever aviso antes de mudanças na coleta, finalidade ou serviços; não publicar dados reais no repositório público.

## Controles disponibilizados na interface
- Aviso público antes de criar conta e link dentro da aplicação.
- Central em Conta e lixeira: exportação JSON diretamente do servidor, navegação para correção e exclusão dos cadastros, restauro de preferências.
- Correção e remoção de clientes e fornecedores; a remoção de fornecedor desvincula produtos ativos e na lixeira sem apagar estoque.
- Avisos contra dados pessoais desnecessários e sobre o cuidado com arquivos exportados.
- Novos logins com persistência de sessão. Sessões antigas continuam até sair e entrar novamente.
- Regras restritas ao documento de estoque da conta e formato básico dos dados. Estas regras não substituem teste no ambiente real e validação de negócio.

## Referências
- https://www.gov.br/anpd/pt-br/assuntos/titular-de-dados
- https://www.gov.br/anpd/pt-br/acesso-a-informacao/institucional/atos-normativos/regulamentacoes_anpd/resolucao-cd-anpd-no-2-de-27-de-janeiro-de-2022
- https://firebase.google.com/support/privacy
- https://firebase.google.com/docs/auth/web/auth-state-persistence
- https://docs.github.com/en/pages/getting-started-with-github-pages/what-is-github-pages
