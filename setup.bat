@echo off
echo ========================================
echo AI Social Media Analytics - Quick Start
echo ========================================
echo.

echo [1/4] Creating virtual environment...
python -m venv venv

echo [2/4] Activating virtual environment...
call venv\Scripts\activate.bat

echo [3/4] Installing Python dependencies...
pip install -r requirements.txt

echo [4/4] Setting up frontend...
cd frontend
call npm install
cd ..

echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Configure PostgreSQL and update .env file
echo 2. Run: python manage.py migrate
echo 3. Run: python manage.py createsuperuser
echo 4. Start Redis server
echo 5. Start Celery worker
echo 6. Start Django server: python manage.py runserver
echo 7. Start Frontend: cd frontend ^&^& npm run dev
echo.
pause
