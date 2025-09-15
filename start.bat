@echo off
echo 🚀 Iniciando o projeto URL Encurtador...
echo.

REM Verificar se o Docker está rodando
docker version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker não está rodando. Por favor, inicie o Docker Desktop e tente novamente.
    pause
    exit /b 1
)

REM Parar containers existentes
echo 🛑 Parando containers existentes...
cd server
docker-compose down >nul 2>&1

REM Iniciar banco de dados
echo 🐘 Iniciando banco de dados PostgreSQL...
docker-compose up -d

REM Aguardar um pouco para o banco inicializar
echo ⏳ Aguardando banco de dados...
timeout /t 10 /nobreak >nul

REM Criar arquivo .env se não existir
if not exist ".env" (
    echo 📝 Criando arquivo .env...
    echo PORT=3333 > .env
    echo DATABASE_URL=postgresql://postgres:postgres@localhost:5432/urlshort >> .env
    echo CORS_ORIGIN=http://localhost:5173,http://localhost:5174,http://localhost:5175 >> .env
)

REM Instalar dependências do servidor se necessário
if not exist "node_modules" (
    echo 📦 Instalando dependências do servidor...
    npm install
)

REM Executar migrações
echo 🗄️ Executando migrações do banco de dados...
npm run db:migrate

REM Voltar para raiz
cd ..

REM Instalar dependências do frontend se necessário
if not exist "web\node_modules" (
    echo 📦 Instalando dependências do frontend...
    cd web
    npm install
    cd ..
)

echo.
echo 🎉 Configuração concluída! Iniciando servidores...
echo.
echo 📋 Serviços disponíveis:
echo    • Frontend: http://localhost:5173
echo    • Backend: http://localhost:3333
echo    • Banco de dados: localhost:5432
echo.
echo 💡 Para parar os serviços, feche as janelas do terminal
echo.

REM Iniciar servidor backend em nova janela
echo 🚀 Iniciando servidor backend...
start "Backend Server" cmd /k "cd server && npm run dev"

REM Aguardar um pouco
timeout /t 3 /nobreak >nul

REM Iniciar frontend em nova janela
echo 🌐 Iniciando frontend...
start "Frontend" cmd /k "cd web && npm run dev"

echo.
echo ✅ Projeto iniciado com sucesso!
echo    Acesse http://localhost:5173 para usar a aplicação
echo.
pause
