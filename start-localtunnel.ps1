# Script para iniciar backend e localtunnel automaticamente

Write-Host "🚀 Iniciando Backend e localtunnel..." -ForegroundColor Green

# Verificar se localtunnel está instalado
$ltPath = Get-Command lt -ErrorAction SilentlyContinue
if (-not $ltPath) {
    Write-Host "❌ localtunnel não encontrado!" -ForegroundColor Red
    Write-Host "📥 Instalando localtunnel..." -ForegroundColor Yellow
    npm install -g localtunnel
}

# Iniciar backend em nova janela
Write-Host "📦 Iniciando backend..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\backend'; npm run start:dev"

# Aguardar backend iniciar
Write-Host "⏳ Aguardando backend iniciar (5 segundos)..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Iniciar localtunnel
Write-Host "🌐 Iniciando localtunnel..." -ForegroundColor Cyan
Write-Host "📋 Copie a URL 'your url is' que aparecerá abaixo" -ForegroundColor Yellow
Write-Host "📝 Atualize o arquivo: frontend/lib/config.dart com essa URL" -ForegroundColor Yellow
Write-Host "⚠️  Na primeira vez, pode pedir para abrir no navegador" -ForegroundColor Yellow
Write-Host ""

lt --port 3000