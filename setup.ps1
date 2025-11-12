# Quick Start Guide for Windows PowerShell

Write-Host "🚀 AI Social Media Analytics - Quick Start" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if command exists
function Test-Command($command) {
    $null = Get-Command $command -ErrorAction SilentlyContinue
    return $?
}

# Check prerequisites
Write-Host "📋 Checking prerequisites..." -ForegroundColor Yellow

if (Test-Command python) {
    Write-Host "✅ Python installed" -ForegroundColor Green
} else {
    Write-Host "❌ Python not found. Please install Python 3.9+" -ForegroundColor Red
    exit 1
}

if (Test-Command node) {
    Write-Host "✅ Node.js installed" -ForegroundColor Green
} else {
    Write-Host "❌ Node.js not found. Please install Node.js 16+" -ForegroundColor Red
    exit 1
}

if (Test-Command psql) {
    Write-Host "✅ PostgreSQL installed" -ForegroundColor Green
} else {
    Write-Host "⚠️  PostgreSQL not found. Please install PostgreSQL 13+" -ForegroundColor Yellow
}

if (Test-Command redis-server) {
    Write-Host "✅ Redis installed" -ForegroundColor Green
} else {
    Write-Host "⚠️  Redis not found. Please install Redis" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "🔧 Setting up backend..." -ForegroundColor Yellow

# Create virtual environment
if (!(Test-Path "venv")) {
    Write-Host "Creating virtual environment..." -ForegroundColor Cyan
    python -m venv venv
}

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Cyan
& ".\venv\Scripts\Activate.ps1"

# Install dependencies
Write-Host "Installing Python dependencies..." -ForegroundColor Cyan
pip install -r requirements.txt

# Copy environment file
if (!(Test-Path ".env")) {
    Write-Host "Creating .env file from template..." -ForegroundColor Cyan
    Copy-Item .env.example .env
    Write-Host "⚠️  Please edit .env file with your credentials" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "📦 Setting up frontend..." -ForegroundColor Yellow
Set-Location frontend

if (Test-Path "node_modules") {
    Write-Host "Node modules already installed" -ForegroundColor Green
} else {
    Write-Host "Installing Node dependencies..." -ForegroundColor Cyan
    npm install
}

Set-Location ..

Write-Host ""
Write-Host "✅ Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Next steps:" -ForegroundColor Cyan
Write-Host "1. Configure PostgreSQL and update .env file" -ForegroundColor White
Write-Host "2. Run: python manage.py makemigrations" -ForegroundColor White
Write-Host "3. Run: python manage.py migrate" -ForegroundColor White
Write-Host "4. Run: python manage.py createsuperuser" -ForegroundColor White
Write-Host "5. Start Redis server in separate terminal" -ForegroundColor White
Write-Host "6. Start Celery: celery -A social_analytics worker --beat --loglevel=info" -ForegroundColor White
Write-Host "7. Start Django: python manage.py runserver" -ForegroundColor White
Write-Host "8. Start Frontend: cd frontend && npm run dev" -ForegroundColor White
Write-Host ""
Write-Host "🌐 Access:" -ForegroundColor Cyan
Write-Host "   Backend:  http://localhost:8000" -ForegroundColor White
Write-Host "   Frontend: http://localhost:5173" -ForegroundColor White
Write-Host "   Admin:    http://localhost:8000/admin" -ForegroundColor White
