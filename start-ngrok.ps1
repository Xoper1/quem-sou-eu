# Script para iniciar backend e ngrok automaticamente

Write-Host "🚀 Iniciando Backend e ngrok..." -ForegroundColor Green

# Verificar se ngrok está instalado
$ngrokPath = Get-Command ngrok -ErrorAction SilentlyContinue
if (-not $ngrokPath) {
    Write-Host "❌ ngrok não encontrado!" -ForegroundColor Red
    Write-Host "📥 Baixe em: https://ngrok.com/download" -ForegroundColor Yellow
    Write-Host "📖 Ou instale via Chocolatey: choco install ngrok" -ForegroundColor Yellow
    exit 1
}

# Iniciar backend em nova janela
Write-Host "📦 Iniciando backend..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\backend'; npm run start:dev"

# Aguardar backend iniciar
Write-Host "⏳ Aguardando backend iniciar (5 segundos)..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Iniciar ngrok
Write-Host "🌐 Iniciando ngrok..." -ForegroundColor Cyan
Write-Host "📋 Copie a URL 'Forwarding' que aparecerá abaixo" -ForegroundColor Yellow
Write-Host "📝 Atualize o arquivo: frontend/lib/config.dart com essa URL" -ForegroundColor Yellow
Write-Host ""

ngrok http 3000