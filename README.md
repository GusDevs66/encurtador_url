# URL Encurtador

Sistema completo de encurtamento de URLs desenvolvido com React, Node.js, TypeScript e PostgreSQL.

## 🚀 Início Rápido

### Opção 1: Script Automático (Recomendado)

Execute um dos comandos abaixo para iniciar todo o projeto:

**PowerShell:**
```powershell
npm start
# ou
.\start.ps1
```

**Command Prompt:**
```cmd
.\start.bat
```

### Opção 2: Manual

1. **Iniciar banco de dados:**
   ```bash
   cd server
   docker-compose up -d
   ```

2. **Instalar dependências:**
   ```bash
   # Servidor
   cd server
   npm install
   
   # Frontend
   cd ../web
   npm install
   ```

3. **Executar migrações:**
   ```bash
   cd server
   npm run db:migrate
   ```

4. **Iniciar servidores:**
   ```bash
   # Terminal 1 - Backend
   cd server
   npm run dev
   
   # Terminal 2 - Frontend
   cd web
   npm run dev
   ```

## 📋 Serviços

- **Frontend:** http://localhost:5173
- **Backend:** http://localhost:3333
- **Banco de dados:** localhost:5432

## 🛠️ Scripts Disponíveis

### Scripts Principais
- `npm start` - Inicia todo o projeto automaticamente
- `npm run dev` - Alias para `npm start`

### Scripts de Instalação
- `npm run install:all` - Instala dependências de todos os projetos
- `npm run install:server` - Instala dependências do servidor
- `npm run install:web` - Instala dependências do frontend

### Scripts de Build
- `npm run build` - Build de todos os projetos
- `npm run build:server` - Build apenas do servidor
- `npm run build:web` - Build apenas do frontend

### Scripts de Banco de Dados
- `npm run db:up` - Inicia o banco de dados
- `npm run db:down` - Para o banco de dados
- `npm run db:migrate` - Executa migrações
- `npm run db:generate` - Gera novas migrações

### Scripts de Limpeza
- `npm run clean` - Remove node_modules e builds de todos os projetos
- `npm run clean:server` - Remove node_modules e build do servidor
- `npm run clean:web` - Remove node_modules e build do frontend

## 📁 Estrutura do Projeto

```
url_encurtador/
├── server/                 # Backend (Node.js + Fastify)
│   ├── src/
│   │   ├── db/            # Configuração do banco
│   │   ├── routes/        # Rotas da API
│   │   ├── lib/           # Bibliotecas (S3, etc)
│   │   └── utils/         # Utilitários
│   ├── drizzle/           # Migrações do banco
│   └── docker-compose.yml # Configuração do PostgreSQL
├── web/                   # Frontend (React + Vite)
│   ├── src/
│   │   ├── components/    # Componentes React
│   │   ├── pages/         # Páginas da aplicação
│   │   ├── hooks/         # Custom hooks
│   │   └── services/      # Serviços da API
│   └── public/            # Arquivos estáticos
├── start.ps1              # Script PowerShell
├── start.bat              # Script Batch
└── package.json           # Scripts do monorepo
```

## 🔧 Tecnologias

### Backend
- Node.js + TypeScript
- Fastify (framework web)
- PostgreSQL + Drizzle ORM
- AWS S3 (para armazenamento)
- Docker (para banco de dados)

### Frontend
- React 19 + TypeScript
- Vite (build tool)
- Tailwind CSS (estilização)
- React Router (roteamento)
- React Query (gerenciamento de estado)
- React Hook Form (formulários)

## 📝 Pré-requisitos

- Node.js (versão 18 ou superior)
- Docker Desktop
- npm ou yarn

## ⚙️ Configuração Inicial

O script de inicialização criará automaticamente o arquivo `.env` necessário no servidor. Se você quiser personalizar as configurações, edite o arquivo `server/.env` após a primeira execução.

### Configurações Padrão:
- **Porta do servidor:** 3333
- **Banco de dados:** PostgreSQL na porta 5432
- **CORS:** Permitido para localhost:5173, 5174, 5175

## 🐛 Solução de Problemas

### Docker não está rodando
Certifique-se de que o Docker Desktop está instalado e rodando.

### Erro de permissão no PowerShell
Execute como administrador ou configure a política de execução:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Porta já em uso
Se as portas 3333 ou 5173 estiverem em uso, pare os processos ou altere as portas nos arquivos de configuração.

## 📄 Licença

MIT
