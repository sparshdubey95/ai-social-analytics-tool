#!/bin/bash

echo "=========================================="
echo "🚀 AI Social Media Analytics - Quick Start"
echo "=========================================="
echo ""

# Check prerequisites
echo "📋 Checking prerequisites..."

command -v python3 >/dev/null 2>&1 || { echo "❌ Python not found. Please install Python 3.9+"; exit 1; }
echo "✅ Python installed"

command -v node >/dev/null 2>&1 || { echo "❌ Node.js not found. Please install Node.js 16+"; exit 1; }
echo "✅ Node.js installed"

echo ""
echo "🔧 Setting up backend..."

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "Installing Python dependencies..."
pip install -r requirements.txt

# Copy environment file
if [ ! -f ".env" ]; then
    echo "Creating .env file from template..."
    cp .env.example .env
    echo "⚠️  Please edit .env file with your credentials"
fi

echo ""
echo "📦 Setting up frontend..."
cd frontend

if [ -d "node_modules" ]; then
    echo "Node modules already installed"
else
    echo "Installing Node dependencies..."
    npm install
fi

cd ..

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Configure PostgreSQL and update .env file"
echo "2. Run: python manage.py makemigrations"
echo "3. Run: python manage.py migrate"
echo "4. Run: python manage.py createsuperuser"
echo "5. Start Redis server in separate terminal"
echo "6. Start Celery: celery -A social_analytics worker --beat --loglevel=info"
echo "7. Start Django: python manage.py runserver"
echo "8. Start Frontend: cd frontend && npm run dev"
echo ""
echo "🌐 Access:"
echo "   Backend:  http://localhost:8000"
echo "   Frontend: http://localhost:5173"
echo "   Admin:    http://localhost:8000/admin"
