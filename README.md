# Portfolio Manager

Uma plataforma de gerenciamento de portfólio para desenvolvedores que desejam exibir, monitorar e compartilhar seus projetos de forma eficaz. Como uma aplicação web responsiva, ela oferece um conjunto completo de recursos para criar e manter um portfólio profissional.

## 🚀 Funcionalidades

- **Perfil de Usuário**: Crie e gerencie seu perfil profissional com avatar, bio e informações de contato
- **Gerenciamento de Projetos**: Adicione, edite e organize seus projetos com descrições, tecnologias e links
- **Sistema de Habilidades**: Organize suas competências técnicas por categoria e nível
- **Experiências Profissionais**: Documente sua trajetória profissional com detalhes e períodos
- **Interface Responsiva**: Design moderno e adaptável para todos os dispositivos
- **Sistema de Autenticação**: Login e cadastro seguros com validação de dados
- **Upload de Arquivos**: Sistema de upload local de avatares usando Active Storage

## 📋 Pré-requisitos

Antes de começar, certifique-se de ter instalado:

- **Ruby 3.3.6** (recomendado usar RVM)
- **Rails 8.0.2.1**
- **SQLite3**
- **Node.js** (para assets)
- **Bundler**

### Instalando Ruby com RVM

```bash
# Instalar RVM
curl -sSL https://get.rvm.io | bash -s stable

# Recarregar o shell
source ~/.rvm/scripts/rvm

# Instalar Ruby 3.3.6
rvm install 3.3.6
rvm use 3.3.6 --default
```

## 🛠️ Instalação

1. **Clone o repositório**
```bash
git clone <url-do-repositorio>
cd portfolio_manager
```

2. **Instale as dependências do Ruby**
```bash
bundle install
```

3. **Configure o banco de dados**
```bash
# Criar o banco de dados
bin/rails db:create

# Executar as migrações
bin/rails db:migrate

# Executar os seeds (opcional - dados de exemplo)
bin/rails db:seed
```

4. **Instale as dependências do JavaScript**
```bash
# O Rails 8 usa Importmap por padrão
# Não é necessário npm install
```

## 🏃‍♂️ Executando a Aplicação

1. **Inicie o servidor Rails**
```bash
bin/rails server
```

2. **Acesse a aplicação**
```
http://localhost:3000
```

## 📊 Dados de Exemplo

O projeto inclui seeds com dados de exemplo para facilitar o desenvolvimento:

### Usuários de Teste
```
Email: ana.silva@email.com | Senha: 123456
Email: carlos.santos@email.com | Senha: 123456
Email: maria.oliveira@email.com | Senha: 123456
Email: joao.costa@email.com | Senha: 123456
Email: fernanda.lima@email.com | Senha: 123456
```

### Dados Incluídos
- 5 usuários com perfis completos
- 30 habilidades técnicas
- 10 experiências profissionais
- 15 projetos de exemplo

## 🗄️ Estrutura do Banco de Dados

### Tabelas Principais
- **users**: Perfis de usuários com autenticação
- **projects**: Projetos do portfólio
- **skills**: Habilidades técnicas
- **experiences**: Experiências profissionais
- **active_storage_***: Arquivos de upload (avatares)

## 🎨 Tecnologias Utilizadas

### Backend
- **Ruby on Rails 8.0.2.1**
- **SQLite3** (desenvolvimento)
- **Active Storage** (upload de arquivos)
- **Bcrypt** (criptografia de senhas)

### Frontend
- **Bootstrap 5.3.0**
- **Font Awesome** (ícones)
- **CSS3** com Flexbox
- **JavaScript ES6**

### Ferramentas
- **RVM** (Ruby Version Manager)
- **Bundler** (gerenciamento de gems)
- **Importmap** (gerenciamento de JS)

## 📁 Estrutura do Projeto

```
portfolio_manager/
├── app/
│   ├── controllers/     # Controladores da aplicação
│   ├── models/         # Modelos de dados
│   ├── views/          # Templates ERB
│   ├── assets/         # CSS e imagens
│   └── javascript/     # JavaScript
├── config/
│   ├── routes.rb       # Rotas da aplicação
│   └── database.yml    # Configuração do banco
├── db/
│   ├── migrate/        # Migrações do banco
│   └── seeds.rb        # Dados de exemplo
├── public/             # Arquivos estáticos
└── storage/            # Arquivos de upload
```

## 🔧 Comandos Úteis

### Desenvolvimento
```bash
# Executar seeds
bin/rails db:seed

# Resetar banco com seeds
bin/rails db:reset

# Console Rails
bin/rails console

# Logs em tempo real
tail -f log/development.log
```

### Testes
```bash
# Executar testes (quando implementados)
bin/rails test
```

## 🚀 Deploy

### Preparação para Produção
1. Configure variáveis de ambiente
2. Use PostgreSQL ou MySQL para produção
3. Configure Active Storage para cloud storage
4. Configure SSL/HTTPS

### Variáveis de Ambiente
```bash
# .env (criar arquivo)
RAILS_ENV=production
SECRET_KEY_BASE=your_secret_key
DATABASE_URL=your_database_url
```

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 🐛 Problemas Conhecidos

- Upload de avatares funciona apenas com arquivos locais
- Footer pode não funcionar corretamente em navegadores muito antigos
- Validação de email básica (pode ser melhorada)

## 📞 Suporte

Se você encontrar algum problema ou tiver dúvidas:

1. Verifique se todas as dependências estão instaladas
2. Confirme se o Ruby 3.3.6 está sendo usado
3. Execute `bundle install` novamente
4. Verifique os logs em `log/development.log`

---

**Desenvolvido com ❤️ usando Ruby on Rails**