from celery import shared_task
from transformers import pipeline
from .models import Post, AnalyticsResult

sentiment_analyzer = pipeline("sentiment-analysis", model="cardiffnlp/twitter-roberta-base-sentiment")

@shared_task
def analyze_sentiment():
    posts = Post.objects.filter(analyticsresult__isnull=True)
    for post in posts:
        result = sentiment_analyzer(post.content)[0]
        AnalyticsResult.objects.create(
            post=post,
            sentiment_score=result['score'],
            topic=None
        )
