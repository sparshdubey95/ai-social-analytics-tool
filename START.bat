@echo off
echo.
echo ============================================
echo   AI Social Media Analytics Tool
echo   Quick Start Script for Windows
echo ============================================
echo.

echo [Step 1/8] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.9 or higher
    pause
    exit /b 1
)
echo SUCCESS: Python is installed
echo.

echo [Step 2/8] Creating virtual environment...
if exist venv (
    echo Virtual environment already exists
) else (
    python -m venv venv
    echo Virtual environment created
)
echo.

echo [Step 3/8] Activating virtual environment...
call venv\Scripts\activate.bat
echo Virtual environment activated
echo.

echo [Step 4/8] Installing Python dependencies...
pip install -r requirements.txt
echo.

echo [Step 5/8] Setting up environment file...
if exist .env (
    echo .env file already exists
) else (
    copy .env.example .env
    echo .env file created from template
    echo IMPORTANT: Edit .env file with your credentials
)
echo.

echo [Step 6/8] Running database migrations...
python manage.py makemigrations
python manage.py migrate
echo.

echo [Step 7/8] Setting up frontend...
cd frontend
if exist node_modules (
    echo Node modules already installed
) else (
    echo Installing Node dependencies...
    call npm install
)
cd ..
echo.

echo [Step 8/8] Setup Complete!
echo.
echo ============================================
echo   Next Steps:
echo ============================================
echo.
echo 1. Configure PostgreSQL database
echo    - Create database: social_analytics
echo    - Update credentials in .env file
echo.
echo 2. Create Django superuser:
echo    python manage.py createsuperuser
echo.
echo 3. Start Redis server (separate terminal):
echo    redis-server
echo.
echo 4. Start Celery worker (separate terminal):
echo    venv\Scripts\activate
echo    celery -A social_analytics worker --beat --loglevel=info
echo.
echo 5. Start Django server (this terminal):
echo    python manage.py runserver
echo.
echo 6. Start Frontend (separate terminal):
echo    cd frontend
echo    npm run dev
echo.
echo ============================================
echo   Access URLs:
echo ============================================
echo   Frontend:  http://localhost:5173
echo   Backend:   http://localhost:8000
echo   Admin:     http://localhost:8000/admin
echo ============================================
echo.
pause
