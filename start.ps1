# Script para executar o projeto URL Encurtador
# Este script inicia o banco de dados, executa migrações e inicia o servidor e frontend

Write-Host "Iniciando o projeto URL Encurtador..." -ForegroundColor Green

# Função para verificar se o Docker está rodando
function Test-DockerRunning {
    try {
        docker version | Out-Null
        return $true
    }
    catch {
        return $false
    }
}

# Funcao para aguardar o banco de dados estar pronto
function Wait-ForDatabase {
    Write-Host "Aguardando o banco de dados estar pronto..." -ForegroundColor Yellow
    $maxAttempts = 30
    $attempt = 0
    
    do {
        $attempt++
        try {
            $result = docker exec urlshort_db pg_isready -U postgres -d urlshort 2>$null
            if ($LASTEXITCODE -eq 0) {
                Write-Host "Banco de dados esta pronto!" -ForegroundColor Green
                return $true
            }
        }
        catch {
            # Ignorar erros durante a verificacao
        }
        
        Start-Sleep -Seconds 2
        Write-Host "Tentativa $attempt/$maxAttempts..." -ForegroundColor Yellow
    } while ($attempt -lt $maxAttempts)
    
    Write-Host "Timeout aguardando o banco de dados" -ForegroundColor Red
    return $false
}

# Verificar se o Docker está rodando
if (-not (Test-DockerRunning)) {
        Write-Host "Docker nao esta rodando. Por favor, inicie o Docker Desktop e tente novamente." -ForegroundColor Red
    exit 1
}

# Parar containers existentes se houver
Write-Host "Parando containers existentes..." -ForegroundColor Yellow
docker-compose -f server/docker-compose.yml down 2>$null

# Iniciar o banco de dados
Write-Host "Iniciando banco de dados PostgreSQL..." -ForegroundColor Cyan
Set-Location server
docker-compose up -d

# Aguardar o banco estar pronto
if (-not (Wait-ForDatabase)) {
    Write-Host "Falha ao conectar com o banco de dados" -ForegroundColor Red
    exit 1
}

# Criar arquivo .env se não existir
if (-not (Test-Path ".env")) {
    Write-Host "Criando arquivo .env..." -ForegroundColor Cyan
    $envContent = @"
PORT=3333
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/urlshort
CORS_ORIGIN=http://localhost:5173,http://localhost:5174,http://localhost:5175
"@
    $envContent | Out-File -FilePath ".env" -Encoding UTF8
}

# Instalar dependencias do servidor se necessario
if (-not (Test-Path "node_modules")) {
    Write-Host "Instalando dependencias do servidor..." -ForegroundColor Cyan
    npm install
}

# Executar migracoes do banco
Write-Host "Executando migracoes do banco de dados..." -ForegroundColor Cyan
npm run db:migrate

# Voltar para a raiz do projeto
Set-Location ..

# Instalar dependencias do frontend se necessario
if (-not (Test-Path "web/node_modules")) {
    Write-Host "Instalando dependencias do frontend..." -ForegroundColor Cyan
    Set-Location web
    npm install
    Set-Location ..
}

Write-Host "Configuracao concluida! Iniciando servidores..." -ForegroundColor Green
Write-Host ""
Write-Host "Servicos disponiveis:" -ForegroundColor Cyan
Write-Host "   - Frontend: http://localhost:5173" -ForegroundColor White
Write-Host "   - Backend: http://localhost:3333" -ForegroundColor White
Write-Host "   - Banco de dados: localhost:5432" -ForegroundColor White
Write-Host ""
Write-Host "Para parar os servicos, pressione Ctrl+C" -ForegroundColor Yellow
Write-Host ""

# Iniciar servidor e frontend em paralelo
Write-Host "Iniciando servidor backend..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd server; npm run dev" -WindowStyle Normal

Start-Sleep -Seconds 3

Write-Host "Iniciando frontend..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd web; npm run dev" -WindowStyle Normal

Write-Host ""
Write-Host "Projeto iniciado com sucesso!" -ForegroundColor Green
Write-Host "   Acesse http://localhost:5173 para usar a aplicacao" -ForegroundColor White
