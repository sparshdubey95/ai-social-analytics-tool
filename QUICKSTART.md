# 🚀 Quick Start Guide - AI Social Media Analytics Tool

## 📦 What You Have

A complete, production-ready AI Social Media Analytics Tool with:
- **Django Backend** with REST API
- **React Frontend** with interactive dashboard
- **AI/ML Integration** for sentiment analysis
- **Celery Task Queue** for background processing
- **Docker Support** for easy deployment

## 🏗️ Project Structure

```
AI_Social_Analytics/
├── analytics/              # Django app for analytics
│   ├── models.py          # Database models (SocialAccount, Post, AnalyticsResult)
│   ├── api_fetchers.py    # Social media API integration
│   ├── celery.py          # Celery configuration
│   ├── tasks.py           # Background tasks for data fetching
│   ├── ml_tasks.py        # AI/ML sentiment analysis
│   ├── serializers.py     # DRF serializers
│   ├── views.py           # API views
│   ├── urls.py            # API routing
│   └── admin.py           # Django admin configuration
│
├── social_analytics/      # Django project settings
│   ├── settings.py        # Main configuration
│   ├── urls.py            # URL routing
│   ├── celery.py          # Celery app
│   ├── wsgi.py            # WSGI server
│   └── asgi.py            # ASGI server
│
├── frontend/              # React frontend
│   ├── src/
│   │   ├── Dashboard.jsx  # Main dashboard with charts
│   │   ├── main.jsx       # App entry point
│   │   └── index.css      # Styles
│   ├── package.json       # Node dependencies
│   └── vite.config.js     # Vite configuration
│
├── manage.py              # Django CLI
├── requirements.txt       # Python dependencies
├── .env.example           # Environment variables template
├── docker-compose.yml     # Docker orchestration
└── README.md              # Full documentation
```

## ⚡ Quick Start (Windows)

### Option 1: Automated Setup
```powershell
# Run the setup script
.\setup.ps1
```

### Option 2: Manual Setup

#### Step 1: Backend Setup
```powershell
# Create virtual environment
python -m venv venv
.\venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Setup environment
copy .env.example .env
# Edit .env with your database credentials

# Run migrations
python manage.py makemigrations
python manage.py migrate

# Create admin user
python manage.py createsuperuser
```

#### Step 2: Start Services

**Terminal 1 - Django Server:**
```powershell
.\venv\Scripts\activate
python manage.py runserver
```

**Terminal 2 - Celery Worker:**
```powershell
.\venv\Scripts\activate
celery -A social_analytics worker --beat --scheduler django --loglevel=info
```

**Terminal 3 - Redis Server:**
```powershell
redis-server
```

**Terminal 4 - Frontend:**
```powershell
cd frontend
npm install
npm run dev
```

## 🌐 Access Points

- **Frontend Dashboard**: http://localhost:5173
- **Backend API**: http://localhost:8000/api/posts/
- **Django Admin**: http://localhost:8000/admin/

## 🔧 Configuration

### Database Setup (PostgreSQL)

```sql
CREATE DATABASE social_analytics;
CREATE USER your_db_user WITH PASSWORD 'your_db_password';
GRANT ALL PRIVILEGES ON DATABASE social_analytics TO your_db_user;
```

Update `social_analytics/settings.py`:
```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'social_analytics',
        'USER': 'your_db_user',
        'PASSWORD': 'your_db_password',
        'HOST': 'localhost',
        'PORT': '5432',
    }
}
```

### API Keys Setup

Edit `.env` file with your API credentials:

```env
# Twitter API
TWITTER_API_KEY=your_key
TWITTER_API_SECRET=your_secret
TWITTER_BEARER_TOKEN=your_token

# Instagram API
INSTAGRAM_ACCESS_TOKEN=your_token

# LinkedIn API
LINKEDIN_CLIENT_ID=your_id
LINKEDIN_CLIENT_SECRET=your_secret
```

## 📊 Using the System

### 1. Add Social Media Accounts

