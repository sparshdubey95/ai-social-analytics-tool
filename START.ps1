# AI Social Media Analytics - PowerShell Start Script

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  AI Social Media Analytics Tool" -ForegroundColor Cyan
Write-Host "  Quick Start Script for Windows" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if command exists
function Test-Command($command) {
    $null = Get-Command $command -ErrorAction SilentlyContinue
    return $?
}

# Step 1: Check Python
Write-Host "[Step 1/8] Checking Python installation..." -ForegroundColor Yellow
if (Test-Command python) {
    $pythonVersion = python --version
    Write-Host "SUCCESS: $pythonVersion installed" -ForegroundColor Green
} else {
    Write-Host "ERROR: Python is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Python 3.9 or higher" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Step 2: Create virtual environment
Write-Host "[Step 2/8] Creating virtual environment..." -ForegroundColor Yellow
if (Test-Path "venv") {
    Write-Host "Virtual environment already exists" -ForegroundColor Green
} else {
    python -m venv venv
    Write-Host "Virtual environment created" -ForegroundColor Green
}
Write-Host ""

# Step 3: Activate virtual environment
Write-Host "[Step 3/8] Activating virtual environment..." -ForegroundColor Yellow
& ".\venv\Scripts\Activate.ps1"
Write-Host "Virtual environment activated" -ForegroundColor Green
Write-Host ""

# Step 4: Install Python dependencies
Write-Host "[Step 4/8] Installing Python dependencies..." -ForegroundColor Yellow
pip install -r requirements.txt
Write-Host ""

# Step 5: Setup environment file
Write-Host "[Step 5/8] Setting up environment file..." -ForegroundColor Yellow
if (Test-Path ".env") {
    Write-Host ".env file already exists" -ForegroundColor Green
} else {
    Copy-Item .env.example .env
    Write-Host ".env file created from template" -ForegroundColor Green
    Write-Host "IMPORTANT: Edit .env file with your credentials" -ForegroundColor Yellow
}
Write-Host ""

# Step 6: Run migrations
Write-Host "[Step 6/8] Running database migrations..." -ForegroundColor Yellow
python manage.py makemigrations
python manage.py migrate
Write-Host ""

# Step 7: Setup frontend
Write-Host "[Step 7/8] Setting up frontend..." -ForegroundColor Yellow
Set-Location frontend
if (Test-Path "node_modules") {
    Write-Host "Node modules already installed" -ForegroundColor Green
} else {
    Write-Host "Installing Node dependencies..." -ForegroundColor Cyan
    npm install
}
Set-Location ..
Write-Host ""

# Step 8: Complete
Write-Host "[Step 8/8] Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Next Steps:" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Configure PostgreSQL database" -ForegroundColor White
Write-Host "   - Create database: social_analytics" -ForegroundColor Gray
Write-Host "   - Update credentials in .env file" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Create Django superuser:" -ForegroundColor White
Write-Host "   python manage.py createsuperuser" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Start Redis server (separate terminal):" -ForegroundColor White
Write-Host "   redis-server" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Start Celery worker (separate terminal):" -ForegroundColor White
Write-Host "   .\venv\Scripts\Activate.ps1" -ForegroundColor Gray
Write-Host "   celery -A social_analytics worker --beat --loglevel=info" -ForegroundColor Gray
Write-Host ""
Write-Host "5. Start Django server (this terminal):" -ForegroundColor White
Write-Host "   python manage.py runserver" -ForegroundColor Gray
Write-Host ""
Write-Host "6. Start Frontend (separate terminal):" -ForegroundColor White
Write-Host "   cd frontend" -ForegroundColor Gray
Write-Host "   npm run dev" -ForegroundColor Gray
Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Access URLs:" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Frontend:  http://localhost:5173" -ForegroundColor Green
Write-Host "  Backend:   http://localhost:8000" -ForegroundColor Green
Write-Host "  Admin:     http://localhost:8000/admin" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
