# AI Social Media Analytics Tool

A comprehensive social media analytics platform built with Django and React, featuring AI-powered sentiment analysis and real-time data visualization.

## 🚀 Features

- **Multi-Platform Integration**: Fetch data from Twitter, Instagram, and LinkedIn
- **AI-Powered Analytics**: Sentiment analysis using HuggingFace Transformers
- **Real-time Processing**: Celery task queue for async data processing
- **Interactive Dashboard**: React-based visualization with Chart.js
- **REST API**: Complete RESTful API for data access
- **Scalable Architecture**: Docker-ready with PostgreSQL and Redis

## 📋 Prerequisites

- Python 3.9+
- Node.js 16+
- PostgreSQL 13+
- Redis 6+

## 🛠️ Installation & Setup

### Backend Setup (Django)

1. **Create and activate virtual environment:**
   ```powershell
   python -m venv venv
   .\venv\Scripts\activate
   ```

2. **Install Python dependencies:**
   ```powershell
   pip install -r requirements.txt
   ```

3. **Configure Database:**
   - Create PostgreSQL database:
     ```sql
     CREATE DATABASE social_analytics;
     CREATE USER your_db_user WITH PASSWORD 'your_db_password';
     GRANT ALL PRIVILEGES ON DATABASE social_analytics TO your_db_user;
     ```
   - Update `social_analytics/settings.py` with your database credentials

4. **Set up environment variables:**
   ```powershell
   copy .env.example .env
   ```
   Edit `.env` file with your credentials

5. **Run migrations:**
   ```powershell
   python manage.py makemigrations
   python manage.py migrate
   ```

6. **Create superuser:**
   ```powershell
   python manage.py createsuperuser
   ```

7. **Start Redis server:**
   ```powershell
   redis-server
   ```

8. **Start Celery worker (in new terminal):**
   ```powershell
   .\venv\Scripts\activate
   celery -A social_analytics worker --beat --scheduler django --loglevel=info
   ```

9. **Run Django development server:**
   ```powershell
   python manage.py runserver
   ```

### Frontend Setup (React)

1. **Navigate to frontend directory:**
   ```powershell
   cd frontend
   ```

2. **Install Node dependencies:**
   ```powershell
   npm install
   ```

3. **Start development server:**
   ```powershell
   npm run dev
   ```

4. **Open browser:**
   Navigate to `http://localhost:5173`

## 📁 Project Structure

```
AI_Social_Analytics/
│
├── analytics/                 # Django app
│   ├── models.py             # Database models
│   ├── api_fetchers.py       # Social media API integrations
│   ├── tasks.py              # Celery background tasks
│   ├── ml_tasks.py           # ML/AI processing tasks
│   ├── serializers.py        # DRF serializers
│   ├── views.py              # API views
│   └── urls.py               # API routing
│
├── social_analytics/         # Django project settings
│   ├── settings.py           # Configuration
│   ├── urls.py               # Main URL routing
│   ├── celery.py             # Celery configuration
│   └── wsgi.py               # WSGI application
│
├── frontend/                 # React application
│   ├── src/
│   │   ├── Dashboard.jsx     # Main dashboard component
│   │   ├── main.jsx          # Entry point
│   │   └── index.css         # Styles
│   ├── package.json          # Node dependencies
│   └── vite.config.js        # Vite configuration
│
├── manage.py                 # Django management script
├── requirements.txt          # Python dependencies
└── README.md                 # This file
```

## 🔑 API Endpoints

### Posts API
- `GET /api/posts/` - List all posts
- `GET /api/posts/{id}/` - Get specific post
- `POST /api/posts/` - Create new post
- `PUT /api/posts/{id}/` - Update post
- `DELETE /api/posts/{id}/` - Delete post

### Admin Panel
- Access Django admin at `http://localhost:8000/admin/`

## 🎯 Usage

### Adding Social Media Accounts

1. Go to Django admin panel
2. Add social media accounts with API tokens
3. Celery tasks will automatically fetch posts

### Running Analytics

The system automatically:
- Fetches posts from connected accounts
- Analyzes sentiment using AI models
- Stores results in database
- Updates dashboard in real-time

## 🧪 Running Tasks Manually

```python
# In Django shell
python manage.py shell

from analytics.tasks import fetch_social_data
from analytics.ml_tasks import analyze_sentiment

# Fetch social media data
fetch_social_data.delay()

# Run sentiment analysis
analyze_sentiment.delay()
```

## 📊 Tech Stack

**Backend:**
- Django 4.2
- Django REST Framework
- PostgreSQL
- Celery + Redis
- HuggingFace Transformers

**Frontend:**
- React 18
- Vite
- Chart.js
- Axios

**ML/AI:**
- cardiffnlp/twitter-roberta-base-sentiment
- PyTorch
- Transformers

## 🐳 Docker Deployment (Optional)

Coming soon: Docker Compose configuration for easy deployment.

## 🔒 Security Notes

- Never commit `.env` file or API keys
- Change `SECRET_KEY` in production
- Set `DEBUG=False` in production
- Use environment variables for sensitive data
- Enable HTTPS in production

## 📝 License

This project is for educational purposes.

## 🤝 Contributing

Contributions welcome! Please feel free to submit a Pull Request.

## 📧 Support

For issues or questions, please open an issue on GitHub.

---

**Note:** This is a development setup. For production deployment, additional security measures and optimizations are required.