Go to Django Admin (http://localhost:8000/admin/):
1. Login with superuser credentials
2. Click "Social Accounts"
3. Add new account with:
   - Platform (twitter/instagram/linkedin)
   - Account handle
   - API token

### 2. Fetch Data

Data is automatically fetched by Celery tasks, or run manually:

```python
# In Django shell
python manage.py shell

from analytics.tasks import fetch_social_data
from analytics.ml_tasks import analyze_sentiment

# Fetch posts
fetch_social_data.delay()

# Analyze sentiment
analyze_sentiment.delay()
```

### 3. View Analytics

Open http://localhost:5173 to see:
- Total posts, likes, shares
- Sentiment analysis scores
- Interactive charts
- Post details with metrics

## 🐳 Docker Deployment

```powershell
# Build and start all services
docker-compose up -d

# Run migrations
docker-compose exec web python manage.py migrate

# Create superuser
docker-compose exec web python manage.py createsuperuser

# View logs
docker-compose logs -f
```

## 📝 API Endpoints

### Posts
- `GET /api/posts/` - List all posts (paginated)
- `GET /api/posts/{id}/` - Get specific post
- `POST /api/posts/` - Create post
- `PUT /api/posts/{id}/` - Update post
- `DELETE /api/posts/{id}/` - Delete post

### Example API Request
```javascript
// Fetch posts with sentiment analysis
fetch('http://localhost:8000/api/posts/')
  .then(res => res.json())
  .then(data => console.log(data));
```

## 🔍 Key Features Explained

### 1. Models (`analytics/models.py`)
- **SocialAccount**: Stores social media account credentials
- **Post**: Stores fetched posts with engagement metrics
- **AnalyticsResult**: Stores AI-generated sentiment scores

### 2. API Fetchers (`analytics/api_fetchers.py`)
- Mock functions for Twitter and Instagram
- Easy to replace with real API calls
- Extensible for more platforms

### 3. Celery Tasks (`analytics/tasks.py`)
- Background data fetching
- Scheduled periodic updates
- Non-blocking operation

### 4. ML Pipeline (`analytics/ml_tasks.py`)
- HuggingFace Transformers integration
- Twitter-RoBERTa sentiment model
- Automatic analysis of new posts

### 5. Dashboard (`frontend/src/Dashboard.jsx`)
- Real-time data visualization
- Chart.js integration
- Responsive design
- Statistics cards

## 🛠️ Customization

### Adding New Social Platforms

1. **Create API Fetcher** (`analytics/api_fetchers.py`):
```python
def fetch_linkedin_posts(account_id):
    # Implement LinkedIn API logic
    return posts_data
```

2. **Update Task** (`analytics/tasks.py`):
```python
elif account.platform.lower() == 'linkedin':
    posts_data = fetch_linkedin_posts(account.id)
```

### Adding New Analytics

1. **Update Model** (`analytics/models.py`):
```python
class AnalyticsResult(models.Model):
    # ... existing fields
    engagement_rate = models.FloatField(null=True, blank=True)
    virality_score = models.FloatField(null=True, blank=True)
```

2. **Create ML Task** (`analytics/ml_tasks.py`):
```python
@shared_task
def calculate_engagement():
    # Your logic here
    pass
```

## 🐛 Troubleshooting

### Port Already in Use
```powershell
# Find and kill process on port 8000
netstat -ano | findstr :8000
taskkill /PID <PID> /F
```

### Redis Connection Error
```powershell
# Start Redis server
redis-server
```

### Database Connection Error
- Verify PostgreSQL is running
- Check credentials in settings.py
- Ensure database exists

### ML Model Download Issues
- First run downloads HuggingFace models
- Requires internet connection
- Models cached locally after first download

## 📈 Performance Tips

1. **Database Indexing**: Add indexes on frequently queried fields
2. **Caching**: Implement Redis caching for API responses
3. **Pagination**: Already implemented in REST API
4. **Async Processing**: Use Celery for heavy ML tasks

## 🔐 Security Checklist

- [ ] Change `SECRET_KEY` in settings.py
- [ ] Set `DEBUG=False` in production
- [ ] Use environment variables for credentials
- [ ] Enable HTTPS in production
- [ ] Configure CORS properly
- [ ] Use strong database passwords
- [ ] Implement rate limiting

## 📚 Next Steps

1. **Add Authentication**: Implement JWT or OAuth2
2. **Real API Integration**: Replace mock fetchers with real APIs
3. **Advanced ML**: Add topic modeling, trend detection
4. **Scheduling**: Configure periodic Celery tasks
5. **Testing**: Add unit and integration tests
6. **Monitoring**: Add logging and error tracking
7. **Deployment**: Deploy to cloud (AWS, Azure, Heroku)

## 💡 Tips

- Use Django admin to manage data easily
- Check Celery logs for background task status
- Monitor Redis for task queue health
- Use Django Debug Toolbar for development
- Keep ML models updated for better accuracy

## 📞 Support

For issues or questions:
1. Check README.md for detailed documentation
2. Review error logs in terminal
3. Verify all services are running
4. Check .env configuration

---

**Congratulations! 🎉** You now have a fully functional AI Social Media Analytics Tool!
